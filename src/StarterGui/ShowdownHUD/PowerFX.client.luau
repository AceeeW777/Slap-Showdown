local shared=game.ReplicatedStorage.Showdown
local powers=require(shared.Powers)
local run=game:GetService("RunService")
local tween=game:GetService("TweenService")
local debris=game:GetService("Debris")
local V,F,A=Vector3.new,CFrame.new,CFrame.Angles
local ball=Enum.PartType.Ball
local active={}
local function clear()
    run:UnbindFromRenderStep("PowerFlight")
    for folder in active do folder:Destroy() end
end
script.Destroying:Connect(clear)
local function play(id,contact,target,ko)
    local spec=powers.get(id)
    if not spec or not target or not target.Parent then return end
    local folder=Instance.new("Folder",workspace)
    folder.Name="PowerFX_"..id
    active[folder]=true
    local hidden={}
    folder.Destroying:Connect(function()
        active[folder]=nil
        for part,value in hidden do if part.Parent then part.LocalTransparencyModifier=value end end
        if ko then run:UnbindFromRenderStep("PowerFlight") end
    end)
    debris:AddItem(folder,ko and 2.72 or 1.16)
    local c=contact.Position
    local axis=contact.RightVector
    local y=Vector3.yAxis
    local z=axis:Cross(y)
    local radius=ko and 5 or 1.8
    local function part(cf,size,hex,shape)
        local a=Instance.new("Part")
        a.Anchored=true
        a.CanCollide=false
        a.CanTouch=false
        a.CanQuery=false
        a.CastShadow=false
        a.Material=Enum.Material.Neon
        a.Color=Color3.fromHex(hex)
        a.CFrame=cf
        a.Size=size
        if shape then a.Shape=shape end
        a.Parent=folder
        return a
    end
    local function fade(a,dest,duration,size)
        tween:Create(a,TweenInfo.new(duration),{CFrame=dest,Transparency=1,Size=size or a.Size}):Play()
    end
    local function line(u,v,color,w,duration)
        local a=part(CFrame.lookAt((u+v)/2,v),V(w,w,(u-v).Magnitude),color)
        fade(a,a.CFrame,duration)
    end
    local function pulse(center,r,color)
        local a=part(F(center),Vector3.one*.4,color,ball)
        a.Transparency=.38
        fade(a,a.CFrame,.64,Vector3.one*r)
    end
    local function later(t,fn)
        task.delay(t,function() if folder.Parent then fn() end end)
    end
    local function radial(i,n)
        local t=i*math.pi*2/n
        return y*math.cos(t)+axis*math.sin(t)
    end
    local glow,trim=spec[5],spec[6]
    local function fly(distance,height,duration)
        if not ko then return end
        local ghost=Instance.new("Model",folder)
        ghost.Name="FlightDouble"
        for _,a in target:GetDescendants() do
            if a:IsA("BasePart") and a.Transparency<1 and a.Archivable then
                local copy=a:Clone()
                for _,child in copy:GetChildren() do
                    if not child:IsA("DataModelMesh") and not child:IsA("Decal") and not child:IsA("SurfaceAppearance") then child:Destroy() end
                end
                copy.Anchored=true
                copy.CanCollide=false
                copy.CanQuery=false
                copy.CanTouch=false
                copy.LocalTransparencyModifier=0
                copy.Parent=ghost
                hidden[a]=a.LocalTransparencyModifier
                a.LocalTransparencyModifier=1
            end
        end
        local start=ghost:GetPivot()
        local clock=os.clock()
        local label
        if id=="Meteor" then
            label=Instance.new("TextLabel",script.Parent)
            label.Name="MeteorDistance"
            label.Size=UDim2.fromOffset(224,42)
            label.AnchorPoint=Vector2.new(.5,0)
            label.Position=UDim2.fromScale(.5,.65)
            label.ZIndex=51
            debris:AddItem(label,2.5)
            folder.Destroying:Connect(function() label:Destroy() end)
            label.BackgroundColor3=Color3.fromHex("20192D")
            label.TextColor3=Color3.fromHex(trim)
            label.TextSize=22
            label.Font=Enum.Font.GothamBlack
            Instance.new("UICorner",label)
        end
        run:BindToRenderStep("PowerFlight",Enum.RenderPriority.Camera.Value+3,function()
            if not ghost.Parent then return end
            local t=math.clamp((os.clock()-clock)/duration,0,1)
            local offset=axis*(distance*t)+y*(4*height*t*(1-t))
            if id=="Elastic" then
                offset=axis*(t<.35 and -t*9 or -3.15+distance*((t-.35)/.65)^2)
            end
            local pos=start.Position+offset
            ghost:PivotTo(F(pos)*A(0,0,id=="Time" and 0 or t*math.pi*5)*start.Rotation)
            if label then
                label.Text=math.floor(distance*t).." STUDS"
                workspace.CurrentCamera.CFrame=CFrame.lookAt(pos+z*21-axis*9+y*6,pos)
            end
        end)
    end
    pulse(c,radius*.7,glow)
    if id=="Meteor" then
        local rock=part(F(c-axis*radius+y*radius),Vector3.one*radius*.8,trim,ball)
        fade(rock,F(c),.23)
        for i=1,12 do
            local d=radial(i,12)
            local shard=part(F(c)*A(i,i,0),V(.4,.6,.38),i%2==0 and glow or spec[4])
            fade(shard,F(c+d*radius*1.7)*A(2*i,i,i),.86)
        end
        if ko then
            local giant=powers.build(id)
            giant:ScaleTo(3.4)
            giant:PivotTo(contact*F(-4,0,0))
            giant.Parent=folder
            local base=giant:GetPivot()
            for _,a in giant:GetChildren() do
                fade(a,contact*F(3,0,0)*base:ToObjectSpace(a.CFrame),.38)
            end
            later(.2,function() fly(460,91,2.12) end)
        end
    elseif id=="Thunder" then
        for branch=1,ko and 3 or 1 do
            local prev=c
            for i=1,9 do
                local q=c+y*i*radius*.42+axis*math.sin(i*5+branch)*radius*.38+z*(branch-1)
                line(prev,q,branch==1 and glow or trim,.18,.74)
                prev=q
            end
        end
    elseif id=="Inferno" then
        for i=-4,4 do
            local fire=part(F(c),Vector3.one*.6,i%2==0 and trim or glow,ball)
            fade(fire,F(c+axis*radius*1.2+y*(radius+i*.5)+z*i*.55),.85,Vector3.one*radius*.85)
        end
    elseif id=="Frost" then
        for i=1,9 do
            local d=axis*math.cos(i*.7)+z*math.sin(i*.7)
            local ice=part(F(c-y+d*radius*.43)*A(.18,0,i*.06),V(.65,radius*1.65,.65),glow)
            ice.Transparency=.4
            later(ko and 1 or .22,function() fade(ice,F(c+d*radius*2)*A(i,0,i),.65,Vector3.one*.35) end)
        end
    elseif id=="Elastic" then
        for _,s in {-1,1} do line(c-axis*radius+z*s*radius,c,glow,.28,.55) end
        fly(13,3,1.18)
    elseif id=="Gravity" then
        fly(0,7,1.12)
        later(ko and 1.1 or 0,function()
            for i=1,12 do
                local d=axis*math.cos(i*.524)+z*math.sin(i*.524)
                local slab=part(F(c-y*4+d*radius*.6)*A(i,0,i),V(1.4,.84,1.4),i%2==0 and spec[4] or glow)
                fade(slab,slab.CFrame+d*radius*.56+y,.92)
            end
        end)
    elseif id=="Night" or id=="Time" then
        local count=ko and 12 or 5
        for i=1,count do
            local d=radial(i,count)
            local fist=part(F(c+d*radius),Vector3.one*.83,i%2==0 and glow or trim,ball)
            later(id=="Time" and (ko and 1.4 or .3) or i*.065,function() fade(fist,F(c),.3) end)
        end
        if id=="Time" then
            fly(0,0,1.4)
            local sphere=part(F(c-y),Vector3.one*radius*1.55,glow,ball)
            sphere.Transparency=.8
            later(ko and 1.4 or .3,function() sphere:Destroy() end)
            line(c,c+y*radius,glow,.14,ko and 1.4 or .45)
            line(c,c+axis*radius*.65,trim,.16,ko and 1.4 or .45)
            later(ko and 1.42 or .32,function() pulse(c,radius*1.8,trim) end)
        end
    elseif id=="Emperor" then
        local sun=c+y*radius
        local orb=part(F(sun),Vector3.one*radius,glow,ball)
        for i=1,14 do line(sun,sun+radial(i,14)*radius,trim,.18,.76) end
        fade(orb,F(c),ko and 1.6 or .8,Vector3.one*radius*1.6)
    elseif id=="Void" then
        local core=part(F(c),Vector3.one*radius,"09071A",ball)
        fade(core,F(c),ko and 2 or .9,Vector3.one*.1)
        for i=1,30 do
            local u=c+radial(i,15)*radius*(i/15)
            local v=c+radial(i+1,15)*radius*((i+1)/15)
            local a=part(CFrame.lookAt((u+v)/2,v),V(.14,.14,(u-v).Magnitude),i%2==0 and trim or glow)
            fade(a,F(c)*A(i,i,i),ko and 1.6 or .8)
        end
    elseif id=="Celestial" then
        for i=1,9 do
            local d=radial(i,9)
            local edge=c+d*radius
            line(c,edge,glow,.12,.9)
            line(edge,edge+radial(i+.8,9)*radius,trim,.09,1)
            local glass=part(F(edge)*A(i,.4,i),V(.86,2,.08),trim)
            glass.Transparency=.4
            fade(glass,F(edge+d*radius)*A(i,3,i),ko and 1.7 or .87)
        end
    end
end
shared.Update.OnClientEvent:Connect(function(event,...)
    if event=="PowerHit" then play(...) elseif event=="Lobby" then clear() end
end)
