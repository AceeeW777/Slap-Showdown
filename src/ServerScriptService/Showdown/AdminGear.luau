local build=require(game.ReplicatedStorage.Showdown.GloveModels)
local Players=game:GetService("Players")
local shared=game.ReplicatedStorage.Showdown
local Gear={}
local admins={[7777476877]=true}
local catalog={Nova=true,CosmicSnap=true,Breakthrough=true,Fahh=true}
local V,CF=Vector3.new,CFrame.new
local skins={}
for _,crate in require(shared.Crates) do
    for _,item in crate.items do skins[item[1]]=item end
end
local function clearSkin(p)
    local prev=p:GetAttribute("Skin")
    if prev then p:SetAttribute("Gear_"..prev,false) end
    p:SetAttribute("Skin",nil)
end
local palettes={
    Aurora={"CDFFF1","32FFB0","00DBFF","6960FF","F384FF"},
    Solar={"FFFFCD","FFDC34","FF8921","FF4122","D01557"},
    Nova={"FFF4AB","FF4979","AD50FF","3887FF","39FFDB"},
}
local function walkingTrail(model,id,ch)
    local colors=palettes[id]
    if not colors then return end
    local keys={}
    for i,hex in colors do
        keys[i]=ColorSequenceKeypoint.new((i-1)/(#colors-1),Color3.fromHex(hex))
    end
    local palm=model:FindFirstChild("Palm")
    local hum=ch:FindFirstChildOfClass("Humanoid")
    local root=ch:FindFirstChild("HumanoidRootPart")
    if not palm or not hum or not root then return end
    local function edge(y)
        local a=Instance.new("Attachment",palm)
        a.Position=Vector3.new(0,palm.Size.Y*y,0)
        return a
    end
    local trail=Instance.new("Trail")
    trail.Name="LegendaryWalk"
    trail.Enabled=false
    trail.Attachment0=edge(.32)
    trail.Attachment1=edge(-.32)
    trail.Color=ColorSequence.new(keys)
    trail.WidthScale=NumberSequence.new(1,.06)
    trail.Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,.08),NumberSequenceKeypoint.new(.65,.32),NumberSequenceKeypoint.new(1,1)
    })
    trail.Lifetime=.68
    trail.MinLength=.06
    trail.MaxLength=11
    trail.FaceCamera=true
    trail.LightEmission=.74
    trail.Parent=palm
    local sparks=Instance.new("ParticleEmitter")
    sparks.Name=id.."Wake"
    sparks.Enabled=false
    sparks.Texture="rbxasset://textures/particles/sparkles_main.dds"
    sparks.Color=trail.Color
    sparks.LightEmission=.9
    sparks.Rate=id=="Nova" and 22 or 16
    sparks.Lifetime=NumberRange.new(.42,.78)
    sparks.Speed=NumberRange.new(.6,id=="Solar" and 4 or 2)
    sparks.SpreadAngle=Vector2.new(90,90)
    sparks.Size=NumberSequence.new(id=="Nova" and .52 or .36,0)
    sparks.RotSpeed=NumberRange.new(-110,110)
    sparks.Acceleration=V(0,id=="Solar" and 7 or 2,0)
    if id=="Aurora" then
        sparks.Squash=NumberSequence.new(-.75)
    elseif id=="Solar" then
        sparks.Orientation=Enum.ParticleOrientation.VelocityParallel
        sparks.Squash=NumberSequence.new(-.45)
    end
    sparks.Parent=palm
    local function move(speed)
        trail.Enabled=speed>1 and not root.Anchored and hum.Health>0
            and hum:GetState()==Enum.HumanoidStateType.Running
        sparks.Enabled=trail.Enabled
    end
    local running=hum.Running:Connect(move)
    local state=hum.StateChanged:Connect(function() move(0) end)
    local lock=root:GetPropertyChangedSignal("Anchored"):Connect(function()
        move(0)
        trail:Clear()
        sparks:Clear()
    end)
    model.Destroying:Connect(function()
        running:Disconnect()
        state:Disconnect()
        lock:Disconnect()
    end)
    local velocity=root.AssemblyLinearVelocity
    move(Vector3.new(velocity.X,0,velocity.Z).Magnitude)
