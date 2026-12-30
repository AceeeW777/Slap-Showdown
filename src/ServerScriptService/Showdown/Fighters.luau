local Tween = game:GetService("TweenService")
local Fighters = {}
local V, CF = Vector3.new, CFrame.new
local function animate(joint, duration, goal)
    Tween:Create(joint,TweenInfo.new(duration,Enum.EasingStyle.Quad),{C0=goal}):Play()
end

function Fighters.create(side,ring)
    local team = side==-1 and "FF284B" or "138AFF"
    local shade = side==-1 and "941336" or "1049AD"
    local skin, dark, white = "FFBB73","111525","FFF7E7"
    local model = Instance.new("Model")
    model.Name = side==-1 and "Red" or "Blue"
    local base=ring:GetAttribute("RingFrame")*CF(2.65*side,6.95,0)*CFrame.Angles(0,math.rad(90*side),0)
    local function part(name,size,colour,shape)
        local p=Instance.new("Part")
        p.Name=name p.Color=Color3.fromHex(colour) p.Size=size
        p.Material=Enum.Material.SmoothPlastic
        p.CanCollide=false p.Massless=true p.Anchored=false
        if shape then p.Shape=Enum.PartType.Ball end
        p.Parent=model
        return p
    end
    local torso=part("Jersey",V(2.35,2.15,1.55),team)
    torso.Anchored=true torso.Massless=false torso.CFrame=base
    model.PrimaryPart=torso
    local function attach(parent,p,offset,hinge)
        p.CFrame=parent.CFrame*offset
        local join=Instance.new(hinge and "Motor6D" or "Weld")
        join.Part0=parent join.Part1=p join.C0=offset join.Parent=parent
        return join
    end
    local function detail(parent,n,size,offset,c,round)
        local p=part(n,size,c,round)
        attach(parent,p,offset)
        return p
    end
    local head=part("Head",V(2.2,1.92,1.97),skin)
    local neck=attach(torso,head,CF(0,2.02,0)*CFrame.Angles(0,side*.64,0),true)
    detail(head,"Hair",V(2.31,.62,2.04),CF(0,.85,.04),dark)
    detail(head,"Band",V(2.37,.33,2.09),CF(0,.6,0),team)
    detail(head,"Knot",V(.85,.55,.57),CF(0,.59,1.14),shade)
    detail(head,"Grin",V(.76,.16,.08),CF(0,-.48,-1)*CFrame.Angles(0,0,.1),white)
    detail(torso,"Belt",V(2.4,.45,1.61),CF(0,-.88,0),dark)
    local arm
    for _,i in {-1,1} do
        detail(head,"Eye",V(.28,.44,.13),CF(.51*i,.01,-1),dark)
        detail(head,"Brow",V(.58,.12,.1),CF(.52*i,.31,-1)*CFrame.Angles(0,0,i*.25),dark)
        local leg=part("Leg",V(1,1.58,1.18),shade)
        attach(torso,leg,CF(i*.62,-1.84,i*.18),true)
        detail(leg,"Trainer",V(1.12,.6,1.65),CF(0,-.61,-.2),white)
        local hand=part("Glove",V(1.43,1.43,1.43),team,true)
        local joint=attach(torso,hand,CF(1.52*i,.15,-.95),true)
        detail(hand,"Cuff",V(1.21,.48,1.13),CF(0,-.71,.09),white)
        detail(hand,"Thumb",V(.66,.88,.7),CF(-i*.6,.02,-.32),shade,true)
        for finger=1,4 do
            local length=(finger==1 or finger==4) and .8 or 1.05
            local dz=(finger-2.5)*.325
            detail(hand,"Finger",V(.56,length,.30),CF(0,.75,dz)*CFrame.Angles(dz*.37,0,0),team)
        end
        detail(torso,"Sleeve",V(.96,1.22,1.05),CF(1.39*i,.32,-.14),shade,true)
        detail(leg,"Sole",V(1.16,.14,1.68),CF(0,-.85,-.2),dark)
        if i== -side then arm=joint end
    end
    model.Parent=ring.Fighters
    return {model=model,torso=torso,base=base,arm=arm,rest=arm.C0,neck=neck,side=side,frame=ring:GetAttribute("RingFrame")}
