local origin,ringIndex=CFrame.identity,1
local Players=game:GetService("Players")
local Run=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local Tween=game:GetService("TweenService")
local shared=game.ReplicatedStorage:WaitForChild("Showdown")
local input,feed=shared:WaitForChild("Action"),shared:WaitForChild("Update")
local Rules=require(shared:WaitForChild("Timing"))
local gui=script.Parent
local cam=workspace.CurrentCamera
local white,black,gray,red,blue,gold,green="F6F9FF","0C1120","28334A","F22549","107BFA","FFC633","32E88D"
local C=Color3.fromHex
local function box(parent,name,x,y,w,h,bg,text,size,button,radius)
    local a=Instance.new(button and "TextButton" or text and "TextLabel" or "Frame")
    a.Name=name a.AnchorPoint=Vector2.new(.5,.5)
    a.Position=UDim2.fromScale(x,y) a.Size=UDim2.fromScale(w,h)
    a.BorderSizePixel=0
    if bg then a.BackgroundColor3=C(bg) else a.BackgroundTransparency=1 end
    if text then
        a.Text=text a.Font=Enum.Font.GothamBlack a.TextColor3=C(white) a.TextScaled=true
        local limit=Instance.new("UITextSizeConstraint",a) limit.MaxTextSize=size or 22
    end
    if radius then Instance.new("UICorner",a).CornerRadius=UDim.new(0,radius) end
    a.Parent=parent
    return a
end
local function outline(a,c)
    local s=Instance.new("UIStroke",a) s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border s.Color=C(c) s.Thickness=2
end
local function cap(a,w,h)
    Instance.new("UISizeConstraint",a).MaxSize=Vector2.new(w,h)
end
local function sheen(a,top,bottom,angle)
    local g=Instance.new("UIGradient",a)
    g.Color=ColorSequence.new(C(top),C(bottom)) g.Rotation=angle or 90
end
local function surface(a)
    outline(a,"394C6B")
    sheen(a,"FFFFFF","BCC6E0")
end
local lobby=box(gui,"Lobby",.5,.887,.86,.166,"16233C",nil,nil,nil,15)
cap(lobby,564,92) surface(lobby)
for i=1,3 do
    box(lobby,"Slash",.034+i*.013,.5,.009,.43,i==1 and red or i==2 and white or blue,nil,nil,nil,2).Rotation=17
end
local title=box(lobby,"Header",.363,.345,.51,.35,nil,"SLAP'EM UP",24)
title.TextXAlignment=Enum.TextXAlignment.Left
local duel=box(lobby,"Guide",.37,.694,.525,.25,nil,"1v1  •  Stand on opposite pads",16)
duel.TextXAlignment=Enum.TextXAlignment.Left duel.TextColor3=C("B4C7E6")
local practice=box(lobby,"Practice",.815,.5,.31,.66,"307AFF","PRACTICE",18,true,10)
sheen(practice,"FFFFFF","BCD7FF")
local cancel=box(lobby,"Cancel",.815,.5,.31,.66,gray,"LEAVE QUEUE",16,true,9)
cancel.Visible=false
local fight=box(gui,"Match",.5,.5,1,1)
fight.Visible=false
local header=box(fight,"Scores",.5,.102,.948,.161,nil)
cap(header,900,86)
local bars,labels,valuesText,ghost,teams={},{},{},{},{}
for i,c in {red,blue} do
    local left=i==1
    local team=box(header,"Corner"..i,left and .219 or .781,.5,.43,.92,"16233C",nil,nil,nil,12)
    surface(team) teams[i]=team
    local stripe=box(team,"Edge",left and .015 or .985,.5,.012,.61,c,nil,nil,nil,3)
    local name=box(team,"Player",left and .375 or .625,.32,.62,.31,nil,"",20)
    name.TextXAlignment=left and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
    labels[i]=name
    valuesText[i]=box(team,"Points",left and .83 or .17,.32,.235,.31,nil,"100 HP",17)
    valuesText[i].TextColor3=C(left and "FF9BAA" or "99CBFF")
    local row=box(team,"Track",.5,.718,.89,.25,"070D19")
    ghost[i]=box(row,"DamageTrail",i-1,.5,1,1,"FFDA90")
    bars[i]=box(row,"Health",i-1,.5,1,1,white)
    for _,v in {bars[i],ghost[i]} do v.AnchorPoint=Vector2.new(i-1,.5) end
    sheen(bars[i],left and "FF2147" or "44CFFF",left and "FF7972" or "2559FF",0)
    for k=1,9 do box(row,"Division",k*.1,.5,.009,1,"10192C") end
    box(row,"Gleam",.5,.08,1,.16,white).BackgroundTransparency=.77
