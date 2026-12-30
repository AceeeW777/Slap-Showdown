local p=Instance.new("Part")
p.Name="SnowCloud" p.Anchored=true p.CanCollide=false p.CanQuery=false p.CanTouch=false p.Transparency=1
p.Size=Vector3.new(82,1,82) p.Parent=workspace
local e=Instance.new("ParticleEmitter")
e.Texture="rbxasset://textures/particles/sparkles_main.dds"
e.EmissionDirection=Enum.NormalId.Bottom e.Speed=NumberRange.new(6,9)
e.Acceleration=Vector3.new(1,-1,0) e.Lifetime=NumberRange.new(4,5)
e.Rate=68 e.Size=NumberSequence.new(.22) e.LightEmission=.38
e.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.6),NumberSequenceKeypoint.new(.5,.18),NumberSequenceKeypoint.new(1,1)})
e.Parent=p
while task.wait(.25) do
    local cam=workspace.CurrentCamera
    if cam then p.Position=cam.CFrame.Position+Vector3.new(0,24,0) end
end