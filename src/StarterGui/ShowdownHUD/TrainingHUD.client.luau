local p=game.Players.LocalPlayer
local ui=script.Parent
local remote=game.ReplicatedStorage.Showdown:WaitForChild("Train")
local input=game:GetService("UserInputService")
local run=game:GetService("RunService")
local lobby=ui:WaitForChild("Lobby")
local function label(name,y,w,h,button)
    local a=Instance.new(button and "TextButton" or "TextLabel")
    a.Name=name a.Size=UDim2.fromOffset(w,h) a.AnchorPoint=Vector2.new(.5,0)
    a.Position=UDim2.new(.5,0,0,y)
    a.BackgroundColor3=Color3.fromHex("101C35")
    a.TextColor3=Color3.fromHex("7FFFE2") a.TextSize=15 a.Font=Enum.Font.GothamBold
    a.Visible=false a.Parent=ui
    Instance.new("UICorner",a).CornerRadius=UDim.new(0,12)
    return a
end
local hud=label("Strength",8,204,46)
local action=label("TrainButton",0,200,50,true)
action.AnchorPoint=Vector2.new(.5,1)
action.BackgroundColor3=Color3.fromHex("1367D2") action.TextColor3=Color3.new(1,1,1)
local popup=label("Gain",58,135,28)
local near,held,untilTime,nextSend=nil,nil,0,0
local function send()
    if near and action.Visible and os.clock()>=nextSend then
        nextSend=os.clock()+.2
        remote:FireServer(near)
    end
end
local function stop()
    if held then remote:FireServer(nil) end
    held=nil nextSend=0
end
action.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then held=i send() end
end)
input.InputBegan:Connect(function(i,used)
    if not used and i.KeyCode==Enum.KeyCode.E and near then held=i send() end
end)
input.InputEnded:Connect(function(i) if i==held then stop() end end)
input.WindowFocusReleased:Connect(stop)
local animations={}
remote.OnClientEvent:Connect(function(bag,who,amount,dir)
    if not bag or not bag.Parent then return end
    if who==p then
        untilTime=os.clock()+.75
        popup.Text="+"..amount.."  STR"
    end
    local parts={}
    for _,v in bag.Parent:GetChildren() do
        if v.Name=="Bag" or v.Name=="Trim" or v.Name=="Target" then
            parts[v]=animations[bag] and animations[bag].parts[v] or v.CFrame
        end
    end
    animations[bag]={parts=parts,start=os.clock(),dir=dir.Magnitude>.01 and dir.Unit or Vector3.zAxis}
end)
run.RenderStepped:Connect(function()
    for bag,anim in animations do
        local t=os.clock()-anim.start
        local offset=anim.dir*(t<.7 and math.sin(t*14)*math.exp(-6*t)*1.65 or 0)
        for part,cf in anim.parts do if part.Parent then part.CFrame=cf+offset end end
        if t>=.7 then animations[bag]=nil end
    end
end)
while task.wait(.08) do
    local root=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    local shown=lobby.Visible and not p:GetAttribute("InMatch") and root~=nil
    hud.Visible=shown popup.Visible=shown and os.clock()<untilTime
    local reb=p:GetAttribute("Rebirths") or 0
    local strength=p:GetAttribute("Strength")
    hud.Text=p:GetAttribute("SaveError") and "SAVE UNAVAILABLE" or strength and ("STRENGTH   "..strength.."\n+"..(1+reb).." / SEC") or "LOADING STRENGTH"
    local gym=workspace.ShowdownArena:FindFirstChild("Training")
    local best,dist=nil,8.75
    if shown and gym and strength then
        for _,f in gym:GetChildren() do
            local b=f:FindFirstChild("Bag")
            if b then
                local d=(root.Position-b.Position).Magnitude
                if d<dist then best=b dist=d end
            end
        end
    end
    if near~=best then stop() end
    near=best action.Visible=near~=nil
    if near then
        local tier=near:GetAttribute("Tier")
        action.Position=UDim2.fromOffset(ui.AbsoluteSize.X/2,lobby.AbsolutePosition.Y-8)
        action.Text=reb<tier and ("LOCKED  •  "..tier.." REBIRTHS") or ((input.TouchEnabled and "TAP / HOLD" or "HOLD E  /  CLICK").."  +"..2^(tier+1)*(1+reb))
        if held and reb>=tier then send() end
    end
end