end
local timer=box(header,"Seconds",.5,.5,.113,1,"10192C","VS",32,false,13)
outline(timer,"6382AE")
local panel=box(fight,"Controls",.5,.832,.84,.295,"16233C",nil,nil,nil,15)
cap(panel,650,164) surface(panel)
local badge=box(panel,"Role",.16,.189,.235,.22,"2F60CE","READY",15,false,6)
local status=box(panel,"Turn",.63,.189,.65,.209,nil,"AIM FOR GREEN",17)
status.TextXAlignment=Enum.TextXAlignment.Right
local track=box(panel,"Timing",.5,.475,.904,.18,red)
outline(track,"050B16")
local yellowZone=box(track,"Yellow",.5,.5,.70,1,gold)
local greenZone=box(track,"Green",.5,.5,.10,1,green)
for _,z in {track,yellowZone,greenZone} do sheen(z,"FFFFFF","C3C6D4") end
for j=1,39 do
    local major=j%5==0
    local line=box(track,"Tick",j/40,major and .79 or .88,.003,major and .42 or .24,black)
    line.BackgroundTransparency=.58
end
box(track,"Gloss",.5,.1,1,.2,white).BackgroundTransparency=.7
local cursor=box(track,"Needle",0,.5,.012,1.51,white)
outline(cursor,black)
local tip=box(cursor,"Pointer",.5,.03,1.72,.31,white,nil,nil,nil,2)
tip.Rotation=45
track.Visible=false
local slap=box(panel,"Strike",.5,.796,.918,.287,red,"SLAP!",20,true,9)
sheen(slap,"FFFFFF","CBD9F8")
local winner=box(fight,"Winner",.5,.36,.82,.135,black,"",34,false,14)
cap(winner,690,88) outline(winner,"FFE3A0") sheen(winner,"FFFFFF","B1C4EB",20)
local sounds={}
for name,path in {Swing="swordslash.wav",Hit="collide.wav",Bell="electronicpingshort.wav"} do
    local sound=Instance.new("Sound")
    sound.Name=name sound.SoundId="rbxasset://sounds/"..path sound.Volume=.63 sound.Parent=gui sounds[name]=sound
end
local function play(name,pitch)
    local s=sounds[name] s.PlaybackSpeed=pitch or 1 s.TimePosition=0 s:Play()
end
local names,seat,turn,active,shake,oldFov
local function hp(values)
    for i,v in values do
        labels[i].Text=names[i]
        valuesText[i].Text=v.." HP"
        Tween:Create(ghost[i],TweenInfo.new(.42,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,0,false,.21),{Size=UDim2.fromScale(v/100,1)}):Play()
        Tween:Create(bars[i],TweenInfo.new(.18),{Size=UDim2.fromScale(v/100,1)}):Play()
    end
