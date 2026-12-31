local Players=game:GetService("Players")
local shared=game.ReplicatedStorage.Showdown
local crates=require(shared.Crates)
local remote=shared.CashEvent
local studio=game:GetService("RunService"):IsStudio()
local db
db=game:GetService("DataStoreService"):GetDataStore(studio and "SlapCollection_Studio_v1" or "SlapCollection_v1")
local rng=Random.new()
local pending,ready,flushing={},{},{}
local profiles,busy,last={},{},{}
local Economy={}
local powers=require(shared.Powers)
local shop=Instance.new("RemoteEvent")
shop.Name="PowerShop"
shop.Parent=shared
local function wear(p,id)
    local spec=powers.get(id)
    p:SetAttribute("Power",spec and id or nil)
    p:SetAttribute("PowerGain",spec and spec[3] or 1)
end
local rebirth=Instance.new("RemoteEvent")
rebirth.Name="Rebirth"
rebirth.Parent=shared
local function cost(n)
    return 2000*(n+1)*2^math.min(n,7)
end
local function empty() return {cash=0,owned={},processed={}} end
local function sync(p,d)
    if not p.Parent then return end
    p:SetAttribute("SaveError",nil)
    d.strength=d.strength or 0
    d.rebirths=d.rebirths or 0
    d.processed=d.processed or {}
    if not ready[p] then
        ready[p]=true
        p:SetAttribute("Strength",d.strength)
        p:SetAttribute("Rebirths",d.rebirths)
        p:SetAttribute("RebirthCost",cost(d.rebirths))
        if d.powers and d.equippedPower and d.powers[d.equippedPower] then wear(p,d.equippedPower) end
    end
    p:SetAttribute("Wins",d.wins or 0)
    p:SetAttribute("PadMask",d.padMask or 0)
    p:SetAttribute("Cleared",d.cleared or 0)
    for id in d.powers or {} do p:SetAttribute("PowerOwned_"..id,true) end
    profiles[p]=d
    p:SetAttribute("Cash",d.cash)
    for key in d.owned do p:SetAttribute("Owns_"..key,true) end
end
local function loadPlayer(p)
    busy[p]=true
    for i=1,3 do
        local ok,d=pcall(function() return db:GetAsync("user_"..p.UserId) end)
        if ok then sync(p,d or empty()) busy[p]=nil return end
        task.wait(i)
    end
    busy[p]=nil
    if p.Parent then p:SetAttribute("SaveError",true) end
end
Players.PlayerAdded:Connect(loadPlayer)
for _,p in Players:GetPlayers() do task.spawn(loadPlayer,p) end


local function commit(p,change)
    local id=game:GetService("HttpService"):GenerateGUID(false)
    local function apply(d)
        d=d or empty()
        d.processed=d.processed or {}
        if table.find(d.processed,id) then return d end
        change(d)
        table.insert(d.processed,id)
        if #d.processed>32 then table.remove(d.processed,1) end
        return d
    end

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
function Economy.power(p,action,id)
    local spec=powers.get(id)
    if not spec or (action~="Buy" and action~="Equip" and action~="Remove") then return "Invalid request" end
    if not ready[p] or busy[p] or p:GetAttribute("InMatch") or p:GetAttribute("Rebirthing")
        or p:GetAttribute("Collecting") or os.clock()<(last[p] or 0) then return "Try again shortly" end
    last[p]=os.clock()+.45
    local profile=profiles[p]
    local owned=profile.powers and profile.powers[id]
    if action=="Buy" and owned then return "Already owned" end
    if action=="Buy" and (profile.wins or 0)<spec[2] then return "More Wins needed" end
    if action~="Buy" and not owned then return "Not owned" end
    if action=="Remove" and p:GetAttribute("Power")~=id then return "Not equipped" end
    local receipt=game.HttpService:GenerateGUID(false)
    p:SetAttribute("PowerBusy",true)
    local ok=transact(p,function(d)
        d.powers=d.powers or {}
        if action=="Buy" then
            if d.powers[id] or (d.wins or 0)<spec[2] then return end
            d.wins-=spec[2]
            d.powers[id]=true
        elseif not d.powers[id] then return end
        if action=="Remove" then d.equippedPower=nil else d.equippedPower=id end
        d.powerReceipt=receipt
    end)
    local saved=ok and profiles[p] and profiles[p].powerReceipt==receipt
    if saved then wear(p,profiles[p].equippedPower) end
    p:SetAttribute("PowerBusy",nil)
    if not saved then return "Save unconfirmed. Check inventory." end
    return action=="Remove" and "Removed" or "Equipped"
end
shop.OnServerEvent:Connect(function(p,action,id)
    local message=Economy.power(p,action,id)
    if p.Parent==Players then shop:FireClient(p,message) end
end)

