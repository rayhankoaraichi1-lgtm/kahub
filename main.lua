-- Hello! This is your first tab. You can edit tab name by clicking on it twice, or can add, select, or remove tabs.-- LEARN HOW TO CODE GUYS DONT BE SKID :)
-- https://discord.gg/VgMatcAwvk

 -- FULLY AI GENERATED, NO ONE IN SAB CAN CODE

--[[
    Brainrot Finder v5.1 (Flat "Titanz" Edition)
    Reorganized and cleaned up for better readability
    Structure: Config -> Services -> Helpers -> Features -> GUI -> Init
]]

-- ============================================================
-- SECTION 1: CONFIGURATION (REVAMPED)
-- ============================================================

-- Initialize global config if it doesn't exist
getgenv().BRAINROT_CONFIG = {
        -- Keybinds
        TELEPORT_KEYBIND       = nil,
        TOGGLE_GUI_KEYBIND     = nil,
        INSTANT_CLONER_KEYBIND = nil,
        KICK_SELF_KEYBIND      = nil,
        FLOOR_STEAL_KEYBIND    = nil,
        REJOIN_KEYBIND         = nil,
        DESYNC_KEYBIND         = nil,

        -- Main Features
        AUTO_TP_ENABLED        = false,
        AUTO_HIDE_ENABLED      = false,
        AUTO_STEAL_ENABLED     = false,
        AUTO_STEAL_NEAREST_ENABLED = false,
        AUTO_STEAL_PRIORITY_ENABLED = false,
        PREDICTIVE_STEAL       = true,
        OptimizerEnabled       = false,
        FLOOR_STEAL_ENABLED    = false,
        AUTO_DESYNC_ENABLED    = false,
        STEAL_SPEED_ENABLED    = false,
        STEAL_DISABLE_ANIM_ENABLED = false,

        GUI_POSITION_X = nil,
        GUI_POSITION_Y = nil,
        MINI_GUI_POSITION_X = nil,
        MINI_GUI_POSITION_Y = nil,
        
        -- Filters
        SHOW_ALL_RARITIES      = true,
        SHOW_MUTATIONS_ONLY    = false,
        SHOW_TRAITS_ONLY       = false,
        MIN_GEN_VALUE          = 0,
        
        -- Priority System
        FAVORITES_PRIORITY_ENABLED = false,
        INVISIBLE_BASE_WALLS_ENABLED = false,
        SAFE_TELEPORT  = true,
        CARPET_MIDDLE  = false,
        
        -- ESP
        ESP_ENABLED         = false,
        ESP_PLAYERS_ENABLED = false,
        
        -- Anti-Lag
        ANTI_LAG_ENABLED    = false,
        ANTI_BEE_DISCO_ENABLED = false,
        ANTI_RAGDOLL_V1_ENABLED = false,
        ANTI_RAGDOLL_V2_ENABLED = false,
}

local PRIORITY_ANIMALS = {
    "Strawberry Elephant",
    "Meowl",
    "Headless Horseman",
    "Dragon Cannelloni",
    "Capitano Moby",
    "Cooki and Milki",
    "La Supreme Combinasion",
    "Burguro and Fryuro",
    "Garama and Madundung",
    "Lavadorito Spinito",
    "Spooky and Pumpky",
    "La Casa Boo",
    "La Secret Combinasion",
    "Chillin Chili",
    "Ketchuru and Musturu",
    "Ketupat Kepat",
    "La Taco Combinasion",
    "Tang Tang Keletang",
    "Tictac Sahur",
    "W or L",
    "Spaghetti Tualetti",
    "Nuclearo Dinossauro",
    "Money Money Puggy"
}

local CONFIG = getgenv().BRAINROT_CONFIG

if not getgenv().BRAINROT_FAVORITES then
    getgenv().BRAINROT_FAVORITES = {}
end

local FAVORITES = getgenv().BRAINROT_FAVORITES

local Config = {
    FAVORITES_FILE = "BrainrotFinderFavorites.json",
    CONFIG_FILE_NAME = "BrainrotFinderConfig.json"
}