end

local motion=game.ReplicatedStorage.Showdown.Motion
function Fighters.avatar(player,side,ring)
    local ch=player.Character
    local h=ch.Humanoid
    local root=ch.HumanoidRootPart
    local height=h.HipHeight+root.Size.Y/2
    if h.RigType==Enum.HumanoidRigType.R6 then height+=ch["Left Leg"].Size.Y end
    local pos=ring:GetAttribute("RingFrame")*V(side*2.15,4.17+height,0)
    h.Sit=false h.AutoRotate=false
    root.Anchored=true
    root.CFrame=CFrame.lookAt(pos,pos-ring:GetAttribute("RingFrame").RightVector*side)
    return {player=player,model=ch,side=side,frame=ring:GetAttribute("RingFrame")}
end
function Fighters.swing(a,b,damage,grade)
    motion:FireAllClients(a.model,a.side,damage,false,grade)
    motion:FireAllClients(b.model,b.side,damage,true,grade)
    task.wait(.44)
end

function Fighters.knockout(rig)
    if rig.player then
        local ch=rig.model
        local root=ch:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local h=ch.Humanoid
        local requires=h.RequiresNeck
        h.RequiresNeck=false h.PlatformStand=true
        local disabled,extras={},{}
        for _,joint in ch:GetDescendants() do
            if joint:IsA("AnimationConstraint") and joint.Enabled then
                if joint.Attachment0 and joint.Attachment1 and joint.Attachment0.Parent~=root and joint.Attachment1.Parent~=root then
                    table.insert(disabled,joint) joint.Enabled=false
                end
            elseif joint:IsA("Motor6D") and joint.Enabled and joint.Part0 and joint.Part1 and joint.Part0~=root and joint.Part1~=root and joint:FindFirstAncestorOfClass("Model")==ch then
                local a=Instance.new("Attachment",joint.Part0)
                local b=Instance.new("Attachment",joint.Part1)
                a.CFrame=joint.C0 b.CFrame=joint.C1
                local socket=Instance.new("BallSocketConstraint",joint.Part0)
                socket.Attachment0=a socket.Attachment1=b socket.LimitsEnabled=true socket.UpperAngle=60
                table.insert(extras,a) table.insert(extras,b) table.insert(extras,socket)
                table.insert(disabled,joint) joint.Enabled=false
            end
        end
        rig.restore=function()
            for _,j in disabled do if j.Parent then j.Enabled=true end end
            for _,obj in extras do obj:Destroy() end
            if h.Parent then h.RequiresNeck=requires h.PlatformStand=false end
        end
        root.Anchored=false
        if root:CanSetNetworkOwnership() then root:SetNetworkOwner(nil) end
        root.AssemblyLinearVelocity=rig.frame:VectorToWorldSpace(V(rig.side*21,30,-6))
        root.AssemblyAngularVelocity=rig.frame:VectorToWorldSpace(V(4,2,-rig.side*11))
        return
    end
    local torso=rig.torso
    for _,joint in torso:GetChildren() do
        if not joint:IsA("Motor6D") then continue end
        local limb=joint.Part1
        local a,b=Instance.new("Attachment",torso),Instance.new("Attachment",limb)
        a.Position=joint.C0.Position*.55
        b.Position=limb.CFrame:PointToObjectSpace(a.WorldPosition)
        local socket=Instance.new("BallSocketConstraint",torso)
        socket.Attachment0=a socket.Attachment1=b socket.LimitsEnabled=true socket.UpperAngle=70
        joint:Destroy()
        limb.CanCollide=true limb.Massless=false
        local skip=Instance.new("NoCollisionConstraint",limb)
        skip.Part0=torso skip.Part1=limb
    end
    torso.CanCollide=true torso.Anchored=false
    torso:SetNetworkOwner(nil)
    torso.AssemblyLinearVelocity=rig.frame:VectorToWorldSpace(V(rig.side*20,28,-4))
    torso.AssemblyAngularVelocity=rig.frame:VectorToWorldSpace(V(3,4,-rig.side*13))
end
return Fighters