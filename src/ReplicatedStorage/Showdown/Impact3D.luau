-- One local effect per contestant. Freeze the contact frame before recoil.
local Run=game:GetService("RunService")
local V,CF=Vector3.new,CFrame.new
local sin,cos,pi=math.sin,math.cos,math.pi
local current,connection
local Impact={}
function Impact.clear()
    if connection then connection:Disconnect() connection=nil end
    if current then current:Destroy() current=nil end
end

function Impact.play(frame,style,grade,blocked)
    Impact.clear()
    if grade=="Miss" then return end
    local folder=Instance.new("Folder")
    folder.Name="Strike3D"
    folder:SetAttribute("Style",style or "Shared")
    folder.Parent=workspace
    current=folder
    local q=UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
    local low=(q>0 and q<=3) or game:GetService("UserInputService").TouchEnabled
    local power=(grade=="Perfect" and 1 or grade=="Good" and .86 or .7)*(blocked and .8 or 1)
    local nodes={}
    local function shape(name,color,form,update)
        local p=Instance.new("Part")
        p.Name=name
        p.Anchored=true p.CanCollide=false p.CanQuery=false p.CanTouch=false p.CastShadow=false
        p.Material=Enum.Material.Neon p.Color=Color3.fromHex(color)
        p.Shape=form or Enum.PartType.Block
        p.Parent=folder
        table.insert(nodes,{p,update})
        return p
    end
    local function point(x,y,z)
        if blocked then z+=x*.82 x*=.25 end
        return frame:PointToWorldSpace(V(x,y,z)*power)
    end
    local function line(p,a,b,w)
        p.Size=V(w,w,math.max(.01,(b-a).Magnitude+.035))
        p.CFrame=CFrame.lookAt((a+b)/2,b)
    end
    local function bead(p,pos,r)
        p.Size=Vector3.one*r p.CFrame=CF(pos)
    end
    local function flecks(p,n)
        if low then return end
        local e=Instance.new("ParticleEmitter")
        e.Enabled=false e.Texture="rbxasset://textures/particles/sparkles_main.dds"
        e.Size=NumberSequence.new(.32,0) e.Color=ColorSequence.new(p.Color)
        e.Speed=NumberRange.new(1,4) e.SpreadAngle=Vector2.new(180,180)
        e.Lifetime=NumberRange.new(.22,.45) e.LightEmission=.9 e.Parent=p
        task.delay(.4,function() if p.Parent then e:Emit(n) end end)
    end
    if style=="Aurora" then
        for side=-1,1,2 do
            local function path(t)
                local a=side*pi/2+t*5.8
                local r=1.65*math.min(1,t*5)
                return point(.7+cos(a)*r,3.25*t-.55,r*sin(a))
            end
            for j=1,12 do
                local p=shape("Veil",side==1 and "47FFBD" or "B575FF",nil,function(part,t)
                    local u=math.max(0,t*1.28-(j-1)*.045)
                    if u<=0 then part.Transparency=1 return end
                    line(part,path(u),path(math.max(0,u-.05)),(.26-j*.014)*power)
                end)
                if j==1 then flecks(p,9) end
            end
        end
    elseif style=="Solar" then
        local core=shape("Sun","FFF3AA",Enum.PartType.Ball,function(p,t)
            bead(p,point(0,0,0),math.max(.02,1.45-4*t)*power)
            p.Transparency=math.min(1,t*3)
        end)
        flecks(core,12)
        local function rim(a,r)
            return point(.36*sin(a)*r,cos(a)*r,sin(a)*r)
        end
        for j=1,20 do
            local a=j*pi/10
            shape("Corona","FFCB31",nil,function(p,t)
                local r=.16+2.55*(1-(1-t)^3)
                line(p,rim(a,r),rim(a+pi/10,r),.17*power)
            end)
            if j%2==0 then
                shape("Ember","FF9826",nil,function(p,t)
                    p.Size=V(.18,.42,.19)*power
                    p.CFrame=CF(point(t*1.7,3.6*t*cos(a)+2*t-4*t*t,3.8*t*sin(a)))*CFrame.Angles(a,t*9,t*7)
                    p.Color=Color3.fromRGB(255,170-134*t,28)
                end)
            end
        end
    elseif style=="Nova" then
        local colors={"FF4455","FFCE47","44FFC6","55CBFF","9066FF","FF67CB"}
        for j=1,12 do
            local a=j*pi/6
            local p=shape("Shard",colors[(j-1)%6+1],Enum.PartType.Wedge,function(part,t)
                local spin=a+math.min(t,.32)*9
                local r=.32+1.67*math.max(0,1-t/.32)
                local s=math.max(0,t-.43)*1.85
                local y=cos(spin)*r
                part.Size=V(.24,.52,.28)*power
                part.CFrame=CF(point(y*(j%2==0 and 1 or -1)+s*3,y+s*2.6*cos(a),sin(spin)*r+s*3*sin(a)))*CFrame.Angles(t*8,a,t*6)
            end)
            if j%3==0 then flecks(p,5) end
        end
    else
        for j=1,14 do
            local a=j*pi/7
            shape("Streak",j%2==0 and "FFF5C1" or style=="Mitten" and "FF244B" or "FFBD47",nil,function(p,t)
                local s=1-(1-t)^3
                local function ray(k) return point(k*(1+j%3),k*1.8*cos(a)-t*t,k*1.6*sin(a)) end
                line(p,ray(s),ray(s-.25*(1-t)),.14*(1-t)+.025)
            end)
        end
    end
    if grade=="Perfect" or not low then
        for j=1,6 do
            local a=j*pi/3
            shape("Afterglow","FFF6CE",Enum.PartType.Ball,function(p,t)
                local u=t-(grade=="Perfect" and .36 or .16)
                if u<0 then p.Transparency=1 return end
                bead(p,point(2*u,4*u*cos(a)-3*u*u,4*u*sin(a)),.17*power)
            end)
        end
    end
    local start=os.clock()
    local function step()
        local t=(os.clock()-start)/1.12
        if t>=1 or not folder.Parent then Impact.clear() return end
        for _,node in nodes do
            node[1].Transparency=math.clamp((t-.55)/.45,0,1)
            node[2](node[1],t)
        end
    end
    step()
    connection=Run.RenderStepped:Connect(step)
end
return Impact