local COLORS = {
    Background             = Color3.fromRGB(8, 8, 15),
    BackgroundTransparency = 0.25,
    Surface                = Color3.fromRGB(18, 12, 28),
    SurfaceTransparency    = 0.20,
    Text    = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(230, 230, 240),
    Accent  = Color3.new(0.694118, 0.121569, 1.000000),
    Purple = Color3.new(0.796078, 0.317647, 0.972549),
    Pink   = Color3.fromRGB(255, 140, 255),
    Cyan   = Color3.fromRGB(120, 240, 255),
    Yellow = Color3.fromRGB(255, 235, 120),
    Blue   = Color3.fromRGB(140, 200, 255),
    Red    = Color3.fromRGB(255, 120, 160),
    Success = Color3.fromRGB(120, 255, 200),
    Warning = Color3.fromRGB(255, 215, 120),
    Error   = Color3.fromRGB(255, 120, 160),
}

-- Desync flags
local DESYNC_FLAGS = {
    LargeReplicatorEnabled9 = true,
    GameNetDontSendRedundantNumTimes = 1,
    MaxTimestepMultiplierAcceleration = 2147483647,
    InterpolationFrameVelocityThresholdMillionth = 5,
    CheckPVDifferencesForInterpolationMinRotVelThresholdRadsPerSecHundredth = 1,
    TimestepArbiterVelocityCriteriaThresholdTwoDt = 2147483646,
    GameNetPVHeaderLinearVelocityZeroCutoffExponent = -5000,
    TimestepArbiterHumanoidTurningVelThreshold = 1,
    LargeReplicatorSerializeWrite4 = true,
    SimExplicitlyCappedTimestepMultiplier = 2147483646,
    InterpolationFrameRotVelocityThresholdMillionth = 5,
    ServerMaxBandwith = 52,
    LargeReplicatorSerializeRead3 = true,
    GameNetDontSendRedundantDeltaPositionMillionth = 1,
    PhysicsSenderMaxBandwidthBps = 20000,
    CheckPVCachedVelThresholdPercent = 10,
    NextGenReplicatorEnabledWrite4 = true,
    LargeReplicatorWrite5 = true,
    MaxMissedWorldStepsRemembered = -2147483648,
    StreamJobNOUVolumeCap = 2147483647,
    CheckPVLinearVelocityIntegrateVsDeltaPositionThresholdPercent = 1,
    DisableDPIScale = true,
    WorldStepMax = 30,
    InterpolationFramePositionThresholdMillionth = 5,
    MaxAcceptableUpdateDelay = 1,
    TimestepArbiterOmegaThou = 1073741823,
    CheckPVCachedRotVelThresholdPercent = 10,
    StreamJobNOUVolumeLengthCap = 2147483647,
    S2PhysicsSenderRate = 15000,
    MaxTimestepMultiplierBuoyancy = 2147483647,
    SimOwnedNOUCountThresholdMillionth = 2147483647,
    ReplicationFocusNouExtentsSizeCutoffForPauseStuds = 2147483647,
    LargeReplicatorRead5 = true,
    CheckPVDifferencesForInterpolationMinVelThresholdStudsPerSecHundredth = 1,
    MaxDataPacketPerSend = 2147483647,
    MaxTimestepMultiplierContstraint = 2147483647,
    DebugSendDistInSteps = -2147483648,
    GameNetPVHeaderRotationalVelocityZeroCutoffExponent = -5000,
    AngularVelociryLimit = 360
}

-- ============================================================
-- SECTION 2: SERVICES & MODULES
-- ============================================================

