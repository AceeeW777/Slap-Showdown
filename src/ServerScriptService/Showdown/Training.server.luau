local Players=game:GetService("Players")
local remote=game.ReplicatedStorage.Showdown.Train
local rules=require(script.Parent.TrainingRules)
local economy=require(script.Parent.Economy)
local arena=workspace.ShowdownArena
local zones=arena.Training:GetChildren()
local gates=arena.ChallengePath.Gates
local ticks,last,locks,blocked={},{},{},{}

local function release(p,jump)
    local lock=locks[p]
    if not lock then return end
    locks[p]=nil
    lock.connection:Disconnect()
    p:SetAttribute("TrainingZone",nil)
    p:SetAttribute("TrainingLocked",nil)
    -- Combat takes ownership of anchoring and rotation until station cleanup.
    if p:GetAttribute("InMatch") then return end
    local root,h=lock.root,lock.h
    if h.Parent then h.AutoRotate=lock.rotate end
    if not root.Parent then return end
    root.Anchored=false
    if jump and h.Health>0 and not p:GetAttribute("InMatch") then
        blocked[p]=lock.zone
        root.CFrame+=lock.out*3.35
        root.AssemblyLinearVelocity=Vector3.yAxis*24
    end
end

remote.OnServerEvent:Connect(function(p,action)
    if action=="Exit" then release(p,true) end
end)

local function acquire(p,root,h,zone,out)
    local lock={root=root,h=h,zone=zone,out=out,rotate=h.AutoRotate}
    locks[p]=lock
    lock.connection=p:GetAttributeChangedSignal("InMatch"):Connect(function()
        if p:GetAttribute("InMatch") then release(p,false) end
    end)
    h.AutoRotate=false
    root.Anchored=true
    local center=zone.Pad.Position*Vector3.new(1,0,1)+Vector3.yAxis*root.Position.Y
    root.CFrame=CFrame.lookAt(center+out*3.35,center)
    root.AssemblyLinearVelocity=Vector3.zero
    root.AssemblyAngularVelocity=Vector3.zero
    p:SetAttribute("TrainingLocked",true)
end

local function locate(p,reb)
    local ch=p.Character
    local h=ch and ch:FindFirstChildOfClass("Humanoid")
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    if not root or not h or h.Health<=0 or p:GetAttribute("InMatch") then
        release(p,false)
        return
    end
    if h.Sit then release(p,false) end
    local lock=locks[p]
    if lock then
        if root==lock.root and root.Anchored and (root.Position-lock.zone.Pad.Position).Magnitude<8
            and reb>=lock.zone.Bag:GetAttribute("Tier") then return lock.zone,-lock.out*3.35 end
        release(p,false)
    end
    local gate=gates:FindFirstChild("Gate"..((p:GetAttribute("Cleared") or 0)+1))
    if gate and root.Position.Z<gate.Position.Z then
        root.CFrame=CFrame.new(0,4,gate.Position.Z+6)
        root.AssemblyLinearVelocity=Vector3.zero
        return
    end
    if blocked[p] and ((root.Position-blocked[p].Pad.Position)*Vector3.new(1,0,1)).Magnitude>5.9 then
        blocked[p]=nil
    end
    if h.Sit or root.Anchored or h.FloorMaterial==Enum.Material.Air then return end
    for _,f in zones do
        local delta=root.Position-f.Pad.Position
        local flat=delta*Vector3.new(1,0,1)
        if f~=blocked[p] and delta.Y>0 and delta.Y<7 and flat.Magnitude<=f.Pad.Size.Y/2 then
            if reb>=f.Bag:GetAttribute("Tier") then
                acquire(p,root,h,f,flat.Magnitude>.01 and flat.Unit or Vector3.xAxis)
            end
            return f,-flat
        end
    end
end

function economy.returnToSpawn(p)
    release(p,false)
    blocked[p]=nil
    ticks[p]=os.clock()
    last[p]=nil
    p:SetAttribute("TrainingZone",nil)
    local ch=p.Character
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    local h=ch and ch:FindFirstChildOfClass("Humanoid")
    if root and h and h.Health>0 then
        h.Sit=false
        root.Anchored=false
        root.AssemblyLinearVelocity=Vector3.zero
        root.AssemblyAngularVelocity=Vector3.zero
        ch:PivotTo(arena.Plaza.SpawnLocation.CFrame+Vector3.new(0,4,0))
    end
end

local function update(p,now)
    if p:GetAttribute("Rebirthing") then return end
    local previous=ticks[p] or now
    local elapsed=math.floor(now-previous)
    ticks[p]=previous+elapsed
    local reb=p:GetAttribute("Rebirths")
    local rate=rules.rate(reb,p:GetAttribute("PowerGain") or 1,0)
    if elapsed>0 then economy.train(p,rate*elapsed) end
    local f,dir=locate(p,reb)
    local name=f and f.Name
    if p:GetAttribute("TrainingZone")~=name then p:SetAttribute("TrainingZone",name) end
    if not f or not locks[p] then return end
    local mult=rules.hit(f.Bag:GetAttribute("Tier"),reb,dir.Magnitude,true,false,now-(last[p] or -1))
    if mult==0 then return end
    -- Preserve fractional heartbeat overshoot without banking idle time.
    last[p]=math.max((last[p] or (now-1))+1,now-.15)
    local amount=rate*mult
    economy.train(p,amount)
    remote:FireAllClients(f.Bag,p,amount,dir)
end

game:GetService("RunService").Heartbeat:Connect(function()
    local now=os.clock()
    for _,p in Players:GetPlayers() do
        if p:GetAttribute("Strength")~=nil then update(p,now)
        else locate(p,-1) end
    end
end)
Players.PlayerRemoving:Connect(function(p) release(p,false) blocked[p]=nil last[p]=nil ticks[p]=nil end)
