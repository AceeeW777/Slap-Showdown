-- Edit-mode builder. Install the matching Powers module first.
local a=workspace.ShowdownArena
assert(not a:FindFirstChild("BlueGym") and not a:FindFirstChild("GloveGallery"))
local V,F,A=Vector3.new,CFrame.new,CFrame.Angles
local M=Enum.Material
local gold,sky,deep,ink,ice="FFCF35","119FFF","1855CD","102452","E9FAFF"
local function group(parent,name)
    local o=Instance.new("Folder",parent)
    o.Name=name
    return o
end
local gym=group(a,"BlueGym")
local gallery=group(a,"GloveGallery")
local function part(f,name,x,y,z,w,h,d,c,solid,material)
    local o=Instance.new("Part")
    o.Name=name
    o.Anchored=true
    o.CanCollide=solid==true
    o.CanTouch=false
    o.CanQuery=o.CanCollide
    o.Size=V(w,h,d)
    o.Position=V(x,y,z)
    o.Material=material or M.SmoothPlastic
    o.Color=Color3.fromHex(c)
    o.CastShadow=false
    o.Parent=f
    return o
end
local function sign(f,name,x,y,z,w,h,line1,line2,c)
    local board=part(f,name,x,y,z,w,h,.3,ink)
    local ui=Instance.new("SurfaceGui",board)
    ui.Face=Enum.NormalId.Back
    ui.LightInfluence=0
    ui.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud
    ui.PixelsPerStud=42
    ui.MaxDistance=110
    for i,t in {line1,line2} do
        local text=Instance.new("TextLabel",ui)
        text.Name=i==1 and "Title" or "Details"
        text.BackgroundTransparency=1
        text.Font=Enum.Font.GothamBlack
        text.TextScaled=true
        text.TextColor3=Color3.fromHex(i==1 and ice or gold)
        text.Size=UDim2.fromScale(.95,i==1 and .47 or .36)
        text.Position=UDim2.fromScale(.025,i==1 and .03 or .55)
        text.Text=t
    end
    part(f,"Accent",x,y-h*.5,z,w,.12,.34,c,false,M.Neon)
    return board
end
-- Leave a continuous approach from spawn across the front of both halls.
part(gym,"Foundation",-80,-2.1,-53,74,4,90,deep,true)
part(gym,"Blue court",-31,-.05,-56,46,.18,72,sky,true)
part(gym,"Aisle",-31,.053,-56,11,.024,71.8,"1373D8")
for _,s in {-1,1} do
    for _,offset in {5.5,22.6} do
        part(gym,"Lane",-31+s*offset,.08,-56,.24,.05,71.6,gold)
    end
    part(gym,"Endline",-31,.08,-56+35.6*s,45.4,.05,.24,gold)
end
for i=1,4 do
    for _,s in {-1,1} do
        local arrow=part(gym,"Chevron",-31+s*.83,.1,-15-i*17,.35,.04,2.45,ice)
        arrow.CFrame*=A(0,s*.77,0)
    end
end
for _,p in a.Plaza:GetChildren() do
    if (p.Name=="Beacon" or p.Name=="Pylon") and p.Position.X==-40 and (p.Position.Z==-43 or p.Position.Z==-74) then
        p.Position+=V(-13,0,0)
    end
