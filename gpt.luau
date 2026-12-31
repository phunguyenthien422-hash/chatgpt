
--[[
    XNHAU HUB - UI CORE
    Version: 1.0
    Platform: Roblox Studio
    Type: LocalScript
    Place in: StarterPlayer > StarterPlayerScripts
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local CONFIG = {
    WalkSpeed = 16,
    JumpPower = 50,
    MinSpeed = 16,
    MaxSpeed = 100,
    MinJump = 50,
    MaxJump = 150,
    Accent = Color3.fromRGB(0, 220, 190),
    Background = Color3.fromRGB(15, 18, 27)
}

local Character
local Humanoid

local function bindCharacter(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid")

    Humanoid.WalkSpeed = CONFIG.WalkSpeed
    Humanoid.UseJumpPower = true
    Humanoid.JumpPower = CONFIG.JumpPower
end

if Player.Character then
    bindCharacter(Player.Character)
end

Player.CharacterAdded:Connect(bindCharacter)

-- GUI ROOT
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XNHAU_HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = PlayerGui

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(520, 340)
Main.Position = UDim2.new(0.5, -260, 0.5, -170)
Main.BackgroundColor3 = CONFIG.Background
Main.BackgroundTransparency = 0.08
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 15)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = CONFIG.Accent
MainStroke.Transparency = 0.35
MainStroke.Thickness = 1.5
MainStroke.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(22, 28, 40)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 15)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -110, 1, 0)
Title.Position = UDim2.fromOffset(17, 0)
Title.BackgroundTransparency = 1
Title.Text = "XNHAU HUB"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Version = Instance.new("TextLabel")
Version.Size = UDim2.fromOffset(80, 20)
Version.Position = UDim2.new(1, -95, 0, 18)
Version.BackgroundTransparency = 1
Version.Text = "V1.0"
Version.TextColor3 = CONFIG.Accent
Version.TextSize = 12
Version.Font = Enum.Font.GothamBold
Version.Parent = Header

-- DRAGGING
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

UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 135, 1, -65)
Sidebar.Position = UDim2.fromOffset(8, 60)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 24, 35)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SideCorner = Instance.new("UICorner")
SideCorner.CornerRadius = UDim.new(0, 10)
SideCorner.Parent = Sidebar

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 7)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 12)
SidePadding.Parent = Sidebar

-- CONTENT
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -160, 1, -70)
Content.Position = UDim2.fromOffset(150, 62)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(
            0,
            layout.AbsoluteContentSize.Y + 15
        )
    end)

    Pages[name] = page
    return page
end

local function createTab(name, page)
    local button = Instance.new("TextButton")
    button.Name = name .. "Tab"
    button.Size = UDim2.new(1, -12, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(30, 36, 49)
    button.BorderSizePixel = 0
    button.Text = name
    button.TextColor3 = Color3.fromRGB(220, 225, 235)
    button.TextSize = 13
    button.Font = Enum.Font.GothamSemibold
    button.Parent = Sidebar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    button.MouseButton1Click:Connect(function()
        for _, otherPage in pairs(Pages) do
            otherPage.Visible = false
        end

        page.Visible = true

        for _, child in ipairs(Sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 =
                    Color3.fromRGB(30, 36, 49)
            end
        end

        button.BackgroundColor3 = CONFIG.Accent
    end)

    return button
end

-- COMPONENT HELPERS
local function createLabel(parent, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 0, 28)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(235, 240, 250)
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

local function createSlider(parent, title, minimum, maximum, initial, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -8, 0, 72)
    container.BackgroundColor3 = Color3.fromRGB(25, 31, 44)
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 9)
    corner.Parent = container

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, 25)
    label.Position = UDim2.fromOffset(10, 5)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextSize = 13
    label.Font = Enum.Font.GothamSemibold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -25, 0, 7)
    bar.Position = UDim2.fromOffset(12, 48)
    bar.BackgroundColor3 = Color3.fromRGB(55, 62, 78)
    bar.BorderSizePixel = 0
    bar.Parent = container

    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(1, 0)
    barCorner.Parent = bar

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = CONFIG.Accent
    fill.BorderSizePixel = 0
    fill.Parent = bar

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill

    local knob = Instance.new("TextButton")
    knob.Size = UDim2.fromOffset(17, 17)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.Text = ""
    knob.Parent = bar

    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local value = initial
    local active = false

    local function update(inputX)
        local percent = math.clamp(
            (inputX - bar.AbsolutePosition.X) /
            bar.AbsoluteSize.X,
            0,
            1
        )

        value = math.floor(
            minimum + (maximum - minimum) * percent
        )

        fill.Size = UDim2.fromScale(percent, 1)
        knob.Position = UDim2.new(percent, 0, 0.5, 0)
        label.Text = title .. ": " .. tostring(value)

        callback(value)
    end

    local initialPercent =
        (initial - minimum) / (maximum - minimum)

    fill.Size = UDim2.fromScale(initialPercent, 1)
    knob.Position = UDim2.new(initialPercent, 0, 0.5, 0)
    label.Text = title .. ": " .. tostring(initial)

    knob.MouseButton1Down:Connect(function()
        active = true
    end)

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            active = true
            update(input.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if active and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            update(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            active = false
        end
    end)

    return container
end

local function createToggle(parent, title, callback)
    local state = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(25, 31, 44)
    button.BorderSizePixel = 0
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 13
    button.Font = Enum.Font.GothamSemibold
    button.Parent = parent

    local function refresh()
        button.Text = title .. ": " .. (state and "ON" or "OFF")
        button.BackgroundColor3 = state
            and Color3.fromRGB(20, 105, 95)
            or Color3.fromRGB(25, 31, 44)
    end

    button.MouseButton1Click:Connect(function()
        state = not state
        refresh()
        callback(state)
    end)

    refresh()
    return button
end

-- PAGES
local HomePage = createPage("Home")
local MovementPage = createPage("Movement")
local VisualPage = createPage("Visual")
local SettingsPage = createPage("Settings")

createTab("Home", HomePage)
createTab("Movement", MovementPage)
createTab("Visual", VisualPage)
createTab("Settings", SettingsPage)

-- HOME PAGE
createLabel(HomePage, "WELCOME TO XNHAU HUB")

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -10, 0, 65)
info.BackgroundColor3 = Color3.fromRGB(25, 31, 44)
info.TextColor3 = Color3.fromRGB(190, 205, 220)
info.TextSize = 13
info.Font = Enum.Font.Gotham
info.TextWrapped = true
info.Text = "XNHAU HUB UI CORE\nRoblox Studio Edition"
info.Parent = HomePage

