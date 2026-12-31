local p=game.Players.LocalPlayer
local ui=script.Parent
local shared=game.ReplicatedStorage.Showdown
local P=require(shared:WaitForChild("Powers"))
local shop=shared:WaitForChild("PowerShop")
local C=Color3.fromHex
local function box(parent,name,x,y,w,h,color,text,button)
    local a=Instance.new(button and "TextButton" or text and "TextLabel" or "Frame")
    a.Name=name
    a.Position=UDim2.fromOffset(x,y)
    a.Size=UDim2.fromOffset(w,h)
    a.BorderSizePixel=0
    a.BackgroundColor3=C(color or "101829")
    a.BackgroundTransparency=color and 0 or 1
    a.ZIndex=parent==ui and 29 or parent.ZIndex+1
    if text then
        a.Text=text
        a.Font=Enum.Font.GothamBold
        a.TextColor3=C("F0F6FF")
        a.TextSize=15
    end
    Instance.new("UICorner",a).CornerRadius=UDim.new(0,11)
    a.Parent=parent
    return a
end
local open=box(ui,"WinsShop",14,182,134,40,"A45119","WINS SHOP",true)
local bg=box(ui,"PowerStore",0,0,0,0,"060C19","",true)
bg.ZIndex=55
bg.Size=UDim2.fromScale(1,1)
bg.BackgroundTransparency=.18
bg.AutoButtonColor=false
bg.Visible=false
local panel=box(bg,"Catalog",0,0,640,406,"111B30")
panel.AnchorPoint=Vector2.new(.5,.5)
panel.Position=UDim2.fromScale(.5,.5)
local scale=Instance.new("UIScale",panel)
local function resize()
    scale.Scale=math.min(1.2,bg.AbsoluteSize.X/660,bg.AbsoluteSize.Y/420)
end
bg:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
resize()
box(panel,"Title",12,11,216,40,nil,"POWER GLOVES").TextSize=21
local wallet=box(panel,"Wins",392,11,164,37,"282E3F","")
wallet.TextColor3=C("FFD370")
local close=box(panel,"Close",576,11,46,37,"31425D","X",true)
local list=Instance.new("ScrollingFrame",panel)
list.Name="List"
list.ZIndex=57
list.BackgroundTransparency=1
list.BorderSizePixel=0
list.Size=UDim2.fromOffset(231,330)
list.Position=UDim2.fromOffset(16,59)
list.ScrollBarThickness=4
list.CanvasSize=UDim2.fromOffset(0,#P.order*55)
local view=Instance.new("ViewportFrame",panel)
view.Name="Preview"
view.Size=UDim2.fromOffset(356,193)
view.Position=UDim2.fromOffset(265,59)
view.ZIndex=57
view.BackgroundColor3=C("091226")
view.Ambient=C("CACFEA")
view.LightColor=C("FFF1CC")
view.LightDirection=Vector3.new(-1,-1,.6)
Instance.new("UICorner",view)
local cam=Instance.new("Camera",view)
cam.FieldOfView=33
view.CurrentCamera=cam
local title=box(panel,"Name",265,254,356,33,nil,"")
title.TextSize=21
local description=box(panel,"Bonus",265,285,356,24,nil,"")
local note=box(panel,"Message",265,309,356,25,nil,"")
note.TextColor3=C("A6BCD7")
note.TextSize=13
local buy=box(panel,"Action",265,340,356,49,"195DD4","",true)
local rows={}
local current,model,waiting,confirm="Meteor"
local function refresh()
    local s=P[current]
    local balance=p:GetAttribute("Wins") or 0
    wallet.Text=balance.." WINS"
    local owned=current=="Starter" or p:GetAttribute("PowerOwned_"..current)
    local equipped=p:GetAttribute("Power")==current
    if current=="Starter" then
        equipped=not p:GetAttribute("Power") and not p:GetAttribute("Skin") and not p:GetAttribute("Gear_Mitten") and not p:GetAttribute("Gear_Nova")
    end
    for id,row in rows do
        row.BackgroundColor3=C(id==current and "334D78" or "1B2942")
        row.Price.Text=p:GetAttribute("Power")==id and "ON" or p:GetAttribute("PowerOwned_"..id) and "OWN" or tostring(P[id][2])
    end
    title.Text=s[1]
    title.TextColor3=C(s[5])
    description.Text=s[3].."× training   /   "..s[7]
    buy.Text=waiting and "SAVING…" or equipped and "UNEQUIP" or owned and "EQUIP" or (confirm and "CONFIRM   •   " or "BUY + EQUIP   •   ")..s[2].." WINS"
    if current=="Starter" then buy.Text=equipped and "EQUIPPED" or "EQUIP FREE" end
    buy.BackgroundColor3=C((owned or balance>=s[2]) and "1767DB" or "35425C")
    note.Text=owned and "Permanent ownership" or "Permanent unlock   /   Automatic KO effect"
end
local function selectGlove(id)
    if waiting then return end
    current=id
    confirm=false
    if model then model:Destroy() end
    model=P.build(id)
    model.Parent=view
    refresh()
end
for i,id in P.order do
    local row=box(list,id,0,(i-1)*55,221,49,"1B2942","",true)
    box(row,"Swatch",9,10,6,29,P[id][5])
    local name=box(row,"Name",23,0,146,49,nil,P[id][1])
    name.TextXAlignment=Enum.TextXAlignment.Left
    name.TextSize=14
    box(row,"Price",169,6,45,36,nil,"").TextColor3=C("FFDA7D")
    row.Activated:Connect(function() selectGlove(id) end)
    rows[id]=row
end
local input=game:GetService("UserInputService")
local drag,rotation=nil,0
view.Active=true
view.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
        drag={i,i.Position.X,rotation}
    end
end)
input.InputChanged:Connect(function(i)
    if drag and (i==drag[1] or i.UserInputType==Enum.UserInputType.MouseMovement) then
        rotation=drag[3]+(i.Position.X-drag[2])*.016
    end
end)
input.InputEnded:Connect(function(i)
    if drag and i==drag[1] then drag=nil end
end)
game:GetService("RunService").RenderStepped:Connect(function()
    if not bg.Visible then return end
    local a=rotation+.48*math.sin(os.clock()*1.4)
    cam.CFrame=CFrame.lookAt(Vector3.new(5.25*math.cos(a),1,5.25*math.sin(a)),Vector3.new(0,.1,0))
end)
local function toggle()
    open.Visible=ui.Lobby.Visible and not p:GetAttribute("InMatch")
    if not open.Visible then bg.Visible=false end