end

local function glove(p)
    local ch=p.Character
    if not ch then return end
    local old=ch:FindFirstChild("Cosmic Gauntlet")
    if old then old:Destroy() end
    local mitten=ch:FindFirstChild("Peppermint")
    if mitten then mitten:Destroy() end
    local prev=ch:FindFirstChild("PowerGlove")
    if prev then prev:Destroy() end
    local power=p:GetAttribute("Power")
    if power then
        clearSkin(p)
        for _,key in {"Nova","CosmicSnap","Mitten"} do p:SetAttribute("Gear_"..key,false) end
        local left=p:GetAttribute("BlueCorner")
        local side=left and "Left" or "Right"
        local hand=ch:FindFirstChild(side.."Hand") or ch:FindFirstChild(side.." Arm")
        if hand then require(shared.Powers).build(power,hand,left) end
        return
    end
    local skin=skins[p:GetAttribute("Skin")]
    if skin or p:GetAttribute("Gear_Mitten") then
        local side=p:GetAttribute("BlueCorner") and "Left" or "Right"
        local hand=ch:FindFirstChild(side.."Hand") or ch:FindFirstChild(side.." Arm")
        if not hand then return end
        if skin then
            local model=build(skin[1],side,hand)
            if model then
                if skin[3]=="Legendary" then walkingTrail(model,skin[1],ch) end
                return
            end
        end
        local m=Instance.new("Model",ch) m.Name="Peppermint"
        local function part(y,z,w,h,d,c,round)
            local a=Instance.new("Part")
            a.Size=V(w,h,d) a.Color=Color3.fromHex(c)
            a.CanCollide=false a.CanTouch=false a.CanQuery=false a.Massless=true
            if round then a.Shape=Enum.PartType.Ball end
            a.CFrame=hand.CFrame*CF(0,y-(hand.Size.Y>1 and .72 or 0),z)
            a.Parent=m
            local weld=Instance.new("WeldConstraint",a) weld.Part0=hand weld.Part1=a
            return a
        end
        if skin then
            part(-.18,0,1.57,1.57,1.57,skin[5],true)
            part(-.04,-.66,.65,.65,.65,skin[5],true)
            part(.41,0,1.29,.47,1.36,"141D34")
            part(.43,0,1.31,.18,1.39,skin[6])
            local sign=side=="Right" and 1 or -1
            for j=1,table.find({"Common","Rare","Epic","Legendary"},skin[3]) do
                local a=part(-.38+j*.105,0,.065,.061,.49,skin[6])
                a.WeldConstraint:Destroy()
                a.CFrame*=CF(sign*.775,0,0)*CFrame.Angles(.28,0,0)
                a.Material=Enum.Material.Neon
                local weld=Instance.new("WeldConstraint",a) weld.Part0=hand weld.Part1=a
            end
            return
        end
        local template=shared:FindFirstChild("PeppermintPrototype")
        if template and template:IsA("BasePart") then
            local a=template:Clone()
            local scale=math.clamp(hand.Size.X,.85,1.18)
            a.Size*=scale
            a.PivotOffset=CFrame.new(a.PivotOffset.Position*scale)*a.PivotOffset.Rotation
            a:PivotTo(hand.CFrame*CF(0,hand.Size.Y>1 and -.72 or 0,0))
            a.Anchored=false a.Massless=true
            a.CanTouch=false a.CanCollide=false a.CanQuery=false
            local weld=Instance.new("WeldConstraint",a)
            weld.Part0=hand weld.Part1=a
            a.Parent=m
            return
        end
        part(-.2,0,1.52,1.52,1.52,"D41538",true)
        part(-.13,-.63,.68,.68,.68,"EF2443",true)
        part(.39,0,1.35,.43,1.37,"FFF7EB")
        part(.39,0,1.38,.13,1.4,"0B885D")
        return
    end

    local side=p:GetAttribute("BlueCorner") and "Left" or "Right"
    local hand=ch:FindFirstChild(side.."Hand") or ch:FindFirstChild(side.." Arm")
    if not hand then return end
    if not Gear.has(p,"Nova") then
        require(shared.Powers).build("Starter",hand,side=="Left")
        return
    end
    walkingTrail(build("Nova",side,hand),"Nova",ch)
