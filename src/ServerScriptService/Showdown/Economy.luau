local Players=game:GetService("Players")
local shared=game.ReplicatedStorage.Showdown
local crates=require(shared.Crates)
local remote=shared.CashEvent
local studio=game:GetService("RunService"):IsStudio()
local db
if not studio then db=game:GetService("DataStoreService"):GetDataStore("SlapCollection_v1") end
local rng=Random.new()
local profiles,busy,last={},{},{}
local Economy={}
local function empty() return {cash=0,owned={},processed={}} end
local function sync(p,d)
    if not p.Parent then return end
    profiles[p]=d
    p:SetAttribute("Cash",d.cash)
    for key in d.owned do p:SetAttribute("Owns_"..key,true) end
end
local function loadPlayer(p)
    if studio then sync(p,empty()) return end
    for i=1,3 do
        local ok,d=pcall(function() return db:GetAsync("user_"..p.UserId) end)
        if ok then sync(p,d or empty()) return end
        task.wait(i)
    end
    if p.Parent then p:SetAttribute("SaveError",true) end
end
Players.PlayerAdded:Connect(loadPlayer)
for _,p in Players:GetPlayers() do task.spawn(loadPlayer,p) end
Players.PlayerRemoving:Connect(function(p) profiles[p]=nil last[p]=nil end)

local function commit(p,change)
    local id=game:GetService("HttpService"):GenerateGUID(false)
    local function apply(d)
        d=d or empty()
        if table.find(d.processed,id) then return d end
        change(d)
        table.insert(d.processed,id)
        if #d.processed>32 then table.remove(d.processed,1) end
        return d
    end
    if studio then return apply(profiles[p] or empty()) end
    for i=1,3 do
        local ok,data=pcall(function() return db:UpdateAsync("user_"..p.UserId,apply) end)
        if ok then return data end
        task.wait(i)
    end
end
local function transact(p,change)
    while busy[p] do task.wait(.1) end
    busy[p]=true
    local ok,d=pcall(commit,p,change)
    busy[p]=nil
    if ok and d then sync(p,d) return true end
    if p.Parent then remote:FireClient(p,"Error","Save unavailable. Check balance.") end
    return false
end
function Economy.reward(p,won,practice)
    if not p or not p.Parent then return end
    local amount=practice and (won and 75 or 30) or (won and 150 or 60)
    task.spawn(function()
        if transact(p,function(d) d.cash+=amount end) and p.Parent then
            remote:FireClient(p,"Reward",amount)
        end
    end)
end
remote.OnServerEvent:Connect(function(p,index)
    if index~=1 and index~=2 then return end
    if busy[p] or not profiles[p] or os.clock()<(last[p] or 0) then return end
    last[p]=os.clock()+1
    local crate=crates[index]
    if profiles[p].cash<crate.price then remote:FireClient(p,"Error","Earn more cash first.") return end
    local roll=rng:NextInteger(1,100)
    local item
    for _,entry in crate.items do
        roll-=entry[4]
        if roll<=0 then item=entry break end
    end
    local refund
    if transact(p,function(d)
        if d.cash<crate.price then refund=nil return end
        refund=d.owned[item[1]] and crate.price/2 or 0
        d.cash+=refund-crate.price
        d.owned[item[1]]=true
    end) and p.Parent then
        if refund then remote:FireClient(p,"Drop",item[1],refund)
        else remote:FireClient(p,"Error","Not enough cash.") end
    end
end)
function Economy.grant(p,items,amount,set)
    if not profiles[p] then return false,"Player data unavailable. Try again after loading." end
    local overflow=false
    local ok=transact(p,function(d)
        if amount then
            local result=set and amount or d.cash+amount
            overflow=result>9007199254740991
            if not overflow then d.cash=result end
        end
        if items then for key in items do d.owned[key]=true end end
    end)
    if not ok then return false,"Save not confirmed. Check the balance before retrying." end
    if overflow then return false,"Balance too large." end
    return true
end
game:BindToClose(function()
    while next(busy) do task.wait(.1) end
end)
return Economy