end
local function burst(target,damage,quality,peppermint,blocked,signature)
    local point=cam:WorldToViewportPoint(origin*Vector3.new(target==1 and -2 or 2,8.8,0))
    local x,y=point.X/cam.ViewportSize.X,point.Y/cam.ViewportSize.Y-.08
    local text=box(fight,"Damage",x,y,.18,.13,nil,"−"..damage,45)
    text.TextColor3=C(gold)
    text.ZIndex=5
    local stroke=Instance.new("UIStroke",text) stroke.Thickness=2
    Tween:Create(text,TweenInfo.new(.85),{Position=UDim2.fromScale(x,y-.2),TextTransparency=1}):Play()
    Tween:Create(stroke,TweenInfo.new(.85),{Transparency=1}):Play()
    game.Debris:AddItem(text,.86)
    local power=(quality=="Perfect" and 1 or quality=="Good" and .88 or .72)*(blocked and .82 or 1)
    if signature=="Solar" or signature=="Aurora" or signature=="Nova" then
        local fx=Instance.new("Frame")
        fx.Name=signature.."Impact"
        fx.AnchorPoint=Vector2.new(.5,.5)
        fx.BackgroundTransparency=1
        fx.Position=UDim2.fromScale(x,y+.08)
        local diameter=math.clamp(cam.ViewportSize.Y*.43,110,340)*power
        fx.Size=UDim2.fromOffset(diameter,diameter)
        fx.Parent=fight
        game.Debris:AddItem(fx,1.22)
        local function fade(v,t,pos)
            Tween:Create(v,TweenInfo.new(t,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=pos}):Play()
            Tween:Create(v,TweenInfo.new(.45,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,.32),{BackgroundTransparency=1}):Play()
        end
        if signature=="Nova" then
            local gems={"FF4662","FFC636","54FFB0","42DBFF","9865FF","FF71EA"}
            for i=1,2 do
                local orbit=box(fx,"Orbit",.5,.5,.26,.09,"FFFFFF")
                orbit.BackgroundTransparency=1
                orbit.Rotation=i==1 and 24 or -24
                Instance.new("UICorner",orbit).CornerRadius=UDim.new(1,0)
                local border=Instance.new("UIStroke",orbit)
                border.Color=C(i==1 and "F7D886" or "BD86FF")
                border.Thickness=3
                Tween:Create(orbit,TweenInfo.new(.95),{Rotation=orbit.Rotation+150,Size=UDim2.fromScale(1,.36)}):Play()
                Tween:Create(border,TweenInfo.new(.5,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,.45),{Transparency=1}):Play()
            end
            for i,color in gems do
                local a=i*math.pi/3
                local gem=box(fx,"Star",.5,.5,.072,.072,color)
                gem.Rotation=45
                local outline=Instance.new("UIStroke",gem)
                outline.Color=C("FFF2D3")
                outline.Thickness=1.5
                Tween:Create(outline,TweenInfo.new(.45,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,.32),{Transparency=1}):Play()
                fade(gem,.85,UDim2.fromScale(.5+.47*math.cos(a),.5+.47*math.sin(a)))
            end
        elseif signature=="Solar" then
            local ring=box(fx,"Halo",.5,.5,.08,.08,"FFB428")
            ring.BackgroundTransparency=1
            Instance.new("UICorner",ring).CornerRadius=UDim.new(1,0)
            local line=Instance.new("UIStroke",ring)
            line.Thickness=6*power line.Color=C("FFE065")
            Tween:Create(ring,TweenInfo.new(.85),{Size=UDim2.fromScale(.93,.93)}):Play()
            Tween:Create(line,TweenInfo.new(.5,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,.4),{Transparency=1}):Play()
            for j=1,10 do
                local a=math.pi*j/5
                local ray=box(fx,"Ray",.5,.5,.19,.035,"FF8725")
                ray.Rotation=math.deg(a)
                fade(ray,.8,UDim2.fromScale(.5+.55*math.cos(a),.5+.55*math.sin(a)))
            end
        else
            for side=-1,1,2 do
                for j=1,12 do
                    task.delay(j*.032,function()
                        if not fx.Parent or not fight.Visible then return end
                        local t=j/12
                        local u=.5+side*.24*math.sin(t*5)
                        local v=.54-.65*t
                        local strip=box(fx,"Ribbon",u,v,.055,.135,side==1 and "68FFCC" or "C882FF")
                        strip.Rotation=math.deg(math.atan(side*1.85*math.cos(t*5)))
                        Tween:Create(strip,TweenInfo.new(.73,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Size=UDim2.fromScale(.014,.014),Position=UDim2.fromScale(u+side*.05,v-.1),BackgroundTransparency=1}):Play()
                    end)
                end
            end
        end
        return
    end
    local count=peppermint and (quality=="Perfect" and 18 or quality=="Good" and 12 or 7) or 14
    if peppermint and blocked then count=math.ceil(count*.65) end
    for j=1,count do
        local a=2*math.pi*j/count
        local spark=box(fight,"Spark",x,y,.027,.012,j%2==0 and (peppermint and "FF3556" or gold) or white)
        spark.Rotation=math.deg(a)
        Tween:Create(spark,TweenInfo.new(.65),{Position=UDim2.fromScale(x+.14*math.cos(a),y+.21*math.sin(a))}):Play()
        Tween:Create(spark,TweenInfo.new(.42,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,.2),{BackgroundTransparency=1}):Play()
        game.Debris:AddItem(spark,.68)
    end
