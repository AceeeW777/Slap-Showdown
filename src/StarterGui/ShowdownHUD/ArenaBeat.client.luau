local gui=script.Parent
local button=Instance.new("TextButton")
button.Name="Music" button.AnchorPoint=Vector2.new(1,0)
button.Position=UDim2.new(1,-15,0,72) button.Size=UDim2.fromOffset(110,44)
button.BackgroundColor3=Color3.fromHex("10182D") button.TextColor3=Color3.fromHex("9CD5FF")
button.Font=Enum.Font.GothamBold button.TextSize=15 button.Text="♫  Music on"
Instance.new("UICorner",button).CornerRadius=UDim.new(0,11)
Instance.new("UIStroke",button).ApplyStrokeMode=Enum.ApplyStrokeMode.Border
button.Parent=gui
-- Unheard - Void (freetouse.com)
local tweenService=game:GetService("TweenService")
local music=Instance.new("Sound")
music.Name="Unheard - Void"
music.SoundId="rbxassetid://95040317343116"
music.Looped=true
music.Volume=0
music.Parent=script
local enabled=true
local fight=gui:WaitForChild("Match")
local inventory=gui:WaitForChild("Inventory")
local fade
local function update()
    button.Visible=not fight.Visible and not inventory.Visible
    button.Text=enabled and "♫  Music on" or "Music off"
    local target=enabled and not fight.Visible and 0.010 or 0
    if fade then fade:Cancel() end
    if fight.Visible then music.Volume=0 return end
    fade=tweenService:Create(music,TweenInfo.new(enabled and 1.2 or .22),{Volume=target})
    fade:Play()
end
button.Activated:Connect(function()
    enabled=not enabled
    update()
end)
fight:GetPropertyChangedSignal("Visible"):Connect(update)
inventory:GetPropertyChangedSignal("Visible"):Connect(update)
music:Play()
update()
