-- Visual layer only. Keep the original buttons and their action handlers.
local ui=script.Parent
local player=game.Players.LocalPlayer
local C=Color3.fromHex
local V=Vector2.new
local offset=UDim2.fromOffset
local function box(parent,name,x,y,w,h,text,color)
    local a=Instance.new(text and "TextLabel" or "Frame")
    a.Name=name
    a.Position=offset(x,y)
    a.Size=offset(w,h)
    a.BorderSizePixel=0
    a.BackgroundTransparency=color and 0 or 1
    a.BackgroundColor3=C(color or "10112D")
    if text then
        a.Font=Enum.Font.GothamBlack
        a.Text=text
        a.TextColor3=C("FFFFFF")
        a.TextScaled=true
    end
    a.Parent=parent
    return a
end
local function edge(a,r,gold)
    local corner=a:FindFirstChildOfClass("UICorner") or Instance.new("UICorner",a)
    corner.CornerRadius=UDim.new(0,r)
    local stroke=a:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke",a)
    stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
    stroke.Thickness=2.4
    stroke.Color=C("FFFFFF")
    local grad=Instance.new("UIGradient",stroke)
    grad.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,C(gold and "FFF885" or "38CFFF")),
        ColorSequenceKeypoint.new(.48,C(gold and "FF9D0A" or "6B54FF")),
        ColorSequenceKeypoint.new(1,C(gold and "FFDA55" or "FE54FF"))
    })
    grad.Rotation=58
    a.BackgroundColor3=C("141234")
    local g=a:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient",a)
    g.Color=ColorSequence.new(C("FFFFFF"),C("514982"))
    g.Rotation=90
end
local function ink(a,color,size)
    local s=Instance.new("UIStroke",a)
    s.Color=C(color or "060621")
    s.Thickness=size or 2
    a.FontFace=Font.new("rbxasset://fonts/families/GothamSSm.json",Enum.FontWeight.Heavy,Enum.FontStyle.Italic)
end
local function glove(parent,x,y)
    local f=box(parent,"RedPalm",x,y,54,54)
    f.Rotation=24
    local function piece(px,py,w,h,c)
        local a=box(f,"Leather",px,py,w,h,nil,c)
        Instance.new("UICorner",a).CornerRadius=UDim.new(.48,0)
        local b=Instance.new("UIStroke",a)
        b.Color=C("480626") b.Thickness=1.6
        local g=Instance.new("UIGradient",a)
        g.Color=ColorSequence.new(C("FFFFFF"),C("990937"))
        g.Rotation=75
    end
    for i=0,3 do piece(5+11*i,math.abs(1.4-i)*4,11,27,"FF4252") end
    piece(4,18,43,30,"FF3043")
    piece(9,42,34,12,"DD1227")
    piece(-1,24,30,14,"FF6271")
end
local lobby=ui:WaitForChild("Lobby")
local hub=box(ui,"Academy",0,0,1,1)
hub.Size=UDim2.fromScale(1,1)
hub.ZIndex=3
lobby.ZIndex=5
local logo=box(hub,"Brand",0,0,225,92)
logo.Rotation=-9
for i=1,3 do
    local line=box(logo,"Speed",12+i*7,50+i*8,173-i*12,5,nil,"FE2247")
    line.Rotation=-6
end
local word=box(logo,"Word",0,4,161,42,"SLAP’EM")
ink(word,nil,3.5)
local up=box(logo,"Up",33,34,111,59,"UP")
up.TextColor3=C("FFC721")
ink(up,nil,4)
glove(logo,149,18)
local counters=box(hub,"Counters",0,0,576,54)
local values={}
for i,key in {"Strength","Wins","Cash"} do
    local x=(i-1)*196
    local a=box(counters,key,x,0,182,50,nil,"121731")
    edge(a,23)
    box(a,"Icon",3,-3,55,54,({"💪","🏆","💵"})[i])
    local value=box(a,"Value",56,8,112,33,"0")
    ink(value)
    values[key]=value
