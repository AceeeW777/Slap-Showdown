local shared=game.ReplicatedStorage.Showdown
if not shared:FindFirstChild("Train") then Instance.new("RemoteEvent",shared).Name="Train" end
local old=workspace.ShowdownArena
assert(not game.ServerStorage:FindFirstChild("ArenaBeforeAcademy"))
local function folder(parent,name)
    local f=Instance.new("Folder",parent) f.Name=name return f
end
local root=Instance.new("Folder") root.Name="ShowdownArena"
local lane=folder(root,"ChallengePath")
local gym=folder(root,"Training")
local plaza=folder(root,"Plaza")
local rings=folder(root,"Rings")
local V,CF=Vector3.new,CFrame.new
local function part(f,n,p,size,hex,shine)
    local a=Instance.new("Part")
    a.Name=n a.Size=size a.Position=p a.Anchored=true a.CanCollide=false
    a.Material=shine and Enum.Material.Neon or Enum.Material.SmoothPlastic
    a.Color=Color3.fromHex(hex) a.Parent=f return a
end
local function sign(a,text,width,height,distance)
    local b=Instance.new("BillboardGui",a)
    b.Size=UDim2.fromOffset(width,height) b.MaxDistance=distance b.StudsOffset=V(0,1,0)
    local l=Instance.new("TextLabel",b)
    l.Size=UDim2.fromScale(1,1) l.BackgroundColor3=Color3.fromHex("0C172F")
    l.Font=Enum.Font.GothamBold l.TextColor3=Color3.new(1,1,1) l.TextSize=14 l.Text=text
    Instance.new("UICorner",l)
end
local function floor(f,n,p,size,color)
    local a=part(f,n,p,size,color) a.CanCollide=true return a
end
floor(plaza,"Foundation",V(20,-2.1,-87),V(126,4,190),"263853")
floor(lane,"Causeway",V(0,-2.12,-329),V(45,4,326),"172742")
local spawn=Instance.new("SpawnLocation",plaza)
spawn.Size=V(7,.2,6) spawn.Position=V(0,-.1,-26) spawn.Anchored=true spawn.Neutral=true spawn.Duration=0 spawn.Transparency=1
for i=1,15 do
    local boss=i%5==0
    local z=-182-(i-1)*21
    local f=folder(lane,string.format("Stage%02d",i))
    local w=boss and 39 or 23
    local color=boss and "FFC150" or "47E9FF"
    floor(f,"Reserved",V(0,-.01,z),V(w,.25,20.9),boss and "694330" or i%2==1 and "30486B" or "243B5B")
    for _,s in {-1,1} do
        part(f,"Edge",V(s*w/2,.14,z),V(.22,.09,20.7),color,true)
        part(f,"Arrow",V(s*1.2,.15,z+6),V(.5,.08,3.5),color,true).CFrame*=CFrame.Angles(0,s*.78,0)
    end
    local marker=part(f,"ReservedOpponent",V(0,.15,z),V(.12,7,7),color)
    marker.Shape=Enum.PartType.Cylinder marker.CFrame*=CFrame.Angles(0,0,math.pi/2)
    sign(marker,(boss and "BOSS  " or "STAGE  ")..i,90,24,46)
end
for i=1,3 do
    local ring=old.Rings["Ring"..i]:Clone()
    local frame=CF(49,0,-46-(i-1)*48)*CFrame.Angles(0,-math.pi/2,0)
    local delta=frame*ring:GetAttribute("RingFrame"):Inverse()
    for _,a in ring:GetDescendants() do if a:IsA("BasePart") then a.CFrame=delta*a.CFrame end end
    ring:SetAttribute("RingFrame",frame)
    ring.Parent=rings
    sign(part(plaza,"RingMarker",frame*V(0,6,16),V(4,.16,.4),"FF455E",true),"PVP  /  0"..i,100,26,70)
