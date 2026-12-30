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
local function glove(p)
    local ch=p.Character
    if not ch then return end
    local old=ch:FindFirstChild("Cosmic Gauntlet")
    if old then old:Destroy() end
    local mitten=ch:FindFirstChild("Peppermint")
    if mitten then mitten:Destroy() end
    local skin=skins[p:GetAttribute("Skin")]
    if skin or p:GetAttribute("Gear_Mitten") then
        local side=p:GetAttribute("BlueCorner") and "Left" or "Right"
        local hand=ch:FindFirstChild(side.."Hand") or ch:FindFirstChild(side.." Arm")
        if not hand then return end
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
    if not Gear.has(p,"Nova") then return end
    local side=p:GetAttribute("BlueCorner") and "Left" or "Right"
    local hand=ch:FindFirstChild(side.."Hand") or ch:FindFirstChild(side.." Arm")
    if not hand then return end
    local model=Instance.new("Model",ch) model.Name="Cosmic Gauntlet"
    local scale=math.clamp(hand.Size.X,.78,1.25)
    local s=side=="Left" and -1 or 1
    local gold,bright,bronze,shade="C99348","FFCF79","8B5426","35251F"
    local function make(n,x,y,z,w,h,d,color,angle,shape,glow)
        local a=Instance.new("Part")
        a.Name=n a.Size=V(w,h,d)*scale a.Color=Color3.fromHex(color)
        a.CanCollide=false a.CanTouch=false a.CanQuery=false a.Massless=true
        a.Material=glow and Enum.Material.Neon or Enum.Material.Metal
        if shape then a.Shape=shape end
        a.CFrame=hand.CFrame*CF(0,hand.Size.Y>1 and -.76 or 0,0)*CF(s*x*scale,y*scale,z*scale)*CFrame.Angles(angle or 0,0,0)
        a.Parent=model
        local weld=Instance.new("WeldConstraint",a) weld.Part0=hand weld.Part1=a
        return a
    end
    local cyl=Enum.PartType.Cylinder
    local ball=Enum.PartType.Ball
    local function cuff(y,h,r,c)
        local a=make("Vambrace",0,y,0,h,r,r,c,0,cyl)
        a:FindFirstChildOfClass("WeldConstraint"):Destroy()
        a.CFrame=a.CFrame*CFrame.Angles(0,0,math.pi/2)
        local w=Instance.new("WeldConstraint",a) w.Part0=hand w.Part1=a
    end
    cuff(.51,.25,1.32,bronze)
    cuff(.64,.12,1.4,bright)
    for i=1,5 do cuff(.6+i*.2,.23,1.23+i*.073,gold) end
    cuff(1.72,.1,1.66,bronze)
    cuff(1.81,.13,1.75,bright)
    make("Cuff ridge",.765,1.32,0,.12,.84,.41,bronze)
    make("Cuff inlay",.84,1.32,0,.05,.76,.32,gold)
    for _,dir in {-1,1} do
        make("Chevron",.75,.87,.26*dir,.1,.14,.68,bright,dir*.58)
        for j=1,3 do make("Engraving",.88,1.1+.17*j,.06*dir,.035,.04,.16,bronze,dir*.66) end
    end
    make("Palm",0,0,0,1.06,1.02,1.26,bronze)
    make("Backplate",.47,.02,0,.25,1.08,1.43,gold)
    make("Palm shield",-.51,0,0,.13,.95,1.29,gold)
    local function jewel(x,y,z,r,c)
        make("Socket",x,y,z,.095,r*1.54,r*1.54,bronze,0,cyl)
        make("Gold rim",x+.052,y,z,.08,r*1.29,r*1.29,bright,0,cyl)
        make("Gem",x+.08,y,z,r,r,r,c,0,ball,true)
        make("Glint",x+.48*r+.075,y+.15*r,z-.12*r,r*.19,r*.19,r*.19,"FFF9D9",0,ball,true)
    end
    make("Sunburst",.61,.135,0,.08,.58,.58,bronze,.785)
    jewel(.69,.13,0,.37,"FFC21B")
    for index,color in {"FF7915","FF203C","1679FF","A333FF"} do
        local z=(2.5-index)*.35
        local len=({.73,.91,1,.89})[index]
        jewel(.62,-.32,z,.192,color)
        make("Joint",0,-.46-len*.41,z,.69,len,.3,shade)
        make("Digit",0,-.61,z,.84,.34,.314,gold)
        make("Fluting",.43,-.62,z,.035,.23,.077,bronze)
        make("Segment",0,-.48-len*.57,z,.76,len*.26,.31,bright)
        make("Fingertip",0,-.46-len*.88,z,.66,len*.25,.31,gold)
    end
    make("Thumb joint",-.12,-.06,-.8,.65,.69,.44,bronze,-.48)
    make("Thumb",-.16,-.43,-.99,.56,.54,.42,gold,-.36)
    jewel(.245,-.08,-.88,.23,"36FF61")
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
    if type(key)~="string" then return end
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