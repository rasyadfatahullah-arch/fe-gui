--[[
    JIYYAD TOOLS - gui2026.lua
    Roblox GUI script. Tema gelap / terang / liquid glass.
    Taruh di executor, lalu Execute.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")

-- ===== GUI DASAR =====
local gui = Instance.new("ScreenGui")
gui.Name = "JIYYAD_TOOLS"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 680)
frame.Position = UDim2.new(0, 20, 0, 40)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 34)
title.Text = "JIYYAD TOOLS"
title.TextColor3 = Color3.fromRGB(0, 255, 150)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.BorderSizePixel = 0
title.Parent = frame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 14)
titleCorner.Parent = title

-- ===== TEMA =====
local themes = {
    gelap = {
        frame = Color3.fromRGB(15, 15, 15),
        title = Color3.fromRGB(30, 30, 30),
        btn = Color3.fromRGB(35, 35, 35),
        text = Color3.fromRGB(255, 255, 255),
        accent = Color3.fromRGB(0, 255, 150),
        transparency = 0,
    },
    terang = {
        frame = Color3.fromRGB(240, 240, 240),
        title = Color3.fromRGB(220, 220, 220),
        btn = Color3.fromRGB(200, 200, 200),
        text = Color3.fromRGB(20, 20, 20),
        accent = Color3.fromRGB(0, 150, 255),
        transparency = 0,
    },
    liquid = {
        frame = Color3.fromRGB(180, 220, 255),
        title = Color3.fromRGB(150, 200, 255),
        btn = Color3.fromRGB(200, 230, 255),
        text = Color3.fromRGB(10, 30, 60),
        accent = Color3.fromRGB(0, 200, 255),
        transparency = 0.35,
    },
}

local currentTheme = "gelap"
local buttons = {}
local themeButtons = {}

-- panel fly (dideklarasi dulu biar bisa dipakai applyTheme)
local flySpeed = 1
local flySpeedLabel
local flyPanel

local function applyTheme(name)
    local t = themes[name]
    if not t then
        return
    end
    currentTheme = name

    frame.BackgroundColor3 = t.frame
    frame.BackgroundTransparency = t.transparency
    title.BackgroundColor3 = t.title
    title.BackgroundTransparency = t.transparency
    title.TextColor3 = t.accent

    for _, b in pairs(buttons) do
        b.BackgroundColor3 = t.btn
        b.BackgroundTransparency = t.transparency
        b.TextColor3 = t.text
    end
    for _, b in pairs(themeButtons) do
        b.BackgroundColor3 = t.btn
        b.BackgroundTransparency = t.transparency
        b.TextColor3 = t.text
    end
    if flyPanel then
        flyPanel.BackgroundColor3 = t.btn
        flyPanel.BackgroundTransparency = t.transparency
    end
    if flySpeedLabel then
        flySpeedLabel.BackgroundColor3 = t.btn
        flySpeedLabel.BackgroundTransparency = t.transparency
        flySpeedLabel.TextColor3 = t.accent
    end
end

local function makeBtn(text, y, callback, isTheme)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -12, 0, 26)
    btn.Position = UDim2.new(0, 6, 0, y)
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = true
    btn.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn

    btn.MouseButton1Click:Connect(callback)
    if isTheme then
        table.insert(themeButtons, btn)
    else
        table.insert(buttons, btn)
    end
    return btn
end

-- ===== TOMBOL TEMA =====
makeBtn("Tema Gelap", 38, function()
    applyTheme("gelap")
end, true)
makeBtn("Tema Terang", 66, function()
    applyTheme("terang")
end, true)
makeBtn("Tema Liquid Glass", 94, function()
    applyTheme("liquid")
end, true)