end
local names={"Basic","Iron","Steel","Magma","Thunder","Plasma","Void","Celestial"}
local colors={"37E3AC","91A6BF","47C7FF","FF563A","FFD943","FF51C9","8956FF","56FAFF"}
for i,name in names do
    local f=folder(gym,name)
    local x,z=-9-14*((i-1)%2),-30-14*math.floor((i-1)/2)
    local col=colors[i]
    local pad=floor(f,"Pad",V(x,.02,z),V(.24,11,11),col)
    pad.Shape=Enum.PartType.Cylinder pad.CFrame*=CFrame.Angles(0,0,math.pi/2)
    local function drum(n,y,h,d,c)
        local a=part(f,n,V(x,y,z),V(h,d,d),c)
        a.Shape=Enum.PartType.Cylinder a.CFrame*=CFrame.Angles(0,0,math.pi/2)
        return a
    end
    drum("Foot",.48,.7,4,"101B30")
    drum("Spring",1.35,1.2,.65,"B2BFD8")
    local bag=drum("Bag",3.85,4.6,2.9,col)
    bag.CanCollide=true bag:SetAttribute("Tier",i-1)
    for _,y in {1.8,5.9} do drum("Trim",y,.34,3,"152441") end
    drum("Target",3.8,.44,2.96,"FFF4D4")
    local label=part(f,"Label",V(x,6.55,z),V(2,.1,.2),col,true)
    sign(label,string.upper(name).."   ×"..2^i.."\n"..(i==1 and "OPEN" or (i-1).." REBIRTH"..(i==2 and "" or "S")),126,42,42)
end
for i,n in {"GLOVES","EGGS","REBIRTHS"} do
    local x=(i-2)*20
    local a=floor(plaza,n,V(x,0,-9),V(15,.26,12),"415477")
    sign(a,n=="REBIRTHS" and n or n.."  /  SOON",140,27,40)
end
for i=0,11 do
    for _,s in {-1,1} do
        local x=s*(i<6 and (s==1 and 80 or 40) or 21)
        local z=-12-i*31
        part(plaza,"Pylon",V(x,4,z),V(1,8,1),"0F213B")
        part(plaza,"Beacon",V(x,8,z),V(1.1,2,1.1),s==1 and "FF495F" or "3CBFFF",true)
    end
end
old.Name="ArenaBeforeAcademy" old.Parent=game.ServerStorage

local edge=-182
for _,f in root.Training:GetChildren() do
    local tier=f.Bag:GetAttribute("Tier")
    local center=f.Pad.Position
    local rim=f.Pad:Clone()
    rim.Name="ZoneInset"
    rim.Color=Color3.fromHex("203247")
    rim.Size=V(.04,10.15,10.15)
    rim.Position=center+V(0,.13,0)
    rim.CanCollide=false rim.CanQuery=false rim.CanTouch=false rim.Parent=f
    local l=f.Label.BillboardGui
    l.MaxDistance=26
    l.Size=UDim2.fromOffset(108,38)
    l.TextLabel.TextSize=12
    if tier==0 then l.TextLabel.Text="BASIC   ×2\nSTAND INSIDE" end
end
local function marker(name,pos,size,hex)
    local p=Instance.new("Part")
    p.Name=name p.Size=size p.Position=pos p.Anchored=true p.CanCollide=false p.CanTouch=false p.CanQuery=false
    p.Color=Color3.fromHex(hex) p.Material=Enum.Material.Neon p.Parent=root.Plaza
    return p
end
for _,side in {-1,1} do
    marker("Approach",V(side*5,-.06,-105),V(.14,.05,131),"39BEEB")
    for i=1,11 do
        marker("LaneChevron",V(side*1.15,-.055,-36-i*11),V(.46,.05,3.3),"67E9FB").CFrame*=CFrame.Angles(0,side*.8,0)
    end
    marker("Gate",V(side*10,5,edge+9),V(.65,10,.65),"39BEEB")
end
local gate=marker("Entrance",V(0,10,edge+9),V(21,3,.7),"162B4A")
gate.Material=Enum.Material.SmoothPlastic
local gui=Instance.new("SurfaceGui",gate) gui.Face=Enum.NormalId.Back
local title=Instance.new("TextLabel",gui) title.Size=UDim2.fromScale(1,1) title.BackgroundTransparency=1
title.Text="STAGE  01    /    CHALLENGE PATH" title.Font=Enum.Font.GothamBlack title.TextScaled=true title.TextColor3=Color3.fromHex("7DFAFF")
gui.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize
gui.CanvasSize=Vector2.new(1050,150)
title.Text="STAGE 01  /  CHALLENGE PATH"
title.TextScaled=false title.TextSize=55
title.TextWrapped=false gui.LightInfluence=0
root.Parent=workspace
game.ChangeHistoryService:SetWaypoint("Phase 1 academy")
return #root:GetDescendants()
