local p=game.Players.LocalPlayer
local ui=script.Parent
local lobby=ui:WaitForChild("Lobby")
local event=game.ReplicatedStorage.Showdown:WaitForChild("Rebirth")
local bags={"Iron","Steel","Magma","Thunder","Plasma","Void","Celestial"}
local function element(parent,class,name,x,y,w,h,color,text)
    local a=Instance.new(class)
    a.Name=name
    a.Size=UDim2.fromOffset(w,h)
    a.Position=UDim2.fromOffset(x,y)
    a.BackgroundColor3=Color3.fromHex(color or "101B32")
    a.BackgroundTransparency=color and 0 or 1
    a.BorderSizePixel=0
    a.ZIndex=parent==ui and 30 or parent.ZIndex+1
    if text then
        a.Font=Enum.Font.GothamBold
        a.TextSize=15
        a.TextColor3=Color3.fromHex("F1FAFF")
        a.Text=text
    end
    Instance.new("UICorner",a).CornerRadius=UDim.new(0,12)
    a.Parent=parent
    return a
end
local open=element(ui,"TextButton","Rebirth",14,134,134,40,"743BC3","REBIRTH")
local shade=element(ui,"TextButton","RebirthModal",0,0,0,0,"04091B","")
shade.Size=UDim2.fromScale(1,1)
shade.AutoButtonColor=false
shade.BackgroundTransparency=.2
shade.Visible=false
local card=element(shade,"Frame","Panel",0,0,386,362,"101B32")
card.AnchorPoint=Vector2.new(.5,.5)
card.Position=UDim2.fromScale(.5,.5)
local scale=Instance.new("UIScale",card)
local function resize()
    scale.Scale=math.min(1,shade.AbsoluteSize.X/408,shade.AbsoluteSize.Y/384)
end
shade:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
resize()
local function line(name,y,h,text)
    return element(card,"TextLabel",name,14,y,358,h,nil,text)
end
local title=line("Title",12,30,"")
title.TextSize=21
local boost=line("Boost",49,36,"")
boost.TextColor3=Color3.fromHex("93FFE3")
boost.TextSize=20
local unlock=line("Unlock",85,26,"")
unlock.TextColor3=Color3.fromHex("FFD174")
local progress=element(card,"TextLabel","Cost",18,119,350,42,"213556","")
line("Reset",174,22,"RESET   •   Strength and stage clears")
line("Keep",200,42,"KEEP   •   Wins, cash, inventory,\nall bags and permanent unlocks")
local status=line("Status",253,30,"")
status.TextColor3=Color3.fromHex("FFCB97")
local cancel=element(card,"TextButton","Cancel",18,298,135,46,"304563","CANCEL")
local confirm=element(card,"TextButton","Confirm",164,298,204,46,"783ED5","CONFIRM REBIRTH")
local expected,waiting,feedback
local function refresh()
    open.Visible=lobby.Visible and not p:GetAttribute("InMatch") and not shade.Visible
    if p:GetAttribute("InMatch") then shade.Visible=false end
    if not shade.Visible then return end
    local n=p:GetAttribute("Rebirths") or 0
    local str=p:GetAttribute("Strength") or 0
    local price=p:GetAttribute("RebirthCost") or math.huge
    title.Text="REBIRTH   /   "..(n+1)
    boost.Text="Permanent   "..(1+n).."×   →   "..(2+n).."×"
    unlock.Text=bags[n+1] and ("Unlock the "..bags[n+1].." bag") or "All bags unlocked"
    progress.Text=str.." / "..price.." Strength"
    confirm.Text=waiting and "SAVING…" or "CONFIRM REBIRTH"
    confirm.BackgroundColor3=Color3.fromHex(str>=price and "783ED5" or "465171")
    if not waiting and expected==n then status.Text=feedback or (str>=price and "Ready to reset?" or (price-str).." more Strength needed") end
end
open.Activated:Connect(function()
    feedback=nil
    expected=p:GetAttribute("Rebirths")
    if expected==nil then return end
    shade.Visible=true
    refresh()
end)
cancel.Activated:Connect(function()
    if not waiting then shade.Visible=false refresh() end
end)
confirm.Activated:Connect(function()
    if waiting or expected~=p:GetAttribute("Rebirths") or p:GetAttribute("Strength")<p:GetAttribute("RebirthCost") then return end
    feedback=nil
    waiting=true
    status.Text="Saving your progress…"
    refresh()
    event:FireServer(expected)
end)
event.OnClientEvent:Connect(function(message)
    waiting=false
    feedback=message
    if message=="Complete" then shade.Visible=false end
    refresh()
    status.Text=message
end)
for _,key in {"Strength","Rebirths","InMatch","RebirthCost"} do
    p:GetAttributeChangedSignal(key):Connect(refresh)
end
lobby:GetPropertyChangedSignal("Visible"):Connect(refresh)
refresh()