function Economy.stageWin(p,s,receipt)
    if not profiles[p] then return false end
    local previous=profiles[p].stageReceipt
    local ok=transact(p,function(d)
        if previous~=d.stageReceipt then return end
        local cleared=d.cleared or 0
        if s.id>cleared+1 or d.stageReceipt==receipt then return end
        d.stageReceipt=receipt
        -- Legacy clears paid on KO, so only new victories create claims.
        d.padMask=bit32.bor(d.padMask or 0,2^(s.id-1))
        d.cleared=math.max(cleared,s.id)
    end)
    return ok and profiles[p] and profiles[p].stageReceipt==receipt
end

local function eligible(d,s)
    return d and (d.cleared or 0)>=s.id and bit32.btest(d.padMask or 0,2^(s.id-1))
end

function Economy.collect(p,s)
    local profile=profiles[p]
    if not ready[p] or not eligible(profile,s) then return "BEAT STAGE "..s.id.." FIRST" end
    if busy[p] or flushing[p] or not Economy.returnToSpawn then return "STEP BACK AND RETRY" end
    local expected=profile.stageReceipt
    local receipt=game.HttpService:GenerateGUID(false)
    p:SetAttribute("Collecting",true)
    local ok=transact(p,function(d)
        if expected~=d.stageReceipt or not eligible(d,s) then return end
        d.stageReceipt=receipt
        d.padMask=0
        d.cleared=0
        d.wins=(d.wins or 0)+s.wins
    end)
    local success=ok and profiles[p] and profiles[p].stageReceipt==receipt
    if success and p.Parent==Players then Economy.returnToSpawn(p) end
    p:SetAttribute("Collecting",nil)
    return success and ("+"..s.wins.." WINS  •  NEW RUN") or "CHECK SAVE AND RETRY"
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
function Economy.train(p,amount)
    if not ready[p] then return end
    pending[p]=(pending[p] or 0)+amount
    p:SetAttribute("Strength",p:GetAttribute("Strength")+amount)
end

local function flush(p)
    while flushing[p] or p:GetAttribute("Rebirthing") do task.wait(.1) end
    local amount=pending[p]
    if not amount or amount==0 then return end
    flushing[p]=true
    pending[p]=0
    local generation=p:GetAttribute("Rebirths")
    local ok=transact(p,function(d)
        if (d.rebirths or 0)==generation then d.strength=(d.strength or 0)+amount end
    end)
    if not ok then
        pending[p]+=amount
        p:SetAttribute("SaveError",true)
        warn("Strength save failed")
    end
    flushing[p]=nil
end
local function reset(p,expected)
    if p:GetAttribute("Collecting") or not ready[p] or busy[p] or flushing[p] or p:GetAttribute("Rebirthing") then return "Try again shortly" end
    if expected~=p:GetAttribute("Rebirths") then return "Reopen to refresh" end
    if p:GetAttribute("InMatch") then return "Finish your match first" end
    local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
    if not h or h.Health<=0 or not Economy.returnToSpawn then return "Wait for spawn" end
    local price=cost(expected)
    if p:GetAttribute("Strength")<price then return "Train for more Strength" end
    local unsaved=pending[p] or 0
    local receipt=game.HttpService:GenerateGUID(false)
    p:SetAttribute("Rebirthing",true)
    local ok,data=pcall(function()
        busy[p]=true
        return commit(p,function(d)
            if (d.rebirths or 0)~=expected or (d.strength or 0)+unsaved<price then return end
            d.rebirthReceipt=receipt
            d.strength=0
            d.padMask=0
            d.stageReceipt=receipt
            d.cleared=0
            d.rebirths=expected+1
        end)
    end)
    busy[p]=nil
    local success=ok and data and data.rebirthReceipt==receipt
    if success then
        pending[p]=0
        if p.Parent==Players then
            p:SetAttribute("Strength",0)
            p:SetAttribute("Rebirths",expected+1)
            p:SetAttribute("RebirthCost",cost(expected+1))
            sync(p,data)
            Economy.returnToSpawn(p)
        end
    end
    p:SetAttribute("Rebirthing",nil)
    return success and "Complete" or "Save unconfirmed. Rejoin to verify."
end
rebirth.OnServerEvent:Connect(function(p,expected)
    if p:GetAttribute("Rebirthing") then return end
    local message=reset(p,expected)
    if p.Parent==Players then rebirth:FireClient(p,message) end
end)
Players.PlayerRemoving:Connect(function(p)
    ready[p]=nil
    flush(p)
    if (pending[p] or 0)>0 then flush(p) end
    pending[p]=nil profiles[p]=nil last[p]=nil ready[p]=nil
end)
task.spawn(function()
    while task.wait(30) do
        for p in ready do task.spawn(flush,p) end
    end
end)
game:BindToClose(function()
    for p in ready do ready[p]=nil task.spawn(flush,p) end
    while next(busy) or next(flushing) do task.wait(.1) end
end)
return Economy
