local Economy=require(script.Parent.Economy)
local Gear=require(script.Parent.AdminGear)
local Players=game:GetService("Players")
local shared=game.ReplicatedStorage.Showdown
local input,feed=shared.Action,shared.Update
local Rules=require(shared.Timing)
local Fighters=require(script.Parent.Fighters)
local Stages=require(script.Parent.Stages)
local rings=workspace.ShowdownArena.Rings
local ringCount=#rings:GetChildren()
local playing,busy={},{}
local reserved={}
local nextRing=1
local function available()
    for j=0,ringCount-1 do
        local i=(nextRing+j-1)%ringCount+1
        if not busy[i] and not reserved[i] then return i end
    end
end
local clock=function() return workspace:GetServerTimeNow() end
local rng=Random.new()
local requests={}
local serial=0
local function send(p,...)
    if p and p.Parent==Players then feed:FireClient(p,...) end
end
local function announce(m,...)
    send(m.a,...)
    send(m.b,...)
end
local function display(m,status,ring)
    local board=(ring or m.ring).Scoreboard
    board.Status.SurfaceGui.Text.Text=status
    for index,key in {"Red","Blue"} do
        board[key].SurfaceGui.Text.Text=m and (m.names[index].."  /  "..m.hp[index]) or (string.upper(key).."   /   100")
    end
end

local function station(p,x,lock,offset)
    local ch=p and p.Character
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    hum.Sit=false
    hum.PlatformStand=false hum.AutoRotate=true
    root.Anchored=lock
    ch:PivotTo(CFrame.new(x,3.5,lock and 18 or -26)+(offset or Vector3.zero))
    root.AssemblyLinearVelocity=Vector3.zero root.AssemblyAngularVelocity=Vector3.zero
    if root:CanSetNetworkOwnership() then root:SetNetworkOwnershipAuto() end
end

local function play(m)
    local origin=m.ring:GetAttribute("RingFrame")
    m.rigs={Fighters.avatar(m.a,-1,m.ring),m.b and Fighters.avatar(m.b,1,m.ring) or Fighters.create(1,m.ring)}
    Gear.corner(m.a,false) Gear.corner(m.b,true)
    m.hp={100,100}
    m.names={m.a.DisplayName,m.b and m.b.DisplayName or "Coach Bonk"}
    if m.stage then
        m.names[2]=m.stage.name
        Stages.style(m.rigs[2].model,m.stage)
    end
    local attacker=rng:NextInteger(1,2)
    display(m,"GET READY")
    send(m.a,"Start",m.names,1,origin,m.index)
    send(m.b,"Start",m.names,2,origin,m.index)
    task.wait(1.5)
    local opening=true
    while not m.left do
        serial+=1
        local actor=attacker==1 and m.a or m.b
        local other=3-attacker
        local start=clock()+.35
        local period=rng:NextNumber(1.65,2.1)
        local yellowStart,greenStart=Rules.layout(rng)
        local defender=other==1 and m.a or m.b
        local width=opening and .25 or .10
        opening=false
        local dy,dg=Rules.layout(rng,width)
        local turn={id=serial,actor=actor,defender=defender,start=start,period=period}
        m.turn=turn
        display(m,m.names[attacker].."  •  ATTACK")
        send(actor,"Turn",serial,attacker,start,period,m.hp,yellowStart,greenStart,.10)
        send(defender,"Turn",serial,attacker,start,period,m.hp,dy,dg,width)
        local botAt=start+rng:NextNumber(1.25,2.25)
        repeat
            task.wait(.025)
            if clock()>=botAt then
                if not actor then turn.x=Rules.position(botAt-start,period) end
                if not defender then turn.guard=Rules.position(botAt-start,period) end
            end
        until (turn.x~=nil and turn.guard~=nil) or clock()>=start+10 or m.left
        m.turn=nil
        if m.left then break end
        local result,damage=Rules.score(turn.x,yellowStart,greenStart)
        if m.stage then damage=Stages.damage(m.ratio,attacker,damage) end
        local grade,saved=Rules.block(turn.guard,dy,dg,width,damage)
        damage-=saved
        send(actor,"Stop",turn.x)
        send(defender,"Stop",turn.guard)
        local signature=Gear.signature(actor)
        Fighters.swing(m.rigs[attacker],m.rigs[other],damage,grade)
        m.hp[other]=math.max(0,m.hp[other]-damage)
        display(m,string.upper(result).."   •   "..damage)
        local soundKey=damage>0 and Gear.has(actor,"Fahh") and "Fahh" or nil
        local head=m.rigs[other].model:FindFirstChild("Head")
        local axis=origin.RightVector*(other==1 and -1 or 1)
        local center=head and head.Position or origin*Vector3.new(other==1 and -2 or 2,8.8,0)
        local contact=CFrame.fromMatrix(center-axis*.65-Vector3.yAxis*.28,axis,Vector3.yAxis)
        announce(m,"Impact",result,damage,other,m.hp,grade,saved,soundKey,actor and actor:GetAttribute("Gear_Mitten")==true,signature,contact)
        local power=actor and actor:GetAttribute("Power")
        if power and damage>0 and not m.left then
            announce(m,"PowerHit",power,contact,m.rigs[other].model,m.hp[other]==0)
        end
        if soundKey then
            shared.SlapSound:FireAllClients(soundKey,m.ring:GetAttribute("RingFrame").Position,m.a,m.b)
        end
        if m.hp[other]==0 then
            if m.left then break end
            m.finished=true
            if m.stage then
                if attacker==1 and m.participated and m.participated[m.a] then
                    local savedWin=Economy.stageWin(m.a,m.stage,m.receipt)
                    send(m.a,"StageNotice",savedWin and ("PAD "..m.stage.id.." OPEN  •  +"..m.stage.wins..")") or "CHECK SAVE")
                end
            elseif m.participated and m.participated[m.a] then Economy.reward(m.a,attacker==1,not m.b) end
            if m.b and m.participated and m.participated[m.b] then Economy.reward(m.b,attacker==2,false) end
            if power then
                task.wait(2.85)
                Fighters.knockout(m.rigs[other])
            elseif Gear.has(actor,"CosmicSnap") and Gear.has(actor,"Nova") then
                m.dusted=m.rigs[other].model
                announce(m,"CosmicSnap",attacker)
                shared.SnapFX:FireAllClients(m.rigs[attacker].model,m.rigs[other].model,m.rigs[attacker].side)
                task.wait(2.65)
            else
                Fighters.knockout(m.rigs[other])
                if Gear.has(actor,"Breakthrough") then
                    announce(m,"Breakthrough")
                    Gear.launch(m,m.rigs[other])
                end
            end
            break
        end
        task.wait(1.45)
        attacker=other
    end
    if m.left then attacker=m.left==m.a and 2 or 1 end
    local won=m.names[attacker].." WINS!"
    display(m,won)
    announce(m,"Finish",attacker,m.left~=nil)
    task.wait(3.7)
