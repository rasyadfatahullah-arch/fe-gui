--[[ JIYYAD TOOLS - gui2026.lua
     update: animasi, fly bisa di-touch (naik/turun), status ON/OFF, ESP auto, aman respawn
     loadstring(game:HttpGet('https://raw.githubusercontent.com/rasyadfatahullah-arch/fe-gui/main/gui2026.lua'))() ]]
local P=game:GetService('Players')
local RS=game:GetService('RunService')
local LG=game:GetService('Lighting')
local UIS=game:GetService('UserInputService')
local TS=game:GetService('TweenService')
local VU=game:GetService('VirtualUser')
local plr=P.LocalPlayer
local pg=plr:WaitForChild('PlayerGui')

local char,hrp,hum
local function refresh()
    char=plr.Character
    if not char then return false end
    hrp=char:FindFirstChild('HumanoidRootPart')
    hum=char:FindFirstChild('Humanoid')
    return hrp~=nil and hum~=nil
end
refresh()
plr.CharacterAdded:Connect(function() task.wait(0.5) refresh() end)
local function safe(f)
    return function(...)
        local ok,e=pcall(f,...)
        if not ok then warn('[JIYYAD] '..tostring(e)) end
    end
end
local function new(cls,props,parent)
    local o=Instance.new(cls)
    for k,v in pairs(props) do o[k]=v end
    if parent then o.Parent=parent end
    return o
end

local old=pg:FindFirstChild('JIYYAD_TOOLS')
if old then old:Destroy() end
local gui=new('ScreenGui',{Name='JIYYAD_TOOLS',ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=999},pg)
local main=new('Frame',{Size=UDim2.new(0,246,0,560),Position=UDim2.new(0,18,0,60),BackgroundColor3=Color3.fromRGB(15,15,15),BackgroundTransparency=0.05,BorderSizePixel=0,Active=true,ClipsDescendants=true},gui)
new('UICorner',{CornerRadius=UDim.new(0,14)},main)
local stroke=new('UIStroke',{Color=Color3.fromRGB(45,45,45),Thickness=1,Transparency=0.5},main)
local head=new('Frame',{Size=UDim2.new(1,0,0,38),BackgroundColor3=Color3.fromRGB(28,28,28),BackgroundTransparency=0.05,BorderSizePixel=0},main)
new('UICorner',{CornerRadius=UDim.new(0,14)},head)
new('Frame',{Size=UDim2.new(1,0,0,14),Position=UDim2.new(0,0,1,-14),BackgroundColor3=Color3.fromRGB(28,28,28),BackgroundTransparency=0.05,BorderSizePixel=0},head)
local title=new('TextLabel',{Size=UDim2.new(1,-80,1,0),Position=UDim2.new(0,12,0,0),Text='JIYYAD TOOLS',TextColor3=Color3.fromRGB(0,255,150),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=2},head)
local closeB=new('TextButton',{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-32,0,6),Text='X',BackgroundColor3=Color3.fromRGB(200,45,45),TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=13,BorderSizePixel=0,AutoButtonColor=false,ZIndex=2},head)
new('UICorner',{CornerRadius=UDim.new(0,8)},closeB)
local minB=new('TextButton',{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-62,0,6),Text='-',BackgroundColor3=Color3.fromRGB(50,50,50),TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=15,BorderSizePixel=0,AutoButtonColor=false,ZIndex=2},head)
new('UICorner',{CornerRadius=UDim.new(0,8)},minB)
local content=new('ScrollingFrame',{Size=UDim2.new(1,-10,1,-44),Position=UDim2.new(0,5,0,42),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=Color3.fromRGB(70,70,70),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y},main)
new('UIListLayout',{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},content)
new('UIPadding',{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,10),PaddingLeft=UDim.new(0,3),PaddingRight=UDim.new(0,3)},content)
local ordN=0
local function ord() ordN=ordN+1 return ordN end

-- drag (mouse + touch)
local drag,dStart,sPos=false,nil,nil
head.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
        drag=true dStart=i.Position sPos=main.Position
        i.Changed:Connect(function()
            if i.UserInputState==Enum.UserInputState.End then drag=false end
        end)
    end
end)
head.InputChanged:Connect(function(i)
    if not drag then return end
    if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then
        local d=i.Position-dStart
        main.Position=UDim2.new(sPos.X.Scale,sPos.X.Offset+d.X,sPos.Y.Scale,sPos.Y.Offset+d.Y)
    end
end)