local S = {
    -- Services
    Players           = game:GetService("Players"),
    UserInputService  = game:GetService("UserInputService"),
    TweenService      = game:GetService("TweenService"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    HttpService       = game:GetService("HttpService"),
    RunService        = game:GetService("RunService"),
    Stats             = game:GetService("Stats"),
    TeleportService   = game:GetService("TeleportService"),
    Lighting          = game:GetService("Lighting"),
}

S.Packages = S.ReplicatedStorage:WaitForChild("Packages")
S.Datas    = S.ReplicatedStorage:WaitForChild("Datas")
S.Shared   = S.ReplicatedStorage:WaitForChild("Shared")
S.Utils    = S.ReplicatedStorage:WaitForChild("Utils")

S.Synchronizer  = require(S.Packages:WaitForChild("Synchronizer"))
S.AnimalsData   = require(S.Datas:WaitForChild("Animals"))
S.RaritiesData  = require(S.Datas:WaitForChild("Rarities"))
S.AnimalsShared = require(S.Shared:WaitForChild("Animals"))
S.NumberUtils   = require(S.Utils:WaitForChild("NumberUtils"))

S.LocalPlayer = S.Players.LocalPlayer
S.PlayerGui   = S.LocalPlayer:WaitForChild("PlayerGui")

-- ============================================================
-- SECTION 3: GLOBAL STATE
-- ============================================================

local screenGui, mainFrame, contentFrame
local allAnimalsCache = {}
local guiVisible = true
local currentTab = "animals"
local searchQuery = ""
local isCloning = false
local highestAnimal = nil
local statLabels = nil

local ESP_INSTANCES = {}
local PLAYER_ESP = {}
local ESP_BEST_UID = nil

local stats = {
    totalAnimals  = 0,
    totalValue    = 0,
    highestGen    = 0,
    mutationCount = 0,
    traitCount    = 0,
}

local scannerConnections = {}
local plotChannels = {}
local lastAnimalData = {}

local floatPlatform = nil
local invisibleWallsLoaded = false
local originalTransparency = {}

local InternalStealCache = {}
local AUTO_STEAL_PROX_RADIUS = 20
local PromptMemoryCache = {}
local LastTargetUID = nil
local LastPlayerPosition = nil
local PlayerVelocity = Vector3.zero
local PREDICTION_LOOKAHEAD = 1.25 -- seconds

local STEAL_SPEED = 25.5
local stealSpeedConn = nil

local PLAYER_OUTLINE_MAIN = Color3.fromRGB(220, 120, 255)  -- Vibrant purple
local PLAYER_OUTLINE_SOFT = Color3.new(0.345098, 0.066667, 0.952941)  -- Soft blue

local tweenInfoFast   = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
local tweenInfoMedium = TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)

-- ============================================================
-- SECTION 4: CORE HELPER FUNCTIONS
-- ============================================================

local function blendColor(c1, c2, alpha)
    return Color3.new(
        c1.R + (c2.R - c1.R) * alpha,
        c1.G + (c2.G - c1.G) * alpha,
        c1.B + (c2.B - c1.B) * alpha
    )
end

local function applyTitanzTextStyle(el)
    if not el then return end
    if el:IsA("TextLabel") or el:IsA("TextButton") or el:IsA("TextBox") then
        el.TextStrokeColor3 = COLORS.Accent
        local size = el.TextSize
        if el.TextScaled then
            size = math.floor((el.AbsoluteSize.Y / 24) * 18)
        end
        if size <= 14 then
            el.TextStrokeTransparency = 0.65
        elseif size <= 18 then
            el.TextStrokeTransparency = 0.45
        else
            el.TextStrokeTransparency = 0.25
        end
    end
end

local function applyTitanzButtonStyle(frame)
    if not frame or not (frame:IsA("Frame") or frame:IsA("TextButton")) then return end
    
    frame.BackgroundColor3 = blendColor(COLORS.Surface, COLORS.Accent, 0.10)
    frame.BackgroundTransparency = math.clamp(COLORS.SurfaceTransparency + 0.15, 0, 1)
    
    local border = frame:FindFirstChild("TitanzBorder")
    if not border then
        border = Instance.new("UIStroke")
        border.Name = "TitanzBorder"
        border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        border.Parent = frame
    end
    border.Thickness = 1.5
    border.Color = COLORS.Accent
    border.Transparency = 0.35
    
    if not frame:FindFirstChild("TitanzShadow") then
        local corner = Instance.new("UICorner")
        corner.Name = "TitanzShadow"
        corner.CornerRadius = UDim.new(0, 10)
        corner.Parent = frame
    end
end

local function createElement(className, properties)
    local el = Instance.new(className)
    for k, v in pairs(properties) do
        el[k] = v
    end
    applyTitanzTextStyle(el)
    return el
end

local function tween(el, info, props)
    S.TweenService:Create(el, info, props):Play()
end

local glowingTexts = {}

local function makeTextGlow(textElement, color1, color2, duration, delay)
    color1 = color1 or COLORS.Purple
    color2 = color2 or Color3.fromRGB(255, 100, 255)
    duration = duration or 1.2
    delay = delay or 0
    
    table.insert(glowingTexts, textElement)
    
    task.spawn(function()
        if delay > 0 then task.wait(delay) end
        
        while textElement.Parent do
            tween(textElement, TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                TextColor3 = color2
            })
            task.wait(duration)
            tween(textElement, TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                TextColor3 = color1
            })
            task.wait(duration)
        end
    end)