end

local function launch(index,a,b,stage)
    if a:GetAttribute("PowerBusy") or (b and b:GetAttribute("PowerBusy")) then return end
    if a:GetAttribute("Collecting") or (b and b:GetAttribute("Collecting")) then return end
    if a:GetAttribute("Rebirthing") or (b and b:GetAttribute("Rebirthing")) then return end
    local m={a=a,b=b,stage=stage}
    if stage then
        m.ratio=a:GetAttribute("Strength")/stage.target
        m.receipt=game.HttpService:GenerateGUID(false)
    end
    m.index=index
    m.ring=rings["Ring"..index]
    nextRing=index%ringCount+1
    busy[index]=true
    a:SetAttribute("InMatch",true)
    if b then b:SetAttribute("InMatch",true) end
    playing[m.a]=m
    if m.b then playing[m.b]=m end
    task.spawn(function()
        local ok,err=pcall(play,m)
        if not ok then warn("Showdown match: "..tostring(err)) end
        for _,rig in m.rigs or {} do if rig.restore then rig.restore() end end
        if m.restoreBoard then m.restoreBoard() m.restoreBoard=nil end
        Gear.corner(m.b,false)
        if m.dusted then shared.SnapFX:FireAllClients(nil,m.dusted) end
        m.ring.Fighters:ClearAllChildren()
        display(nil,"OPEN  •  CHALLENGERS WELCOME",m.ring)
        station(m.a,-3,false,m.stage and Vector3.new(3,0,m.stage.position.Z+32))
        station(m.b,3,false)
        announce(m,"Lobby")
        a:SetAttribute("InMatch",false)
        if b then b:SetAttribute("InMatch",false) end
        busy[index]=nil
        playing[m.a]=nil
        if m.b then playing[m.b]=nil end
        reserved[index]=nil
    end)
end
local function challenge(p,s)
    local now=clock()
    if playing[p] or (requests[p] and now-requests[p]<.5) then return end
    requests[p]=now
    local ch=p.Character
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if not root or root.Anchored or not hum or hum.Health<=0 or (root.Position-s.position).Magnitude>11 then return end
    local cleared=p:GetAttribute("Cleared")
    if not cleared then return send(p,"StageNotice","WAIT FOR SAVE") end
    if s.id>cleared+1 then return send(p,"StageNotice","CLEAR STAGE "..(cleared+1).." FIRST") end
    local index=available()
    if index then launch(index,p,nil,s) else send(p,"Full") end
