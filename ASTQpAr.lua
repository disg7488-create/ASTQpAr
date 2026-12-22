--==================================================
--           ASTQpAr V5 | WHITE EDITION
--                 by yanal 67
--==================================================

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

--==================================================
-- SETTINGS
--==================================================

local ANIME_IMAGE_ID = "rbxassetid://0"
-- ضع Roblox Image ID صالحاً لصورة الأنمي.

local Settings = {
    AntiAFK = true,
    AntiLag = false
}

--==================================================
-- CLEAN OLD GUI
--==================================================

pcall(function()
    local old = CoreGui:FindFirstChild("ASTQBAR")
    if old then
        old:Destroy()
    end
end)

--==================================================
-- SCREEN GUI
--==================================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ASTQBAR"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 520, 0, 52)
Main.Position = UDim2.new(0.5, -260, 0, 35)
Main.BackgroundColor3 = Color3.fromRGB(255,255,255)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0,13)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(220,220,220)
MainStroke.Thickness = 1
MainStroke.Parent = Main

--==================================================
-- LABEL HELPER
--==================================================

local function MakeLabel(name, text, x, width, size)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Size = UDim2.new(0,width,1,0)
    label.Position = UDim2.new(0,x,0,0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(25,25,25)
    label.TextSize = size or 12
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = Main
    return label
end

--==================================================
-- BUTTON HELPER
--==================================================

local function MakeButton(name,text,x,width)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(0,width,0,32)
    button.Position = UDim2.new(0,x,0.5,-16)
    button.BackgroundColor3 = Color3.fromRGB(245,245,245)
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = Color3.fromRGB(25,25,25)
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = true
    button.Parent = Main

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0,9)
    corner.Parent = button

    return button
end

--==================================================
-- PLAYER AVATAR
--==================================================

local Avatar = Instance.new("ImageLabel")
Avatar.Name = "PlayerAvatar"
Avatar.Size = UDim2.new(0,36,0,36)
Avatar.Position = UDim2.new(0,7,0,8)
Avatar.BackgroundColor3 = Color3.fromRGB(240,240,240)
Avatar.BorderSizePixel = 0
Avatar.Parent = Main

local AvatarCorner = Instance.new("UICorner")
AvatarCorner.CornerRadius = UDim.new(1,0)
AvatarCorner.Parent = Avatar

task.spawn(function()
    local success,image = pcall(function()
        return Players:GetUserThumbnailAsync(
            Player.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size100x100
        )
    end)

    if success then
        Avatar.Image = image
    end
end)

--==================================================
-- TITLE & CREDIT
--==================================================

MakeLabel("Title","ASTQpAr",49,75,13)
MakeLabel("Credit","by yanal 67",122,85,10)

--==================================================
-- STATS
--==================================================

local FPSLabel = MakeLabel("FPS","FPS: 0",207,58,11)
local TimeLabel = MakeLabel("Time","00:00:00",267,78,11)
local MemoryLabel = MakeLabel("Memory","MEM: --",347,75,10)

--==================================================
-- BUTTONS
--==================================================

local AFKButton = MakeButton("AFK","AFK: ON",425,43)
local LagButton = MakeButton("LAG","LAG: OFF",472,43)

--==================================================
-- DRAG MAIN USING AVATAR
--==================================================

local draggingMain = false
local mainDragStart
local mainStartPosition

Avatar.InputBegan:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
    and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    draggingMain = true
    mainDragStart = input.Position
    mainStartPosition = Main.Position

    input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
            draggingMain = false
        end
    end)
end)

UIS.InputChanged:Connect(function(input)
    if not draggingMain then return end

    if input.UserInputType ~= Enum.UserInputType.MouseMovement
    and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local delta = input.Position - mainDragStart

    Main.Position = UDim2.new(
        mainStartPosition.X.Scale,
        mainStartPosition.X.Offset + delta.X,
        mainStartPosition.Y.Scale,
        mainStartPosition.Y.Offset + delta.Y
    )
end)