end
local function strike()
    if not turn or turn.sent then return end
    local elapsed=workspace:GetServerTimeNow()-turn.start
    if elapsed<0 or elapsed>=10 then return end
    input:FireServer(turn.actor==seat and "Strike" or "Block",turn.id)
    slap.Text=turn.actor==seat and "SLAP LOCKED" or "BLOCK LOCKED"
    slap.BackgroundColor3=C(gray)
    turn.sent=true
end
slap.Activated:Connect(strike)
UIS.InputBegan:Connect(function(key,processed)
    if not processed and key.KeyCode==Enum.KeyCode.Space then strike() end
end)

practice.Activated:Connect(function() input:FireServer("Practice") end)
cancel.Activated:Connect(function() input:FireServer("Cancel") end)
local function backdrop(inMatch)
    local arena=workspace:FindFirstChild("ShowdownArena")
    local ring=arena and arena.Rings:FindFirstChild("Ring"..ringIndex)
    local board=ring and ring:FindFirstChild("Scoreboard")
    if not board then return end
    for _,a in board:GetChildren() do
        local g=a:FindFirstChildOfClass("SurfaceGui")
        if g then
            g.Enabled=not inMatch
            a.LocalTransparencyModifier=(inMatch and a.Name~="Backdrop") and 1 or 0
        end
    end
end
local owner=Players.LocalPlayer
local bag,toggle=require(gui:WaitForChild("InventoryView"))(gui,owner,shared)
local voice=Instance.new("AudioTextToSpeech",gui)
voice.Name="Fahh" voice.VoiceId="1" voice.Text="Faaaaah!"
local output=Instance.new("AudioDeviceOutput",gui)
local wire=Instance.new("Wire",voice)
wire.SourceInstance=voice wire.TargetInstance=output
local library=shared:WaitForChild("SlapSounds")
owner:GetAttributeChangedSignal("Gear_Fahh"):Connect(function()
    if not active and owner:GetAttribute("Gear_Fahh") and library.Fahh.IsLoaded then
        game.SoundService:PlayLocalSound(library.Fahh)
    end
end)
shared:WaitForChild("SlapSound").OnClientEvent:Connect(function(key,position,first,second)
    local template=library:FindFirstChild(key)
    if not template then return end
    local distance=(cam.CFrame.Position-position).Magnitude
    local participant=owner==first or owner==second
    if not participant and distance>=40 then return end
    if template.SoundId=="" then
        if participant then voice.TimePosition=0 voice:Play() end
        return
    end
    local clip=template:Clone()
    clip.Volume*=participant and 1 or .75*math.clamp((40-distance)/24,0,1)
    clip.Parent=gui
    clip:Play()
    game.Debris:AddItem(clip,6)
end)
local snapAt,snapSide
local crashAt
local function queued(value)
    duel.Visible=not value practice.Visible=not value cancel.Visible=value