end

local function addTextGradient(textElement, color1, color2, rotation)
    rotation = rotation or 45
    
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, color1),
        ColorSequenceKeypoint.new(1, color2)
    })
    gradient.Rotation = rotation
    gradient.Parent = textElement
    
    -- Animated rotating gradient
    task.spawn(function()
        while textElement.Parent and gradient.Parent do
            for rot = rotation, rotation + 360, 2 do
                if not gradient.Parent then break end
                gradient.Rotation = rot
                task.wait(0.03)
            end
        end
    end)
    
    return gradient
end

-- ============================================================
-- NOTIFICATION SYSTEM (REVAMPED)
-- ============================================================

local NOTIFICATION_QUEUE = {}
local NOTIFICATION_ACTIVE = {}
local MAX_NOTIFICATIONS = 5
local NOTIFICATION_DURATION = 3.5

-- Notification types with icons and colors
local NOTIFICATION_TYPES = {
    success = {
        icon = "✓",
        color = COLORS.Success,
        gradient = Color3.fromRGB(100, 255, 150)
    },
    error = {
        icon = "✗",
        color = COLORS.Error,
        gradient = Color3.fromRGB(255, 100, 120)
    },
    warning = {
        icon = "⚠",
        color = COLORS.Warning,
        gradient = Color3.fromRGB(255, 200, 50)
    },
    info = {
        icon = "ℹ",
        color = COLORS.Cyan,
        gradient = Color3.fromRGB(100, 200, 255)
    },
    default = {
        icon = "•",
        color = COLORS.Accent,
        gradient = COLORS.Purple
    }
}

local function getNotificationType(color)
    if not color then return NOTIFICATION_TYPES.default end
    
    -- Match color to type
    if color == COLORS.Pink then return NOTIFICATION_TYPES.success end
    if color == COLORS.Error or color == COLORS.Pink then return NOTIFICATION_TYPES.error end
    if color == COLORS.Warning or color == COLORS.Pink then return NOTIFICATION_TYPES.warning end
    if color == COLORS.Pink then return NOTIFICATION_TYPES.info end
    
    return NOTIFICATION_TYPES.default
end

local function repositionNotifications()
    local yOffset = -100  -- Start from bottom
    
    for i = #NOTIFICATION_ACTIVE, 1, -1 do  -- Reverse order
        local notif = NOTIFICATION_ACTIVE[i]
        if notif and notif.frame and notif.frame.Parent then
            tween(notif.frame, tweenInfoFast, {
                Position = UDim2.new(1, -1600, 1, yOffset)  -- Bottom-right
            })
            yOffset = yOffset - 85  -- Stack upwards
        end
    end
end

local function removeNotification(notif)
    if not notif or not notif.frame then return end
    
    -- Remove from active list
    for i, n in ipairs(NOTIFICATION_ACTIVE) do
        if n == notif then
            table.remove(NOTIFICATION_ACTIVE, i)
            break
        end
    end
    
    -- Animate out
    tween(notif.frame, tweenInfoMedium, {
        Position = UDim2.new(1, -1600, 1, 100),  -- Slide down-right
        BackgroundTransparency = 1
    })
    
    -- Fade out all children
    for _, child in ipairs(notif.frame:GetDescendants()) do
        if child:IsA("TextLabel") or child:IsA("TextButton") then
            tween(child, tweenInfoMedium, { TextTransparency = 1 })
        elseif child:IsA("Frame") or child:IsA("ImageLabel") then
            tween(child, tweenInfoMedium, { BackgroundTransparency = 1 })
        elseif child:IsA("UIStroke") then
            tween(child, tweenInfoMedium, { Transparency = 1 })
        end
    end
    
    task.wait(0.5)
    if notif.frame then
        notif.frame:Destroy()
    end
    
    repositionNotifications()
    
    -- Process queue
    if #NOTIFICATION_QUEUE > 0 then
        local next = table.remove(NOTIFICATION_QUEUE, 1)
        showNotification(next.message, next.color, next.duration)
    end
end

