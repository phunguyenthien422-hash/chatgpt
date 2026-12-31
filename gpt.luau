
-- XNHAU HUB | PREMIUM UI
-- Roblox Studio project
-- Version 2.0

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "XNHAU_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local theme = {
    Background = Color3.fromRGB(12, 17, 29),
    Panel = Color3.fromRGB(25, 35, 53),
    Accent = Color3.fromRGB(65, 170, 255),
    Text = Color3.fromRGB(240, 245, 255)
}

-- Main window
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(340, 440)
main.Position = UDim2.new(.5, -170, .5, -220)
main.BackgroundColor3 = theme.Background
main.BackgroundTransparency = .17
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 16)

local stroke = Instance.new("UIStroke")
stroke.Color = theme.Accent
stroke.Transparency = .35
stroke.Thickness = 1.3
stroke.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 75)
header.BackgroundTransparency = 1
header.Parent = main

local logo = Instance.new("ImageButton")
logo.Size = UDim2.fromOffset(48, 48)
logo.Position = UDim2.fromOffset(14, 13)
logo.Image = "rbxassetid://103851320315196"
logo.BackgroundTransparency = 1
logo.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -85, 0, 30)
title.Position = UDim2.fromOffset(72, 12)
title.Text = "XNHAU HUB"
title.TextColor3 = theme.Text
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.BackgroundTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -85, 0, 20)
subtitle.Position = UDim2.fromOffset(73, 39)
subtitle.Text = "PREMIUM EDITION"
subtitle.TextColor3 = theme.Accent
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.BackgroundTransparency = 1
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

-- Tab container
local tabs = Instance.new("Frame")
tabs.Position = UDim2.fromOffset(12, 83)
tabs.Size = UDim2.new(1, -24, 0, 38)
tabs.BackgroundTransparency = 1
tabs.Parent = main

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 5)
tabLayout.Parent = tabs

-- Content
local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(12, 130)
content.Size = UDim2.new(1, -24, 1, -143)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.CanvasSize = UDim2.new()
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 9)
layout.Parent = content

local function makeButton(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 42)
    button.BackgroundColor3 = theme.Panel
    button.BackgroundTransparency = .15
    button.Text = name
    button.TextColor3 = theme.Text
    button.TextSize = 13
    button.Font = Enum.Font.GothamMedium
    button.AutoButtonColor = false
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 9)

    button.MouseButton1Click:Connect(callback)

    button.MouseEnter:Connect(function()
        TweenService:Create(button,
            TweenInfo.new(.15),
            {BackgroundColor3 = theme.Accent}
        ):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(button,
            TweenInfo.new(.15),
            {BackgroundColor3 = theme.Panel}
        ):Play()
    end)

    return button
end

local function makeSlider(name, min, max, default, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -5, 0, 62)
    holder.BackgroundColor3 = theme.Panel
    holder.BackgroundTransparency = .15
    holder.Parent = content

    Instance.new("UICorner", holder).CornerRadius =
        UDim.new(0, 9)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, 25)
    label.Position = UDim2.fromOffset(10, 3)
    label.BackgroundTransparency = 1
    label.TextColor3 = theme.Text
    label.Text = name .. ": " .. default
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder

    local bar = Instance.new("TextButton")
    bar.Size = UDim2.new(1, -20, 0, 8)
    bar.Position = UDim2.fromOffset(10, 39)
    bar.Text = ""
    bar.BackgroundColor3 = Color3.fromRGB(55, 65, 85)
    bar.Parent = holder

    Instance.new("UICorner", bar).CornerRadius =
        UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(
        (default-min)/(max-min), 1
    )
    fill.BackgroundColor3 = theme.Accent
    fill.Parent = bar

    Instance.new("UICorner", fill).CornerRadius =
        UDim.new(1, 0)

    local dragging = false

    local function update(x)
        local alpha = math.clamp(
            (x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,
            0, 1
        )

        local value = math.floor(min + alpha*(max-min))
        fill.Size = UDim2.fromScale(alpha, 1)
        label.Text = name .. ": " .. value
        callback(value)
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input.Position.X)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            update(input.Position.X)
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Tabs
local function makeTab(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(95, 35)
    button.Text = name
    button.TextColor3 = theme.Text
    button.BackgroundColor3 = theme.Panel
    button.Font = Enum.Font.GothamBold
    button.TextSize = 11
    button.Parent = tabs

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(callback)
end

local function clearContent()
    for _, item in ipairs(content:GetChildren()) do
        if item:IsA("GuiObject") and item ~= layout then
            item:Destroy()
        end
    end
end

local function movementTab()
    clearContent()

    local character = player.Character
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    makeSlider("WALK SPEED", 16, 50, 16, function(value)
        if humanoid and humanoid.Parent then
            humanoid.WalkSpeed = value
        end
    end)

    makeSlider("JUMP POWER", 50, 100, 50, function(value)
        if humanoid and humanoid.Parent then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = value
        end
    end)
end

local function graphicsTab()
    clearContent()

    local optimized = false

    makeButton("TOGGLE LOW GRAPHICS", function()
        optimized = not optimized
        Lighting.GlobalShadows = not optimized
        Lighting.EnvironmentDiffuseScale =
            optimized and 0 or 1
        Lighting.EnvironmentSpecularScale =
            optimized and 0 or 1
    end)
end

local function visualTab()
    clearContent()

    makeButton("PLAYER INDICATORS", function()
        print("Configure player indicators in your own game.")
    end)

    makeButton("NPC HEALTH DISPLAY", function()
        print("Configure NPC health display in your own game.")
    end)
end

local function navigationTab()
    clearContent()

    makeButton("ISLAND NAVIGATION", function()
        print("Connect your own island waypoint system.")
    end)

    makeButton("FLIGHT SETTINGS", function()
        print("Configure authorized flight mechanics.")
    end)
end

makeTab("MOVEMENT", movementTab)
makeTab("GRAPHICS", graphicsTab)
makeTab("VISUALS", visualTab)
makeTab("TRAVEL", navigationTab)

movementTab()

-- Draggable window
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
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

-- Floating logo toggle
local toggle = Instance.new("ImageButton")
toggle.Size = UDim2.fromOffset(55, 55)
toggle.Position = UDim2.new(0, 20, .45, 0)
toggle.Image = "rbxassetid://103851320315196"
toggle.BackgroundColor3 = theme.Background
toggle.Parent = gui

Instance.new("UICorner", toggle).CornerRadius =
    UDim.new(1, 0)

toggle.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

print("[XNHAU HUB] Premium interface loaded.")
