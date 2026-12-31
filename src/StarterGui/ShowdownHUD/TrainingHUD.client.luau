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
local gates=workspace.ShowdownArena.ChallengePath:WaitForChild("Gates")
local function refresh(gate)
    local required=gate:GetAttribute("Required")
    if not required then return end
    local open=(p:GetAttribute("Cleared") or 0)>=required
    gate.LocalTransparencyModifier=open and 1 or 0
    gate.CanCollide=not open
end
local function refreshAll()
    for _,gate in gates:GetChildren() do refresh(gate) end
end
gates.ChildAdded:Connect(refresh)
p:GetAttributeChangedSignal("Cleared"):Connect(refreshAll)
refreshAll()

local exit=label("ExitTraining",112,180,32)
exit.Text="JUMP TO EXIT"
local function leave()
    if p:GetAttribute("TrainingLocked") then remote:FireServer("Exit") end
end
game:GetService("UserInputService").JumpRequest:Connect(leave)
game:GetService("UserInputService").InputBegan:Connect(function(input,processed)
    if not processed and input.KeyCode==Enum.KeyCode.Space then leave() end
end)
local tap=Instance.new("TextButton",exit)
tap.BackgroundTransparency=1
tap.Text=""
tap.Size=UDim2.fromScale(1,1)
tap.Activated:Connect(leave)

local arms={}
local function slap(who)
    local ch=who and who.Character
    if not ch then return end
    for _,j in ch:GetDescendants() do
        if (j:IsA("Motor6D") or j:IsA("AnimationConstraint")) and j.Name:gsub(" ","")=="RightShoulder" then
            local basis=j:IsA("Motor6D") and j.C0.Rotation or j.Attachment0.CFrame.Rotation
            arms[j]={start=os.clock(),basis=basis,player=who}
            break
        end
    end
end
run.PreSimulation:Connect(function()
    for j,a in arms do
        local t=os.clock()-a.start
        if not j.Parent or t>=.52 or not a.player:GetAttribute("TrainingLocked") then
            if j.Parent then j.Transform=CFrame.identity end
            arms[j]=nil
        else
            local reach=math.sin(math.pi*.5*math.min(1,t/.2,(.52-t)/.32))
            local sweep=math.sin(math.pi*math.min(1,t/.25))
            local pose=CFrame.new(-.62*reach,.1*reach,-.6*reach)*CFrame.Angles(1.53*reach,.34*reach,.95*sweep)
            j.Transform=a.basis:Inverse()*pose*a.basis
        end
    end
end)
local animations={}
remote.OnClientEvent:Connect(function(bag,who,amount,dir)
    if not bag or not bag.Parent then return end
    slap(who)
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
    animations[bag]={parts=parts,start=os.clock()+.2,dir=dir.Magnitude>.01 and dir.Unit or Vector3.zAxis}
end)
run.RenderStepped:Connect(function()
    for bag,anim in animations do
        local t=math.max(0,os.clock()-anim.start)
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
    exit.Visible=shown and p:GetAttribute("TrainingLocked")==true
    info.Visible=false
    local lane=workspace.ShowdownArena:FindFirstChild("ChallengePath")
    if shown and lane then
        for _,folder in lane:GetChildren() do
            local cash=folder:FindFirstChild("WinsPad")
            if cash and cash:GetAttribute("Wins") and cash:FindFirstChild("Sign") and cash.Sign:FindFirstChild("TextLabel") then
                local i=cash:GetAttribute("Stage")
                local active=bit32.btest(p:GetAttribute("PadMask") or 0,2^(i-1))
                local action=active and "CASH OUT" or "BEAT "..i
                local text=action.."  •  +"..cash:GetAttribute("Wins").." WINS\n"..(active and "Restart at Stage 1" or "Locked")
                local surface=cash:FindFirstChild("Amount")
                if surface and surface:FindFirstChild("TextLabel") then
                    local floorText=(active and "CASH OUT" or "LOCKED").."\n+"..cash:GetAttribute("Wins").." WINS"
                    if surface.TextLabel.Text~=floorText then
                        surface.TextLabel.Text=floorText
                        surface.TextLabel.TextColor3=Color3.fromHex(active and "101C35" or "E0EEFF")
                    end
                end
                if cash.Sign.TextLabel.Text~=text then
                    cash.Sign.TextLabel.Text=text
                    cash.Color=Color3.fromHex(active and "36E7AD" or "455471")
                    cash.Sign.TextLabel.TextColor3=Color3.fromHex(active and "7FFFE2" or "CAD7EE")
                end
            end
            local pad=folder:FindFirstChild("ReservedOpponent")
            if pad and (root.Position-pad.Position).Magnitude<10 and pad:GetAttribute("ChallengeInfo") then
                info.Text=pad:GetAttribute("ChallengeInfo")
                info.Visible=true
            end
        end
    end
    hud.Visible=shown popup.Visible=shown and os.clock()<untilTime
    local reb=p:GetAttribute("Rebirths") or 0
    local strength=p:GetAttribute("Strength")
    local rate=(1+reb)*(p:GetAttribute("PowerGain") or 1)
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
