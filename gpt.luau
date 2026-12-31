
--==================================================
-- XNHAU HUB | PREMIUM V3.0
-- Developer: XNHAU
-- Roblox Luau UI Framework
--==================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local CONFIG = {
    Logo = "rbxassetid://103851320315196",
    Speed = 16,
    Jump = 50,
    Rain = true,
    LowGraphics = false,
    Theme = "Midnight"
}

-- Cleanup previous instance
local old = PlayerGui:FindFirstChild("XNHAU_HUB")
if old then old:Destroy() end

-- Theme
local C = {
    Background = Color3.fromRGB(12, 15, 25),
    Surface = Color3.fromRGB(23, 29, 44),
    Accent = Color3.fromRGB(65, 165, 255),
    Text = Color3.fromRGB(240, 245, 255),
    Muted = Color3.fromRGB(140, 155, 180)
}

-- Utility
local function corner(obj, radius)
    local u = Instance.new("UICorner")
    u.CornerRadius = UDim.new(0, radius)
    u.Parent = obj
    return u
end

local function stroke(obj, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0
    s.Thickness = 1
    s.Parent = obj
    return s
end

local function tween(obj, properties, duration)
    TweenService:Create(
        obj,
        TweenInfo.new(duration or .2, Enum.EasingStyle.Quart),
        properties
    ):Play()
end

-- Main GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "XNHAU_HUB"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999
GUI.Parent = PlayerGui

-- Blur
local Blur = Instance.new("BlurEffect")
Blur.Name = "XNHAU_Blur"
Blur.Size = 0
Blur.Parent = Lighting

-- Floating button
local Toggle = Instance.new("ImageButton")
Toggle.Name = "FloatingLogo"
Toggle.Size = UDim2.fromOffset(58, 58)
Toggle.Position = UDim2.new(0, 20, .4, 0)
Toggle.BackgroundColor3 = C.Background
Toggle.Image = CONFIG.Logo
Toggle.Parent = GUI
corner(Toggle, 18)
stroke(Toggle, C.Accent)

-- Main window
local Main = Instance.new("Frame")
Main.Name = "MainWindow"
Main.Size = UDim2.fromOffset(570, 420)
Main.Position = UDim2.new(.5, -285, .5, -210)
Main.BackgroundColor3 = C.Background
Main.BackgroundTransparency = .12
Main.Parent = GUI
corner(Main, 16)
stroke(Main, C.Accent, .35)

-- Scale support
local Scale = Instance.new("UIScale")
Scale.Scale = UIS.TouchEnabled and .78 or 1
Scale.Parent = Main

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 70)
Header.BackgroundTransparency = 1
Header.Parent = Main

local Logo = Instance.new("ImageLabel")
Logo.Size = UDim2.fromOffset(45, 45)
Logo.Position = UDim2.fromOffset(16, 12)
Logo.BackgroundTransparency = 1
Logo.Image = CONFIG.Logo
Logo.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.fromOffset(240, 30)
Title.Position = UDim2.fromOffset(70, 10)
Title.BackgroundTransparency = 1
Title.Text = "XNHAU HUB"
Title.TextColor3 = C.Text
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 23
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Version = Instance.new("TextLabel")
Version.Size = UDim2.fromOffset(200, 20)
Version.Position = UDim2.fromOffset(72, 38)
Version.BackgroundTransparency = 1
Version.Text = "PREMIUM EDITION  •  V3.0"
Version.TextColor3 = C.Accent
Version.Font = Enum.Font.GothamMedium
Version.TextSize = 10
Version.TextXAlignment = Enum.TextXAlignment.Left
Version.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 35)
Close.Position = UDim2.new(1, -48, 0, 16)
Close.Text = "×"
Close.TextSize = 25
Close.TextColor3 = C.Text
Close.BackgroundColor3 = C.Surface
Close.Parent = Header
corner(Close, 9)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 135, 1, -85)
Sidebar.Position = UDim2.fromOffset(10, 75)
Sidebar.BackgroundColor3 = C.Surface
Sidebar.BackgroundTransparency = .2
Sidebar.Parent = Main
corner(Sidebar, 12)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 7)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 12)
SidePadding.Parent = Sidebar