-- MOVEMENT PAGE
createLabel(MovementPage, "MOVEMENT SETTINGS")

createSlider(
    MovementPage,
    "WalkSpeed",
    CONFIG.MinSpeed,
    CONFIG.MaxSpeed,
    CONFIG.WalkSpeed,
    function(value)
        CONFIG.WalkSpeed = value

        if Humanoid then
            Humanoid.WalkSpeed = value
        end
    end
)

createSlider(
    MovementPage,
    "JumpPower",
    CONFIG.MinJump,
    CONFIG.MaxJump,
    CONFIG.JumpPower,
    function(value)
        CONFIG.JumpPower = value

        if Humanoid then
            Humanoid.UseJumpPower = true
            Humanoid.JumpPower = value
        end
    end
)

-- VISUAL PAGE
createLabel(VisualPage, "VISUAL SETTINGS")

createToggle(VisualPage, "Low Graphics", function(enabled)
    if enabled then
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
    else
        Lighting.GlobalShadows = true
        Lighting.EnvironmentDiffuseScale = 1
        Lighting.EnvironmentSpecularScale = 1
    end
end)

-- SETTINGS PAGE
createLabel(SettingsPage, "HUB SETTINGS")

createToggle(SettingsPage, "Hide Interface", function(enabled)
    Main.Visible = not enabled
end)

createToggle(SettingsPage, "Close Hub", function(enabled)
    if enabled then
        ScreenGui:Destroy()
    end
end)

-- FLOATING BUTTON
local Floating = Instance.new("TextButton")
Floating.Name = "XNHAU_Floating"
Floating.Size = UDim2.fromOffset(55, 55)
Floating.Position = UDim2.new(0, 20, 0.5, 0)
Floating.BackgroundColor3 = CONFIG.Accent
Floating.Text = "X"
Floating.TextColor3 = Color3.fromRGB(10, 20, 25)
Floating.TextSize = 23
Floating.Font = Enum.Font.GothamBlack
Floating.Parent = ScreenGui

local FloatingCorner = Instance.new("UICorner")
FloatingCorner.CornerRadius = UDim.new(1, 0)
FloatingCorner.Parent = Floating

Floating.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- MOBILE SCALING
local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize

    if viewport.X < 600 then
        Main.Size = UDim2.new(0.94, 0, 0.75, 0)
        Main.Position = UDim2.new(0.03, 0, 0.12, 0)
    else
        Main.Size = UDim2.fromOffset(520, 340)
        Main.Position = UDim2.new(0.5, -260, 0.5, -170)
    end
end

updateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(updateScale)
end

-- OPEN DEFAULT PAGE
HomePage.Visible = true

print("[XNHAU HUB] UI CORE loaded successfully.")