end
feed.OnClientEvent:Connect(function(event,a,b,c,d,e,yellowStart,greenStart,width,signature)
    if event=="Full" then title.Text="ALL RINGS BUSY" elseif event=="Queue" then
        queued(true)
        title.Text=b and "ARENA BUSY  •  IN QUEUE" or "WAITING FOR A RIVAL"
    elseif event=="Lobby" then
        if active then
            cam.CameraType=Enum.CameraType.Custom cam.FieldOfView=oldFov
            local ch=Players.LocalPlayer.Character
            if ch then cam.CameraSubject=ch:FindFirstChildOfClass("Humanoid") end
        end
        toggle.Visible=true crashAt=nil snapAt=nil
        backdrop(false)
        turn=nil active=false fight.Visible=false lobby.Visible=true
        queued(false) title.Text="SLAP'EM UP"
    elseif event=="Start" then
        track.Visible=false
        origin,ringIndex=c,d
        bag.Visible=false toggle.Visible=false crashAt=nil snapAt=nil
        backdrop(true)
        names=a seat=b active=true shake=0 oldFov=cam.FieldOfView
        cam.CameraType=Enum.CameraType.Scriptable
        lobby.Visible=false fight.Visible=true winner.Visible=false panel.Visible=true
        badge.Text="READY" badge.BackgroundColor3=C(gray) timer.TextColor3=C(white)
        hp({100,100}) timer.Text="VS" status.Text="RING "..ringIndex.."  •  AIM FOR GREEN"
        status.TextColor3=C(white) slap.Text="YOU ARE "..(seat==1 and "RED" or "BLUE")
        slap.BackgroundColor3=C(seat==1 and red or blue) cursor.Position=UDim2.fromScale(.5,.5)
        play("Bell")
    elseif event=="Turn" then
        yellowZone.Position=UDim2.fromScale(yellowStart+.35,.5)
        greenZone.Size=UDim2.fromScale(width,1)
        greenZone.Position=UDim2.fromScale(greenStart+width/2,.5)
        track.Visible=true
        turn={id=a,actor=b,start=c,period=d}
        hp(e)
        badge.Text=b==seat and "ATTACK" or "DEFENSE"
        badge.BackgroundColor3=C(b==seat and "D82649" or "126AB4")
        status.Text=b==seat and "Aim for green  •  30 damage" or (width>.1 and "Wider target  •  Block 50%" or "Aim for green  •  Block 50%")
        for i,team in teams do team.UIStroke.Color=C(i==b and (i==1 and red or blue) or "394C6B") end
        status.TextColor3=C(white)
        slap.Text=b~=seat and (UIS.TouchEnabled and "TAP TO BLOCK" or "BLOCK!   [SPACE]") or UIS.TouchEnabled and "TAP TO SLAP" or "SLAP!   [SPACE]"
        slap.BackgroundColor3=C(b~=seat and "157EDC" or "F1264C")
    elseif event=="Stop" then
        turn=nil
        if a then cursor.Position=UDim2.fromScale(a,.5) end
        play("Swing")
    elseif event=="Impact" then
        hp(d)
        status.Text=string.upper(a).."!   •   "..b.." DAMAGE"
        status.TextColor3=C(a=="Perfect" and green or a=="Good" and gold or white)
        slap.Text=string.upper(e).." BLOCK  •  "..yellowStart.." DAMAGE SAVED"
        if e=="Miss" or e=="Weak" then slap.Text="NO BLOCK" end
        if b>0 then

            local equippedSound=greenStart -- Impact payload: attacker sound key
            sounds.Hit.Volume=equippedSound and .12 or .63
            shake=b*.009 burst(c,b,a,width,yellowStart>0,signature) play("Hit",1.5-b*.022)
        end
    elseif event=="CosmicSnap" then
        turn=nil panel.Visible=false timer.Text="KO"
        snapAt=os.clock() snapSide=a==1 and -1 or 1
    elseif event=="Breakthrough" then
        crashAt=os.clock()
        backdrop(false)
    elseif event=="Finish" then
        turn=nil panel.Visible=false winner.Visible=not crashAt timer.TextColor3=C(gold) timer.Text=b and "VS" or "KO"
        winner.Text=names[a].." WINS!"..(b and "  •  FORFEIT" or "")
        winner.BackgroundColor3=C(a==1 and red or blue)
        play("Bell",1.24)
    end
end)
Run:BindToRenderStep("ShowdownCamera",Enum.RenderPriority.Camera.Value+1,function(dt)
    if not active then return end
    local viewport=cam.ViewportSize
    local ratio=viewport.X/math.max(1,viewport.Y)
    cam.CameraType=Enum.CameraType.Scriptable
    cam.FieldOfView=math.max(41,math.min(86,math.deg(2*math.atan(.46/ratio))))
    shake=math.max(0,shake-dt*1.2)
    local x=(math.random()-.5)*shake
    cam.CFrame=origin*CFrame.lookAt(Vector3.new(0,10.6,21),Vector3.new(0,7.08,0))*CFrame.new(x,(math.random()-.5)*shake,0)
    if snapAt then
        local t=os.clock()-snapAt
        local zoom=math.clamp((t-.35)*1.5,0,1)*(1-math.clamp((t-1.38)*2,0,1))
        cam.CFrame=origin*CFrame.lookAt(Vector3.new(0,10.6,21-10*zoom),Vector3.new(snapSide*zoom,7.08+zoom,0))
    end
    if crashAt then
        local t=os.clock()-crashAt
        local k=math.min(1,t/.52)
        cam.CFrame=origin*CFrame.lookAt(Vector3.new(10*k,10.6+6*k,21-18*k),Vector3.new(0,7+3*k,-14*k))
        winner.Visible=t>1.15
    end
    if turn then
        local t=math.max(0,workspace:GetServerTimeNow()-turn.start)
        timer.TextColor3=C(t>=7 and "FF7777" or white)
        timer.Text=tostring(math.max(0,math.ceil(10-t)))
        if not turn.sent then cursor.Position=UDim2.fromScale(Rules.position(t,turn.period),.5) end
    end
end)
shared.Motion.OnClientEvent:Connect(function(ch,side,damage,recoil,grade)
    if not ch or not ch.Parent then return end
    local A,T=CFrame.Angles,CFrame.new
    local bot=not ch:FindFirstChildOfClass("Humanoid")
    local lead=side<0 and "Right" or "Left"
    local off=side<0 and "Left" or "Right"
    local joints={}
    local hand=ch:FindFirstChild(lead.."Hand") or ch:FindFirstChild(lead.." Arm")
    for _,j in ch:GetDescendants() do
        if j:IsA("AnimationConstraint") or j:IsA("Motor6D") then
            local key=j.Name:gsub(" ","")
            if bot and j.Part1 then
                if j.Part1.Name=="Head" then key="Neck"
                elseif j.Part1.Name=="Glove" then
                    key=j.C0.X*side<0 and "Lead" or "Off"
                    if key=="Lead" then hand=j.Part1 end
                end
            end
            local basis
            if j:IsA("Motor6D") then basis=j.C0.Rotation
            elseif j.Attachment0 then basis=j.Attachment0.CFrame.Rotation end
            if basis then joints[key]={joint=j,basis=basis,rest=bot and j.C0 or nil} end
        end
    end
    local used={}
    local function pose(key,cf)
        local item=joints[key]
        if not item or not item.joint.Parent then return end
        used[key]=true
        if bot then item.joint.C0=cf
        else item.joint.Transform=item.basis:Inverse()*cf*item.basis end
    end
    local trail
    if hand and not recoil then
        local function point(y)
            local a=Instance.new("Attachment",hand)
            a.Position=Vector3.new(0,y,0)
            game.Debris:AddItem(a,1.3)
            return a
        end
        trail=Instance.new("Trail")
        trail.Attachment0=point(.35) trail.Attachment1=point(-.48)
        trail.Lifetime=.15 trail.FaceCamera=true trail.LightEmission=1
        trail.Color=ColorSequence.new(Color3.new(1,1,1),C(side<0 and red or blue))
        if ch:FindFirstChild("Peppermint") and ch.Peppermint:FindFirstChild("PeppermintPrototype") then
            trail.Color=ColorSequence.new(C("FF244B"),C("FFF1DB"))
            trail.Lifetime=.11
        end
        local wake=ch:FindFirstChild("LegendaryWalk",true)
        if wake and wake:IsA("Trail") then
            trail.Color=wake.Color
            trail.Lifetime=.31
        end
        trail.Transparency=NumberSequence.new(.12,1)
        trail.Enabled=false trail.Parent=hand game.Debris:AddItem(trail,1.25)
    end
    local function ease(t,a,b)
        local x=math.clamp((t-a)/(b-a),0,1)
        return x*x*(3-2*x)
    end
    local start=os.clock()
    local conn
    conn=Run.PreSimulation:Connect(function()
        local t=os.clock()-start
        if t>=1.22 or not ch.Parent or not ch.PrimaryPart or not ch.PrimaryPart.Anchored then
            conn:Disconnect()
            if trail then trail.Enabled=false end
            for key in used do
                local item=joints[key]
                if item.joint.Parent then
                    if bot then item.joint.C0=item.rest else item.joint.Transform=CFrame.identity end
                end
            end
            return
        end
        local spine=joints.Waist and "Waist" or "RootJoint"
        if not recoil then
            local wind=ease(t,0,.27)*(1-ease(t,.31,.44))
            local reach=ease(t,.31,.44)*(1-ease(t,.51,.86))
            local cross=ease(t,.44,.57)*(1-ease(t,.57,.96))
            local lift=damage==0 and .86 or 0
            if trail then trail.Enabled=t>.29 and t<.61 end
            if bot then
                local rest=joints.Lead.rest
                local cf=rest:Lerp(T(-side*2.8,1.8,.6)*A(.7,0,side*.7),wind)
                cf=cf:Lerp(T(-side*.45,2+lift*2,-3.8)*A(0,0,side*1.4),reach)
                pose("Lead",cf:Lerp(T(side*1.75,1.1,-2.6)*A(.5,0,side*1.7),cross))
                pose("Neck",joints.Neck.rest*A(-.15*reach,side*.25*wind,0))
            else
                local twist=side*(.56*wind-.28*reach-.48*cross)
                pose(spine,A(.15*wind-.24*reach,twist,side*.13*wind))
                pose("Neck",A(.14*reach,-twist*.65,0))
                pose(lead.."Shoulder",T(side*(.55*reach+.8*cross),.45*reach,-1.15*reach)
                    *A((1.86+lift)*reach+cross,side*.5*cross,-side*1.95*wind+side*.7*cross))
                pose(lead.."Elbow",A(.68*wind+.24*cross,0,0))
                pose(lead.."Wrist",A(0,side*.65*reach,side*.32*wind))
                pose(off.."Shoulder",A(.75*wind-.58*reach,0,side*.42*reach))
            end
        else
            local guard=(grade=="Perfect" and 1 or grade=="Good" and .65 or 0)*ease(t,.08,.35)*(1-ease(t,.53,.85))
            local power=damage>0 and .32+damage/44 or 0
            local snap=ease(t,.435,.525)*(1-ease(t,.56,.88))*power
            local wobble=math.sin((t-.56)*21)*ease(t,.56,.68)*(1-ease(t,.7,1.2))*power
            local dodge=damage==0 and ease(t,.2,.43)*(1-ease(t,.49,.86)) or 0
            local head=A(.43*snap+.14*wobble,side*(.86*snap+.31*wobble),side*(.29*snap+.2*wobble))
            if bot then
                pose("Neck",joints.Neck.rest*T(0,-.32*dodge,.6*snap+.5*dodge)*head)
                for _,key in {"Lead","Off"} do
                    local rest=joints[key].rest
                    pose(key,rest:Lerp(T(rest.X*.46,1.75,-1.55),guard)*T(0,.95*snap,1.2*snap))
                end
            else
                pose(spine,A(.51*snap+.5*dodge-.12*guard,side*.3*snap,side*(.24*snap+.09*wobble)))
                pose("Neck",head)
                for _,name in {"Left","Right"} do
                    local dir=name=="Left" and -1 or 1
                    pose(name.."Shoulder",A(1.25*guard-.42*snap,0,dir*(1.42*snap-.28*guard)))
                    pose(name.."Elbow",A(1.42*guard+.38*snap,0,0))
                end
            end
        end
    end)
end)
-- Show both rows on arrival. Moving or entering a match gives control back immediately.
local function overview(character)
    local humanoid=character:WaitForChild("Humanoid",5)
    if not humanoid or active then return end
    local started=os.clock()
    local center=Vector3.new(0,4,-26)
    local conn
    conn=Run.RenderStepped:Connect(function()
        local elapsed=os.clock()-started
        if active or elapsed>3 or humanoid.MoveDirection.Magnitude>.01 or not character.Parent then
            conn:Disconnect()
            if not active then
                cam.CameraType=Enum.CameraType.Custom
                cam.CameraSubject=humanoid
                cam.CFrame=CFrame.lookAt(center+Vector3.new(-14,7,0),center)
            end
            return
        end
        local size=cam.ViewportSize
        local height=math.max(95,126*size.Y/math.max(1,size.X))
        cam.CameraType=Enum.CameraType.Scriptable
        cam.CFrame=CFrame.lookAt(center+Vector3.new(0,height,height*.55),center)
    end)