closeB.MouseButton1Click:Connect(safe(function() gui:Destroy() end))
local min=false
local full=UDim2.new(0,246,0,560)
minB.MouseButton1Click:Connect(safe(function()
    min=not min
    minB.Text=min and '+' or '-'
    TS:Create(main,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=min and UDim2.new(0,246,0,38) or full}):Play()
    content.Visible=not min
end))

-- tema
local themes={
    gelap={frame=Color3.fromRGB(15,15,15),header=Color3.fromRGB(28,28,28),btn=Color3.fromRGB(34,34,34),text=Color3.fromRGB(235,235,235),accent=Color3.fromRGB(0,255,150),stroke=Color3.fromRGB(45,45,45),trans=0.05},
    terang={frame=Color3.fromRGB(242,242,244),header=Color3.fromRGB(220,220,224),btn=Color3.fromRGB(206,206,212),text=Color3.fromRGB(20,20,20),accent=Color3.fromRGB(0,130,255),stroke=Color3.fromRGB(180,180,186),trans=0},
    liquid={frame=Color3.fromRGB(172,214,255),header=Color3.fromRGB(142,192,255),btn=Color3.fromRGB(202,230,255),text=Color3.fromRGB(8,28,58),accent=Color3.fromRGB(0,160,240),stroke=Color3.fromRGB(255,255,255),trans=0.35}
}
local cur='gelap'
local tBtns={}
local aBtns={}
local sLabels={}
local flyPanel,flyLabel

local function applyTheme(name)
    local t=themes[name]
    if not t then return end
    cur=name
    main.BackgroundColor3=t.frame main.BackgroundTransparency=t.trans
    head.BackgroundColor3=t.header head.BackgroundTransparency=t.trans
    title.TextColor3=t.accent stroke.Color=t.stroke
    for _,b in pairs(aBtns) do
        b.BackgroundColor3=t.btn b.BackgroundTransparency=t.trans
        if b:GetAttribute('Active') then b.TextColor3=t.accent else b.TextColor3=t.text end
    end
    for _,b in pairs(tBtns) do
        b.BackgroundColor3=t.btn b.BackgroundTransparency=t.trans b.TextColor3=t.text
    end
    for _,l in pairs(sLabels) do l.TextColor3=t.accent end
    if flyPanel then flyPanel.BackgroundColor3=t.btn flyPanel.BackgroundTransparency=t.trans end
    if flyLabel then flyLabel.BackgroundColor3=t.btn flyLabel.BackgroundTransparency=t.trans flyLabel.TextColor3=t.accent end
end

local function setActive(b,on)
    b:SetAttribute('Active',on)
    b.TextColor3=on and themes[cur].accent or themes[cur].text
end