end
function Gear.signature(p)
    if not p or not p.Character then return nil end
    if p:GetAttribute("Power") then return "Power" end
    if Gear.has(p,"Nova") and p.Character:FindFirstChild("Cosmic Gauntlet") then return "Nova" end
    local skin=skins[p:GetAttribute("Skin")]
    local m=p.Character:FindFirstChild("Peppermint")
    if m and skin and skin[3]=="Legendary" and m:GetAttribute("Design")==skin[1] then return skin[1] end
    return nil
end
function Gear.grantSound(p)
    p:SetAttribute("Owns_Fahh",true)
    p:SetAttribute("Gear_Fahh",true)
end
function Gear.has(p,key)
    return p and (admins[p.UserId] or (catalog[key] and p:GetAttribute("Owns_"..key))) and p:GetAttribute("Gear_"..key)==true
end
function Gear.corner(p,blue)
    if p then p:SetAttribute("BlueCorner",blue) glove(p) end
end
local function register(p)
    if admins[p.UserId] then
    for k in catalog do p:SetAttribute("Gear_"..k,k~="Breakthrough") end
    Gear.grantSound(p)
    p:SetAttribute("AdminItems",true)
    end
    p:GetAttributeChangedSignal("Power"):Connect(function() glove(p) end)
    p.CharacterAdded:Connect(function(ch)
        ch:WaitForChild("HumanoidRootPart",8)
        task.delay(.6,glove,p)
    end)
    p.CharacterAppearanceLoaded:Connect(function() glove(p) end)
    glove(p)