-- ===== FLY =====
local function createFlyPanel()
    if flyPanel then
        flyPanel:Destroy()
    end

    flyPanel = Instance.new("Frame")
    flyPanel.Size = UDim2.new(1, -12, 0, 30)
    flyPanel.Position = UDim2.new(0, 6, 0, 140)
    flyPanel.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    flyPanel.BackgroundTransparency = themes[currentTheme].transparency
    flyPanel.BorderSizePixel = 0
    flyPanel.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = flyPanel

    local minus = Instance.new("TextButton")
    minus.Size = UDim2.new(0, 26, 1, 0)
    minus.Text = "<"
    minus.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    minus.BackgroundTransparency = themes[currentTheme].transparency
    minus.TextColor3 = Color3.fromRGB(255, 255, 255)
    minus.Font = Enum.Font.GothamBold
    minus.BorderSizePixel = 0
    minus.Parent = flyPanel

    flySpeedLabel = Instance.new("TextLabel")
    flySpeedLabel.Size = UDim2.new(1, -60, 1, 0)
    flySpeedLabel.Position = UDim2.new(0, 30, 0, 0)
    flySpeedLabel.Text = "Fly Speed: " .. flySpeed
    flySpeedLabel.BackgroundColor3 = themes[currentTheme].btn
    flySpeedLabel.BackgroundTransparency = themes[currentTheme].transparency
    flySpeedLabel.TextColor3 = themes[currentTheme].accent
    flySpeedLabel.Font = Enum.Font.Gotham
    flySpeedLabel.TextSize = 12
    flySpeedLabel.BorderSizePixel = 0
    flySpeedLabel.Parent = flyPanel

    local plus = Instance.new("TextButton")
    plus.Size = UDim2.new(0, 26, 1, 0)
    plus.Position = UDim2.new(1, -26, 0, 0)
    plus.Text = ">"
    plus.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    plus.BackgroundTransparency = themes[currentTheme].transparency
    plus.TextColor3 = Color3.fromRGB(255, 255, 255)
    plus.Font = Enum.Font.GothamBold
    plus.BorderSizePixel = 0
    plus.Parent = flyPanel

    minus.MouseButton1Click:Connect(function()
        if flySpeed > 1 then
            flySpeed = flySpeed - 1
            flySpeedLabel.Text = "Fly Speed: " .. flySpeed
        end
    end)

    plus.MouseButton1Click:Connect(function()
        if flySpeed < 100 then
            flySpeed = flySpeed + 1
            flySpeedLabel.Text = "Fly Speed: " .. flySpeed
        end
    end)
end

local flying = false
local flyConn

makeBtn("Fly ON/OFF", 112, function()
    flying = not flying

    if flying then
        char = player.Character or char
        hrp = char:FindFirstChild("HumanoidRootPart") or hrp
        hum = char:FindFirstChild("Humanoid") or hum

        createFlyPanel()

        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlyBV"
        bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bv.Velocity = Vector3.zero
        bv.Parent = hrp

        flyConn = RunService.RenderStepped:Connect(function()
            if not flying or not hrp or not hum then
                return
            end
            bv.Velocity = Vector3.zero
            local move = hum.MoveDirection
            if move.Magnitude > 0 then
                hrp.CFrame = hrp.CFrame + move * (flySpeed * 0.1)
            end
        end)
    else
        if flyConn then
            flyConn:Disconnect()
            flyConn = nil
        end
        local bv = hrp and hrp:FindFirstChild("FlyBV")
        if bv then
            bv:Destroy()
        end
        if flyPanel then
            flyPanel:Destroy()
            flyPanel = nil
        end
        flySpeedLabel = nil
    end
end)

-- ===== SPEED =====
local speed = 16
makeBtn("Speed +10", 178, function()
    speed = speed + 10
    hum.WalkSpeed = speed
end)

-- ===== JUMP =====
makeBtn("Jump +50", 206, function()
    hum.UseJumpPower = true
    hum.JumpPower = 50
end)

-- ===== ESP =====
local espOn = false
local espHighlights = {}

local function clearEsp()
    for _, h in pairs(espHighlights) do
        if h then
            h:Destroy()
        end
    end
    espHighlights = {}
end

local function addEsp(target)
    if target == player or not target.Character then
        return
    end
    local old = target.Character:FindFirstChild("JIYYAD_ESP")
    if old then
        old:Destroy()
    end
    local hl = Instance.new("Highlight")
    hl.Name = "JIYYAD_ESP"
    hl.Adornee = target.Character
    hl.FillColor = Color3.fromRGB(255, 0, 0)
    hl.FillTransparency = 0.7
    hl.OutlineTransparency = 1
    hl.Parent = target.Character
    table.insert(espHighlights, hl)
end

makeBtn("ESP ON/OFF", 234, function()
    espOn = not espOn
    if espOn then
        for _, p in pairs(Players:GetPlayers()) do
            addEsp(p)
        end
    else
        clearEsp()
    end
end)

-- ===== TP RANDOM =====
makeBtn("TP to Random", 262, function()
    local target = nil
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            if not target or math.random(2) == 1 then
                target = p
            end
        end
    end
    if target then
        hrp.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
    end
end)

-- ===== INF JUMP =====
local infJump = false
local infJumpConn