local function makeBtn(text,cb,isTheme)
    local b=new('TextButton',{Size=UDim2.new(1,0,0,32),Text=text,BackgroundColor3=themes[cur].btn,BackgroundTransparency=themes[cur].trans,TextColor3=themes[cur].text,Font=Enum.Font.GothamMedium,TextSize=13,BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=ord()},content)
    new('UICorner',{CornerRadius=UDim.new(0,8)},b)
    local st=new('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Thickness=1},b)
    local down=TS:Create(b,TweenInfo.new(0.12),{TextSize=12})
    local up=TS:Create(b,TweenInfo.new(0.12),{TextSize=13})
    b.MouseButton1Down:Connect(function() down:Play() st.Transparency=0.55 end)
    b.MouseButton1Up:Connect(function() up:Play() st.Transparency=1 end)
    b.MouseLeave:Connect(function() st.Transparency=1 end)
    b.MouseButton1Click:Connect(safe(cb))
    if isTheme then table.insert(tBtns,b) else table.insert(aBtns,b) end
    return b
end

local function section(text)
    local l=new('TextLabel',{Size=UDim2.new(1,0,0,20),Text=text,BackgroundTransparency=1,TextColor3=themes[cur].accent,Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=ord()},content)
    table.insert(sLabels,l)
    return l
end

-- notif
local toast=new('TextLabel',{Size=UDim2.new(0,220,0,34),Position=UDim2.new(0.5,-110,1,-80),BackgroundColor3=Color3.fromRGB(20,20,20),BackgroundTransparency=1,TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=13,Text='',Visible=false,ZIndex=50},gui)
new('UICorner',{CornerRadius=UDim.new(0,10)},toast)
local function notify(text)
    toast.Text=text toast.TextColor3=themes[cur].accent
    toast.Visible=true toast.BackgroundTransparency=0.15
    toast.Position=UDim2.new(0.5,-110,1,-100)
    TS:Create(toast,TweenInfo.new(0.2),{Position=UDim2.new(0.5,-110,1,-80)}):Play()
    task.delay(1.4,function()
        if toast and toast.Parent then
            TS:Create(toast,TweenInfo.new(0.3),{Position=UDim2.new(0.5,-110,1,-60),BackgroundTransparency=1}):Play()
            task.wait(0.32)
            toast.Visible=false
        end
    end)
end

section('TEMA')
makeBtn('Gelap',function() applyTheme('gelap') notify('Tema gelap') end,true)
makeBtn('Terang',function() applyTheme('terang') notify('Tema terang') end,true)
makeBtn('Liquid Glass',function() applyTheme('liquid') notify('Tema liquid glass') end,true)

-- fly
local fly={on=false,speed=50,bv=nil,bg=nil,conn=nil,up=false,down=false}

local function buildFly()
    if flyPanel then flyPanel:Destroy() end
    flyPanel=new('Frame',{Size=UDim2.new(1,0,0,66),BackgroundColor3=themes[cur].btn,BackgroundTransparency=themes[cur].trans,BorderSizePixel=0,LayoutOrder=ord()},content)
    new('UICorner',{CornerRadius=UDim.new(0,8)},flyPanel)
    local row=new('Frame',{Size=UDim2.new(1,-8,0,28),Position=UDim2.new(0,4,0,3),BackgroundTransparency=1},flyPanel)
    local minus=new('TextButton',{Size=UDim2.new(0,30,1,0),Text='-5',BackgroundColor3=themes[cur].btn,TextColor3=themes[cur].text,Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0},row)
    new('UICorner',{CornerRadius=UDim.new(0,6)},minus)
    flyLabel=new('TextLabel',{Size=UDim2.new(1,-70,1,0),Position=UDim2.new(0,34,0,0),Text='Fly Speed: '..fly.speed,BackgroundColor3=themes[cur].btn,BackgroundTransparency=themes[cur].trans,TextColor3=themes[cur].accent,Font=Enum.Font.GothamMedium,TextSize=12,BorderSizePixel=0},row)
    new('UICorner',{CornerRadius=UDim.new(0,6)},flyLabel)
    local plus=new('TextButton',{Size=UDim2.new(0,34,1,0),Position=UDim2.new(1,-34,0,0),Text='+5',BackgroundColor3=themes[cur].btn,TextColor3=themes[cur].text,Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0},row)
    new('UICorner',{CornerRadius=UDim.new(0,6)},plus)
    minus.MouseButton1Click:Connect(safe(function()
        fly.speed=math.clamp(fly.speed-5,5,500)
        flyLabel.Text='Fly Speed: '..fly.speed
    end))
    plus.MouseButton1Click:Connect(safe(function()
        fly.speed=math.clamp(fly.speed+5,5,500)
        flyLabel.Text='Fly Speed: '..fly.speed
    end))
    local row2=new('Frame',{Size=UDim2.new(1,-8,0,28),Position=UDim2.new(0,4,0,34),BackgroundTransparency=1},flyPanel)
    local upB=new('TextButton',{Size=UDim2.new(0.5,-2,1,0),Text='NAIK',BackgroundColor3=themes[cur].btn,TextColor3=themes[cur].text,Font=Enum.Font.GothamBold,TextSize=13,BorderSizePixel=0},row2)
    new('UICorner',{CornerRadius=UDim.new(0,6)},upB)
    local downB=new('TextButton',{Size=UDim2.new(0.5,-2,1,0),Position=UDim2.new(0.5,2,0,0),Text='TURUN',BackgroundColor3=themes[cur].btn,TextColor3=themes[cur].text,Font=Enum.Font.GothamBold,TextSize=13,BorderSizePixel=0},row2)
    new('UICorner',{CornerRadius=UDim.new(0,6)},downB)
    upB.MouseButton1Down:Connect(function() fly.up=true end)
    upB.MouseButton1Up:Connect(function() fly.up=false end)
    upB.MouseLeave:Connect(function() fly.up=false end)
    downB.MouseButton1Down:Connect(function() fly.down=true end)
    downB.MouseButton1Up:Connect(function() fly.down=false end)
    downB.MouseLeave:Connect(function() fly.down=false end)
end

local function startFly()
    refresh()
    if not hrp or not hum then notify('Karakter belum siap') return false end
    fly.on=true
    for _,nm in ipairs({'FlyBV','FlyBG'}) do
        local o=hrp:FindFirstChild(nm)
        if o then o:Destroy() end
    end
    fly.bv=new('BodyVelocity',{Name='FlyBV',MaxForce=Vector3.new(1e9,1e9,1e9),Velocity=Vector3.zero},hrp)
    fly.bg=new('BodyGyro',{Name='FlyBG',MaxTorque=Vector3.new(1e9,1e9,1e9),P=10000,D=500,CFrame=hrp.CFrame},hrp)
    hum.PlatformStand=true
    buildFly()
    fly.conn=RS.RenderStepped:Connect(function()
        if not fly.on then return end
        if not hrp or not hrp.Parent or not fly.bv or not fly.bv.Parent then refresh() return end
        local cam=workspace.CurrentCamera
        local dir=Vector3.zero
        if hum and hum.MoveDirection.Magnitude>0 then dir=dir+(hum.MoveDirection*fly.speed) end
        if UIS:IsKeyDown(Enum.KeyCode.Space) or fly.up then dir=dir+Vector3.new(0,fly.speed,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.C) or fly.down then dir=dir-Vector3.new(0,fly.speed,0) end
        fly.bv.Velocity=dir
        if cam then fly.bg.CFrame=CFrame.new(hrp.Position,hrp.Position+cam.CFrame.LookVector) end
    end)
    return true
end

local function stopFly()
    fly.on=false fly.up=false fly.down=false
    if fly.conn then fly.conn:Disconnect() fly.conn=nil end
    if fly.bv then fly.bv:Destroy() fly.bv=nil end
    if fly.bg then fly.bg:Destroy() fly.bg=nil end
    if hrp then
        local a=hrp:FindFirstChild('FlyBV') if a then a:Destroy() end
        local b=hrp:FindFirstChild('FlyBG') if b then b:Destroy() end
    end
    if hum then hum.PlatformStand=false end
    if flyPanel then flyPanel:Destroy() flyPanel=nil flyLabel=nil end
end

section('GERAK')
local flyBtn
flyBtn=makeBtn('Fly: OFF',function()
    local on
    if fly.on then stopFly() on=false else on=startFly() end
    flyBtn.Text=on and 'Fly: ON' or 'Fly: OFF'
    setActive(flyBtn,on)
    notify(on and 'Fly aktif' or 'Fly mati')
end)

local walk=16
makeBtn('Speed +10',function()
    refresh()
    if not hum then return end
    walk=walk+10 hum.WalkSpeed=walk notify('Speed: '..walk)
end)
makeBtn('Speed Reset',function()
    refresh() walk=16
    if hum then hum.WalkSpeed=16 end
    notify('Speed normal')
end)

local jp=50
makeBtn('Jump +50',function()
    refresh()
    if not hum then return end
    jp=math.clamp(jp+50,50,500)
    hum.UseJumpPower=true hum.JumpPower=jp
    notify('Jump: '..jp)
end)

local infJump=false
local infConn
local infBtn
infBtn=makeBtn('Inf Jump: OFF',function()
    infJump=not infJump
    if infJump then
        if infConn then infConn:Disconnect() end
        infConn=UIS.JumpRequest:Connect(function()
            if infJump then
                refresh()
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    elseif infConn then
        infConn:Disconnect() infConn=nil
    end
    infBtn.Text=infJump and 'Inf Jump: ON' or 'Inf Jump: OFF'
    setActive(infBtn,infJump)
end)

local ncOn=false
local ncConn
local ncBtn
ncBtn=makeBtn('Noclip: OFF',function()
    ncOn=not ncOn
    if ncOn then
        if ncConn then ncConn:Disconnect() end
        ncConn=RS.Stepped:Connect(function()
            if not ncOn then return end
            refresh()
            if char then
                for _,v in pairs(char:GetDescendants()) do
                    if v:IsA('BasePart') and v.CanCollide then v.CanCollide=false end
                end
            end
        end)
    elseif ncConn then
        ncConn:Disconnect() ncConn=nil
    end
    ncBtn.Text=ncOn and 'Noclip: ON' or 'Noclip: OFF'
    setActive(ncBtn,ncOn)
end)

-- visual
section('VISUAL')

local function espClear(c)
    if not c then return end
    local hl=c:FindFirstChild('JIYYAD_ESP')
    if hl then hl:Destroy() end
end

local function espAdd(target)
    if target==plr or not target.Character then return end
    espClear(target.Character)
    new('Highlight',{Name='JIYYAD_ESP',Adornee=target.Character,FillColor=Color3.fromRGB(255,40,40),FillTransparency=0.65,OutlineColor=Color3.fromRGB(255,255,255),OutlineTransparency=0.4},target.Character)
end

local espOn=false
local espConns={}
local espBtn
espBtn=makeBtn('ESP: OFF',function()
    espOn=not espOn
    espBtn.Text=espOn and 'ESP: ON' or 'ESP: OFF'
    setActive(espBtn,espOn)
    if not espOn then
        for _,c in pairs(espConns) do if c and c.Disconnect then c:Disconnect() end end
        espConns={}
        for _,p in pairs(P:GetPlayers()) do espClear(p.Character) end
        return
    end
    for _,p in pairs(P:GetPlayers()) do
        espAdd(p)
        table.insert(espConns,p.CharacterAdded:Connect(function(c)
            task.wait(0.6)
            if espOn then espAdd(p) end
        end))
    end
    table.insert(espConns,P.PlayerAdded:Connect(function(p)
        task.wait(1)
        if espOn then espAdd(p) end
    end))
end)

local fbOn=false
local fbStore=nil
local fbBtn
fbBtn=makeBtn('Fullbright: OFF',function()
    fbOn=not fbOn
    fbBtn.Text=fbOn and 'Fullbright: ON' or 'Fullbright: OFF'
    setActive(fbBtn,fbOn)
    if fbOn then
        fbStore={Brightness=LG.Brightness,ClockTime=LG.ClockTime,Ambient=LG.Ambient,OutdoorAmbient=LG.OutdoorAmbient,FogEnd=LG.FogEnd}
        LG.Brightness=2 LG.ClockTime=12
        LG.Ambient=Color3.fromRGB(255,255,255)
        LG.OutdoorAmbient=Color3.fromRGB(255,255,255)
        LG.FogEnd=100000
    elseif fbStore then
        LG.Brightness=fbStore.Brightness LG.ClockTime=fbStore.ClockTime
        LG.Ambient=fbStore.Ambient LG.OutdoorAmbient=fbStore.OutdoorAmbient
        LG.FogEnd=fbStore.FogEnd
        fbStore=nil
    end
end)

local invisOn=false
local invisBtn

local function applyInvis(on)
    refresh()
    if not char then return end
    for _,v in pairs(char:GetDescendants()) do
        if (v:IsA('BasePart') or v:IsA('Decal')) and v.Name~='HumanoidRootPart' then
            v.Transparency=on and 1 or 0
        end
    end
end

invisBtn=makeBtn('Invisible: OFF',function()
    invisOn=not invisOn
    applyInvis(invisOn)
    invisBtn.Text=invisOn and 'Invisible: ON' or 'Invisible: OFF'
    setActive(invisBtn,invisOn)
end)

local godOn=false
local godConn
local godBtn

local function hookGod()
    if godConn then godConn:Disconnect() godConn=nil end
    refresh()
    if not hum then return end
    godConn=hum.HealthChanged:Connect(function()
        if godOn and hum and hum.Health<hum.MaxHealth then hum.Health=hum.MaxHealth end
    end)
end

godBtn=makeBtn('God Mode: OFF',function()
    godOn=not godOn
    godBtn.Text=godOn and 'God Mode: ON' or 'God Mode: OFF'
    setActive(godBtn,godOn)
    if godOn then
        hookGod()
        refresh()
        if hum then hum.Health=hum.MaxHealth end
    elseif godConn then
        godConn:Disconnect() godConn=nil
    end
end)

plr.CharacterAdded:Connect(function()
    task.wait(1)
    if godOn then hookGod() end
    if invisOn then applyInvis(true) end
    if fly.on then
        fly.on=false
        if flyPanel then flyPanel:Destroy() flyPanel=nil flyLabel=nil end
    end
end)

-- player
section('PLAYER')
makeBtn('TP to Random',function()
    refresh()
    if not hrp then return end
    local pool={}
    for _,p in pairs(P:GetPlayers()) do
        if p~=plr and p.Character and p.Character:FindFirstChild('HumanoidRootPart') then table.insert(pool,p) end
    end
    if #pool==0 then notify('Tidak ada player lain') return end
    local t=pool[math.random(1,#pool)]
    local th=t.Character:FindFirstChild('HumanoidRootPart')
    if th then hrp.CFrame=th.CFrame+Vector3.new(0,3,0) notify('TP ke '..t.Name) end
end)

makeBtn('Bring All to Me',function()
    refresh()
    if not hrp then return end
    for _,p in pairs(P:GetPlayers()) do
        if p~=plr and p.Character then
            local th=p.Character:FindFirstChild('HumanoidRootPart')
            if th then th.CFrame=hrp.CFrame+Vector3.new(0,2,0) end
        end
    end
    notify('Semua dibawa')
end)

makeBtn('Kill All',function()
    for _,p in pairs(P:GetPlayers()) do
        if p~=plr and p.Character then
            local h=p.Character:FindFirstChild('Humanoid')
            if h then h.Health=0 end
        end
    end
    notify('Kill all')
end)

local frozen=false
local freezeBtn
freezeBtn=makeBtn('Freeze All: OFF',function()
    frozen=not frozen
    for _,p in pairs(P:GetPlayers()) do
        if p~=plr and p.Character then
            local h=p.Character:FindFirstChild('Humanoid')
            if h then
                if frozen then h.WalkSpeed=0 h.JumpPower=0 else h.WalkSpeed=16 h.JumpPower=50 end
            end
        end
    end
    freezeBtn.Text=frozen and 'Freeze All: ON' or 'Freeze All: OFF'
    setActive(freezeBtn,frozen)
end)

makeBtn('Unfreeze All',function()
    frozen=false
    freezeBtn.Text='Freeze All: OFF'
    setActive(freezeBtn,false)
    for _,p in pairs(P:GetPlayers()) do
        if p~=plr and p.Character then
            local h=p.Character:FindFirstChild('Humanoid')
            if h then h.WalkSpeed=16 h.JumpPower=50 end
        end
    end
    notify('Semua bebas')
end)

makeBtn('Explode All',function()
    for _,p in pairs(P:GetPlayers()) do
        if p~=plr and p.Character then
            local th=p.Character:FindFirstChild('HumanoidRootPart')
            if th then
                new('Explosion',{Position=th.Position,BlastRadius=10,BlastPressure=50000,DestroyJointRadiusPercent=0},workspace)
            end
        end
    end
    notify('Explode all')
end)

-- combat
section('COMBAT')
local auraOn=false
local auraConn
local auraBtn
auraBtn=makeBtn('Kill Aura: OFF',function()
    auraOn=not auraOn
    auraBtn.Text=auraOn and 'Kill Aura: ON' or 'Kill Aura: OFF'
    setActive(auraBtn,auraOn)
    if auraOn then
        if auraConn then auraConn:Disconnect() end
        auraConn=RS.Heartbeat:Connect(function()
            if not auraOn then return end
            if not hrp or not hrp.Parent then refresh() return end
            for _,p in pairs(P:GetPlayers()) do
                if p~=plr and p.Character then
                    local th=p.Character:FindFirstChild('HumanoidRootPart')
                    local thu=p.Character:FindFirstChild('Humanoid')
                    if th and thu and thu.Health>0 and (hrp.Position-th.Position).Magnitude<14 then
                        thu.Health=0
                    end
                end
            end
        end)
    elseif auraConn then
        auraConn:Disconnect() auraConn=nil
    end
end)

local afkOn=false
local afkConn
local afkBtn
afkBtn=makeBtn('Anti AFK: OFF',function()
    afkOn=not afkOn
    afkBtn.Text=afkOn and 'Anti AFK: ON' or 'Anti AFK: OFF'
    setActive(afkBtn,afkOn)
    if afkOn then
        if afkConn then afkConn:Disconnect() end
        afkConn=plr.Idled:Connect(function()
            if not afkOn then return end
            VU:CaptureController()
            VU:ClickButton2(Vector2.new())
        end)
    elseif afkConn then
        afkConn:Disconnect() afkConn=nil
    end
end)

applyTheme('gelap')
notify('JIYYAD TOOLS loaded')