end
local profile=box(hub,"Progress",0,0,314,88)
local count=box(profile,"RebirthCount",57,9,196,38,"","171232")
edge(count,16)
local meter=box(profile,"ProgressTrack",53,48,251,30,nil,"111431")
edge(meter,15)
local fill=box(meter,"Fill",3,3,0,24,nil,"A044FB")
Instance.new("UICorner",fill).CornerRadius=UDim.new(0,12)
local amount=box(meter,"Progress",21,4,218,21,"")
ink(amount)
local avatar=box(profile,"Portrait",0,0,84,84,nil,"15152C")
edge(avatar,42)
local image=Instance.new("ImageLabel",avatar)
image.BackgroundTransparency=1
image.Size=UDim2.fromScale(1,1)
image.Image="rbxthumb://type=AvatarHeadShot&id="..player.UserId.."&w=150&h=150"
Instance.new("UICorner",image).CornerRadius=UDim.new(.5,0)
local nav={}
for i,entry in {{"ShopButton","Shop","🛍️"},{"WinsShop","Gloves",""},{"GearButton","Inventory","🎒"},{"Rebirth","Rebirth","🔄"}} do
    local button=ui:WaitForChild(entry[1])
    for _,child in button:GetChildren() do if child:IsA("GuiObject") then child.Visible=false end end
    button.Text=""
    button.ZIndex=12
    button.Size=offset(182,53)
    edge(button,16)
    local title=box(button,"Caption",55,10,121,33,entry[2])
    ink(title)
    if i==2 then glove(button,1,-4) else
        local icon=box(button,"Symbol",1,-5,55,58,entry[3])
        if i==4 then icon.TextColor3=C("CA80FF") end
    end
    nav[i]=button
end
local music=ui:WaitForChild("Music")
music.ZIndex=6
music.TextTransparency=1
music.Size=offset(48,48)
edge(music,24)
local note=box(music,"Note",6,5,36,36,"♫")
local function audioState()
    note.TextColor3=C(music.Text:find("off") and "73779A" or "ED7CFF")
end
music:GetPropertyChangedSignal("Text"):Connect(audioState)
audioState()
local settings=Instance.new("TextButton",hub)
settings.Name="Settings"
settings.Size=offset(48,48)
settings.Text="⚙️"
settings.TextColor3=C("FFFFFF")
settings.Font=Enum.Font.GothamBlack
settings.TextSize=31
edge(settings,24)
local compact=false
local menu=box(hub,"Preferences",0,0,188,78,nil,"151438")
menu.Visible=false
menu.ZIndex=15
edge(menu,14)
box(menu,"Title",6,4,176,20,"HUD SETTINGS")
local option=Instance.new("TextButton",menu)
option.Position=offset(9,31)
option.Size=offset(170,38)
option.Text="Compact HUD   OFF"
option.TextColor3=C("FFFFFF")
option.Font=Enum.Font.GothamBold
option.TextSize=14
option.BackgroundColor3=C("5537BB")
Instance.new("UICorner",option)
settings.Activated:Connect(function() menu.Visible=not menu.Visible end)
local function layout()
    local w,h=ui.AbsoluteSize.X,ui.AbsoluteSize.Y
    local k=math.clamp(math.min(w/1190,h/670),.57,1.32)
    local phone=h<490 or w<740
    local function place(a,x,y,s)
        local u=a:FindFirstChildOfClass("UIScale") or Instance.new("UIScale",a)
        u.Scale=s or k
        a.Position=offset(x,y)
    end
    place(logo,8,3,k*.94)
    logo.Visible=not compact and w>610
    local cs=math.min(k,(w-(w>610 and 420*k or 135*k))/576)
    place(counters,(w-576*cs)*.5-(w<=610 and 40*k or 0),9,cs)
    for i,a in nav do
        place(a,12,(phone and 87 or 165)*k+(i-1)*65*k)
    end
    place(menu,w-207*k,12+55*k)
    place(settings,w-120*k,9)
    music.AnchorPoint=V(0,0)
    place(music,w-60*k,9)
    local px=phone and w-290*k or 12
    place(profile,px,phone and 11+57*k or h-96*k,phone and k*.88 or k)
    profile.Visible=not compact
    lobby.Size=offset(150*k,42*k)
    lobby.Position=UDim2.new(1,-91*k,0,phone and 11+164*k or 95*k)
    lobby.Practice.Size=UDim2.fromScale(1,1)
    lobby.Practice.Position=UDim2.fromScale(.5,.5)
    lobby.Guide.TextTransparency=1
    for _,a in lobby:GetChildren() do
        if a.Name=="Slash" or a.Name=="Header" then a.Visible=false end
    end
