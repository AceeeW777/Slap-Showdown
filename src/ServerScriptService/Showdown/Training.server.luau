local Players=game:GetService("Players")
local shared=game.ReplicatedStorage.Showdown
local remote=shared.Train
local bags=workspace.ShowdownArena.Training
local rules=require(script.Parent.TrainingRules)
local economy=require(script.Parent.Economy)
local last,ticks,holds={},{},{}
local function rate(p)
    return rules.rate(p:GetAttribute("Rebirths"),1,0)
end
game:GetService("RunService").Heartbeat:Connect(function()
    local now=os.clock()
    for _,p in Players:GetPlayers() do
        if p:GetAttribute("Strength")~=nil then
            local prev=ticks[p] or now
            local count=math.floor(now-prev)
            ticks[p]=prev+count
            if count>0 then economy.train(p,rate(p)*count) end
        end
    end
end)
local function hit(p,bag)
    if typeof(bag)~="Instance" or not bag:IsA("BasePart") or bag.Name~="Bag" then return end
    if not bag.Parent or bag.Parent.Parent~=bags or p:GetAttribute("Strength")==nil then return end
    local ch=p.Character
    local h=ch and ch:FindFirstChildOfClass("Humanoid")
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    if not root or not h then return end
    local now=os.clock()
    local delta=root.Position-bag.Position
    local mult=rules.hit(bag:GetAttribute("Tier"),p:GetAttribute("Rebirths"),delta.Magnitude,
        h.Health>0 and not h.Sit and not root.Anchored,p:GetAttribute("InMatch"),now-(last[p] or -1))
    if mult==0 then return end
    last[p]=now
    local gain=rate(p)*mult
    economy.train(p,gain)
    remote:FireAllClients(bag,p,gain,Vector3.new(-delta.X,0,-delta.Z))
end
remote.OnServerEvent:Connect(function(p,bag,...)
    if select("#",...)~=0 then return end
    if bag==nil then holds[p]=nil return end
    if typeof(bag)~="Instance" or not bag:IsDescendantOf(bags) or bag.Name~="Bag" then return end
    holds[p]={bag=bag,expires=os.clock()+.55}
    hit(p,bag)
end)
game:GetService("RunService").Heartbeat:Connect(function()
    local now=os.clock()
    for p,hold in holds do
        if now>hold.expires or p:GetAttribute("InMatch") then
            holds[p]=nil
        elseif now-(last[p] or -1)>=1 then
            hit(p,hold.bag)
        end
    end
end)
Players.PlayerRemoving:Connect(function(p) last[p]=nil ticks[p]=nil holds[p]=nil end)
