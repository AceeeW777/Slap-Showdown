return function(gui,owner,shared)
    local C=Color3.fromHex
    local white,muted,blue,mint="F5F8FF","A7B6CF","2465EB","59E8BC"
    local function block(parent,name,x,y,w,h,color,r,button)
        local a=Instance.new(button and "TextButton" or "Frame")
        a.Name=name a.Position=UDim2.fromOffset(x,y) a.Size=UDim2.fromOffset(w,h)
        a.BorderSizePixel=0 a.BackgroundColor3=C(color)
        if button then a.Text="" end
        if r then Instance.new("UICorner",a).CornerRadius=UDim.new(0,r) end
        a.Parent=parent return a
    end
    local function label(parent,name,text,x,y,w,h,size,color,bold,center)
        local a=Instance.new("TextLabel")
        a.Name=name a.BackgroundTransparency=1 a.Text=text a.TextColor3=C(color)
        a.Font=bold and Enum.Font.GothamBold or Enum.Font.GothamMedium
        a.TextSize=size a.TextWrapped=true
        if not center then a.TextXAlignment=Enum.TextXAlignment.Left end
        a.Position=UDim2.fromOffset(x,y) a.Size=UDim2.fromOffset(w,h) a.Parent=parent return a
    end
    local function border(a,color)
        local b=Instance.new("UIStroke",a) b.Color=C(color) b.ApplyStrokeMode=Enum.ApplyStrokeMode.Border return b
    end
    local toggle=block(gui,"GearButton",15,20,149,46,"10182D",12,true)
    border(toggle,"47628C")
    for i=0,3 do block(toggle,"Tile",15+i%2*11,13+math.floor(i/2)*11,8,8,i==1 and "FF425A" or "73A9FF",2) end
    label(toggle,"Label","Inventory",47,0,99,46,17,white,true)
    local shop=block(gui,"ShopButton",15,74,149,46,"14674F",12,true)
    border(shop,"55CBA4")
    label(shop,"Label","Shop",47,0,95,46,17,white,true)
    block(shop,"Handle",20,11,12,10,white,4)
    block(shop,"Inside",22,13,8,8,"14674F",3)
    block(shop,"Bag",15,17,22,17,white,4)
    local shopping=false
    local mitten={"Mitten","Peppermint","Owned • Drag to rotate","492338","FF395A"}
    local bag=block(gui,"Inventory",0,0,1,1,"030817",nil,true)
    bag.Size=UDim2.fromScale(1,1) bag.BackgroundTransparency=.28 bag.ZIndex=20 bag.Visible=false
    gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
    local panel=block(bag,"Panel",0,0,620,400,"10192C",18,true)
    panel.AnchorPoint=Vector2.new(.5,.5) panel.Position=UDim2.fromScale(.5,.5)
    border(panel,"394B68")
    local scale=Instance.new("UIScale",panel)
    local categories={"Glove","Finisher","Sound Effect"}
    local items={
        {{"Nova","Cosmic Gauntlet","Gold armor with six glowing stones.","503D21","FFCF63"}},
        {{"CosmicSnap","Cosmic Snap","Snap your fingers to turn your rival to dust.","37245D","CA91FF"},
         {"Breakthrough","Board Breaker","Launch your rival through the scoreboard.","482437","FF6076"}},
        {{"Fahh","FAAHH","Play a shout when your slap lands.","103F54","4AE4FF"}}
    }
    local crates=require(shared.Crates)
    local remote=shared.CashEvent
    local rarity={Common="CBD8E9",Rare="69BFFF",Epic="DC94FF",Legendary="FFD369"}
    local choice,page,prize,rebate,pending=1,1,nil,0,false
    local wallet=label(shop,"Cash","",88,0,55,46,13,mint,true,true)
    local toast=label(gui,"Reward","",0,0,264,44,16,mint,true,true)
    toast.AnchorPoint=Vector2.new(.5,0) toast.Position=UDim2.fromScale(.5,.19)
    toast.ZIndex=45 toast.BackgroundColor3=C("10283A") toast.BackgroundTransparency=.05
    Instance.new("UICorner",toast) toast.Visible=false
    local function balance()
        wallet.Text=owner:GetAttribute("Cash") and "$"..owner:GetAttribute("Cash") or "..."
    end
    balance()
    local selected=1
    local tween=game:GetService("TweenService")
    local function gradient(a,top,bottom,angle)
        local g=Instance.new("UIGradient",a)
        g.Color=ColorSequence.new(C(top),C(bottom)) g.Rotation=angle or 90
    end
    local function canvas(parent,x,y,k,angle)
        local a=block(parent,"Art",x,y,100,100,white)
        a.BackgroundTransparency=1 a.AnchorPoint=Vector2.new(.5,.5)
        a.Rotation=angle or 0
        Instance.new("UIScale",a).Scale=k
        return a
    end
    local function gloveArt(parent,x,y,k,col,trim)
        local a=canvas(parent,x,y,k,-17)
        local function piece(x0,y0,w,h,c,r)
            return block(a,"Layer",x0,y0,w,h,c,r)
        end
        local shadow="091124"
        piece(23,39,60,58,shadow,10)
        piece(26,65,54,29,"27334C",7)
        piece(26,78,54,8,trim,1)
        piece(24,87,58,6,col,3)
        piece(16,6,71,69,shadow,26)
        local top=piece(19,9,65,62,white,24)
        gradient(top,col,"111B35",65)
        piece(22,9,59,46,col,21)
        piece(29,15,35,7,white,6).BackgroundTransparency=.55
        piece(65,16,8,7,white,5).BackgroundTransparency=.6
        for n=1,3 do piece(35+n*12,43,3,12,shadow,2).BackgroundTransparency=.58 end
        local thumb=piece(7,37,31,37,shadow,14) thumb.Rotation=-32
        local skin=piece(10,39,25,31,white,12)
        gradient(skin,col,"20283A",75) skin.Rotation=-32
        piece(12,43,9,8,col,6)
        for i=1,3 do piece(41+i*7,58,4,11,trim,1).Rotation=26 end
        return a
    end
    local function crateArt(parent,x,y,k,accent,base,number)
        local a=canvas(parent,x,y,k,-6)
        local function part(x0,y0,w,h,col,r)
            return block(a,"Case",x0,y0,w,h,col,r or 1)
        end
        part(3,22,94,67,"070F22",7)
        gradient(part(6,25,88,59,white,5),base,"0E192D")
        part(3,26,94,18,accent,4)
        part(3,38,94,6,base)
        part(4,44,92,4,"080F20")
        part(8,76,84,5,accent)
        for _,xx in {14,75} do
            part(xx,22,11,65,"222F47",2)
            part(xx+2,26,7,11,"8298BB")
            part(xx+2,50,7,24,"11182B")
            part(xx+3,76,5,5,"95AAC5",3)
        end
        for i=1,3 do part(28+i*10,52,6,18,accent).Rotation=22 end
        part(43,36,14,13,"081325",3)
        part(46,39,8,6,"FFE291")
        label(a,"Series",number,57,26,16,11,8,"081325",true,true)
    end
    local function prizeCard(parent,it,x,y,w,h)
        local color=rarity[it[3]]
        local a=block(parent,it[1],x,y,w,h,"FFFFFF",10)
        gradient(a,"273853","11192D",65)
        border(a,"415376")
        block(a,"Stripe",9,h-5,w-18,3,color,1)
        label(a,"Tier",string.upper(it[3]),0,7,w,18,11,color,true,true)
        gloveArt(a,w/2,h*.48,math.min(w/125,h/175),it[5],it[6])
        label(a,"Name",it[2],4,h-37,w-8,25,15,white,true,true)
        return a
    end
    local roll
    local function rollSound(rate,vol)
        local s=Instance.new("Sound",gui)
        s.SoundId="rbxasset://sounds/electronicpingshort.wav"
        s.Volume=vol s.PlaybackSpeed=rate s:Play()
        game.Debris:AddItem(s,2)
    end
    local function spin(crate,id)
        local sequence={}
        local r=Random.new()
        for i=1,29 do
            local n=r:NextInteger(1,100)
            for _,it in crate.items do
                n-=it[4]
                if n<=0 then sequence[i]=it break end
            end
        end
        for _,it in crate.items do if it[1]==id then sequence[25]=it end end
        roll={start=os.clock(),items=sequence}
    end
    local function preview(parent,x,y,size,id)
        local template=shared:FindFirstChild("PeppermintPrototype")
        local glove
        if id then
            glove=require(shared.GloveModels)(id,"Right")
        elseif template and template:IsA("BasePart") then
            glove=template:Clone()
        end
        if not glove then return false end
        local view=Instance.new("ViewportFrame")
        view.Name="PeppermintPreview"
        view.Size=UDim2.fromOffset(size,size)
        view.Position=UDim2.fromOffset(x-size/2,y-size/2)
        view.BackgroundTransparency=1
        view.Ambient=Color3.fromRGB(175,170,183)
        view.LightDirection=Vector3.new(-1,-1,-1)
        view.Active=true
        local camera=Instance.new("Camera",view)
        camera.FieldOfView=35
        camera.CFrame=CFrame.new(0,0,3.75)
        view.CurrentCamera=camera
        if id=="Nova" then camera.CFrame=CFrame.new(0,0,6.7) end
        glove.Parent=view
        local yaw=1.15
        local function rotate()
            glove:PivotTo(CFrame.Angles(0,yaw,0)*CFrame.Angles(0,0,math.pi))
        end
        rotate()
        local input=game:GetService("UserInputService")
        local drag,previous
        view.InputBegan:Connect(function(i)
            if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
                drag=i previous=i.Position.X
            end
        end)
        local move=input.InputChanged:Connect(function(i)
            if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then
                yaw+=(i.Position.X-previous)*4/math.max(1,view.AbsoluteSize.X)
                previous=i.Position.X rotate()
            end
        end)
        local stop=input.InputEnded:Connect(function(i) if i==drag then drag=nil end end)
        view.Destroying:Connect(function() move:Disconnect() stop:Disconnect() end)
        view.Parent=parent
        return true
    end
    local function icon(row,item)
        local tile=block(row,"Artwork",12,12,78,78,item[4],14)
        local c=item[5]
        local function mark(x,y,w,h,col,angle,r)
            local b=block(tile,"Detail",x,y,w,h,col,r or 2) b.Rotation=angle or 0
        end
        if (item[6] or item[1]=="Nova") and preview(tile,39,39,78,item[1]) then return end
        if item[6] then gloveArt(tile,39,39,.78,item[5],item[6])
        elseif item[1]=="Mitten" then
            if preview(tile,39,39,78) then return end
            mark(22,12,37,46,c,0,16) mark(12,30,18,23,c,-35,9)
            mark(21,51,40,15,white) mark(21,56,40,5,item[6] or "14B47E")
        elseif item[1]=="Nova" then
            mark(24,48,32,18,"CF832A") mark(22,60,36,6,c)
            mark(18,25,42,29,c,0,7) mark(12,31,12,22,"EAA441",-26,5)
            for j,v in {"FF553A","3A83FC","A258FA","21C695"} do
                mark(9+j*11,12+math.abs(j-2)*2,10,21,c,0,4)
                mark(10+j*11,26,7,7,v,45)
            end
            mark(32,36,14,14,"A86122",45) mark(34,38,10,10,"FFF7AD",45)
        elseif item[1]=="Fahh" then
            for j,h in {12,26,45,21,56,39,18,31,12} do mark(7+j*6,39-h/2,4,h,c) end
        elseif item[1]=="CosmicSnap" then
            for i=1,8 do
                local angle=i*math.pi/4
                mark(37+26*math.cos(angle),33+26*math.sin(angle),4,12,c,i*45+90)
            end
            mark(26,26,26,26,c,45) mark(33,33,12,12,white,45)
        else
            mark(10,18,27,41,c,-9) mark(43,21,25,40,c,12)
            mark(15,24,17,29,"281A33",-9) mark(48,27,15,28,"281A33",12)
            mark(33,8,6,22,white,28) mark(37,49,5,22,white,28)
        end
    end
    local function close() roll=nil bag.Visible=false end
    local function draw()
        if not bag.Visible then return end
        for _,a in panel:GetChildren() do if a:IsA("GuiObject") then a:Destroy() end end
        local size=bag.AbsoluteSize
        local compact=size.X<510 and size.Y>size.X
        local w=compact and 368 or 620
        local rh=compact and 146 or 102
        local h=(not shopping and (selected==2 or (selected==1 and owner:GetAttribute("AdminItems") and owner:GetAttribute("Owns_Mitten")))) and 164+rh*2 or 196+rh
        if shopping then w=compact and 380 or 710 h=compact and 646 or 463 elseif selected==1 then h=202+rh*2 end
        panel.Size=UDim2.fromOffset(w,h)
        scale.Scale=math.max(.1,math.min(1.15,(size.X-24)/w,(size.Y-22)/h))
        block(panel,"Accent",22,23,5,31,"FF395A",3)
        label(panel,"Title",shopping and "Glove Shop" or "Inventory",38,12,w-110,52,28,white,true)
        local x=block(panel,"Close",w-56,19,36,36,"24324B",10,true)
        for _,a in {-45,45} do block(x,"Line",9,17,18,2,white,1).Rotation=a end
        x.Activated:Connect(close)
        if shopping then
            local cash=owner:GetAttribute("Cash")
            local accent=choice==1 and "60DBFF" or choice==2 and "FFB442" or mint
            local base=choice==1 and "2463BE" or choice==2 and "C65424" or "137451"
            local crate=crates[choice]
            local function btn(name,text,x,y,bw,bh,col,fn)
                local a=block(panel,name,x,y,bw,bh,col,9,true)
                label(a,"Text",text,0,0,bw,bh,15,white,true,true)
                a.Activated:Connect(fn)
                return a
            end
            local walletBox=block(panel,"Wallet",w-206,19,135,36,"0B1323",10)
            border(walletBox,"304565")
            block(walletBox,"Coin",13,10,16,16,"FFCC55",9)
            label(walletBox,"Amount",cash and "$"..cash or "Loading",33,0,98,36,17,"FFDF89",true,true)
            if roll then
                local current=roll
                local mid=math.floor(h*.5)
                label(panel,"Opening",string.upper(crate.name).."   /   OPENING",0,mid-157,w,30,18,accent,true,true)
                local window=block(panel,"Reel",16,mid-102,w-32,204,"070F1D",10)
                window.ClipsDescendants=true
                local lane=block(window,"Strip",0,12,4400,180,"070F1D")
                local stride=146
                for i,it in current.items do prizeCard(lane,it,(i-1)*stride,0,136,180) end
                block(panel,"Line",w/2-1,mid-106,2,212,"FFDE72").BackgroundTransparency=.35
                for _,dy in {-103,103} do
                    block(panel,"Pointer",w/2-9,mid+dy-9,18,18,"FFE084",3).Rotation=45
                end
                btn("Skip","Skip",w/2-58,mid+129,116,38,"283650",function() roll=nil draw() end)
                task.spawn(function()
                    local last=0
                    while lane.Parent and roll==current and bag.Visible do
                        local t=math.min(1,(os.clock()-current.start)/4.3)
                        local pos=2+22*(1-(1-t)^3)
                        lane.Position=UDim2.fromOffset((w-32)/2-68-pos*stride,12)
                        local click=math.floor(pos+.5)
                        if click~=last then rollSound(1.8,.035) last=click end
                        if t>=1 then
                            task.wait(.38)
                            if lane.Parent and roll==current then roll=nil rollSound(1.1,.15) draw() end
                            return
                        end
                        game:GetService("RunService").RenderStepped:Wait()
                    end
                end)
                return
            end
            if prize then
                local color=rarity[prize[3]]
                local center=h*.5-19
                local hero=block(panel,"Prize",20,77,w-40,h-157,white,14)
                gradient(hero,"283958","0A1224",65)
                border(hero,color)
                local cy=(h-157)/2-16
                for i=1,12 do
                    local angle=math.pi*i/6
                    local shard=block(hero,"Ray",(w-40)/2+96*math.cos(angle)-2,cy+96*math.sin(angle)-8,4,16,color,2)
                    shard.Rotation=i*30+90
                end
                local hand=gloveArt(hero,(w-40)/2,cy,.35,prize[5],prize[6])
                tween:Create(hand.UIScale,TweenInfo.new(.42,Enum.EasingStyle.Back),{Scale=1.65}):Play()
                label(hero,"Grade",string.upper(prize[3]).."   /   "..(rebate>0 and "DUPLICATE  +$"..rebate or "NEW GLOVE"),0,9,w-40,27,15,color,true,true)
                label(hero,"PrizeName",prize[2],0,h-211,w-40,44,30,white,true,true)
                btn("Back","Back to crates",20,h-64,w*.45,46,"283957",function() prize=nil draw() end)
                btn("Collect","View inventory",w*.5+4,h-64,w*.5-24,46,blue,function()
                    shopping=false selected=1 page=1
                    local n=(owner:GetAttribute("AdminItems") or owner:GetAttribute("Owns_Nova")) and 1 or 0
                    if owner:GetAttribute("Owns_Mitten") then n+=1 end
                    for _,group in crates do for _,it in group.items do
                        if owner:GetAttribute("Owns_"..it[1]) then n+=1 end
                        if it[1]==prize[1] then page=math.ceil(math.max(1,n)/2) end
                    end end
                    prize=nil draw()
                end)
                return
            end
            local tw=(w-56)/3
            for i,name in {"Frost","Voltage","Free gift"} do
                local tab=btn("Crate"..i,name,20+(i-1)*(tw+8),73,tw,41,i==choice and base or "1C2941",function()
                    if not pending then choice=i draw() end
                end)
                if i==choice then border(tab,accent) end
            end
            local left=compact and w-40 or 289
            local hero=block(panel,"Showcase",20,128,left,compact and 180 or 244,white,12)
            gradient(hero,base,"101C34",63)
            border(hero,accent)
            local center=compact and 86 or left/2
            for i=1,3 do
                local line=block(hero,"Flare",center-90+i*37,compact and 19 or 46,21,compact and 127 or 142,accent,3)
                line.Rotation=25 line.BackgroundTransparency=.79
            end
            if crate then crateArt(hero,center,compact and 85 or 96,compact and 1.40 or 1.72,accent,base,"0"..choice)
            elseif not preview(hero,center,compact and 85 or 99,compact and 142 or 152) then gloveArt(hero,center,compact and 85 or 111,1.45,"E82745","36EEAD") end
            local tx=compact and 171 or 0
            label(hero,"Series",crate and "SERIES  0"..choice or "WINTER",tx,compact and 42 or 180,left-tx,19,12,accent,true,true)
            label(hero,"Name",crate and crate.name.." Crate" or "Peppermint",tx,compact and 67 or 201,left-tx,31,compact and 18 or 24,white,true,true)
            local x0=compact and 20 or 326
            local y0=compact and 319 or 128
            local bw=w-x0-20
            if not crate then
                local got=owner:GetAttribute("Owns_Mitten")
                label(panel,"Gift","Winter collection",x0,y0+28,bw,40,22,mint,true,true)
                label(panel,"Note","Free to claim. Yours to keep.",x0+12,y0+80,bw-24,54,15,muted,false,true)
                btn("Collect",got and "View inventory" or "Claim free",x0,y0+152,bw,48,blue,function()
                    if got then shopping=false selected=1 page=1 draw() else shared.Equip:FireServer("ClaimMitten") end
                end)
                return
            end
            label(panel,"Odds","POSSIBLE DROPS",x0,y0,bw,20,12,muted,true)
            label(panel,"Chance","ODDS",x0+bw-49,y0,49,20,12,muted,true,true)
            for j,it in crate.items do
                local row=block(panel,"Prize"..j,x0,y0+25+55*(j-1),bw,50,"1A2840",8)
                block(row,"Tier",0,6,4,38,rarity[it[3]],2)
                gloveArt(row,34,25,.47,it[5],it[6])
                label(row,"Name",it[2],66,4,bw-132,22,16,white,true)
                label(row,"Rarity",it[3],66,25,bw-132,20,13,rarity[it[3]],true)
                label(row,"Chance",it[4].."%",bw-64,0,61,50,17,white,true,true)
            end
            local ready=cash and cash>=crate.price and not pending
            local buy=btn("Open",pending and "Opening..." or "Open crate   •   $"..crate.price,20,h-76,compact and w-40 or left,49,ready and base or "304059",function()
                if not ready or pending then return end
                pending=true remote:FireServer(choice) draw()
                task.delay(6,function() if pending then pending=false draw() end end)
            end)
            if ready then border(buy,accent) end
            local hint=owner:GetAttribute("SaveError") and "Save unavailable" or "Duplicates refund $"..(crate.price/2)
            label(panel,"Refund",hint,compact and 20 or x0,compact and h-26 or h-76,compact and w-40 or bw,24,14,mint,true,compact)
            if not compact then label(panel,"Pay","1v1  $150 / $60    •    Practice  $75 / $30",x0,h-50,bw,20,13,muted,false) end
            return
        else
        local tw=(w-52)/3
        for i,name in categories do
            local chosen=selected==i
            local tab=block(panel,"Tab"..i,20+(i-1)*(tw+6),74,tw,42,chosen and blue or "1C2940",9,true)
            label(tab,"Label",name,0,0,tw,42,compact and 13 or 16,chosen and white or muted,true,true)
            tab.Activated:Connect(function() selected=i page=1 draw() end)
        end
        end
        local list={}
        for _,entry in items[selected] do
            if owner:GetAttribute("AdminItems") or owner:GetAttribute("Owns_"..entry[1]) then table.insert(list,entry) end
        end
        if selected==1 and owner:GetAttribute("Owns_Mitten") then table.insert(list,mitten) end
        local owned=#list>0
        if selected==1 then
            for _,crate in crates do for _,it in crate.items do
                if owner:GetAttribute("Owns_"..it[1]) then table.insert(list,{it[1],it[2],it[3],"213450",it[5],it[6]}) end
            end end
            owned=#list>0
            local pages=math.ceil(#list/2)
            if pages>1 then
                local y=h-45
                label(panel,"Page",page.." / "..pages,0,y,w,34,15,muted,true,true)
                for _,dir in {-1,1} do
                    local a=block(panel,dir==1 and "Next" or "Previous",w/2+dir*88-34,y,68,34,"263754",8,true)
                    label(a,"Text",dir==1 and "Next" or "Prev",0,0,68,34,14,white,true,true)
                    a.Activated:Connect(function() page=(page-1+dir)%pages+1 draw() end)
                end
                list={list[page*2-1],list[page*2]}
            end
        end
        if not owned then
            local defaults={"Bare Hands","Classic Knockout","Classic Slap"}
            local descriptions={"Fight with your avatar's own hands.","Send your opponent tumbling on the final hit.","The original slap impact sound."}
            local card=block(panel,"Starter",20,134,w-40,rh,"1B2941",13)
            border(card,"329C92")
            label(card,"Name",defaults[selected],18,12,w-76,26,19,white,true)
            label(card,"Description",descriptions[selected],18,39,w-76,31,14,muted,false)
            label(card,"State","✓  Equipped",18,73,w-76,21,14,mint,true)
            return
        end
        for i,item in list do
            local on=shopping and owner:GetAttribute("Owns_Mitten") or owner:GetAttribute("Gear_"..item[1])
            local row=block(panel,item[1],20,134+(i-1)*(rh+10),w-40,rh,"1B2941",13)
            border(row,on and "329C92" or "2B3B57")
            icon(row,item)
            local textWidth=w-(compact and 160 or 301)
            label(row,"Name",item[2],104,13,textWidth,30,compact and 17 or 21,white,true)
            label(row,"Description",item[3],104,42,textWidth,45,compact and 13 or 15,muted,false)
            local bw=compact and w-64 or 124
            local action=block(row,"Equip",compact and 12 or w-180,compact and 96 or 29,bw,compact and 39 or 44,on and "103F42" or blue,9,true)
            label(action,"State",shopping and (on and "View item" or "Claim free") or on and "✓  Equipped" or "Equip",0,0,bw,compact and 39 or 44,15,on and mint or white,true,true)
            action.Activated:Connect(function() if shopping and on then shopping=false selected=1 draw() else shared.Equip:FireServer(shopping and "ClaimMitten" or item[1]) end end)
        end
        if #list==1 and selected~=2 and not list[1][6] then
            label(panel,"Hint",shopping and "Free to claim. Yours to keep." or list[1]==mitten and "Winter collection" or selected==1 and "Cosmic Snap also equips this glove." or "Equip to preview the sound.",22,145+rh,w-44,36,14,muted,false,true)
        end
    end
    remote.OnClientEvent:Connect(function(kind,value,refund)
        if kind=="Drop" then
            pending=false
            for i,crate in crates do for _,it in crate.items do
                if it[1]==value then choice=i prize={it[1],it[2],it[3],"213450",it[5],it[6]} rebate=refund if shopping and bag.Visible then spin(crate,value) end end
            end end
        else
            if kind=="Error" then pending=false end
            toast.Text=kind=="Reward" and "Fight reward   +$"..value or value
            toast.Visible=true
            task.delay(3,function() toast.Visible=false end)
        end
        draw()
    end)
    toggle.Visible=true
    owner.AttributeChanged:Connect(function(key)
        if key=="AdminItems" or key=="Owns_Fahh" then
            if not gui.Match.Visible then toggle.Visible=true end
        end
        if key=="Cash" then balance() end
        if key=="Cash" or key:sub(1,5)=="Owns_" or key=="Owns_Mitten" or key:sub(1,5)=="Gear_" or key=="AdminItems" or key=="Owns_Fahh" then task.defer(draw) end
    end)
    toggle:GetPropertyChangedSignal("Visible"):Connect(function() shop.Visible=toggle.Visible end)
    shop.Activated:Connect(function() shopping=true roll=nil prize=nil page=1 selected=1 bag.Visible=true draw() end)
    toggle.Activated:Connect(function()
        shopping=false
        selected=1 page=1
        bag.Visible=true draw()
    end)
    bag.Activated:Connect(close)
    bag:GetPropertyChangedSignal("AbsoluteSize"):Connect(draw)
    bag:GetPropertyChangedSignal("Visible"):Connect(function() gui.Lobby.Visible=not bag.Visible and not gui.Match.Visible end)
    return bag,toggle
end