end
option.Activated:Connect(function()
    compact=not compact
    option.Text=compact and "Compact HUD   ON" or "Compact HUD   OFF"
    menu.Visible=false
    layout()
end)
ui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
layout()
local function format(n)
    if not n then return "…" end
    local s=tostring(n)
    local whole,frac=s:match("^(%d+)(.*)$")
    if not whole then return s end
    return whole:reverse():gsub("(%d%d%d)","%1,"):reverse():gsub("^,","")..frac
end
local function update()
    local strength=player:GetAttribute("Strength")
    local cost=player:GetAttribute("RebirthCost")
    for key,label in values do label.Text=(key=="Cash" and "$" or "")..format(player:GetAttribute(key)) end
    count.Text="   "..(player:GetAttribute("Rebirths") or 0).." Rebirths"
    amount.Text=format(strength).." / "..format(cost)
    fill.Size=offset(math.max(2,245*math.clamp((strength or 0)/(cost or 1),0,1)),24)
    fill.Visible=(strength or 0)>0
end
for _,key in {"Strength","Cash","Wins","Rebirths","RebirthCost"} do player:GetAttributeChangedSignal(key):Connect(update) end
update()
lobby:GetPropertyChangedSignal("Visible"):Connect(function() hub.Visible=lobby.Visible end)
hub.Visible=lobby.Visible
for _,a in {ui.Inventory.Panel,ui:WaitForChild("PowerStore"):WaitForChild("Catalog"),ui:WaitForChild("RebirthModal"):WaitForChild("Panel"),ui.Match.Scores.Corner1,ui.Match.Scores.Corner2,ui.Match.Controls,ui.Match.Scores.Seconds,lobby.Practice} do
    edge(a,18)
end
local training=ui:WaitForChild("ExitTraining")
training.Text=""
training.BackgroundTransparency=0
training.Size=offset(312,74)
training.AnchorPoint=V(.5,1)
training.Position=UDim2.new(.5,0,1,-12)
edge(training,32,true)
local top=box(training,"Auto",8,4,296,25,"●  AUTO TRAINING")
ink(top)
local bonus=box(training,"Rate",12,30,288,20,"")
bonus.TextColor3=C("FFDA36")
box(training,"Hint",12,52,288,17,"↑  Jump to exit")
local function resizeTraining()
    local u=training:FindFirstChildOfClass("UIScale") or Instance.new("UIScale",training)
    u.Scale=math.clamp(ui.AbsoluteSize.X/1220,.62,1.1)
end
ui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resizeTraining)
resizeTraining()
ui.ChallengeInfo.Position=UDim2.new(.5,0,0,99)
local old=ui.Strength
old.BackgroundTransparency=1
old.TextTransparency=1
local feedback=box(hub,"Feedback",0,0,248,25,"","101631")
feedback.AnchorPoint=V(.5,0)
feedback.Position=UDim2.new(.5,0,0,68)
feedback.TextSize=14
feedback.TextScaled=false
edge(feedback,12)
local gain=ui.Gain
gain.BackgroundTransparency=1
gain.TextColor3=C("FFCF24")
gain.Position=UDim2.new(.59,0,.36,0)
gain.Size=offset(132,48)
gain.TextSize=29
ink(gain)
local function status()
    local rate,msg=old.Text:match("^[^\n]*\n([^\n]*)\n(.*)$")
    feedback.Visible=not training.Visible and (not msg or not msg:find("NEXT STAGE") or rate:find("LOCKED")~=nil or ui.ChallengeInfo.Visible)
    feedback.Text=msg and (rate:find("LOCKED") and rate or msg) or old.Text
    bonus.Text=(rate and rate:match("%+[%d%.]+") or "").." Strength/sec"
end
old:GetPropertyChangedSignal("Text"):Connect(status)
training:GetPropertyChangedSignal("Visible"):Connect(status)
status()
