-- Name, Wins, gain, shell, luminous inlay, hardware, finisher
local P={
    Starter={"Starter",0,1,"BA1835","FF4745","FFF5E3","Classic slap"},
    Meteor={"Meteor Palm",350,20,"472738","FF631E","FFB74E","Orbital launch"},
    Thunder={"Thunder Palm",5,1.5,"243B86","79F8FF","FFF256","Lightning strike"},
    Inferno={"Inferno Fist",15,2,"8D192F","FF4821","FFCC46","Fire blast"},
    Frost={"Frostbite",30,3,"386793","A5FFFF","EDF8FF","Ice prison"},
    Elastic={"Elastic Hand",50,4,"A32668","FF71AC","57FFD4","Slingshot"},
    Gravity={"Gravity Breaker",80,5,"302753","C95FFF","84CEFF","Crater drive"},
    Night={"Nightfall",120,7,"141631","804AFF","F370FC","Shadow barrage"},
    Emperor={"Solar Emperor",180,10,"AA5113","FFFF8A","FFD443","Miniature sun"},
    Void={"Void Crusher",250,15,"130D27","5E3FFF","25F0E4","Vortex"},
    Time={"Timebreaker",500,30,"10434B","4CFFBC","E6BB62","Stopped clock"},
    Celestial={"Celestial Gauntlet",750,50,"343A88","FFF5C2","FC94FE","Reality fracture"},
}
P.order={"Thunder","Inferno","Frost","Elastic","Gravity","Night","Emperor","Void","Meteor","Time","Celestial"}
function P.get(id)
    if type(id)=="string" and table.find(P.order,id) then return P[id] end
end

local V,F,A=Vector3.new,CFrame.new,CFrame.Angles
local ball,cyl=Enum.PartType.Ball,Enum.PartType.Cylinder
function P.build(id,hand,left)
    local spec=id=="Starter" and P.Starter or P.get(id)
    local base,light,trim=spec[4],spec[5],spec[6]
    local model=Instance.new("Model")
    model.Name="PowerGlove"
    model:SetAttribute("Design",id)
    local side=left and -1 or 1
    local scale=hand and math.clamp(hand.Size.X,.8,1.18) or 1
    local origin=hand and hand.CFrame*F(0,hand.Size.Y>1 and -.74 or 0,0) or F()
    local function part(name,x,y,z,w,h,d,color,rot,shape)
        local a=Instance.new("Part")
        a.Name=name
        a.Size=V(w,h,d)*scale
        a.Color=Color3.fromHex(color)
        a.Material=color==light and Enum.Material.Neon or Enum.Material.Metal
        a.CanCollide=false
        a.CanQuery=false
        a.CanTouch=false
        a.Massless=true
        a.Anchored=not hand
        if shape then a.Shape=shape end
        a.CFrame=origin*F(side*x*scale,y*scale,z*scale)*(rot or F())
        a.Parent=model
        if hand then
            local weld=Instance.new("WeldConstraint",a)
            weld.Part0=hand
            weld.Part1=a
        end
        return a
    end
    model.PrimaryPart=part("Palm",0,0,0,1.14,1.14,1.29,base)
    part("Guard",.54,0,0,.23,1.13,1.43,base)
    part("Thumb",-.09,-.24,-.81,.69,.93,.58,trim,A(.48,0,0),ball)
    for i=1,4 do
        local z=(i-2.5)*.37
        local length=(i==1 or i==4) and .85 or 1
        part("Knuckle",.14,-.56,z,.97,.78,.39,trim,A(z*.22,0,-.13*side),ball)
        part("Finger",-.08,-.68*length,z,.92,.68,.34,base,nil,ball)
        part("Vent",.6,-.52,z,.09,.23,.17,light)
    end
    for i=1,4 do
        local r=1.39+i*.07
        part("Cuff",0,.49+i*.17,0,.19,r,r,i==2 and light or i==4 and trim or base,A(0,0,math.pi/2),cyl)
    end
    local function ray(i,n,r,w,d,c,twist)
        local t=i*math.pi*2/n
        part("Insignia",.76,r*math.cos(t),r*math.sin(t),.18,w,d,c,A(t+(twist or 0),0,0))
    end
    if id=="Starter" then
        part("Padding",.59,.01,0,.57,1.13,1.52,base,nil,ball)
        part("Patch",.87,0,0,.05,.34,.73,trim)
    elseif id=="Meteor" then
        for i=-2,2 do
            local h=1.16-.23*math.abs(i)
            part("Exhaust",.64,.59,i*.28,.28,h,.25,trim,A(i*.13,0,0),ball)
            part("Plume",.67,.86,i*.28,.18,h,.14,light,A(i*.13,0,0),ball)
        end
        for i=1,7 do ray(i,7,.4,.37,.31,"211D30",.35) end
        part("Molten core",.88,0,0,.45,.68,.68,light,nil,ball)
        for i=1,5 do ray(i,5,.23,.18,.14,trim) end
    elseif id=="Thunder" then
        for i=-1,1 do part("Bolt",.77,i*.29,-i*.13,.19,.56,.21,trim,A(i==0 and 1.1 or -.57,0,0)) end
        for i=-1,1,2 do part("Coil",.48,.91,i*.57,.32,1.05,.32,light,nil,ball) end
    elseif id=="Inferno" or id=="Frost" then
        for i=-2,2 do
            local h=1.7-math.abs(i)*.3
            part("Spire",.68,.33,i*.265,.32,h,.28,trim,A(i*.21,0,0),id=="Inferno" and ball or nil)
            part("Vein",.85,.17,i*.265,.09,h*.75,.12,light,A(i*.21,0,0))
        end
        if id=="Frost" then for i=1,6 do ray(i,6,.33,.47,.08,light) end end
    elseif id=="Elastic" then
        for i=1,6 do part("Spring",.71,-.47+i*.18,0,.2,.12,1.17,i%2==0 and light or trim,A(i%2==0 and .18 or -.18,0,0),ball) end
    elseif id=="Night" then
        for i=1,8 do ray(i,12,.43,.23,.3,light) end
        for i=1,3 do part("Talon",.57,.63,.38*i-.76,.17,1.13,.25,trim,A(.6,0,0)) end
    else
        local count=({Time=12,Celestial=4,Gravity=6,Emperor=10,Void=8})[id]
        for i=1,count do
            ray(i,count,.51,id=="Emperor" and .53 or id=="Celestial" and .65 or .24,id=="Gravity" and .37 or .11,trim,id=="Void" and .85 or 0)
        end
        part("Heart",.77,0,0,.3,.78,.78,light,nil,ball)
        if id=="Time" then
            part("Minute",.96,.18,0,.08,.45,.07,base)
            part("Hour",.96,.05,.11,.08,.08,.28,base)
        elseif id=="Void" then part("Singularity",.93,0,0,.27,.56,.56,"080518",nil,ball)
        elseif id=="Celestial" then
            for i=1,4 do ray(i+.5,4,.66,.38,.11,light) end
        elseif id=="Gravity" then
            for i=-1,1,2 do part("Weight",.25,.51,i*.8,.89,.81,.35,trim) end
        end
    end
    if hand then model.Parent=hand.Parent end
    return model
end
return P