-- Content
local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -165, 1, -90)
Content.Position = UDim2.fromOffset(155, 80)
Content.BackgroundColor3 = C.Surface
Content.BackgroundTransparency = .3
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.Parent = Main
corner(Content, 12)

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 9)
ContentLayout.Parent = Content

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 12)
Padding.PaddingLeft = UDim.new(0, 12)
Padding.PaddingRight = UDim.new(0, 12)
Padding.Parent = Content

-- Notifications
local function notify(message)
    local N = Instance.new("TextLabel")
    N.Size = UDim2.fromOffset(260, 45)
    N.Position = UDim2.new(1, -280, 1, -65)
    N.BackgroundColor3 = C.Surface
    N.TextColor3 = C.Text
    N.Text = message
    N.Font = Enum.Font.GothamMedium
    N.TextSize = 12
    N.Parent = GUI
    corner(N, 9)
    stroke(N, C.Accent)

    task.delay(2.5, function()
        if N.Parent then
            tween(N, {BackgroundTransparency = 1, TextTransparency = 1})
            task.wait(.25)
            N:Destroy()
        end
    end)
end

-- Content helpers
local function clear()
    for _, child in ipairs(Content:GetChildren()) do
        if child:IsA("GuiObject") and child ~= ContentLayout
        and child ~= Padding then
            child:Destroy()
        end
    end
end

local function heading(text)
    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, -5, 0, 30)
    L.BackgroundTransparency = 1
    L.Text = text
    L.TextColor3 = C.Accent
    L.TextSize = 14
    L.Font = Enum.Font.GothamBold
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.Parent = Content
end

local function button(text, callback)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -5, 0, 42)
    B.BackgroundColor3 = C.Background
    B.BackgroundTransparency = .1
    B.Text = text
    B.TextColor3 = C.Text
    B.TextSize = 12
    B.Font = Enum.Font.GothamSemibold
    B.Parent = Content
    corner(B, 9)

    B.MouseButton1Click:Connect(callback)

    B.MouseEnter:Connect(function()
        tween(B, {BackgroundColor3 = C.Accent})
    end)

    B.MouseLeave:Connect(function()
        tween(B, {BackgroundColor3 = C.Background})
    end)

    return B
end

local function slider(name, minimum, maximum, default, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -5, 0, 65)
    Frame.BackgroundColor3 = C.Background
    Frame.Parent = Content
    corner(Frame, 9)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -20, 0, 27)
    Label.Position = UDim2.fromOffset(10, 3)
    Label.BackgroundTransparency = 1
    Label.TextColor3 = C.Text
    Label.Text = name .. ": " .. default
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, -20, 0, 8)
    Bar.Position = UDim2.fromOffset(10, 43)
    Bar.BackgroundColor3 = Color3.fromRGB(50, 60, 80)
    Bar.Text = ""
    Bar.Parent = Frame
    corner(Bar, 10)

    local Fill = Instance.new("Frame")
    Fill.BackgroundColor3 = C.Accent
    Fill.Size = UDim2.fromScale(
        (default - minimum) / (maximum - minimum), 1
    )
    Fill.Parent = Bar
    corner(Fill, 10)

    local dragging = false

    local function update(x)
        local alpha = math.clamp(
            (x - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X,
            0, 1
        )

        local value = math.floor(
            minimum + alpha * (maximum - minimum)
        )

        Fill.Size = UDim2.fromScale(alpha, 1)
        Label.Text = name .. ": " .. value
        callback(value)
    end

    Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input.Position.X)
        end
    end)

    local moveConnection = UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            update(input.Position.X)
        end
    end)

    local endConnection = UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    return Frame
end

-- Character binding
local Humanoid

local function bindCharacter(character)
    Humanoid = character:WaitForChild("Humanoid")
    Humanoid.WalkSpeed = CONFIG.Speed
    Humanoid.UseJumpPower = true
    Humanoid.JumpPower = CONFIG.Jump
end

if Player.Character then
    task.spawn(bindCharacter, Player.Character)
end

Player.CharacterAdded:Connect(bindCharacter)

