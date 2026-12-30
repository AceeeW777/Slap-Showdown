local folder=game.ReplicatedStorage.Showdown
assert(not folder:FindFirstChild("PeppermintPrototype"))
local parts={}
local function piece(x,y,z,w,h,d,color,angle,shape)
 local p=Instance.new("Part")
 p.Shape=shape or Enum.PartType.Ball
 p.Anchored=true p.CanCollide=false p.CanQuery=false p.CanTouch=false
 p.Size=Vector3.new(w,h,d) p.CFrame=CFrame.new(x,500+y,z)*CFrame.Angles(math.rad(angle or 0),0,0)
 p.Color=Color3.fromHex(color) p.Material=Enum.Material.Fabric
 p.Parent=workspace table.insert(parts,p)
end
piece(0,-.2,0,1.18,1.42,1.47,"CF1138")
piece(0,-.59,.06,1.22,.93,1.48,"E82646")
piece(0,-.48,.04,1.34,.43,1.63,"FFF2D8",18)
piece(0,-.04,0,1.32,.41,1.62,"FFF2D8",18)
piece(0,-.22,-.69,.8,.97,.66,"EB2344",-24)
piece(0,.41,0,.45,1.39,1.39,"FFF2D8",0,Enum.PartType.Cylinder)
parts[#parts].CFrame*=CFrame.Angles(0,0,math.pi/2)
piece(0,.41,0,.17,1.42,1.42,"008665",0,Enum.PartType.Cylinder)
parts[#parts].CFrame*=CFrame.Angles(0,0,math.pi/2)
for j=1,14 do local a=j*math.pi/7 piece(.71*math.cos(a),.41,.71*math.sin(a),.045,.088,.045,"FFE9AD") end
local first=table.remove(parts,3)
local ok,u=pcall(function() return first:UnionAsync(parts,Enum.CollisionFidelity.Box,Enum.RenderFidelity.Automatic) end)
first:Destroy() for _,p in parts do p:Destroy() end
assert(ok,tostring(u))
u.Name="PeppermintPrototype" u.UsePartColor=false u.PivotOffset=u.CFrame:ToObjectSpace(CFrame.new(0,500,0)) u:PivotTo(CFrame.identity)
u.Parent=folder game.ChangeHistoryService:SetWaypoint("Peppermint local geometry")
return {u.ClassName,tostring(u.Size),tostring(u:GetPivot())}
