local Fighters=require(script.Parent.Fighters)
local Stages={pads={}}
local names={"Toast Toby","Mint Mira","Zip Zane","Berry Bea","Baron Brass","Ice Ivy","Lime Lou","Flare Finn","Violet Vee","Duke Dynamo","Jet Jade","Ruby Rush","Solar Sid","Echo Ember","Queen Quake"}
local targets={25,60,110,180,300,450,650,900,1200,1600,2100,2700,3400,4200,5200}
local prizes={1,2,3,4,8,10,12,15,18,30,35,40,50,60,100}
local colors={"FF9447","3FFFC1","51A7FF","F861AC","FFC441","8DEAFF","B9F532","FF4B23","BB71FF","285BFA","00B892","E01251","FFE232","FF713E","C540FF"}
function Stages.style(model,s)
    model.Name=s.name
    for _,part in model:GetChildren() do
        if not part:IsA("BasePart") then continue end
        if part.Color==Color3.fromHex("138AFF") then part.Color=s.color
        elseif part.Color==Color3.fromHex("1049AD") then part.Color=s.color:Lerp(Color3.new(),.55) end
        if part.Name=="Band" or part.Name=="Belt" then
            part.Material=Enum.Material.Neon
            part.Color=s.boss and Color3.fromHex("FFD445") or s.color
        end
    end
    if s.boss then
        for i=-1,1 do
            local spike=Instance.new("Part")
            spike.Name="Crown"
            spike.Size=Vector3.new(.48,i==0 and 1.1 or .78,.48)
            spike.Color=Color3.fromHex("FFD445")
            spike.Material=Enum.Material.Neon
            spike.CanCollide=false
            spike.Massless=true
            spike.CFrame=model.Head.CFrame*CFrame.new(i*.8,1.35,0)
            spike.Parent=model
            local weld=Instance.new("WeldConstraint",spike)
            weld.Part0=model.Head
            weld.Part1=spike
        end
    end
end

function Stages.damage(ratio,attacker,damage)
    local factor=attacker==1 and math.clamp(.4+.6*ratio,.4,2)
        or math.clamp(1.6-.6*ratio,.55,1.6)
    return math.round(damage*factor)
end

function Stages.mount(challenge)
    local lane=workspace.ShowdownArena.ChallengePath
    for i,name in names do
        local folder=lane[string.format("Stage%02d",i)]
        local pad=folder.ReservedOpponent
        local s={id=i,name=name,target=targets[i],wins=prizes[i],boss=i%5==0,
            color=Color3.fromHex(colors[i]),position=pad.Position}
        local cash=folder.WinsPad
        cash:SetAttribute("Wins",s.wins)
        Stages.pads[cash]=s
        local surface=Instance.new("SurfaceGui")
        surface.Name="Amount"
        surface.Face=Enum.NormalId.Top
        surface.CanvasSize=Vector2.new(400,400)
        surface.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize
        surface.LightInfluence=0
        local amount=Instance.new("TextLabel")
        amount.Size=UDim2.fromScale(1,1)
        amount.BackgroundTransparency=1
        amount.TextColor3=Color3.fromHex("101C35")
        amount.Font=Enum.Font.GothamBlack
        amount.TextSize=65
        amount.Text="CASH OUT\n+"..s.wins.." WINS"
        amount.Parent=surface
        surface.Parent=cash
        local old=pad:FindFirstChildOfClass("BillboardGui")
        if old then old:Destroy() end
        local group=Instance.new("Folder",folder)
        group.Name="Fighters"
        folder:SetAttribute("RingFrame",CFrame.new(pad.Position)*CFrame.Angles(0,math.pi/2,0)*CFrame.new(-2.65,-4.12,0))
        local model=Fighters.create(1,folder).model
        Stages.style(model,s)
        if s.boss then
            model:ScaleTo(1.3)
            model:PivotTo(model:GetPivot()+Vector3.new(0,.84,0))
        end
        local board=Instance.new("BillboardGui",pad)
        board.AlwaysOnTop=true
        board.Size=UDim2.fromOffset(230,56)
        board.StudsOffsetWorldSpace=Vector3.new(0,s.boss and 10.5 or 8,0)
        board.MaxDistance=35
        local label=Instance.new("TextLabel",board)
        label.Size=UDim2.fromScale(1,1)
        label.BackgroundColor3=Color3.fromHex("101C35")
        label.TextColor3=s.boss and Color3.fromHex("FFD445") or Color3.fromHex("DCFFFF")
        label.Font=Enum.Font.GothamBold
        label.TextSize=15
        label.Text=(s.boss and "BOSS " or "STAGE ")..i.."  /  "..name.."\nRec. "..s.target.." STR  •  Pad +"..s.wins.." Wins"
        pad:SetAttribute("ChallengeInfo",label.Text)
        Instance.new("UICorner",label)
        local prompt=Instance.new("ProximityPrompt",model.Jersey)
        prompt.ObjectText=name
        prompt.ActionText="Challenge"
        prompt.RequiresLineOfSight=false
        prompt.MaxActivationDistance=9
        prompt.Triggered:Connect(function(p) challenge(p,s) end)
    end
end
return Stages