end
local colors={"FF334D","FFAC19","13DBE8","FF5720","FFE935","FF54C1","8D54FF","77FCBB"}
for _,zone in a.Training:GetChildren() do
    local tier=zone.Bag:GetAttribute("Tier")
    local side=tier%2==0 and -1 or 1
    local x,z=-31+side*13.8,-30-17*math.floor(tier/2)
    local col=colors[tier+1]
    local bay=group(gym,zone.Name)
    local delta=V(x,.15,z)-zone.Pad.Position
    for _,o in zone:GetChildren() do
        if o:IsA("BasePart") then o.Position+=delta end
    end
    part(bay,"Mat",x,.084,z,15.4,.08,15.4,col,true,M.Fabric)
    part(bay,"Inset",x,.132,z,14.64,.024,14.64,"163578")
    zone.Pad.Material=M.Neon
    zone.Pad.Color=Color3.fromHex(col)
    zone.ZoneInset.Color=Color3.fromHex("13254B"):Lerp(Color3.fromHex(col),.32)
    zone.Bag.Color=Color3.fromHex(col)
    zone.Bag.Material=M.Leather
    zone.Target.Color=Color3.fromHex(tier%2==0 and ice or ink)
    zone.Label.BillboardGui.Enabled=false
    for _,s in {-1,1} do
        for _,e in {-1,1} do
            part(bay,"Pad",x+7.25*s,1.57,z+7.25*e,.84,3,.84,col,false,M.Leather)
            part(bay,"Cap",x+7.25*s,3.14,z+7.25*e,.9,.19,.9,ice)
        end
        for j=1,2 do
            part(bay,"Rope",x,j*.94+.25,z+s*7.25,14.5,.2,.2,j==1 and col or ice)
        end
    end
    for j=1,2 do
        part(bay,"Back rope",x+side*7.25,j*.94+.25,z,.2,.2,14.5,j==1 and col or ice)
    end
    part(bay,"Overhead",x,10.7,z,14.7,.55,.55,ink)
    part(bay,"Support",x+side*7.25,6.85,z,.56,8,.56,ink)
    part(bay,"Chain",x,8.57,z,.13,4.4,.13,ice,false,M.Metal)
    local req=tier==0 and "OPEN" or tier.." REBIRTH"..(tier==1 and "" or "S")
    local board=sign(bay,"Tier",x,9,z+.5,11.8,2.88,string.upper(zone.Name).."   ×"..2^(tier+1),req,col)
    local other=board.SurfaceGui:Clone()
    other.Face=Enum.NormalId.Front
    other.Parent=board
end
part(gym,"Rear wall",-31,7,-92,46,14,.7,deep)
for _,s in {-1,1} do
    part(gym,"Tower",-31+s*18,8,-91,3,16,2,ink)
    part(gym,"Light",-31+s*18,9,-89.9,.54,13,.25,gold,false,M.Neon)
end
sign(gym,"Gym sign",-31,10,-91,28,6,"SLAP’EM UP","TRAINING CLUB",gold)
-- Counter runs across the front. Ten one-stud risers on either end.
part(gallery,"Floor",-86,-.04,-43,61,.12,68,"1373D8",true)
part(gallery,"Upper deck",-86,5,-63,60,10,22,deep,true)
for _,s in {-1,1} do
    part(gallery,"Gold lane",-86+30*s,.08,-31,.28,.12,42,gold)
    for j=1,10 do
        local x=-86+s*26
        part(gallery,"Stair",x,j*.5,-31-2*j,7,j,2,sky,true)
        part(gallery,"Nosing",x,j+.025,-30.2-2*j,7,.05,.28,gold)
    end
end
part(gallery,"Wall",-86,13,-74,61,26,.8,ink)
for j=-3,3 do
    part(gallery,"Rib",-86+9.4*j,13,-73.45,.52,26,.52,sky,false,M.Neon)
end
sign(gallery,"Header",-86,23,-72.7,35,5,"POWER GLOVES","INSPECT  •  EQUIP",gold)
local source=game.ReplicatedStorage.Showdown.Powers:Clone()
local powers=require(source)
source:Destroy()
local ids={"Starter","Thunder","Inferno","Frost","Elastic","Gravity","Emperor","Meteor","Time","Celestial"}
for i,id in ids do
    local upper=i>5
    local x,y,z=-86+((i-1)%5-2)*9.2,upper and 10 or .02,upper and -60 or -42
    local f=group(gallery,id)
    local s=powers[id]
    local pad=part(f,"Pedestal",x,y+.35,z,7,.7,6,ink,true)
    pad:SetAttribute("DisplayId",id)
    part(f,"Halo",x,y+.74,z,6.9,.12,5.9,gold,false,M.Neon)
    part(f,"Top",x,y+.84,z,6.16,.12,5.16,s[4],false,M.Metal)
    local glove=powers.build(id)
    glove:ScaleTo(1.55)
    glove:PivotTo(F(x,y+3,z)*A(0,-math.pi/2,0)*A(0,0,.22))
    glove.Parent=f
    local price=id=="Starter" and "FREE" or s[2].." WINS"
    local board=sign(f,"Plaque",x,y+6.75,z-1.3,8.85,2.65,s[1],s[3].."×  •  "..price,s[5])
    part(f,"Stem",x,y+3.3,z-1.62,.25,6.6,.25,ink)
    local prompt=Instance.new("ProximityPrompt",pad)
    prompt.Name="InspectGlove"
    prompt.ObjectText=s[1]
    prompt.ActionText="Inspect"
    prompt.MaxActivationDistance=6.3
    prompt.RequiresLineOfSight=false
end
return {#gym:GetDescendants(),#gallery:GetDescendants()}
