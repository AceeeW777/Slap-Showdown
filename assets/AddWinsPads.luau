local lane=workspace.ShowdownArena.ChallengePath
for i=1,15 do
    local folder=lane[string.format("Stage%02d",i)]
    assert(not folder:FindFirstChild("WinsPad"))
    local pad=Instance.new("Part")
    pad.Name="WinsPad"
    pad:SetAttribute("Stage",i)
    pad.Anchored=true
    pad.Material=Enum.Material.Neon
    pad.Color=Color3.fromHex("455471")
    pad.Size=Vector3.new(7,.36,7)
    pad.Position=folder.ReservedOpponent.Position+Vector3.new(15,0,-5)
    local sign=Instance.new("BillboardGui",pad)
    sign.Name="Sign"
    sign.AlwaysOnTop=true
    sign.Size=UDim2.fromOffset(162,52)
    sign.StudsOffsetWorldSpace=Vector3.new(0,3,0)
    sign.MaxDistance=34
    local label=Instance.new("TextLabel",sign)
    label.Size=UDim2.fromScale(1,1)
    label.BackgroundColor3=Color3.fromHex("101C35")
    label.Font=Enum.Font.GothamBold
    label.TextColor3=Color3.fromHex("F5FAFF")
    label.TextSize=14
    label.Text="CASH OUT  /  "..i
    Instance.new("UICorner",label)
    pad.Parent=folder
end
return true
