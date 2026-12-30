local arena=workspace.ShowdownArena
local lane=arena.ChallengePath
local v=Vector3.new
assert(not lane:FindFirstChild("Gates"))
local gates=Instance.new("Folder",lane)
gates.Name="Gates"
lane.Causeway.Size=v(45,4,600)
lane.Causeway.Position=v(0,-2.12,-462)
for i=1,15 do
    local f=lane[string.format("Stage%02d",i)]
    local z=-182-40*(i-1)
    local dz=z-f.ReservedOpponent.Position.Z
    for _,part in f:GetChildren() do
        if part:IsA("BasePart") then
            part.Position+=v(0,0,dz)
            if part.Name=="Reserved" or part.Name=="Edge" then
                part.Size=v(part.Size.X,part.Size.Y,39.98)
            end
        end
    end
    if i<15 then
        local gate=Instance.new("Part")
        gate.Name="Gate"..i
        gate:SetAttribute("Required",i)
        gate.Size=v(46,18,.65)
        gate.Position=v(0,9,z-20)
        gate.Anchored=true
        gate.CanCollide=false
        gate.CanTouch=false
        gate.Color=Color3.fromHex("FF243F")
        gate.Material=Enum.Material.Neon
        gate.Transparency=.78
        gate.Parent=gates
    end
end
for _,a in arena.Plaza:GetChildren() do
    if (a.Name=="Pylon" or a.Name=="Beacon") and a.Position.Z < -180 then
        local i=math.round((-a.Position.Z-198)/31)
        a.Position=v(a.Position.X,a.Position.Y,-182-i*40)
        for j=i+6,14,6 do
            local copy=a:Clone()
            copy.Position-=v(0,0,40*(j-i))
            copy.Parent=arena.Plaza
        end
    end
end
for _,bag in arena.Training:GetChildren() do
    local dx=-17-14*(bag.Bag:GetAttribute("Tier")%2)-bag.Pad.Position.X
    for _,a in bag:GetChildren() do
        if a:IsA("BasePart") then a.Position+=v(dx,0,0) end
    end
end
return #gates:GetChildren()