end
local user=Players.LocalPlayer
user.CharacterAdded:Connect(overview)
if user.Character then task.spawn(overview,user.Character) end

local hidden={}
local function reveal(model)
    local saved=hidden[model]
    if not saved then return end
    for part,value in saved do
        if part.Parent then part.LocalTransparencyModifier=value end
    end
    hidden[model]=nil
end
local function dust(target)
    if not target.Parent then return end
    local saved={}
    hidden[target]=saved
    local center=target:GetPivot().Position
    local count=0
    for _,part in target:GetDescendants() do
        if part:IsA("BasePart") and part.Transparency<1 then
            saved[part]=part.LocalTransparencyModifier
            local delay=math.clamp(.43-(part.Position.Y-center.Y)*.16,0,.94)
            local emit=count<28
            count+=1
            task.delay(delay,function()
                if hidden[target]~=saved or not part.Parent then return end
                if emit then
                    local ash=Instance.new("ParticleEmitter")
                    ash.Name="CosmicDust" ash.Enabled=false
                    ash.Texture="rbxasset://textures/particles/sparkles_main.dds"
                    ash.Color=ColorSequence.new(Color3.fromRGB(255,207,98),Color3.fromRGB(102,61,153))
                    ash.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,.31),NumberSequenceKeypoint.new(.65,.13),NumberSequenceKeypoint.new(1,0)})
                    ash.LightEmission=.5 ash.Lifetime=NumberRange.new(.6,1.55)
                    ash.Speed=NumberRange.new(1,4) ash.SpreadAngle=Vector2.new(90,90)
                    ash.Acceleration=Vector3.new(6,3,0)
                    ash.Parent=part ash:Emit(15) game.Debris:AddItem(ash,2)
                end
                Tween:Create(part,TweenInfo.new(.25),{LocalTransparencyModifier=1}):Play()
            end)
        end
    end
    task.delay(7,function() if hidden[target]==saved then reveal(target) end end)