end
Stages.mount(challenge)

-- Check server positions, never client touch reports. Rearm after leaving.
local standing={}
local function checkPad(p)
    local ch=p.Character
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    local h=ch and ch:FindFirstChildOfClass("Humanoid")
    if not root or not h or h.Health<=0 then standing[p]=nil return end
    if playing[p] or root.Anchored or h.Sit or p:GetAttribute("Rebirthing")
        or p:GetAttribute("Collecting") or p:GetAttribute("TrainingLocked") then return end
    for pad,s in Stages.pads do
        local delta=pad.CFrame:PointToObjectSpace(root.Position)
        if math.abs(delta.X)<=pad.Size.X/2 and math.abs(delta.Z)<=pad.Size.Z/2
            and delta.Y>0 and delta.Y<7 then
            if standing[p]==pad or h.FloorMaterial==Enum.Material.Air then return end
            local params=RaycastParams.new()
            params.FilterType=Enum.RaycastFilterType.Include
            params.FilterDescendantsInstances={pad}
            if not workspace:Raycast(root.Position,Vector3.new(0,-7,0),params) then return end
            standing[p]=pad
            task.spawn(function()
                local message=Economy.collect(p,s)
                send(p,"StageNotice",message)
            end)
            return
        end
    end
    standing[p]=nil
end

local function check(index)
    local ring=rings["Ring"..index]
    local pair={}
    for _,p in Players:GetPlayers() do
        local ch=p.Character
        local h=ch and ch:FindFirstChildOfClass("Humanoid")
        local root=ch and ch:FindFirstChild("HumanoidRootPart")
        if playing[p] then
            if not playing[p].finished and (not h or h.Health<=0 or not root or not root.Anchored) then playing[p].left=p end
        elseif root and h and h.Health>0 and not h.Sit and h.FloorMaterial~=Enum.Material.Air then
            local v=ring:GetAttribute("RingFrame"):PointToObjectSpace(root.Position)
            if math.abs(v.Z-14)<=3.5 and math.abs(math.abs(v.X)-10)<=3.5 and v.Y>0 and v.Y<9 then
                local key=v.X<0 and "Red" or "Blue"
                pair[key]=pair[key] or p
            end
        end
    end
    reserved[index]=pair.Red or pair.Blue
    if not busy[index] and pair.Red and pair.Blue then launch(index,pair.Red,pair.Blue) end
    for _,pad in ring.JoinPads:GetChildren() do
        local p=pair[pad.Name]
        local msg=busy[index] and "IN MATCH" or p and p.DisplayName or "JOIN"
        if pad.SurfaceGui.Text.Text~=msg then
            pad.SurfaceGui.Text.Text=msg
            pad.Color=Color3.fromHex(busy[index] and "38445E" or p and "13B984" or pad.Name=="Red" and "FF2850" or "128AFF")
        end
    end
end
task.spawn(function()
    while true do
        for _,p in Players:GetPlayers() do checkPad(p) end
        for i=1,ringCount do check(i) end
        task.wait(.12)
    end
end)
input.OnServerEvent:Connect(function(p,action,id)
    local match=playing[p]
    local now=clock()
    if action=="Strike" or action=="Block" then
        local t=match and match.turn
        if not t or id~=t.id then return end
        if action=="Strike" and t.actor~=p then return end
        if action=="Block" and t.defender~=p then return end
        local field=action=="Strike" and "x" or "guard"
        if t[field]~=nil then return end
        -- Estimate send time without accepting any client clock or score.
        local elapsed=now-t.start-math.clamp(p:GetNetworkPing(),0,.15)
        if elapsed<0 or now>=t.start+10 then return end
        match.participated=match.participated or {}
        match.participated[p]=true
        t[field]=Rules.position(elapsed,t.period)
        return
    end
    if action~="Practice" or match or (requests[p] and now-requests[p]<.5) then return end
    requests[p]=now
    local ch=p.Character
    if not ch or not ch:FindFirstChild("HumanoidRootPart") then return end
    local index=available()
    if index then launch(index,p,nil) else send(p,"Full") end
end)
Players.PlayerRemoving:Connect(function(p)
    local match=playing[p]
    standing[p]=nil
    requests[p]=nil
    if match and not match.finished and (match.a==p or match.b==p) then match.left=p end
end)
