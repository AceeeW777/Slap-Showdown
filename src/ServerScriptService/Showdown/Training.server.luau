local Players=game:GetService("Players")
local remote=game.ReplicatedStorage.Showdown.Train
local rules=require(script.Parent.TrainingRules)
local economy=require(script.Parent.Economy)
local zones=workspace.ShowdownArena.Training:GetChildren()
local ticks,last={},{}
local function zone(p)
    local ch=p.Character
    local h=ch and ch:FindFirstChildOfClass("Humanoid")
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    if not root or not h or h.Health<=0 or h.Sit or root.Anchored or p:GetAttribute("InMatch")
        or h.FloorMaterial==Enum.Material.Air then return end
    for _,f in zones do
        local pad=f.Pad
        local delta=root.Position-pad.Position
        local radius=pad.Size.Y/2
        if delta.Y>0 and delta.Y<7 and delta.X^2+delta.Z^2<=radius^2 then
            return f,Vector3.new(-delta.X,0,-delta.Z)
        end
    end
end

local function update(p,now)
    local previous=ticks[p] or now
    local elapsed=math.floor(now-previous)
    ticks[p]=previous+elapsed
    local reb=p:GetAttribute("Rebirths")
    local rate=rules.rate(reb,1,0)
    if elapsed>0 then economy.train(p,rate*elapsed) end
    local f,dir=zone(p)
    local name=f and f.Name
    if p:GetAttribute("TrainingZone")~=name then p:SetAttribute("TrainingZone",name) end
    if not f then return end
    local mult=rules.hit(f.Bag:GetAttribute("Tier"),reb,dir.Magnitude,true,false,now-(last[p] or -1))
    if mult==0 then return end
    last[p]=now
    local amount=rate*mult
    economy.train(p,amount)
    remote:FireAllClients(f.Bag,p,amount,dir)
end

game:GetService("RunService").Heartbeat:Connect(function()
    local now=os.clock()
    for _,p in Players:GetPlayers() do
        if p:GetAttribute("Strength")~=nil then update(p,now) end
    end
end)
Players.PlayerRemoving:Connect(function(p) last[p]=nil ticks[p]=nil end)