makeBtn("Inf Jump ON/OFF", 290, function()
    infJump = not infJump

    if infJump then
        if infJumpConn then
            infJumpConn:Disconnect()
        end
        infJumpConn = hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
            if infJump then
                hum.JumpPower = 100
            end
        end)
    else
        if infJumpConn then
            infJumpConn:Disconnect()
            infJumpConn = nil
        end
    end
end)

-- ===== NOCLIP =====
local noclip = false
local noclipConn

makeBtn("Noclip ON/OFF", 318, function()
    noclip = not noclip

    if noclip then
        noclipConn = RunService.Stepped:Connect(function()
            if not noclip or not char then
                return
            end
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.CanCollide = false
                end
            end
        end)
    else
        if noclipConn then
            noclipConn:Disconnect()
            noclipConn = nil
        end
        if char then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.CanCollide = true
                end
            end
        end
    end
end)

-- ===== ANTI AFK =====
local antiAfkOn = false
local antiAfkConn

makeBtn("Anti AFK", 346, function()
    antiAfkOn = not antiAfkOn

    if antiAfkOn then
        if antiAfkConn then
            antiAfkConn:Disconnect()
        end
        antiAfkConn = player.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    else
        if antiAfkConn then
            antiAfkConn:Disconnect()
            antiAfkConn = nil
        end
    end
end)

-- ===== FULLBRIGHT =====
makeBtn("Fullbright", 374, function()
    Lighting.Brightness = 2
    Lighting.ClockTime = 12
    Lighting.FogEnd = 100000
    Lighting.GlobalShadows = false
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
end)

-- ===== BANG SCRIPT =====
local bangOn = false
local bangConn

makeBtn("Bang Script ON/OFF", 402, function()
    bangOn = not bangOn

    if bangOn then
        bangConn = RunService.RenderStepped:Connect(function()
            if not bangOn or not char then
                return
            end
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local th = p.Character:FindFirstChild("HumanoidRootPart")
                    local thu = p.Character:FindFirstChild("Humanoid")
                    if th and thu and (hrp.Position - th.Position).Magnitude < 15 then
                        hrp.CFrame = th.CFrame + Vector3.new(0, 2, 0)
                        thu.Health = 0
                    end
                end
            end
        end)
    else
        if bangConn then
            bangConn:Disconnect()
            bangConn = nil
        end
    end
end)

-- ===== KILL ALL =====
makeBtn("Kill All (Prison Life)", 430, function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            if h then
                h.Health = 0
            end
        end
    end
end)

-- ===== FREEZE ALL =====
local frozen = false

makeBtn("Freeze All ON/OFF", 458, function()
    frozen = not frozen
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            if h then
                if frozen then
                    h.WalkSpeed = 0
                    h.JumpPower = 0
                else
                    h.WalkSpeed = 16
                    h.JumpPower = 50
                end
            end
        end
    end
end)

-- ===== UNFREEZE ALL =====
makeBtn("Unfreeze All", 486, function()
    frozen = false
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            if h then
                h.WalkSpeed = 16
                h.JumpPower = 50
            end
        end
    end
end)

-- ===== BRING ALL =====
makeBtn("Bring All to Me", 514, function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then
                th.CFrame = hrp.CFrame + Vector3.new(0, 2, 0)
            end
        end
    end
end)

-- ===== ARREST ALL =====
makeBtn("Arrest All (PL)", 542, function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then
                th.CFrame = hrp.CFrame
            end
        end
    end
end)

-- ===== GOD MODE =====
local godOn = false
local godConn

makeBtn("God Mode ON/OFF", 570, function()
    godOn = not godOn

    if godOn then
        godConn = hum.HealthChanged:Connect(function()
            if godOn then
                hum.Health = hum.MaxHealth
            end
        end)
    else
        if godConn then
            godConn:Disconnect()
            godConn = nil
        end
    end
end)

-- ===== EXPLODE ALL =====
makeBtn("Explode All", 598, function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local th = p.Character:FindFirstChild("HumanoidRootPart")
            if th then
                local exp = Instance.new("Explosion")
                exp.Position = th.Position
                exp.BlastRadius = 10
                exp.BlastPressure = 50000
                exp.Parent = workspace
            end
        end
    end
end)

-- ===== INVISIBLE =====
local invisOn = false

makeBtn("Invisible ON/OFF", 626, function()
    invisOn = not invisOn
    if char then
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") or v:IsA("Decal") then
                v.Transparency = invisOn and 1 or 0
            end
        end
    end
end)

applyTheme("gelap")