end

shared:WaitForChild("SnapFX").OnClientEvent:Connect(function(ch,target,side)
    if not target then return end
    if not ch then reveal(target) return end
    if not ch.Parent or not target.Parent then return end
    task.delay(1.32,dust,target)
    local name=side<0 and "Right" or "Left"
    local glove=ch:FindFirstChild("Cosmic Gauntlet")
    local hand=ch:FindFirstChild(name.."Hand") or ch:FindFirstChild(name.." Arm")
    local joints={}
    for _,j in ch:GetDescendants() do
        if j:IsA("Motor6D") or j:IsA("AnimationConstraint") then
            local basis=j:IsA("Motor6D") and j.C0.Rotation or j.Attachment0 and j.Attachment0.CFrame.Rotation
            if basis then joints[j.Name:gsub(" ","")]={j,basis} end
        end
    end
    local function pose(key,rotation)
        local item=joints[key]
        if item and item[1].Parent then item[1].Transform=item[2]:Inverse()*rotation*item[2] end
    end
    local fingers={}
    if glove and hand then
        for _,p in glove:GetChildren() do
            local joint=p:FindFirstChildOfClass("WeldConstraint")
            local offset=hand.CFrame:ToObjectSpace(p.CFrame)
            local thumb=p.Name=="Thumb" or offset.Z<-.79
            if joint and (thumb or (offset.Y<-.34 and math.abs(offset.Z+.175)<.12)) then
                joint.Enabled=false
                local w=Instance.new("Weld")
                w.Part0=hand w.Part1=p w.C0=offset w.Parent=p
                table.insert(fingers,{joint,w,offset,thumb})
            end
        end
    end
    local start=os.clock()
    local fired=false
    local conn
    conn=Run.PreSimulation:Connect(function()
        local t=os.clock()-start
        if t<.73 then return end
        local up=math.clamp((t-.73)/.39,0,1)*(1-math.clamp((t-1.84)/.48,0,1))
        local snap=math.clamp((t-1.26)/.06,0,1)
        local kick=snap*(1-math.clamp((t-1.33)/.29,0,1))
        pose(name.."Shoulder",CFrame.Angles(up*(1.9+.25*kick),0,-side*.48*up))
        pose(name.."Elbow",CFrame.Angles(.88*up,0,0))
        pose(name.."Wrist",CFrame.Angles(-.33*up,side*(.63-kick)*up,side*.38*up))
        for _,v in fingers do
            if v[2].Parent then
                local slide=v[4] and .34 or -.31
                v[2].C0=CFrame.new(0,up*(v[4] and .08 or -.23*snap),slide*up*(1-snap))*v[3]
            end
        end
        if t>=1.32 and not fired then
            fired=true
            if hand and hand.Parent then
                local flash=Instance.new("PointLight",hand)
                flash.Color=Color3.fromRGB(255,192,64) flash.Brightness=12 flash.Range=14
                Tween:Create(flash,TweenInfo.new(.36),{Brightness=0}):Play()
                game.Debris:AddItem(flash,.4)
                local click=Instance.new("Sound",hand)
                click.SoundId="rbxasset://sounds/collide.wav" click.PlaybackSpeed=2.4 click.Volume=.8
                click:Play() game.Debris:AddItem(click,1)
            end
        end
        if t>=2.33 or not ch.Parent then
            conn:Disconnect()
            for _,v in fingers do
                if v[1].Parent then v[1].Enabled=true end
                v[2]:Destroy()
            end
        end
    end)
end)