function showNotification(message, color, duration)
    if not screenGui then return end
    
    duration = duration or NOTIFICATION_DURATION
    local notifType = getNotificationType(color)
    
    -- Queue if too many active
    if #NOTIFICATION_ACTIVE >= MAX_NOTIFICATIONS then
        table.insert(NOTIFICATION_QUEUE, {
            message = message,
            color = color,
            duration = duration
        })
        return
    end
    
    local notif = {}
    
    -- Main frame
    notif.frame = createElement("Frame", {
        Size = UDim2.new(0, 360, 0, 75),
        Position = UDim2.new(1, 1600, 1, 100),
        BackgroundColor3 = COLORS.Background,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Parent = screenGui,
        ZIndex = 999999999999999,
    })
    
    -- Rounded corners
    createElement("UICorner", {
        CornerRadius = UDim.new(0, 14),
        Parent = notif.frame,
    })
    
    -- Gradient border
    local border = createElement("UIStroke", {
        Name = "GradientBorder",
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Thickness = 2,
        Transparency = 0.3,
        Parent = notif.frame,
    })
    
    local gradient = createElement("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, notifType.color),
            ColorSequenceKeypoint.new(1, notifType.gradient)
        }),
        Rotation = 45,
        Parent = border,
    })
    
    -- Accent bar (left side)
    local accentBar = createElement("Frame", {
        Size = UDim2.new(0, 5, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = notifType.color,
        BorderSizePixel = 0,
        Parent = notif.frame,
    })
    
    createElement("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = accentBar,
    })
    
    createElement("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, notifType.color),
            ColorSequenceKeypoint.new(1, notifType.gradient)
        }),
        Rotation = 90,
        Parent = accentBar,
    })
    
    -- Icon
    local icon = createElement("TextLabel", {
        Size = UDim2.new(0, 40, 0, 40),
        Position = UDim2.new(0, 15, 0.5, -20),
        BackgroundTransparency = 1,
        Text = notifType.icon,
        TextColor3 = notifType.color,
        TextSize = 24,
        Font = Enum.Font.GothamBold,
        TextStrokeTransparency = 0.5,
        TextStrokeColor3 = COLORS.Background,
        Parent = notif.frame,
        ZIndex = 999999999999999,
    })
    makeTextGlow(icon, Color3.fromRGB(255, 140, 255), Color3.fromRGB(180, 220, 255), 1.2, 0.3)
    addTextGradient(icon, Color3.new(0.815686, 0.305882, 1.000000), Color3.fromHSV(0.578947, 0.298039, 1.000000), 45) 
    
    -- Message text
    local messageLabel = createElement("TextLabel", {
        Size = UDim2.new(1, -100, 1, -10),
        Position = UDim2.new(0, 60, 0, 5),
        BackgroundTransparency = 1,
        Text = message,
        TextColor3 = COLORS.Text,
        TextSize = 15,
        Font = Enum.Font.GothamSemibold,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Parent = notif.frame,
        ZIndex = 999999999999999,
    })
    makeTextGlow(messageLabel, Color3.fromRGB(255, 140, 255), Color3.fromRGB(180, 220, 255), 1.2, 0.3)
    addTextGradient(messageLabel, Color3.new(0.815686, 0.305882, 1.000000), Color3.fromHSV(0.578947, 0.298039, 1.000000), 45) 
    applyTitanzTextStyle(messageLabel)
    
    -- Close button
    local closeButton = createElement("TextButton", {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(1, -40, 0.5, -15),
        BackgroundColor3 = COLORS.Surface,
        BackgroundTransparency = 0.3,
        Text = "×",
        TextColor3 = COLORS.TextDim,
        TextSize = 20,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0,
        Parent = notif.frame,
        ZIndex = 999999999999999,
    })
    makeTextGlow(closeButton, Color3.fromRGB(255, 140, 255), Color3.fromRGB(180, 220, 255), 1.2, 0.3)
    addTextGradient(closeButton, Color3.new(0.815686, 0.305882, 1.000000), Color3.fromHSV(0.578947, 0.298039, 1.000000), 45) 
    
    createElement("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = closeButton,
    })
    
    -- Close button hover effect
    closeButton.MouseEnter:Connect(function()
        tween(closeButton, tweenInfoFast, {
            BackgroundTransparency = 0.1,
            TextColor3 = COLORS.Red
        })
    end)
    
    c