--==================================================
-- ANIME TOGGLE BUTTON
--==================================================

local Toggle = Instance.new("ImageButton")
Toggle.Name = "AnimeToggle"
Toggle.Size = UDim2.new(0,50,0,50)
Toggle.Position = UDim2.new(0,20,0.5,-25)
Toggle.BackgroundColor3 = Color3.fromRGB(255,255,255)
Toggle.BorderSizePixel = 0
Toggle.Image = ANIME_IMAGE_ID
Toggle.ScaleType = Enum.ScaleType.Crop
Toggle.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1,0)
ToggleCorner.Parent = Toggle

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(220,220,220)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = Toggle

--==================================================
-- TOGGLE DRAG + CLICK
--==================================================

local draggingToggle = false
local toggleMoved = false
local toggleStart
local toggleStartPosition
local activeToggleInput

local DRAG_THRESHOLD = 8

Toggle.InputBegan:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
    and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    draggingToggle = true
    toggleMoved = false
    activeToggleInput = input
    toggleStart = input.Position
    toggleStartPosition = Toggle.Position
end)

UIS.InputChanged:Connect(function(input)
    if not draggingToggle then return end

    local isMouse =
        input.UserInputType == Enum.UserInputType.MouseMovement

    local isTouch =
        input.UserInputType == Enum.UserInputType.Touch

    if not isMouse and not isTouch then return end

    if isTouch and input ~= activeToggleInput then
        return
    end

    local delta = input.Position - toggleStart

    if math.abs(delta.X) > DRAG_THRESHOLD
    or math.abs(delta.Y) > DRAG_THRESHOLD then
        toggleMoved = true
    end

    if toggleMoved then
        Toggle.Position = UDim2.new(
            toggleStartPosition.X.Scale,
            toggleStartPosition.X.Offset + delta.X,
            toggleStartPosition.Y.Scale,
            toggleStartPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if not draggingToggle then return end

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        draggingToggle = false

        if not toggleMoved then
            Main.Visible = not Main.Visible
        end

        activeToggleInput = nil
    end
end)

--==================================================
-- ANTI AFK
--==================================================

local AFKConnection

local function EnableAFK()
    if AFKConnection then
        AFKConnection:Disconnect()
        AFKConnection = nil
    end

    AFKConnection = Player.Idled:Connect(function()
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0,0))
        end)
    end)

    Settings.AntiAFK = true
    AFKButton.Text = "AFK: ON"
    AFKButton.BackgroundColor3 =
        Color3.fromRGB(225,245,225)
end

local function DisableAFK()
    if AFKConnection then
        AFKConnection:Disconnect()
        AFKConnection = nil
    end

    Settings.AntiAFK = false
    AFKButton.Text = "AFK: OFF"
    AFKButton.BackgroundColor3 =
        Color3.fromRGB(245,245,245)
end

AFKButton.MouseButton1Click:Connect(function()
    if Settings.AntiAFK then
        DisableAFK()
    else
        EnableAFK()
    end
end)

EnableAFK()

--==================================================
-- ANTI LAG
--==================================================

local SavedProperties = {}
local SavedLighting = {}
local DescendantConnection

local function SaveProperty(object,property)
    SavedProperties[object] = SavedProperties[object] or {}

    if SavedProperties[object][property] ~= nil then
        return
    end

    local success,value = pcall(function()
        return object[property]
    end)

    if success then
        SavedProperties[object][property] = value
    end
end

local function OptimizeObject(object)
    if not Settings.AntiLag then return end

    pcall(function()
        if object:IsA("ParticleEmitter")
        or object:IsA("Trail")
        or object:IsA("Beam")
        or object:IsA("Smoke")
        or object:IsA("Fire")
        or object:IsA("Sparkles")
        or object:IsA("PostEffect") then

            SaveProperty(object,"Enabled")
            object.Enabled = false

        elseif object:IsA("BasePart") then

            SaveProperty(object,"CastShadow")
            object.CastShadow = false

        elseif object:IsA("Decal")
        or object:IsA("Texture") then

            SaveProperty(object,"Transparency")
            object.Transparency = 1
        end
    end)
