local p=game.Players.LocalPlayer
local ui=script.Parent
local remote=game.ReplicatedStorage.Showdown:WaitForChild("Train")
local run=game:GetService("RunService")
local lobby=ui:WaitForChild("Lobby")
local function label(name,y,w,h)
    local a=Instance.new("TextLabel")
    a.Name=name a.Size=UDim2.fromOffset(w,h) a.AnchorPoint=Vector2.new(.5,0)
    a.Position=UDim2.new(.5,0,0,y)
    a.BackgroundColor3=Color3.fromHex("101C35")
    a.TextColor3=Color3.fromHex("7FFFE2") a.TextSize=15 a.Font=Enum.Font.GothamBold
    a.Visible=false a.Parent=ui
    Instance.new("UICorner",a).CornerRadius=UDim.new(0,12)
    return a
end
local hud=label("Strength",8,224,66)
local popup=label("Gain",78,135,28)
local untilTime=0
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
local info=label("ChallengeInfo",80,230,48)
info.TextColor3=Color3.fromHex("FFD445")
local notice
game.ReplicatedStorage.Showdown.Update.OnClientEvent:Connect(function(event,value)
    if event=="StageNotice" then notice={value,os.clock()+8} end
end)
while task.wait(.08) do
    local root=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    local shown=lobby.Visible and not p:GetAttribute("InMatch") and root~=nil
    info.Visible=false
    local lane=workspace.ShowdownArena:FindFirstChild("ChallengePath")
    if shown and lane then
        for _,folder in lane:GetChildren() do
            local pad=folder:FindFirstChild("ReservedOpponent")
            if pad and (root.Position-pad.Position).Magnitude<10 and pad:GetAttribute("ChallengeInfo") then
                info.Text=pad:GetAttribute("ChallengeInfo")
                info.Visible=true
                break
            end
        end
    end
    hud.Visible=shown popup.Visible=shown and os.clock()<untilTime
    local reb=p:GetAttribute("Rebirths") or 0
    local strength=p:GetAttribute("Strength")
    local rate=1+reb
    local status="+"..rate.." / SEC"
    local name=p:GetAttribute("TrainingZone")
    local gym=workspace.ShowdownArena:FindFirstChild("Training")
    local bag=name and gym and gym:FindFirstChild(name)
    local body=bag and bag:FindFirstChild("Bag")
    if body then
        local tier=body:GetAttribute("Tier")
        if tier>reb then
            status="LOCKED  •  "..tier.." REBIRTH"..(tier==1 and "" or "S")
        else
            status=string.upper(name).."  •  +"..rate*(1+2^(tier+1)).." / SEC"
        end
    end
    hud.Text=p:GetAttribute("SaveError") and "SAVE UNAVAILABLE" or strength and ("STRENGTH   "..strength.."\n"..status.."\n"..(notice and notice[2]>os.clock() and notice[1] or ((p:GetAttribute("Wins") or 0).." WINS   •   "..((p:GetAttribute("Cleared") or 0)>=15 and "ALL CLEAR" or "NEXT STAGE "..((p:GetAttribute("Cleared") or 0)+1))))) or "LOADING STRENGTH"
end