end
ui.Lobby:GetPropertyChangedSignal("Visible"):Connect(toggle)
p:GetAttributeChangedSignal("InMatch"):Connect(toggle)
toggle()
open.Activated:Connect(function()
    bg.Visible=true
    selectGlove(p:GetAttribute("Power") or current)
end)
close.Activated:Connect(function() bg.Visible=false end)
buy.Activated:Connect(function()
    if waiting then return end
    local owned=current=="Starter" or p:GetAttribute("PowerOwned_"..current)
    if not owned and not confirm then
        if (p:GetAttribute("Wins") or 0)<P[current][2] then note.Text="Earn more Wins at the bridge" return end
        confirm=true
        refresh()
        return
    end
    if current=="Starter" then shared.Equip:FireServer("Starter") return end
    waiting=true
    refresh()
    shop:FireServer(owned and (p:GetAttribute("Power")==current and "Remove" or "Equip") or "Buy",current)
end)
shop.OnClientEvent:Connect(function(message)
    waiting=false
    confirm=false
    refresh()
    note.Text=message
end)
for _,id in P.order do
    p:GetAttributeChangedSignal("PowerOwned_"..id):Connect(refresh)
end
for _,attr in {"Wins","Power","Skin","Gear_Nova","Gear_Mitten"} do p:GetAttributeChangedSignal(attr):Connect(refresh) end

-- Physical display opens the same catalog. Only Action can request a purchase.
local function updateSigns()
    local gallery=workspace.ShowdownArena:FindFirstChild("GloveGallery")
    if not gallery then return end
    for _,f in gallery:GetChildren() do
        local id=f.Name
        local pad=f:FindFirstChild("Pedestal")
        local board=f:FindFirstChild("Plaque")
        local details=board and board:FindFirstChild("Details",true)
        if pad and details and P[id] then
            local owned=id=="Starter" or p:GetAttribute("PowerOwned_"..id)
            local state=owned and "OWNED" or "LOCKED"
            if p:GetAttribute("Power")==id then state="ON" end
            local price=id=="Starter" and "FREE" or P[id][2].." WINS"
            local value=P[id][3].."×  •  "..price.."  •  "..state
            if details.Text~=value then details.Text=value end
        end
    end
end
game:GetService("ProximityPromptService").PromptTriggered:Connect(function(prompt,who)
    if who~=p or prompt.Name~="InspectGlove" or not open.Visible or waiting or bg.Visible then return end
    local id=prompt.Parent:GetAttribute("DisplayId")
    if id~="Starter" and not P.get(id) then return end
    bg.Visible=true
    selectGlove(id)
end)
while task.wait(.5) do updateSigns() end