-- Pages
local function movementPage()
    clear()
    heading("MOVEMENT SETTINGS")

    slider("WALK SPEED", 16, 100, CONFIG.Speed, function(value)
        CONFIG.Speed = value
        if Humanoid and Humanoid.Parent then
            Humanoid.WalkSpeed = value
        end
    end)

    slider("JUMP POWER", 50, 150, CONFIG.Jump, function(value)
        CONFIG.Jump = value
        if Humanoid and Humanoid.Parent then
            Humanoid.UseJumpPower = true
            Humanoid.JumpPower = value
        end
    end)

    button("RESET MOVEMENT", function()
        CONFIG.Speed = 16
        CONFIG.Jump = 50

        if Humanoid and Humanoid.Parent then
            Humanoid.WalkSpeed = 16
            Humanoid.JumpPower = 50
        end

        notify("Movement reset.")
        movementPage()
    end)
end

local function performancePage()
    clear()
    heading("PERFORMANCE")

    button("TOGGLE LOW GRAPHICS", function()
        CONFIG.LowGraphics = not CONFIG.LowGraphics

        Lighting.GlobalShadows = not CONFIG.LowGraphics
        Lighting.EnvironmentDiffuseScale =
            CONFIG.LowGraphics and 0 or 1
        Lighting.EnvironmentSpecularScale =
            CONFIG.LowGraphics and 0 or 1

        notify(CONFIG.LowGraphics and
            "Low graphics enabled" or "Graphics restored")
    end)

    button("RESTORE GRAPHICS", function()
        CONFIG.LowGraphics = false
        Lighting.GlobalShadows = true
        Lighting.EnvironmentDiffuseScale = 1
        Lighting.EnvironmentSpecularScale = 1
        notify("Graphics restored")
    end)
end

local function visualPage()
    clear()
    heading("VISUAL SETTINGS")

    button("RAIN EFFECT: ON / OFF", function()
        CONFIG.Rain = not CONFIG.Rain
        notify(CONFIG.Rain and "Rain enabled" or "Rain disabled")
    end)

    heading("VISUAL EFFECTS")
    button("REMOVE BLUR", function()
        for _, effect in ipairs(Lighting:GetChildren()) do
            if effect:IsA("BlurEffect") then
                effect.Enabled = false
            end
        end
        notify("Blur disabled")
    end)
end

local function travelPage()
    clear()
    heading("NAVIGATION")

    button("ISLAND WAYPOINT SYSTEM", function()
        notify("Island waypoint module not connected")
    end)

    button("SEA INFORMATION", function()
        notify("Sea information requires game-specific data")
    end)

    button("NAVIGATION SETTINGS", function()
        notify("Navigation settings opened")
    end)
end

local function infoPage()
    clear()
    heading("XNHAU HUB INFORMATION")

    button("VERSION 3.0", function()
        notify("You are using XNHAU HUB V3.0")
    end)

    button("LOGO ID", function()
        notify("103851320315196")
    end)

    button("CLOSE MENU", function()
        Main.Visible = false
    end)
end

-- Sidebar tabs
local pages = {
    {"MOVEMENT", movementPage},
    {"PERFORMANCE", performancePage},
    {"VISUALS", visualPage},
    {"NAVIGATION", travelPage},
    {"ABOUT", infoPage}
}

for _, data in ipairs(pages) do
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -12, 0, 38)
    B.BackgroundColor3 = C.Background
    B.Text = data[1]
    B.TextColor3 = C.Text
    B.Font = Enum.Font.GothamBold
    B.TextSize = 10
    B.Parent = Sidebar
    corner(B, 8)

    B.MouseButton1Click:Connect(data[2])
end

-- Window dragging
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Toggle
Toggle.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible

    tween(Blur, {
        Size = Main.Visible and 8 or 0
    }, .2)
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    tween(Blur, {Size = 0})
end)

-- Cleanup
GUI.Destroying:Connect(function()
    if Blur and Blur.Parent then
        Blur:Destroy()
    end
end)

notify("XNHAU HUB successfully loaded!")
print("[XNHAU HUB] V3.0 READY")