end
Players.PlayerAdded:Connect(register)
for _,p in Players:GetPlayers() do register(p) end
local cooldown={}
shared.Equip.OnServerEvent:Connect(function(p,key)
    if type(key)~="string" or p:GetAttribute("PowerBusy") then return end
    local power=p:GetAttribute("Power")
    if key=="Starter" then
        if p:GetAttribute("InMatch") or os.clock()<(cooldown[p] or 0) then return end
        cooldown[p]=os.clock()+.45
        if power and require(script.Parent.Economy).power(p,"Remove",power)~="Removed" then return end
        clearSkin(p)
        for _,k in {"Nova","CosmicSnap","Mitten"} do p:SetAttribute("Gear_"..k,false) end
        glove(p)
        return
    end
    if power and ((skins[key] or key=="Mitten") and p:GetAttribute("Owns_"..key)
        or (key=="Nova" or key=="CosmicSnap") and (admins[p.UserId] or p:GetAttribute("Owns_"..key))) then
        if require(script.Parent.Economy).power(p,"Remove",power)~="Removed" then return end
    end
    if skins[key] and p:GetAttribute("Owns_"..key) then
        if os.clock()<(cooldown[p] or 0) then return end
        cooldown[p]=os.clock()+.2
        local prev=p:GetAttribute("Skin")
        clearSkin(p)
        p:SetAttribute("Gear_Mitten",false)
        p:SetAttribute("Gear_Nova",false)
        p:SetAttribute("Gear_CosmicSnap",false)
        if prev~=key then p:SetAttribute("Skin",key) p:SetAttribute("Gear_"..key,true) end
        glove(p)
        return
    end
    if key=="ClaimMitten" then
        if p:GetAttribute("Owns_Mitten") or os.clock()<(cooldown[p] or 0) then return end
        cooldown[p]=os.clock()+2
        local ok,msg=require(script.Parent.Economy).grant(p,{Mitten=true})
        if not ok then shared.CashEvent:FireClient(p,"Error",msg) end
        return
    end
    if key=="Mitten" and p:GetAttribute("Owns_Mitten") then
        if os.clock()<(cooldown[p] or 0) then return end
        cooldown[p]=os.clock()+.2
        clearSkin(p)
        p:SetAttribute("Gear_Mitten",not p:GetAttribute("Gear_Mitten"))
        p:SetAttribute("Gear_Nova",false)
        p:SetAttribute("Gear_CosmicSnap",false)
        glove(p)
        return
    end
    if not admins[p.UserId] and not (catalog[key] and p:GetAttribute("Owns_"..key)) then return end
    if not catalog[key] or os.clock()<(cooldown[p] or 0) then return end
    cooldown[p]=os.clock()+.2
    p:SetAttribute("Gear_"..key,not Gear.has(p,key))
    if (key=="Nova" or key=="CosmicSnap") and Gear.has(p,key) then clearSkin(p) p:SetAttribute("Gear_Mitten",false) end
    if key=="CosmicSnap" and Gear.has(p,key) then
        p:SetAttribute("Gear_Breakthrough",false)
        p:SetAttribute("Gear_Nova",true)
        glove(p)
    elseif key=="Breakthrough" and Gear.has(p,key) then
        p:SetAttribute("Gear_CosmicSnap",false)
    elseif key=="Nova" then
        if not Gear.has(p,key) then p:SetAttribute("Gear_CosmicSnap",false) end
        glove(p)
    end
end)
Players.PlayerRemoving:Connect(function(p) cooldown[p]=nil end)

function Gear.launch(m,rig)
    local root=rig.player and rig.model:FindFirstChild("HumanoidRootPart") or rig.torso
    if not root then return end
    local board=m.ring.Scoreboard
    local cf=m.ring:GetAttribute("RingFrame")
    local saved={}
    for _,a in board:GetChildren() do
        if a:IsA("BasePart") then saved[a]={a.CanCollide,a.Transparency} a.CanCollide=false end
    end
    m.restoreBoard=function()
        for a,data in saved do
            a.CanCollide=data[1] a.Transparency=data[2]
            for _,g in a:GetChildren() do if g:IsA("SurfaceGui") then g.Enabled=true end end
        end
    end
    local duration=.36
    local velocity=(cf*V(0,10,-13)-root.Position)/duration+V(0,workspace.Gravity*duration*.5,0)
    for _,a in rig.model:GetDescendants() do
        if a:IsA("BasePart") and a.AssemblyRootPart==a then a.AssemblyLinearVelocity=velocity end
    end
    root.AssemblyLinearVelocity=velocity
    task.delay(.31,function()
        if not m.restoreBoard then return end
        for a in saved do
            if math.abs(cf:PointToObjectSpace(a.Position).X)<12 then
                a.Transparency=1
                for _,g in a:GetChildren() do if g:IsA("SurfaceGui") then g.Enabled=false end end
            end
        end
        for i=1,26 do
            local shard=Instance.new("Part")
            shard.Size=V(1+i%4,.6+i%3,.32)
            shard.CFrame=cf*CF((i%7-3)*2,5+i%11,-13)
            shard.Color=Color3.fromHex(({"FF3158","118AFF","FFCB44","19243E"})[1+i%4])
            shard.CanCollide=false shard.CanTouch=false shard.Parent=m.ring.Fighters
            shard.AssemblyLinearVelocity=cf:VectorToWorldSpace(V((i%7-3)*8,12+i%6*6,-15-i%13))
            shard.AssemblyAngularVelocity=V(i,7,12)
            game.Debris:AddItem(shard,1.4)
        end
    end)
end
return Gear
