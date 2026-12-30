local V,CF,A=Vector3.new,CFrame.new,CFrame.Angles
local ball,cylinder=Enum.PartType.Ball,Enum.PartType.Cylinder
local fabric,metal,lit=Enum.Material.Fabric,Enum.Material.Metal,Enum.Material.Neon
local catalog={}
for _,crate in require(script.Parent.Crates) do
    for _,item in crate.items do catalog[item[1]]=item end
end

local function cosmic(hand,side,ch)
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
    for j=-1,1 do
        make("Articulated shield",.59,-.08+j*.24,0,.14,.21,1.35-math.abs(j)*.16,bright,j*.09)
        make("Wrist hinge",.68,.47,j*.39,.14,.24,.24,shade,0,cyl)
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
        make("Joint trim",.385,-.48-len*.57,z,.055,.066,.32,bronze)
        make("Fingertip",0,-.46-len*.88,z,.66,len*.25,.31,gold)
    end
    make("Thumb joint",-.12,-.06,-.8,.65,.69,.44,bronze,-.48)
    make("Thumb",-.16,-.43,-.99,.56,.54,.42,gold,-.36)
    jewel(.245,-.08,-.88,.23,"36FF61")
    return model
end

local function build(id,side,hand)
    if id=="Nova" then
        if hand then return cosmic(hand,side,hand.Parent) end
        local dummy=Instance.new("Part")
        dummy.Size=Vector3.one
        dummy.CFrame=CFrame.identity
        local model=cosmic(dummy,"Right",nil)
        dummy:Destroy()
        for _,a in model:GetChildren() do a.Anchored=true end
        model.WorldPivot=CFrame.identity
        return model
    end
    local item=catalog[id]
    if not item then return nil end
    local model=Instance.new("Model")
    model.Name="Peppermint" -- retain the existing cleanup path
    model:SetAttribute("Design",id)
    local sign=side=="Left" and -1 or 1
    local base,trim=item[5],item[6]
    local function part(name,x,y,z,w,h,d,color,angle,shape,material)
        local a=Instance.new("Part")
        a.Name=name
        a.Size=V(w,h,d)
        a.Shape=shape or Enum.PartType.Block
        a.Material=material or Enum.Material.SmoothPlastic
        a.Color=Color3.fromHex(color)
        a.Anchored=true
        a.Massless=true
        a.CanTouch=false a.CanQuery=false a.CanCollide=false
        a.CFrame=CF(sign*x,y,z)*A(angle or 0,0,0)
        a.Parent=model
        return a
    end
    local function cuff(y,h,r,color,material)
        local a=part("Cuff",0,y,0,h,r,r,color,0,cylinder,material)
        a.CFrame*=A(0,0,math.pi/2)
    end
    local cloth=id=="Pine" or id=="Polar"
    part("Palm",0,-.19,0,1.16,1.35,1.41,base,0,ball,cloth and fabric or nil)
    part("Knuckles",.02,-.54,.04,1.2,1.02,1.49,base,.05,ball,cloth and fabric or nil)
    part("Thumb",-.08,-.23,-.69,.76,.97,.65,base,-.36,ball,cloth and fabric or nil)
    cuff(.42,.4,1.28,"192038",fabric)
    cuff(.58,.1,1.36,trim)
    if id=="Aurora" then
        for j=-1,1 do
            part("Palm sweep",-.55,-.28+j*.22,0,.19,.114,1.07,j==0 and trim or "BC84FF",-.48,ball)
            part("Satin fold",.43,-.3+j*.23,0,.46,.28,1.29,"6430AF",.55,ball)
            part("Ribbon",.61,-.26+j*.23,0,.16,.126,1.29,j==0 and "D5FFFA" or trim,.55,ball,lit)
        end
        for j=0,7 do
            local a=j*math.pi/4
            part("Scallop",.56*math.cos(a),.28,.56*math.sin(a),.35,.38,.35,"A76BFF",0,ball)
        end
    elseif id=="Solar" then
        part("Palm eclipse",-.55,-.26,0,.16,.74,.74,"CB4018",0,cylinder)
        part("Palm light",-.64,-.26,0,.08,.52,.52,trim,0,cylinder)
        part("Palm inset",-.69,-.26,0,.04,.34,.34,base,0,cylinder)
        part("Sun well",.56,-.27,0,.16,.76,.76,"982818",0,cylinder,metal)
        part("Sun",.65,-.27,0,.09,.43,.43,trim,0,cylinder,lit)
        for j=0,9 do
            local a=j*math.pi/5
            part("Ray",.58,-.27+.47*math.cos(a),.47*math.sin(a),.16,.43,.146,"FFBF32",a,ball,metal)
            part("Stitch",.645*math.cos(a),.41,.645*math.sin(a),.065,.17,.065,trim)
        end
    elseif id=="Glacier" then
        for j=-1,1 do
            part("Ice facet",.46,-.3,j*.39,.39,1.04-math.abs(j)*.22,.33,j==0 and "84EFFF" or "4895FF",.25,Enum.PartType.Wedge,Enum.Material.Ice)
        end
        cuff(.29,.14,1.36,trim)
    elseif id=="Plasma" then
        for j=-1,1 do
            part("Core pad",.46,-.27,j*.39,.45,1.18,.39,base,j*.22,ball)
            part("Channel",.665,-.27,j*.39,.09,.92,.105,trim,j*.22,ball,lit)
        end
    elseif id=="Pine" then
        for j=0,2 do
            for k=-1,1,2 do part("Quilt",.5,-.65+j*.33,k*.26,.36,.43,.78,j==1 and "15A674" or base,k*.52,ball,fabric) end
        end
        for j=1,3 do cuff(.19+j*.1,.06,1.34,"58B980",fabric) end
    elseif id=="Nitro" then
        for j=-1,1 do
            part("Racing pad",.49,-.28,j*.35,.42,1.15,.34,base,.31,ball)
            part("Seam",.69,-.28,j*.35,.055,.8,.048,trim,.31)
        end
        part("Pull tab",.66,.53,0,.12,.49,.28,trim)
    elseif id=="Polar" then
        for j=0,2 do part("Insulation",.43,-.63+j*.32,0,.53,.48,1.14,base,0,ball,fabric) end
        cuff(.4,.32,1.5,trim,fabric)
        cuff(.26,.12,1.42,"D8EDFF",fabric)
    elseif id=="Asphalt" then
        for j=-2,2 do
            part("Tread",.54,-.3+j*.21,0,.23,.146,1.11,"252C3A",.13)
            part("Grip",-.51,-.3+j*.2,0,.14,.1,.76,"191E29",-.13)
        end
        cuff(.29,.13,1.37,trim,metal)
    end
    model.WorldPivot=CFrame.identity
    if hand then
        model:ScaleTo(math.clamp(hand.Size.X,.85,1.18))
        model:PivotTo(hand.CFrame*CF(0,hand.Size.Y>1 and -.72 or 0,0))
        for _,a in model:GetChildren() do
            a.Anchored=false
            local w=Instance.new("WeldConstraint",a)
            w.Part0=hand w.Part1=a
        end
        model.Parent=hand.Parent
    end
    return model
end
return build