end

local function SaveLightingProperty(property)
    if SavedLighting[property] ~= nil then return end

    local success,value = pcall(function()
        return Lighting[property]
    end)

    if success then
        SavedLighting[property] = value
    end
end

local function EnableLag()
    Settings.AntiLag = true

    for _,object in ipairs(game:GetDescendants()) do
        OptimizeObject(object)
    end

    local properties = {
        "GlobalShadows",
        "FogEnd",
        "Brightness",
        "EnvironmentDiffuseScale",
        "EnvironmentSpecularScale"
    }

    for _,property in ipairs(properties) do
        SaveLightingProperty(property)
    end

    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
    end)

    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")

        if terrain then
            SaveProperty(terrain,"WaterWaveSize")
            SaveProperty(terrain,"WaterWaveSpeed")
            SaveProperty(terrain,"WaterReflectance")

            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
        end
    end)

    pcall(function()
        settings().Rendering.QualityLevel =
            Enum.QualityLevel.Level01
    end)

    if DescendantConnection then
        DescendantConnection:Disconnect()
    end

    DescendantConnection = game.DescendantAdded:Connect(function(object)
        task.defer(function()
            OptimizeObject(object)
        end)
    end)

    LagButton.Text = "LAG: ON"
    LagButton.BackgroundColor3 =
        Color3.fromRGB(225,245,225)
end

local function DisableLag()
    Settings.AntiLag = false

    if DescendantConnection then
        DescendantConnection:Disconnect()
        DescendantConnection = nil
    end

    for object,properties in pairs(SavedProperties) do
        if object and object.Parent then
            for property,value in pairs(properties) do
                pcall(function()
                    object[property] = value
                end)
            end
        end
    end

    for property,value in pairs(SavedLighting) do
        pcall(function()
            Lighting[property] = value
        end)
    end

    table.clear(SavedProperties)
    table.clear(SavedLighting)

    LagButton.Text = "LAG: OFF"
    LagButton.BackgroundColor3 =
        Color3.fromRGB(245,245,245)
end

LagButton.MouseButton1Click:Connect(function()
    if Settings.AntiLag then
        DisableLag()
    else
        EnableLag()
    end
end)

--==================================================
-- FPS COUNTER
--==================================================

local frames = 0
local lastFPSUpdate = os.clock()

RunService.RenderStepped:Connect(function()
    frames += 1

    local now = os.clock()

    if now - lastFPSUpdate >= 1 then
        FPSLabel.Text = "FPS: " .. tostring(frames)
        frames = 0
        lastFPSUpdate = now
    end
end)

--==================================================
-- TIME & MEMORY
--==================================================

task.spawn(function()
    while ScreenGui.Parent do
        TimeLabel.Text = os.date("%H:%M:%S")

        local success,memory = pcall(function()
            return gcinfo()
        end)

        if success and type(memory) == "number" then
            MemoryLabel.Text =
                "MEM: " .. math.floor(memory) .. " KB"
        else
            MemoryLabel.Text = "MEM: N/A"
        end

        task.wait(1)
    end
end)

--==================================================
-- BUTTON ANIMATION
--==================================================

local TweenService = game:GetService("TweenService")

local function AddButtonEffect(button)
    local originalSize = button.Size

    button.MouseButton1Down:Connect(function()
        TweenService:Create(
            button,
            TweenInfo.new(0.08),
            {
                Size = UDim2.new(
                    0,
                    originalSize.X.Offset - 2,
                    0,
                    originalSize.Y.Offset - 2
                )
            }
        ):Play()
    end)

    button.MouseButton1Up:Connect(function()
        TweenService:Create(
            button,
            TweenInfo.new(0.08),
            {Size = originalSize}
        ):Play()
    end)
end

AddButtonEffect(AFKButton)
AddButtonEffect(LagButton)

--==================================================
-- END ASTQpAr
--==================================================
