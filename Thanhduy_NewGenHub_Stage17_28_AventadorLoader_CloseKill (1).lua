--!nonstrict
-- STAGE 17.28 AVENTADOR LOADER + CLOSE-KILL + GLYPH CLEANUP (on 17.27) | STAGE 17.3 ISLAND MUSIC (Stage17.2 + gop nhac 1.txt/Pastefy boncuti + HubUI.Music API) on 16.37 | STAGE 16.37 | Lamborghini Aventador LP700-4 headlight loader (hexagon casing + Y light guide + 7-LED indicator) | 16.36 Home car-reveal loader | 16.35 | workspace dropdown removed | Home batch fix + live Page dropdown sync + Home-first startup | based on 16.33 | dynamic hub identity + CreateWindow highlight + synchronized workspace dropdown | macOS traffic lights + Maru-style drag/resize + live liquid-glass frost
-- Roblox LocalScript. Shared LiquidMotion is the sole tactile-motion layer for every public control API.
-- Visual direction: Night Z Series UI with clear two-column workspaces and a local liquid-glass control system.
-- Animation principles: shared spring profiles, reusable stretch/press bindings, and no page-level edge bloom.
-- Window = gray glass over a live BlurEffect (LiquidMotion.GlassBlur.Screen); dropdown surfaces stay clipped.
-- Vehicle geometry/data is embedded from the supplied message-4.txt source.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local AssetService = game:GetService("AssetService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
if not player then
    return
end

local playerGui = player:WaitForChild("PlayerGui")
local GUI_NAME = "ThanhduyHub_Stage16_25_MacOSChrome_LiquidResize"
for _, oldName in ipairs({"ThanhduyHub_Stage16_25_MacOSChrome_LiquidResize", "ThanhduyHub_Stage16_18_UnifiedLiquidMotion", "ThanhduyHub_Stage16_17_GooeyBloom_iOSToggle", "ThanhduyHub_Stage16_16_SlowerMetaball_BidirectionalBloom", "ThanhduyHub_Stage16_13_HierarchicalDropdown", "ThanhduyHub_Stage16_1_MaruStuckIn_CarStable", "ThanhduyHub_Stage16_Rebuilt_Tabs_API_LiquidMotion", "ThanhduyHub_Stage15_2_TabCard_TextContrast_Fix", "ThanhduyHub_Stage15_1_LiquidMotion_FullAPI", "ThanhduyHub_Stage15_LiquidMotion_FullAPI", "ThanhduyHub_Stage14_NightHub_About_CarSplit", "ThanhduyHub_Stage13_NightHub_Palette_Contrast", "ThanhduyHub_Stage11_TransparentGlass", "ThanhduyHub_Stage10_LiquidGlass", "ThanhduyHub_Stage9_LiquidGlass", "ThanhduyHub_Stage8_OriginOS7", "ThanhduyHub_Stage7_BloomPill", "ThanhduyHub_Stage5"}) do
    local previous = playerGui:FindFirstChild(oldName)
    if previous then previous:Destroy() end
end

local Connections = {}
local Destroyed = false
local responsiveScale = 1
local function track(connection)
    table.insert(Connections, connection)
    return connection
end

local function disconnectAll()
    for _, connection in ipairs(Connections) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(Connections)
end

local function new(className, properties, parent)
    local instance = Instance.new(className)
    for key, value in pairs(properties or {}) do
        instance[key] = value
    end
    instance.Parent = parent
    return instance
end

local function corner(parent, radius)
    return new("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, parent)
end

local function outline(parent, color, transparency, thickness)
    return new("UIStroke", {
        Color = color or Color3.fromRGB(120, 22, 34),
        Transparency = transparency or 0.5,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Enabled = true, -- subtle low-contrast edges support the black/red material layers
    }, parent)
end

local function gradient(parent, first, second, rotation)
    return new("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, first),
            ColorSequenceKeypoint.new(1, second),
        }),
        Rotation = rotation or 0,
    }, parent)
end

-- Three-stop gradients keep the requested red-left -> deep-red -> black direction.
local function gradientStops(parent, stops, rotation)
    local keypoints = {}
    local count = #stops
    for index, color in ipairs(stops) do
        local time = (index - 1) / math.max(1, count - 1)
        keypoints[#keypoints + 1] = ColorSequenceKeypoint.new(time, color)
    end
    return new("UIGradient", {
        Color = ColorSequence.new(keypoints),
        Rotation = rotation or 0,
    }, parent)
end

local function drawVectorIcon(parent, iconKind, size, color)
    if not parent or not parent.Parent then return false end
    local kind = tostring(iconKind or "")
    local aliases = {
        ["⚔"] = "blades", ["☷"] = "sliders", ["♛"] = "crown",
        ["◎"] = "target", ["◉"] = "target", ["▷"] = "play",
        ["☼"] = "sun", ["↺"] = "refresh",
    }
    kind = aliases[kind] or kind

    local s = math.max(0.55, (tonumber(size) or 29) / 29)
    local tint = color or Color3.fromRGB(255, 225, 230)
    local z = parent.ZIndex + 1
    local function p(value) return value * s end
    local function line(x1, y1, x2, y2, thickness)
        local dx, dy = p(x2 - x1), p(y2 - y1)
        local length = math.sqrt(dx * dx + dy * dy)
        if length < 0.5 then return end
        local item = new("Frame", {
            Name = "VectorIconStroke",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(p((x1 + x2) * 0.5), p((y1 + y2) * 0.5)),
            Size = UDim2.fromOffset(length, math.max(1.25, p(thickness or 2))),
            Rotation = math.deg(math.atan2(dy, dx)),
            BackgroundColor3 = tint,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = z,
        }, parent)
        corner(item, math.max(1, p((thickness or 2) * 0.5)))
    end
    local function ring(cx, cy, diameter, thickness)
        local item = new("Frame", {
            Name = "VectorIconRing",
            Position = UDim2.fromOffset(p(cx - diameter * 0.5), p(cy - diameter * 0.5)),
            Size = UDim2.fromOffset(p(diameter), p(diameter)),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = z,
        }, parent)
        corner(item, p(diameter * 0.5))
        outline(item, tint, 0.06, math.max(1, p(thickness or 1.8)))
    end
    local function dot(cx, cy, diameter)
        local item = new("Frame", {
            Name = "VectorIconDot",
            Position = UDim2.fromOffset(p(cx - diameter * 0.5), p(cy - diameter * 0.5)),
            Size = UDim2.fromOffset(p(diameter), p(diameter)),
            BackgroundColor3 = tint,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = z,
        }, parent)
        corner(item, p(diameter * 0.5))
    end

    if kind == "blades" or kind == "crossed-blades" then
        line(5, 5, 17, 17, 2.0)
        line(24, 5, 12, 17, 2.0)
        line(14, 14, 20, 20, 2.5)
        line(9, 14, 15, 20, 2.5)
        line(18, 18, 23, 23, 2.2)
        line(11, 18, 6, 23, 2.2)
        dot(4.8, 24, 3)
        dot(24.2, 24, 3)
    elseif kind == "sliders" then
        line(5, 8, 24, 8, 1.8)
        line(5, 14.5, 24, 14.5, 1.8)
        line(5, 21, 24, 21, 1.8)
        dot(11, 8, 5)
        dot(19, 14.5, 5)
        dot(9, 21, 5)
    elseif kind == "crown" then
        line(5, 11, 9, 17, 1.9)
        line(9, 17, 14.5, 8, 1.9)
        line(14.5, 8, 20, 17, 1.9)
        line(20, 17, 24, 11, 1.9)
        line(5, 11, 7.5, 22, 1.9)
        line(24, 11, 21.5, 22, 1.9)
        line(7.5, 22, 21.5, 22, 1.9)
        dot(5, 10, 3.5)
        dot(14.5, 7, 3.5)
        dot(24, 10, 3.5)
    elseif kind == "target" then
        ring(14.5, 14.5, 17, 1.8)
        ring(14.5, 14.5, 7, 1.6)
        line(14.5, 2.8, 14.5, 7, 1.7)
        line(14.5, 22, 14.5, 26.2, 1.7)
        line(2.8, 14.5, 7, 14.5, 1.7)
        line(22, 14.5, 26.2, 14.5, 1.7)
    elseif kind == "waves" then
        line(4, 9, 9, 12, 1.9)
        line(9, 12, 14, 9, 1.9)
        line(14, 9, 19, 12, 1.9)
        line(19, 12, 24, 9, 1.9)
        line(4, 16, 9, 19, 1.9)
        line(9, 19, 14, 16, 1.9)
        line(14, 16, 19, 19, 1.9)
        line(19, 19, 24, 16, 1.9)
        line(7, 23, 21, 23, 1.9)
    elseif kind == "play" then
        line(9, 5, 22, 14.5, 2.2)
        line(22, 14.5, 9, 24, 2.2)
        line(9, 24, 9, 5, 2.2)
    elseif kind == "sun" then
        ring(14.5, 14.5, 9, 1.9)
        line(14.5, 2.5, 14.5, 6, 1.8)
        line(14.5, 23, 14.5, 26.5, 1.8)
        line(2.5, 14.5, 6, 14.5, 1.8)
        line(23, 14.5, 26.5, 14.5, 1.8)
        line(5.8, 5.8, 8.4, 8.4, 1.8)
        line(20.6, 20.6, 23.2, 23.2, 1.8)
        line(20.6, 8.4, 23.2, 5.8, 1.8)
        line(5.8, 23.2, 8.4, 20.6, 1.8)
    elseif kind == "refresh" then
        line(21, 10, 18, 6, 1.9)
        line(18, 6, 11, 6, 1.9)
        line(11, 6, 6, 11, 1.9)
        line(6, 11, 6, 18, 1.9)
        line(6, 18, 11, 23, 1.9)
        line(11, 23, 19, 23, 1.9)
        line(19, 23, 23, 18, 1.9)
        line(23, 18, 23, 14, 1.9)
        line(21, 10, 21, 15, 1.9)
        line(21, 10, 16, 10, 1.9)
    else
        return false
    end
    return true
end

local function makeLabel(parent, text, size, properties)
    local props = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = text or "",
        Font = Enum.Font.Gotham,
        TextSize = size or 14,
        TextColor3 = Color3.fromRGB(250, 248, 249),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextStrokeTransparency = 0.38,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = false,
        RichText = false,
    }
    for key, value in pairs(properties or {}) do
        props[key] = value
    end
    return new("TextLabel", props, parent)
end

-- Button visuals are never rendered by a text-capable button class. The
-- ImageButton is an input-only hit target; all copy is a sibling TextLabel.
-- This avoids relying on text-rendering button surfaces on mobile.
local BUTTON_LABELS = setmetatable({}, {__mode = "k"})
local BUTTON_TEXT_KEYS = {
    Text = true, TextSize = true, Font = true, TextColor3 = true,
    TextStrokeColor3 = true, TextStrokeTransparency = true, TextTransparency = true,
    TextXAlignment = true, TextYAlignment = true, TextWrapped = true,
    TextScaled = true, TextTruncate = true, RichText = true,
}
local function makeButton(parent, properties)
    properties = properties or {}
    local imageProps = {
        AutoButtonColor = false,
        Active = true,
        Selectable = true,
        Image = "",
        ImageTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(34, 22, 29),
        BackgroundTransparency = 0,
    }
    local labelProps = {
        Text = "",
        TextSize = 13,
        Font = Enum.Font.GothamMedium,
        TextColor3 = Color3.fromRGB(250, 248, 249),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextStrokeTransparency = 0.18,
        TextTransparency = 0,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = false,
        RichText = false,
    }
    for key, value in pairs(properties) do
        if BUTTON_TEXT_KEYS[key] then
            labelProps[key] = value
        else
            imageProps[key] = value
        end
    end
    local button = new("ImageButton", imageProps, parent)
    if labelProps.Text ~= nil and tostring(labelProps.Text) ~= "" then
        local label = makeLabel(button, tostring(labelProps.Text), labelProps.TextSize, {
            Name = "ButtonText",
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0, 0),
            Font = labelProps.Font,
            TextColor3 = labelProps.TextColor3,
            TextStrokeColor3 = labelProps.TextStrokeColor3,
            TextStrokeTransparency = labelProps.TextStrokeTransparency,
            TextTransparency = labelProps.TextTransparency,
            TextXAlignment = labelProps.TextXAlignment,
            TextYAlignment = labelProps.TextYAlignment,
            TextWrapped = labelProps.TextWrapped,
            TextScaled = labelProps.TextScaled,
            TextTruncate = labelProps.TextTruncate,
            RichText = labelProps.RichText,
            Active = false,
            Selectable = false,
            ZIndex = (tonumber(imageProps.ZIndex) or 1) + 1,
        })
        BUTTON_LABELS[button] = label
    end
    return button
end

local function getButtonLabel(button)
    return button and BUTTON_LABELS[button] or nil
end

-- Property-aware tween cancellation. A new tween only cancels another tween
-- when both are trying to modify the same property on the same instance.
local activeTweens = setmetatable({}, {__mode = "k"})
local function tween(instance, duration, properties, style, direction)
    if not instance or not instance.Parent then
        return nil
    end
    local registry = activeTweens[instance]
    if not registry then
        registry = {}
        activeTweens[instance] = registry
    end

    local conflicts = {}
    for property in pairs(properties) do
        local oldTween = registry[property]
        if oldTween then
            conflicts[oldTween] = true
        end
    end
    for oldTween in pairs(conflicts) do
        for property, registered in pairs(registry) do
            if registered == oldTween then
                registry[property] = nil
            end
        end
        pcall(function() oldTween:Cancel() end)
    end

    local info = TweenInfo.new(
        math.max(0.01, duration or 0.2),
        style or Enum.EasingStyle.Quint,
        direction or Enum.EasingDirection.Out
    )
    local created = TweenService:Create(instance, info, properties)
    for property in pairs(properties) do
        registry[property] = created
    end
    local completedConnection
    completedConnection = created.Completed:Connect(function()
        if completedConnection then
            completedConnection:Disconnect()
        end
        for property, registered in pairs(registry) do
            if registered == created then
                registry[property] = nil
            end
        end
    end)
    created:Play()
    return created
end

-- Boncuti-style spring controller. Springs are stepped by the existing shared
-- RenderStepped worker below; no per-control frame connections are created.
local Spring = {}
Spring.__index = Spring
local activeSprings = {}

function Spring.new(initial, stiffness, damping, callback, epsilon)
    local self = setmetatable({}, Spring)
    self.Value = initial
    self.Target = initial
    self.Velocity = 0
    self.Stiffness = stiffness or 300
    self.Damping = damping or 26
    self.Callback = callback
    self.Epsilon = epsilon or 0.01
    if callback then callback(initial) end
    return self
end

function Spring:Set(target)
    self.Target = target
    activeSprings[self] = true
end

function Spring:Snap(value)
    self.Value = value
    self.Target = value
    self.Velocity = 0
    activeSprings[self] = nil
    if self.Callback then self.Callback(value) end
end

local function stepSprings(dt)
    dt = math.min(dt, 1 / 20)
    local steps = math.max(1, math.ceil(dt / (1 / 120)))
    local h = dt / steps
    local pending = {}
    for spring in pairs(activeSprings) do
        table.insert(pending, spring)
    end
    for _, spring in ipairs(pending) do
        local value, velocity = spring.Value, spring.Velocity
        for _ = 1, steps do
            local acceleration = spring.Stiffness * (spring.Target - value) - spring.Damping * velocity
            velocity += acceleration * h
            value += velocity * h
        end
        if math.abs(spring.Target - value) < spring.Epsilon and math.abs(velocity) < spring.Epsilon * 8 then
            value, velocity = spring.Target, 0
            activeSprings[spring] = nil
        end
        spring.Value, spring.Velocity = value, velocity
        if spring.Callback then spring.Callback(value) end
    end
end

-- Shared motion system used by every interactive control. The presets are
-- intentionally tuned once here so buttons, nav pills, toggles, sliders and
-- dropdown selection pills share one consistent spring/elastic language.
local LiquidMotion = {Version = 3, Name = "ThanhduyLiquidMotion"}
local LIQUID_MOTION_PRESETS = {
    Window = {Stiffness = 310, Damping = 28, Epsilon = 0.001},
    Navigation = {Stiffness = 390, Damping = 34, Epsilon = 0.14},
    NavigationElastic = {Stiffness = 510, Damping = 31, Epsilon = 0.008},
    BackElastic = {Stiffness = 540, Damping = 34, Epsilon = 0.008},
    Press = {Stiffness = 690, Damping = 43, Epsilon = 0.0008},
    Toggle = {Stiffness = 610, Damping = 43, Epsilon = 0.001},
    ToggleElastic = {Stiffness = 560, Damping = 29, Epsilon = 0.008},
    Slider = {Stiffness = 820, Damping = 58, Epsilon = 0.001},
    SliderTrail = {Stiffness = 330, Damping = 39, Epsilon = 0.002},
    SliderElastic = {Stiffness = 460, Damping = 27, Epsilon = 0.008},
    Dropdown = {Stiffness = 880, Damping = 62, Epsilon = 0.02},
    DropdownElastic = {Stiffness = 480, Damping = 25, Epsilon = 0.008},
    RubberBand = {Stiffness = 520, Damping = 42, Epsilon = 0.04},
    GlassVeil = {Stiffness = 560, Damping = 44, Epsilon = 0.004},
    GlassBlur = {Stiffness = 240, Damping = 30, Epsilon = 0.05},
}

-- Shared tween entry point: uses the same per-instance/property cancellation registry
-- as every other LiquidMotion control. Dropdown shape, Metaball and panel reveal call
-- this one method with a single progress driver.
function LiquidMotion.Tween(instance, duration, properties, style, direction)
    return tween(instance, duration, properties, style, direction)
end

function LiquidMotion.CreateSpring(profileName, initial, callback, epsilon, overrides)
    local preset = LIQUID_MOTION_PRESETS[tostring(profileName or "Navigation")] or LIQUID_MOTION_PRESETS.Navigation
    local stiffness = preset.Stiffness
    local damping = preset.Damping
    local threshold = epsilon or preset.Epsilon
    if type(overrides) == "table" then
        stiffness = tonumber(overrides.Stiffness) or stiffness
        damping = tonumber(overrides.Damping) or damping
        threshold = tonumber(overrides.Epsilon) or threshold
    end
    return Spring.new(tonumber(initial) or 0, stiffness, damping, callback, threshold)
end

function LiquidMotion.CreateStretch(profileName, callback, epsilon)
    local handle = {Value = 0, Enabled = true}
    local spring = LiquidMotion.CreateSpring(profileName or "DropdownElastic", 0, function(value)
        handle.Value = math.clamp(value, -1, 1)
        if handle.Enabled and type(callback) == "function" then
            callback(handle.Value)
        end
    end, epsilon)
    handle.Spring = spring
    function handle:Set(amount)
        if not self.Enabled then return end
        spring:Set(math.clamp(tonumber(amount) or 0, -1, 1))
    end
    function handle:Pull(amount)
        self:Set(amount)
    end
    function handle:Release(velocity)
        if not self.Enabled then return end
        if velocity ~= nil then spring.Velocity = math.clamp(tonumber(velocity) or 0, -5, 5) end
        spring:Set(0)
    end
    function handle:Snap(amount)
        if not self.Enabled then return end
        spring:Snap(math.clamp(tonumber(amount) or 0, -1, 1))
    end
    function handle:Destroy()
        self.Enabled = false
        activeSprings[spring] = nil
    end
    return handle
end

-- ---------------------------------------------------------------------------
-- LiquidMotion.PillBloom  --  AUXILIARY ANIMATION SYSTEM (bung tròn ra / bung tròn vô)
--
-- *** ONLY for the dropdown APIs: Tab:CreateDropdown, Tab:CreateDropdownTab and
-- *** Section:CreateDropdown (all go through createBloomDropdown). Toggles, sliders and
-- *** every other control keep their own LiquidMotion springs and must not use this.
--
-- Why it exists: every dropdown trigger is a LONG PILL (150x34 tab pill or a full card row), so the
-- old "round seed + bud" metaball looked wrong on it. Here the trigger pill itself is the source lobe:
--   open : the long pill gathers into a drop -> a round bud pulls away from it on a gooey neck
--          -> the neck thins and snaps -> the drop melts away -> the bud blooms (circle -> panel).
--   close: the exact mirror (panel -> round bud -> neck re-forms -> drop swells back into the
--          original long pill), so the trigger can be restored without a pop.
-- Timing follows the OriginOS 7 reference (30 fps source): the bubble stays almost circular while
-- it is small, grows downward first, text is revealed only after ~45% and hidden first on close.
-- ---------------------------------------------------------------------------
LiquidMotion.PillBloom = {}

local function bloomSmooth(t)
    t = math.clamp(t, 0, 1)
    return t * t * (3 - 2 * t)
end

-- direction: "Open" | "Close". Open is ease-out like the reference; close is a calmer in-out.
function LiquidMotion.PillBloom.Ease(direction, t, bounce)
    t = math.clamp(tonumber(t) or 0, 0, 1)
    if direction == "Close" then
        local e = bloomSmooth(t)
        if bounce ~= false then e = e - 0.035 * math.sin(math.pi * math.clamp(t / 0.20, 0, 1)) end
        return e
    end
    local e = 0.65 * (1 - (1 - t) ^ 2.6) + 0.35 * bloomSmooth(t)
    if bounce ~= false then e = e + 0.04 * math.sin(math.pi * math.clamp((t - 0.55) / 0.45, 0, 1)) end
    return e
end

-- cfg: OriginX/OriginY (trigger centre), PillWidth/PillHeight (trigger size), FinalX/FinalY (panel
--      top-left), Width/Height (panel), PanelRadius, Segments.
-- p may exceed 1 (settle overshoot). `out` is reused every frame to avoid garbage.
function LiquidMotion.PillBloom.Solve(p, cfg, out)
    local g = out or {}
    p = math.max(tonumber(p) or 0, 0)
    local pc = math.clamp(p, 0, 1)
    local over = math.max(p - 1, 0)
    local ox, oy = cfg.OriginX, cfg.OriginY
    local menuW, menuH = cfg.Width, cfg.Height
    local pillW0 = math.max(cfg.PillWidth or 40, 20)
    local pillH0 = math.max(cfg.PillHeight or 34, 18)
    local finalCX = cfg.FinalX + menuW * 0.5
    local finalCY = cfg.FinalY + menuH * 0.5
    local panelRadius = cfg.PanelRadius or 22

    -- Source lobe = the trigger pill: gathers into a drop (width -> ~height) INSIDE the growing bud,
    -- then melts away, so no stray lump is left sticking out of the bubble.
    local squeeze = bloomSmooth(pc / 0.30)
    local dissolve = bloomSmooth((pc - 0.10) / 0.38)
    local dropD = pillH0 * 1.02
    local pillW = (pillW0 + (dropD - pillW0) * squeeze) * (1 - dissolve)
    local pillH = pillH0 * (1 + 0.10 * math.sin(math.pi * squeeze)) * (1 - dissolve)

    -- Bud (the dropdown panel itself): a quick round "bloop" first (like the reference bubble),
    -- then it keeps growing downward first and widens after.
    local bud0 = pillH0 * 0.9
    local travel = bloomSmooth(pc / 0.84)
    local early = bloomSmooth(pc / 0.24)
    local wFrac = 0.30 * early + 0.70 * bloomSmooth((pc - 0.10) / 0.90)
    local hFrac = 0.34 * early + 0.66 * bloomSmooth(pc / 0.96)
    local pulse = math.sin(math.pi * math.clamp(pc / 0.5, 0, 1))
    local width = math.max(bud0, bud0 + (menuW - bud0) * wFrac - 3 * pulse + over * menuW * 0.35)
    local height = math.max(bud0, bud0 + (menuH - bud0) * hFrac + 7 * pulse + over * menuH * 0.35)
    local cx = ox + (finalCX - ox) * travel
    local travelY = bloomSmooth(pc / 0.62)              -- drops downward a little ahead of sideways drift
    local cy = oy + (finalCY - oy) * travelY
    local half = math.min(width, height) * 0.5
    local roundKeep = bloomSmooth((pc - 0.35) / 0.65)  -- stays bubble-round until late

    g.Progress = pc
    g.X, g.Y = cx - width * 0.5, cy - height * 0.5
    g.Width, g.Height = width, height
    g.Radius = math.max(5, half + (panelRadius - half) * roundKeep)
    g.Mix = bloomSmooth((pc - 0.50) / 0.40)          -- flat liquid colour -> panel gradient
    g.RimFade = bloomSmooth((pc - 0.55) / 0.35)      -- red rim appears once it is a panel
    g.ContentFade = bloomSmooth((pc - 0.45) / 0.35)  -- text reveal (hidden first on close)
    -- Hand-over to / from the real trigger. Opening is instant (0.04); closing uses a long 0.16 window so the
    -- drop re-forms into the long pill and cross-fades onto the real trigger instead of popping in.
    g.Fade = bloomSmooth(pc / (cfg.Closing and 0.16 or 0.04))

    -- Pill lobe geometry.
    g.OriginX, g.OriginY = ox, oy
    g.PillWidth, g.PillHeight = pillW, pillH
    g.PillVisible = pillW > 1.5 and pillH > 1.5

    -- Neck: capsule chain from pill centre to bud centre, thickness follows the pill HEIGHT (not its
    -- width), stretches while the surfaces separate, thins, and snaps.
    local dx, dy = cx - ox, cy - oy
    local dist = math.sqrt(dx * dx + dy * dy)
    local ux, uy = 0, 1
    if dist > 0.001 then ux, uy = dx / dist, dy / dist end
    local extPill = math.abs(ux) * pillW * 0.5 + math.abs(uy) * pillH * 0.5
    local extBud = math.abs(ux) * width * 0.5 + math.abs(uy) * height * 0.5
    local gap = dist - extPill - extBud
    local hold = 1 - bloomSmooth(math.max(gap, 0) / 46)
    local rA = pillH * 0.5
    local rEnd = math.min(half, 24)
    local midBase = (rA + rEnd) * 0.5
    local midRadius = math.min(rA, rEnd) * 0.80 * hold
    local midFactor = midBase > 0.01 and math.clamp(midRadius / midBase, 0, 1) or 0
    g.NeckVisible = dist > 1 and midRadius > 0.6
    local count = cfg.Segments or 9
    g.NeckCount = count
    local neck = g.Neck
    if not neck then neck = {}; g.Neck = neck end
    if g.NeckVisible then
        local rotation = math.deg(math.atan2(dy, dx))
        local segmentLength = dist / count
        local function radiusAt(u)
            local base = rA + (rEnd - rA) * bloomSmooth(u)
            return base * (1 - (1 - midFactor) * math.sin(math.pi * u))
        end
        for index = 1, count do
            local seg = neck[index]
            if not seg then seg = {}; neck[index] = seg end
            local u0, u1 = (index - 1) / count, index / count
            local thickness = math.max(1, radiusAt(u0) + radiusAt(u1))
            local um = (u0 + u1) * 0.5
            seg.X, seg.Y = ox + dx * um, oy + dy * um
            seg.Length = segmentLength + thickness * 0.55
            seg.Thickness = thickness
            seg.Rotation = rotation
        end
    end
    return g
end

-- Renderer: pill lobe + capsule neck segments, one layer UNDER the panel (same base colour and a
-- flat gradient, so the surfaces fuse). The panel frame is the bud, so no extra bud piece exists.
function LiquidMotion.PillBloom.Create(parent, config)
    config = config or {}
    local zIndex = config.ZIndex or 41
    local segments = config.Segments or 9
    local baseColor = config.BaseColor or Color3.fromRGB(34, 9, 17)
    local flatColor = config.FlatColor or Color3.fromRGB(147, 30, 55)
    local handle = {Segments = segments, Neck = {}, Enabled = true}
    handle.Layer = new("Frame", {
        Name = "PillBloomLayer",
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = zIndex,
    }, parent)
    local function makePiece(name)
        local piece = new("Frame", {
            Name = name,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(2, 2),
            BackgroundColor3 = baseColor,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = zIndex,
        }, handle.Layer)
        corner(piece, 999)
        gradientStops(piece, {flatColor, flatColor, flatColor}, 90)
        return piece
    end
    handle.Pill = makePiece("PillLobe")
    for index = 1, segments do
        handle.Neck[index] = makePiece("PillNeck" .. tostring(index))
    end
    function handle:Render(g)
        if not self.Enabled or not self.Layer or not self.Layer.Parent then return end
        local transparency = 1 - 0.965 * g.Fade
        local pill = self.Pill
        if g.PillVisible then
            pill.Position = UDim2.fromOffset(g.OriginX, g.OriginY)
            pill.Size = UDim2.fromOffset(g.PillWidth, g.PillHeight)
            pill.BackgroundTransparency = transparency
        else
            pill.BackgroundTransparency = 1
        end
        for index = 1, self.Segments do
            local piece = self.Neck[index]
            local seg = g.Neck[index]
            if piece then
                if g.NeckVisible and seg then
                    piece.Position = UDim2.fromOffset(seg.X, seg.Y)
                    piece.Size = UDim2.fromOffset(seg.Length, seg.Thickness)
                    piece.Rotation = seg.Rotation
                    piece.BackgroundTransparency = transparency
                else
                    piece.BackgroundTransparency = 1
                end
            end
        end
    end
    function handle:Destroy()
        self.Enabled = false
        if self.Layer then
            pcall(function() self.Layer:Destroy() end)
            self.Layer = nil
        end
    end
    return handle
end

-- ---------------------------------------------------------------------------
-- LiquidMotion.GlassBlur  --  live-blur layer of the liquid-glass system (gray glass window)
--
--   Screen  : the REAL live blur. A BlurEffect in Lighting blurs the world that shows through the
--             translucent gray window. Roblox has no per-GuiObject backdrop blur, so this is the only
--             genuine blur available; the GUI itself stays sharp on top of it. Every veil / dropdown mist
--             below adds a short "boost" to it, so the blur breathes together with the animations.
--   Mist    : frosted gray layer whose opacity is driven by an outside progress value (dropdown bloom).
--   Veil    : Mist + spring + swap queue. Content that is leaving is frosted over first and only then
--             swapped, so the old and the new content are never visible as two stacked layers.
--   Tracker : watches high-level navigation only (Root tabs, Page workspaces, Dropdown tab). Controls
--             (Toggle / Button / Slider / Paragraph / Label) are excluded and never tracked or blurred.
-- ---------------------------------------------------------------------------
LiquidMotion.GlassBlur = {}

local GLASS_BLUR_BASE = 16        -- BlurEffect.Size while the window is open
local GLASS_BLUR_BOOST = 6        -- 16 + 6 = 22, the same BlurEffect size as the Boncuti loader
local glassScreenState = {Enabled = false, Boosts = {}, Effect = nil, Spring = nil}

local function glassScreenTarget()
    if not glassScreenState.Enabled then return 0 end
    local strongest = 0
    for _, amount in pairs(glassScreenState.Boosts) do
        if amount > strongest then strongest = amount end
    end
    return GLASS_BLUR_BASE + GLASS_BLUR_BOOST * math.clamp(strongest, 0, 1)
end

local function ensureGlassEffect()
    local effect = glassScreenState.Effect
    if effect and effect.Parent then return effect end
    local ok, created = pcall(function()
        local previous = Lighting:FindFirstChild("ThanhduyLiveBlur")
        if previous then previous:Destroy() end
        return new("BlurEffect", {Name = "ThanhduyLiveBlur", Size = 0, Enabled = false}, Lighting)
    end)
    if ok and created then
        glassScreenState.Effect = created
        return created
    end
    return nil
end

glassScreenState.Spring = LiquidMotion.CreateSpring("GlassBlur", 0, function(value)
    local effect = glassScreenState.Effect
    if effect and effect.Parent then
        effect.Size = math.max(0, value)
        effect.Enabled = value > 0.05
    end
end)

LiquidMotion.GlassBlur.Screen = {}
local GlassScreen = LiquidMotion.GlassBlur.Screen

function GlassScreen:Refresh()
    if glassScreenState.Spring then glassScreenState.Spring:Set(glassScreenTarget()) end
end

function GlassScreen:Enable(enabled)
    glassScreenState.Enabled = enabled == true
    if glassScreenState.Enabled then ensureGlassEffect() end
    self:Refresh()
end

function GlassScreen:Boost(key, amount)
    if key == nil then return end
    amount = math.clamp(tonumber(amount) or 0, 0, 1)
    if amount <= 0.001 then
        glassScreenState.Boosts[key] = nil
    else
        glassScreenState.Boosts[key] = amount
    end
    self:Refresh()
end

function GlassScreen:Destroy()
    glassScreenState.Enabled = false
    table.clear(glassScreenState.Boosts)
    if glassScreenState.Spring then activeSprings[glassScreenState.Spring] = nil end
    local effect = glassScreenState.Effect
    glassScreenState.Effect = nil
    if effect then pcall(function() effect:Destroy() end) end
end

-- Mist: frosted layer, opacity = MaxOpacity * amount. Colour is the gradient (white base x gradient).
function LiquidMotion.GlassBlur.CreateMist(parent, config)
    config = config or {}
    local handle = {Amount = 0, MaxOpacity = config.MaxOpacity or 0.6}
    local frame = new("Frame", {
        Name = config.Name or "GlassMist",
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = false,
        Visible = false,
        ZIndex = config.ZIndex or 90,
    }, parent)
    handle.Frame = frame
    handle.Corner = corner(frame, config.Radius or 16)
    gradientStops(frame, config.Stops or {
        Color3.fromRGB(34, 35, 42),
        Color3.fromRGB(14, 15, 20),
        Color3.fromRGB(4, 4, 7),
    }, 90)
    function handle:Render(amount, radius)
        amount = math.clamp(tonumber(amount) or 0, 0, 1)
        self.Amount = amount
        if not frame.Parent then return end
        frame.Visible = amount > 0.012
        frame.BackgroundTransparency = 1 - self.MaxOpacity * amount
        if radius then self.Corner.CornerRadius = UDim.new(0, radius) end
    end
    function handle:Destroy()
        pcall(function() frame:Destroy() end)
    end
    return handle
end

-- Veil: spring-driven Mist with an ordered swap queue (rapid tab switching safe).
function LiquidMotion.GlassBlur.CreateVeil(parent, config)
    config = config or {}
    local mist = LiquidMotion.GlassBlur.CreateMist(parent, {
        Name = config.Name or "GlassVeil",
        ZIndex = config.ZIndex or 90,
        Radius = config.Radius or 16,
        MaxOpacity = config.MaxOpacity or 0.86,
        Stops = config.Stops or {
            Color3.fromRGB(34, 35, 42),
            Color3.fromRGB(14, 15, 20),
            Color3.fromRGB(4, 4, 7),
        },
    })
    local handle = {Mist = mist, Frame = mist.Frame, Amount = 0, Queue = {}, BoostKey = {}}

    local function render(value)
        local amount = math.clamp(value, 0, 1)
        handle.Amount = amount
        mist:Render(amount)
        GlassScreen:Boost(handle.BoostKey, amount)
        local queue = handle.Queue
        if #queue == 0 then return end
        -- Entries run strictly in the order they were queued; one that is not covered yet blocks the rest.
        local ready, rest, blocked = {}, {}, false
        for _, entry in ipairs(queue) do
            if not entry.Done then
                if not blocked and amount >= entry.At then
                    table.insert(ready, entry)
                else
                    blocked = true
                    table.insert(rest, entry)
                end
            end
        end
        handle.Queue = rest
        for _, entry in ipairs(ready) do entry.Run() end
    end
    handle.Spring = LiquidMotion.CreateSpring("GlassVeil", 0, render)

    function handle:HasPending()
        for _, entry in ipairs(self.Queue) do
            if not entry.Done then return true end
        end
        return false
    end
    function handle:Raise(goal)
        self.Spring:Set(math.max(self.Spring.Target, math.clamp(tonumber(goal) or 1, 0, 1)))
    end
    function handle:Release()
        if not self:HasPending() then self.Spring:Set(0) end
    end
    -- Runs fn once the veil covers the content (>= threshold). Fallback timer guarantees it always runs.
    function handle:WhenCovered(fn, threshold, timeout)
        local entry = {At = threshold or 0.8, Done = false}
        entry.Run = function()
            if entry.Done then return end
            entry.Done = true
            local ok, err = xpcall(fn, debug.traceback)
            if not ok then warn("[Thanhduy Hub glass] " .. tostring(err)) end
        end
        if not mist.Frame.Parent or (not self:HasPending() and self.Amount >= entry.At) then
            entry.Run()
            return entry
        end
        table.insert(self.Queue, entry)
        task.delay(timeout or 0.22, entry.Run)
        return entry
    end
    -- Short frost pulse: content swaps while covered, then the frost lifts.
    function handle:Pulse(peak, fn, timeout)
        peak = math.clamp(tonumber(peak) or 0.6, 0.1, 1)
        self:Raise(peak)
        return self:WhenCovered(function()
            local ok, err = xpcall(fn, debug.traceback)
            if not ok then warn("[Thanhduy Hub glass] " .. tostring(err)) end
            self:Release()
        end, peak * 0.86, timeout)
    end
    function handle:Destroy()
        activeSprings[self.Spring] = nil
        GlassScreen:Boost(self.BoostKey, 0)
        mist:Destroy()
    end
    return handle
end

-- Tracker: records changes of HIGH-LEVEL tabs only. Toggle / Button / Slider / Paragraph / Label are excluded.
function LiquidMotion.GlassBlur.CreateTracker()
    local tracker = {
        Tracked = {Root = true, Workspace = true, Dropdown = true},
        Excluded = {Toggle = true, Button = true, Slider = true, Paragraph = true, Label = true},
        Current = {},
        Tickets = {},
        History = {},
        HistoryLimit = 48,
        Listeners = {},
    }
    function tracker:IsTracked(kind)
        kind = tostring(kind)
        return self.Tracked[kind] == true and self.Excluded[kind] ~= true
    end
    function tracker:GetCurrent(kind)
        return self.Current[tostring(kind)]
    end
    function tracker:IsCurrent(kind, ticket)
        return self.Tickets[tostring(kind)] == ticket
    end
    function tracker:OnChanged(listener)
        table.insert(self.Listeners, listener)
        return {
            Disconnect = function()
                local index = table.find(self.Listeners, listener)
                if index then table.remove(self.Listeners, index) end
            end,
        }
    end
    -- Returns the entry when the destination really changed, nil for an excluded kind or no change.
    function tracker:Track(kind, destination, extra)
        kind = tostring(kind)
        if not self:IsTracked(kind) then return nil end
        destination = tostring(destination)
        local from = self.Current[kind]
        if from == destination then return nil end
        local ticket = (self.Tickets[kind] or 0) + 1
        self.Tickets[kind] = ticket
        self.Current[kind] = destination
        local entry = {Kind = kind, From = from, To = destination, Ticket = ticket, At = os.clock()}
        if type(extra) == "table" then
            for key, value in pairs(extra) do
                if entry[key] == nil then entry[key] = value end
            end
        end
        table.insert(self.History, entry)
        if #self.History > self.HistoryLimit then table.remove(self.History, 1) end
        for _, listener in ipairs(table.clone(self.Listeners)) do
            local ok, err = pcall(listener, entry)
            if not ok then warn("[Thanhduy Hub tracker] " .. tostring(err)) end
        end
        return entry
    end
    return tracker
end

local activePressBindings = setmetatable({}, {__mode = "k"})
track(UserInputService.InputEnded:Connect(function(input)
    for handle in pairs(activePressBindings) do
        if handle.Input == input then
            handle.Input = nil
            handle.LastRelease = os.clock()
            if handle.Spring then handle.Spring:Set(1) end
        end
    end
end))

function LiquidMotion.AttachPress(button, scaleObject, config)
    config = config or {}
    if not button or not button.Parent or not scaleObject or not scaleObject.Parent then
        return nil
    end
    local pressScale = math.clamp(tonumber(config.PressScale) or 0.985, 0.92, 1)
    local handle = {
        Button = button,
        ScaleObject = scaleObject,
        Input = nil,
        LastRelease = -math.huge,
        Connections = {},
        Enabled = true,
    }
    local function connect(signal, callback)
        local connection = signal:Connect(callback)
        table.insert(handle.Connections, connection)
        return connection
    end
    handle.Spring = LiquidMotion.CreateSpring("Press", 1, function(value)
        if handle.Enabled and scaleObject and scaleObject.Parent then
            scaleObject.Scale = value
        end
    end)
    connect(button.InputBegan, function(input)
        if not handle.Enabled then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then return end
        handle.Input = input
        handle.Spring:Set(pressScale)
    end)
    connect(button.Activated, function()
        if not handle.Enabled then return end
        -- Keyboard/gamepad activation receives a short pulse; pointer release
        -- already returns the same spring and must not double-trigger it.
        if not handle.Input and os.clock() - handle.LastRelease > 0.16 then
            handle.Spring:Snap(pressScale)
            handle.Spring:Set(1)
        end
    end)
    connect(button.Destroying, function()
        handle:Destroy()
    end)
    activePressBindings[handle] = true
    function handle:Destroy()
        if not self.Enabled then return end
        self.Enabled = false
        activePressBindings[self] = nil
        self.Input = nil
        for _, connection in ipairs(self.Connections) do
            pcall(function() connection:Disconnect() end)
        end
        table.clear(self.Connections)
        if self.Spring then
            activeSprings[self.Spring] = nil
            self.Spring = nil
        end
        if self.ScaleObject and self.ScaleObject.Parent then
            self.ScaleObject.Scale = 1
        end
    end
    return handle
end

-- One gesture binder feeds directional pointer velocity into the same
-- CreateStretch spring used by dropdown, nav, toggle and slider controls.
function LiquidMotion.BindGestureStretch(gui, stretch, config)
    config = config or {}
    if not gui or not gui.Parent or not stretch then return nil end
    local axis = string.lower(tostring(config.Axis or "x"))
    if axis ~= "x" and axis ~= "y" then axis = "x" end
    local maxVelocity = math.max(120, tonumber(config.MaxVelocity) or 1200)
    local inputState
    local handle = {Connections = {}, Enabled = true}
    local function connect(signal, callback)
        local connection = signal:Connect(callback)
        table.insert(handle.Connections, connection)
        return connection
    end
    connect(gui.InputBegan, function(input)
        if not handle.Enabled then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then return end
        inputState = {
            Input = input,
            LastPosition = axis == "x" and input.Position.X or input.Position.Y,
            LastAt = os.clock(),
        }
    end)
    connect(UserInputService.InputChanged, function(input)
        local state = inputState
        if not handle.Enabled or not state then return end
        local matches = input == state.Input
            or (state.Input.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseMovement)
        if not matches then return end
        local position = axis == "x" and input.Position.X or input.Position.Y
        local now = os.clock()
        local elapsed = math.max(1 / 240, now - state.LastAt)
        local velocity = (position - state.LastPosition) / elapsed
        stretch:Pull(math.clamp(velocity / maxVelocity, -1, 1))
        state.LastPosition = position
        state.LastAt = now
    end)
    connect(UserInputService.InputEnded, function(input)
        local state = inputState
        if not handle.Enabled or not state or input ~= state.Input then return end
        inputState = nil
        stretch:Release()
    end)
    connect(gui.Destroying, function()
        handle:Destroy()
    end)
    function handle:Destroy()
        if not self.Enabled then return end
        self.Enabled = false
        inputState = nil
        for _, connection in ipairs(self.Connections) do
            pcall(function() connection:Disconnect() end)
        end
        table.clear(self.Connections)
        if stretch and stretch.Enabled then stretch:Release() end
    end
    return handle
end

function LiquidMotion.GetVersion()
    return LiquidMotion.Version
end

function LiquidMotion.ApplyPress(gui, scaleObject, config)
    return LiquidMotion.AttachPress(gui, scaleObject, config)
end

function LiquidMotion.BindElasticGesture(gui, stretch, config)
    return LiquidMotion.BindGestureStretch(gui, stretch, config)
end

-- One public binder composes press feedback and directional elastic drag.
-- Every button-like API uses this facade; slider/toggle/dropdown retain the same
-- Spring/CreateStretch primitives for their own continuously-updated values.
function LiquidMotion.AttachControl(gui, scaleObject, config)
    config = config or {}
    local handle = {Enabled = true, Gui = gui, Parts = {}}
    if scaleObject and config.Press ~= false then
        handle.Press = LiquidMotion.AttachPress(gui, scaleObject, {
            PressScale = config.PressScale or 0.985,
        })
    end
    local stretch = config.Stretch
    handle.Stretch = stretch
    if stretch then
        handle.Gesture = LiquidMotion.BindGestureStretch(gui, stretch, {
            Axis = config.Axis or "x",
            MaxVelocity = config.MaxVelocity or 1200,
        })
    end
    -- Compatibility aliases keep older API consumers working after the rebuild.
    handle.Spring = (handle.Press and handle.Press.Spring) or (stretch and stretch.Spring)
    function handle:Snap(value)
        if self.Press and self.Press.Spring then self.Press.Spring:Snap(value) end
        if self.Stretch then self.Stretch:Snap(value) end
    end
    function handle:Set(value)
        if self.Press and self.Press.Spring then self.Press.Spring:Set(value) end
        if self.Stretch then self.Stretch:Set(value) end
    end
    function handle:Release(velocity)
        if self.Stretch then self.Stretch:Release(velocity) end
        if self.Press and self.Press.Spring then self.Press.Spring:Set(1) end
    end
    function handle:Destroy()
        if not self.Enabled then return end
        self.Enabled = false
        if self.Gesture then self.Gesture:Destroy(); self.Gesture = nil end
        if self.Press then self.Press:Destroy(); self.Press = nil end
        for _, connection in ipairs(self.Parts) do pcall(function() connection:Disconnect() end) end
        table.clear(self.Parts)
    end
    if gui and gui.Destroying then
        table.insert(handle.Parts, gui.Destroying:Connect(function() handle:Destroy() end))
    end
    return handle
end

function LiquidMotion.GetPresets()
    local copy = {}
    for name, preset in pairs(LIQUID_MOTION_PRESETS) do
        copy[name] = {Stiffness = preset.Stiffness, Damping = preset.Damping, Epsilon = preset.Epsilon}
    end
    return copy
end

local trackAllSliderInput = {}
local trackAllSliderEnd = {}

local function safeCall(callback, ...)
    if type(callback) ~= "function" then
        return
    end
    local args = table.pack(...)
    task.spawn(function()
        local ok, err = xpcall(function()
            callback(table.unpack(args, 1, args.n))
        end, debug.traceback)
        if not ok then
            warn("[Thanhduy Hub callback] " .. tostring(err))
        end
    end)
end

local PALETTE = {
    -- UI palette follows the brighter Night Z Series reference. Vehicle colors
    -- remain isolated in VEHICLE_PALETTE and are not derived from this table.
    Background = Color3.fromRGB(16, 12, 17),
    Surface = Color3.fromRGB(44, 28, 38),
    Surface2 = Color3.fromRGB(66, 35, 47),
    Red = Color3.fromRGB(242, 43, 60),
    RedSoft = Color3.fromRGB(193, 33, 58),
    Text = Color3.fromRGB(252, 250, 251),
    TextSecondary = Color3.fromRGB(235, 225, 230),
    Muted = Color3.fromRGB(205, 189, 197),
    Border = Color3.fromRGB(181, 55, 79),
    Green = Color3.fromRGB(76, 225, 145),
    Gold = Color3.fromRGB(255, 219, 70),
    AccentText = Color3.fromRGB(255, 203, 211),
    CardStart = Color3.fromRGB(149, 30, 53),
    CardEnd = Color3.fromRGB(48, 26, 37),
    IconBox = Color3.fromRGB(138, 32, 53),
    IconStart = Color3.fromRGB(220, 43, 64),
    IconEnd = Color3.fromRGB(94, 21, 39),
    IconText = Color3.fromRGB(255, 247, 249),
    DropdownBorder = Color3.fromRGB(255, 78, 96),
    DropdownTextOutline = Color3.fromRGB(78, 11, 28),
}

local screenGui = new("ScreenGui", {
    Name = GUI_NAME,
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 70,
}, playerGui)

local overlay = new("Frame", {
    Name = "ThanhduyHubOverlay",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Visible = true,
}, screenGui)

local dimmer = new("Frame", {
    Name = "Dimmer",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0, 0, 0),
    BackgroundTransparency = 0.40,
    BorderSizePixel = 0,
    Active = false,
}, overlay)

local windowFrame = new("Frame", {
    Name = "ThanhduyWindow",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(760, 500),
    BackgroundColor3 = PALETTE.Background,
    BackgroundTransparency = 0.22, -- slightly translucent: the live BlurEffect shows through, colour stays black
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, overlay)
corner(windowFrame, 27)
outline(windowFrame, Color3.fromRGB(159, 54, 74), 0.18, 1.15)
local windowGradient = gradientStops(windowFrame, {Color3.fromRGB(64, 23, 38), Color3.fromRGB(36, 18, 29), Color3.fromRGB(16, 12, 18)}, 90)

local windowScale = new("UIScale", {Scale = 0.96}, windowFrame)

-- Procedural topographic contour clusters echo the NightHub window texture.
-- Rounded, offset loops give an organic map-line look without external image assets.
local patternLayer = new("Frame", {
    Name = "ContourPattern",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 1,
}, windowFrame)
local function createContourCluster(centerX, centerY, baseWidth, baseHeight, count, phase)
    phase = phase or 0
    for index = 1, count do
        local step = index - 1
        local width = baseWidth + step * 24
        local height = baseHeight + step * 17
        local offsetX = math.sin((index + phase) * 0.83) * step * 2.1
        local offsetY = math.cos((index + phase) * 0.67) * step * 1.6
        local ring = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(centerX, offsetX, centerY, offsetY),
            Size = UDim2.fromOffset(width, height),
            Rotation = math.sin((index + phase) * 0.52) * 7,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
        }, patternLayer)
        corner(ring, math.floor(height * (0.39 + (index % 3) * 0.025)))
        outline(ring,
            index % 3 == 0 and Color3.fromRGB(139, 30, 50) or Color3.fromRGB(88, 24, 38),
            0.72 + (index % 3) * 0.045,
            1
        )
    end
end
createContourCluster(0.10, 0.28, 124, 96, 10, 0)
createContourCluster(0.84, 0.24, 144, 118, 11, 1)
createContourCluster(0.34, 0.94, 190, 136, 10, 2)
createContourCluster(0.96, 0.88, 116, 92, 8, 3)

local glow = new("Frame", {
    Name = "RedAmbientGlow",
    Position = UDim2.new(0, 10, 0, 130),
    Size = UDim2.new(1, -20, 0, 215),
    BackgroundColor3 = Color3.fromRGB(164, 25, 46),
    BackgroundTransparency = 0.27,
    BorderSizePixel = 0,
    ZIndex = 2,
}, windowFrame)
corner(glow, 90)
new("UIGradient", {
    Rotation = 90,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 10, 24)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(242, 38, 63)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 12, 19)),
    }),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.70),
        NumberSequenceKeypoint.new(0.5, 0.12),
        NumberSequenceKeypoint.new(1, 0.76),
    }),
}, glow)

local header = new("Frame", {
    Name = "Header",
    Position = UDim2.fromOffset(18, 12),
    Size = UDim2.new(1, -36, 0, 48),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 10,
}, windowFrame)

local navBackdrop = new("Frame", {
    Name = "NavigationTrack",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.fromOffset(230, 36),
    BackgroundColor3 = PALETTE.Surface,
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
    ZIndex = 11,
}, header)
corner(navBackdrop, 18)
outline(navBackdrop, PALETTE.Border, 0.22, 1.1)
gradientStops(navBackdrop, {PALETTE.Surface2, PALETTE.Surface, PALETTE.Background}, 0)

local navHolder = new("Frame", {
    Name = "ThanhduyNavigation",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.fromOffset(230, 36),
    BackgroundTransparency = 1,
    ZIndex = 13,
    Active = true,
}, header)
new("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, navHolder)

local navIndicator = new("Frame", {
    Name = "LiquidGlassNavigationPill",
    AnchorPoint = Vector2.zero,
    Position = UDim2.fromOffset(0, 2),
    Size = UDim2.fromOffset(68, 32),
    BackgroundColor3 = PALETTE.Red,
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
    ZIndex = 12,
}, header)
corner(navIndicator, 16)
gradientStops(navIndicator, {PALETTE.Red, PALETTE.RedSoft, PALETTE.Surface2}, 90)
outline(navIndicator, Color3.fromRGB(255, 158, 171), 0.40, 1)

local navIndicatorSpring

local content = new("Frame", {
    Name = "TabContent",
    Position = UDim2.fromOffset(18, 67),
    Size = UDim2.new(1, -36, 1, -83),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 5,
}, windowFrame)

-- Public API surface intentionally follows Ui.lua's Window:CreateTab,
-- Window:SelectTab and Tab:CreateSection, then extends the section controls.
local createBloomDropdown -- shared by every root tab through Tab:CreateDropdown
local categoryDropdown -- category picker state attached through the same tab API
local DROPDOWN_CLOSE_DURATION = 0.62 -- shared by the full, clearly visible reverse metaball bloom and parent-page lifecycle
local Window = {}
Window.__index = Window
local Tab = {}
Tab.__index = Tab
local Section = {}
Section.__index = Section

local uiWindow = setmetatable({
    Gui = screenGui,
    Root = windowFrame,
    Overlay = overlay,
    Content = content,
    NavHolder = navHolder,
    Tabs = {},
    TabMap = {},
    ActiveTab = nil,
    Config = {},
    Motion = LiquidMotion,
    LiquidMotion = LiquidMotion,
    Visible = true,
    TransitionToken = 0,
    ToggleKey = Enum.KeyCode.RightShift,
    AcrylicEnabled = true,
}, Window)

local windowMotion = LiquidMotion.CreateSpring("Window", 1, function(value)
    if windowScale and windowScale.Parent then
        windowScale.Scale = responsiveScale * value
    end
end)

-- High-level navigation tracking + frost veil over the tab content (LiquidMotion.GlassBlur).
-- Root tab changes (Home / Page / About) are tracked; the veil frosts the old page, the pages are swapped
-- while covered, then the frost lifts over the new page. Controls are never tracked or blurred.
local transitionVeil = LiquidMotion.GlassBlur.CreateVeil(content, {
    Name = "TabTransitionGlassVeil",
    ZIndex = 90,
    Radius = 16,
    MaxOpacity = 0.86,
})
uiWindow.Tracker = LiquidMotion.GlassBlur.CreateTracker()
uiWindow.TransitionVeil = transitionVeil
-- Whole-UI blur while any dropdown is open (Boncuti loader look): the dropdown dims its own parent;
-- this veil covers the header / navigation / dock so the entire window is blurred.
uiWindow.DimUsers = {}
uiWindow.HeaderDimVeil = LiquidMotion.GlassBlur.CreateVeil(header, {
    Name = "HeaderDropdownBlurVeil",
    ZIndex = 80,
    Radius = 12,
    MaxOpacity = 0.5,
})
uiWindow.Tracker:OnChanged(function(entry)
    if entry.Kind ~= "Root" or entry.Instant == true or Destroyed or not uiWindow.Visible then return end
    local previousTab = uiWindow.TabMap[tostring(entry.From)]
    local nextTab = uiWindow.TabMap[tostring(entry.To)]
    if not previousTab or not nextTab then return end
    previousTab.Token += 1 -- cancels any delayed hide that an older switch queued for these pages
    nextTab.Token += 1
    if previousTab.Page.Visible then
        tween(previousTab.Page, 0.18, {Position = UDim2.fromOffset(-16, 0)}, Enum.EasingStyle.Quint)
        tween(previousTab.PageScale, 0.18, {Scale = 1.025}, Enum.EasingStyle.Quint)
    end
    transitionVeil:Raise(1)
    transitionVeil:WhenCovered(function()
        local target = uiWindow.ActiveTab -- always the newest request, so rapid switching never stacks pages
        if Destroyed or not target then return end
        for _, item in ipairs(uiWindow.Tabs) do
            if item ~= target and item.Page.Visible then
                item.Token += 1
                item.Page.Visible = false
            end
        end
        target.Token += 1
        target.Page.Visible = true
        target.Page.Position = UDim2.fromOffset(26, 0)
        target.PageScale.Scale = 0.975
        tween(target.Page, 0.36, {Position = UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Quint)
        tween(target.PageScale, 0.40, {Scale = 1}, Enum.EasingStyle.Quint)
        transitionVeil:Release()
    end, 0.80, 0.20)
    entry.Handled = true
end)

local navIndicatorStretchAmount = 0
local navIndicatorBaseWidth, navIndicatorBaseHeight = 68, 32
local function renderNavIndicator(x)
    if not navIndicator or not navIndicator.Parent then return end
    local amount = math.clamp(navIndicatorStretchAmount, -1, 1)
    local extra = math.abs(amount) * 17
    local leftShift = amount < 0 and extra or 0
    local y = navIndicator:GetAttribute("TargetY") or 2
    navIndicator.Size = UDim2.fromOffset(navIndicatorBaseWidth + extra, navIndicatorBaseHeight - math.abs(amount) * 2)
    navIndicator.Position = UDim2.fromOffset(x - leftShift, y + math.abs(amount))
end
navIndicatorSpring = LiquidMotion.CreateSpring("Navigation", 0, renderNavIndicator)
local navIndicatorStretch = LiquidMotion.CreateStretch("NavigationElastic", function(amount)
    navIndicatorStretchAmount = amount
    renderNavIndicator(navIndicatorSpring and navIndicatorSpring.Value or 0)
end)

function Window:MoveIndicator(tab, instant)
    if not tab or not tab.Nav or not navIndicator then return end
    task.defer(function()
        if Destroyed or not tab.Nav.Parent or not header.Parent then return end
        local factor = math.max(0.1, windowScale.Scale)
        local x = (tab.Nav.AbsolutePosition.X - header.AbsolutePosition.X) / factor
        local y = (tab.Nav.AbsolutePosition.Y - header.AbsolutePosition.Y) / factor
        local width = tab.Nav.AbsoluteSize.X / factor
        local height = tab.Nav.AbsoluteSize.Y / factor
        navIndicator:SetAttribute("TargetY", y)
        navIndicatorBaseWidth, navIndicatorBaseHeight = width, height
        if instant then navIndicatorSpring:Snap(x) else navIndicatorSpring:Set(x) end
    end)
end

function Window:GetTab(id)
    return self.TabMap[tostring(id)] or self.TabMap[string.lower(tostring(id))]
end

function Window:GetMotionSystem()
    return LiquidMotion
end

function Window:EnableDrag(inputGui, config)
    config = config or {}
    if not inputGui or not inputGui:IsA("GuiObject") or not inputGui.Parent then return nil end
    local target = config.Target or inputGui
    if not target:IsA("GuiObject") or not target.Parent then return nil end
    local parent = target.Parent
    if parent:FindFirstChildOfClass("UIListLayout") or parent:FindFirstChildOfClass("UIGridLayout") then
        warn("[Thanhduy Hub drag] Target is controlled by a UI layout; choose a free-position GuiObject.")
        return nil
    end
    local axis = string.lower(tostring(config.Axis or "both"))
    if axis ~= "x" and axis ~= "y" then axis = "both" end
    local longPress = math.max(0, tonumber(config.LongPress) or 0.16)
    local deadzone = math.max(1, tonumber(config.Deadzone) or 5)
    local snap = math.max(1, tonumber(config.Snap) or 4)
    local dragState, armedToken
    local connections = {}
    local handle = {}
    local function addConnection(connection)
        table.insert(connections, connection)
        track(connection) -- global owner cleanup also releases UIS input listeners
        return connection
    end

    local function getFactor()
        return (target:IsDescendantOf(windowFrame) and math.max(0.1, windowScale.Scale)) or 1
    end
    local function getBoundsSize()
        local factor = getFactor()
        if parent:IsA("GuiObject") then
            return parent.AbsoluteSize / factor
        end
        local camera = workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(760, 500)
        return viewport / factor
    end
    local function clampAnchorPosition(x, y, bounds)
        local factor = getFactor()
        local size = target.AbsoluteSize / factor
        local anchor = target.AnchorPoint
        local minX = size.X * anchor.X
        local maxX = bounds.X - size.X * (1 - anchor.X)
        local minY = size.Y * anchor.Y
        local maxY = bounds.Y - size.Y * (1 - anchor.Y)
        return math.clamp(x, math.min(minX, maxX), math.max(minX, maxX)),
            math.clamp(y, math.min(minY, maxY), math.max(minY, maxY))
    end
    local function disconnect()
        for _, connection in ipairs(connections) do pcall(function() connection:Disconnect() end) end
        table.clear(connections)
        dragState = nil
    end
    function handle:Disconnect() disconnect() end
    function handle:WasDragged()
        return target:GetAttribute("ThanhduyDragMoved") == true
    end
    -- Re-apply the last snapped coordinates when the same draggable instance
    -- is re-attached to this API (and clamp them for a changed screen size).
    do
        local savedX = target:GetAttribute("ThanhduyDragX")
        local savedY = target:GetAttribute("ThanhduyDragY")
        if (type(savedX) == "number" and axis ~= "y") or (type(savedY) == "number" and axis ~= "x") then
            local bounds = getBoundsSize()
            local current = target.Position
            local x = type(savedX) == "number" and axis ~= "y" and savedX
                or (current.X.Scale * bounds.X + current.X.Offset)
            local y = type(savedY) == "number" and axis ~= "x" and savedY
                or (current.Y.Scale * bounds.Y + current.Y.Offset)
            x, y = clampAnchorPosition(x, y, bounds)
            target.Position = UDim2.new(current.X.Scale, x - current.X.Scale * bounds.X,
                current.Y.Scale, y - current.Y.Scale * bounds.Y)
        end
    end

    addConnection(inputGui.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then return end
        armedToken = (armedToken or 0) + 1
        local token = armedToken
        target:SetAttribute("ThanhduyDragMoved", false)
        dragState = {
            Input = input,
            StartPointer = input.Position,
            StartPosition = target.Position,
            Armed = longPress <= 0,
            Moved = false,
        }
        if longPress > 0 then
            task.delay(longPress, function()
                if dragState and armedToken == token then dragState.Armed = true end
            end)
        end
    end))
    addConnection(UserInputService.InputChanged:Connect(function(input)
        local state = dragState
        if not state then return end
        local matches = input == state.Input
            or (state.Input.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseMovement)
        if not matches then return end
        local rawDelta = input.Position - state.StartPointer
        if rawDelta.Magnitude < deadzone then return end
        if not state.Armed then return end
        state.Moved = true
        target:SetAttribute("ThanhduyDragMoved", true)
        local factor = getFactor()
        local deltaX = axis == "y" and 0 or rawDelta.X / factor
        local deltaY = axis == "x" and 0 or rawDelta.Y / factor
        local bounds = getBoundsSize()
        local start = state.StartPosition
        local actualX = start.X.Scale * bounds.X + start.X.Offset + deltaX
        local actualY = start.Y.Scale * bounds.Y + start.Y.Offset + deltaY
        actualX, actualY = clampAnchorPosition(actualX, actualY, bounds)
        target.Position = UDim2.new(start.X.Scale, actualX - start.X.Scale * bounds.X,
            start.Y.Scale, actualY - start.Y.Scale * bounds.Y)
    end))
    addConnection(UserInputService.InputEnded:Connect(function(input)
        local state = dragState
        if not state or input ~= state.Input then return end
        if state.Moved then
            local bounds = getBoundsSize()
            local position = target.Position
            local x = position.X.Scale * bounds.X + position.X.Offset
            local y = position.Y.Scale * bounds.Y + position.Y.Offset
            if axis ~= "y" then x = math.floor(x / snap + 0.5) * snap end
            if axis ~= "x" then y = math.floor(y / snap + 0.5) * snap end
            x, y = clampAnchorPosition(x, y, bounds)
            target.Position = UDim2.new(position.X.Scale, x - position.X.Scale * bounds.X,
                position.Y.Scale, y - position.Y.Scale * bounds.Y)
            target:SetAttribute("ThanhduyDragX", x)
            target:SetAttribute("ThanhduyDragY", y)
            target:SetAttribute("ThanhduyDragMoved", true)
        else
            target:SetAttribute("ThanhduyDragMoved", false)
        end
        dragState = nil
    end))
    return handle
end

-- Window toast notifications are intentionally disabled in this build.
-- Keep a no-op method for compatibility with existing callbacks/API consumers.
function Window:Notify(_title, _message, _kind)
    return false
end

-- Root navigation tabs keep their configured positions; tab reordering is intentionally disabled.

function Window:CreateTab(config)
    config = config or {}
    local name = tostring(config.Name or config.Title or ("Tab " .. tostring(#self.Tabs + 1)))
    local id = tostring(config.Id or name)
    assert(not self.TabMap[id], "Duplicate Thanhduy Hub tab id: " .. id)

    local nav = makeButton(navHolder, {
        Name = "Tab_" .. id,
        Size = UDim2.fromOffset(config.NavWidth or 68, 31),
        BackgroundColor3 = PALETTE.Red,
        BackgroundTransparency = 1,
        Text = name,
        TextSize = 11,
        Font = Enum.Font.GothamSemibold,
        LayoutOrder = #self.Tabs + 1,
        ZIndex = 14,
        TextColor3 = Color3.fromRGB(244, 240, 243),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextStrokeTransparency = 0.05,
        TextTransparency = 0,
        Active = true,
        Selectable = true,
    })
    corner(nav, 15)
    local navStroke = outline(nav, PALETTE.Red, 1, 1)
    local navScale = new("UIScale", {Scale = 1}, nav)
    local navPressMotion = LiquidMotion.AttachControl(nav, navScale, {PressScale = 0.982})

    local page = new("Frame", {
        Name = "Page_" .. id,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
            Visible = false,
        ClipsDescendants = true,
        ZIndex = 6,
    }, content)
    local scale = new("UIScale", {Scale = 1}, page)

    local tab = setmetatable({
        Id = id,
        Name = name,
        Icon = config.Icon or "•",
        Config = config,
        Window = self,
        MotionSystem = LiquidMotion,
        Nav = nav,
        NavText = getButtonLabel(nav),
        NavStroke = navStroke,
        NavMotion = navPressMotion,
        Page = page,
        PageScale = scale,
        Sections = {},
        AnimatedItems = {},
        Token = 0,
        Order = 0,
    }, Tab)
    table.insert(self.Tabs, tab)
    self.TabMap[id] = tab
    self.TabMap[string.lower(name)] = tab

    -- Swipe the navigation liquid-glass pill across Home / Page / About.
    -- This moves only the selection indicator; tab buttons remain fixed and
    -- can never be reordered or dragged away from their configured positions.
    local navSwipeState
    local navSwipeToken = 0
    local navSwipeMoved = false
    nav.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then return end
        navSwipeToken += 1
        navSwipeMoved = false
        navSwipeState = {
            Input = input,
            StartX = input.Position.X,
            StartY = input.Position.Y,
            LastX = input.Position.X,
            LastAt = os.clock(),
            Token = navSwipeToken,
        }
    end)
    UserInputService.InputChanged:Connect(function(input)
        local state = navSwipeState
        if not state then return end
        local matches = input == state.Input
            or (state.Input.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseMovement)
        if not matches then return end
        local now = os.clock()
        local deltaX = input.Position.X - state.LastX
        local elapsed = math.max(1 / 240, now - (state.LastAt or now))
        if math.abs(deltaX) > 0 then
            navIndicatorStretch:Pull(math.clamp((deltaX / elapsed) / 1050, -1, 1))
        end
        state.LastX = input.Position.X
        state.LastAt = now
        if math.abs(input.Position.X - state.StartX) >= 9
            and math.abs(input.Position.X - state.StartX) > math.abs(input.Position.Y - state.StartY) then
            navSwipeMoved = true
            nav:SetAttribute("ThanhduyNavSwipeMoved", true)
            local nearest, nearestDistance = nil, math.huge
            for _, candidate in ipairs(self.Tabs) do
                if candidate.Nav and candidate.Nav.Parent then
                    local center = candidate.Nav.AbsolutePosition.X + candidate.Nav.AbsoluteSize.X * 0.5
                    local distance = math.abs(input.Position.X - center)
                    if distance < nearestDistance then nearest, nearestDistance = candidate, distance end
                end
            end
            if nearest and self.ActiveTab ~= nearest then
                self:MoveIndicator(nearest, false)
            end
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        local state = navSwipeState
        if not state or input ~= state.Input then return end
        navIndicatorStretch:Release()
        if navSwipeMoved then
            local nearest, nearestDistance = nil, math.huge
            for _, candidate in ipairs(self.Tabs) do
                if candidate.Nav and candidate.Nav.Parent then
                    local center = candidate.Nav.AbsolutePosition.X + candidate.Nav.AbsoluteSize.X * 0.5
                    local distance = math.abs(state.LastX - center)
                    if distance < nearestDistance then nearest, nearestDistance = candidate, distance end
                end
            end
            if nearest then self:SelectTab(nearest.Id, false, nav, true) end
            nav:SetAttribute("ThanhduyNavSwipeMoved", false)
        end
        navSwipeState = nil
    end)
    nav.Activated:Connect(function()
        if nav:GetAttribute("ThanhduyNavSwipeMoved") == true then
            nav:SetAttribute("ThanhduyNavSwipeMoved", false)
            return
        end
        self:SelectTab(id, false, nav)
    end)
    if not self.ActiveTab then
        self:SelectTab(id, true)
    end
    return tab
end

-- Frost pulse for switches inside a page (module grid <-> workspace, workspace <-> workspace).
function Window:GlassPulse(peak, swap)
    local veil = self.TransitionVeil
    if Destroyed or not veil or not self.Visible then
        swap()
        return
    end
    veil:Pulse(peak, swap)
end

function Window:CloseAllDropdowns()
    local closed = false
    local function closeList(list)
        for _, dropdown in ipairs(list or {}) do
            if dropdown and type(dropdown.Close) == "function" then
                if dropdown.Open and not dropdown.Closing then
                    dropdown.Close(true)
                    closed = true
                elseif dropdown.Closing then
                    closed = true
                end
            end
        end
    end
    for _, tab in ipairs(self.Tabs) do
        closeList(tab.Dropdowns)
        for _, section in ipairs(tab.Sections or {}) do
            closeList(section.Dropdowns)
        end
    end
    closeList(self.ChromeDropdowns)
    return closed
end

function Window:DestroyAllDropdowns()
    local function destroyList(list)
        for _, dropdown in ipairs(list or {}) do
            if dropdown and type(dropdown.Destroy) == "function" then
                pcall(dropdown.Destroy)
            end
        end
    end
    for _, tab in ipairs(self.Tabs) do
        destroyList(tab.Dropdowns)
        for _, section in ipairs(tab.Sections or {}) do
            destroyList(section.Dropdowns)
        end
    end
    destroyList(self.ChromeDropdowns)
end

-- Root tab transitions use the earlier restrained slide + scale motion.
function Window:SelectTab(id, instant, originGui, skipBloom, skipDropdownWait)
    self.TabRequestToken = (self.TabRequestToken or 0) + 1
    local requestToken = self.TabRequestToken
    local tab = self.TabMap[tostring(id)] or self.TabMap[string.lower(tostring(id))]
    if not tab then
        return nil
    end
    if tab == self.ActiveTab then
        self:CloseAllDropdowns()
        return tab
    end
    if not skipDropdownWait and self:CloseAllDropdowns() then
        task.delay(DROPDOWN_CLOSE_DURATION + 0.055, function()
            if not Destroyed and self.TabRequestToken == requestToken and self.ActiveTab ~= tab then
                self:SelectTab(id, instant, originGui, skipBloom, true)
            end
        end)
        return tab
    end
    local previousTab = self.ActiveTab
    self.ActiveTab = tab

    for _, item in ipairs(self.Tabs) do
        local selected = item == tab
        tween(item.Nav, instant and 0.01 or 0.16, {
            BackgroundTransparency = 1,
        }, Enum.EasingStyle.Quint)
        tween(item.NavStroke, instant and 0.01 or 0.16, {
            Transparency = 1,
        })
        item.Nav.Visible = true
        item.Nav.Active = true
        local navText = item.NavText or getButtonLabel(item.Nav)
        if navText then
            navText.TextTransparency = 0
            navText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            navText.TextStrokeTransparency = 0.04
            navText.TextColor3 = selected and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(245, 238, 242)
            navText.Font = selected and Enum.Font.GothamBold or Enum.Font.GothamSemibold
        end
    end
    self:MoveIndicator(tab, instant)

    local trackEntry = self.Tracker and self.Tracker:Track("Root", tab.Id, {Instant = instant == true})
    local glassHandled = trackEntry ~= nil and trackEntry.Handled == true

    if previousTab and not glassHandled then
        previousTab.Token += 1
        local oldToken = previousTab.Token
        if previousTab.Page.Visible and not instant then
            tween(previousTab.Page, 0.17, {
                            Position = UDim2.fromOffset(-26, 0),
            }, Enum.EasingStyle.Quint)
            tween(previousTab.PageScale, 0.17, {Scale = 0.985}, Enum.EasingStyle.Quint)
            task.delay(0.19, function()
                if not Destroyed and previousTab.Token == oldToken and self.ActiveTab ~= previousTab then
                    previousTab.Page.Visible = false
                end
            end)
        else
            previousTab.Page.Visible = false
        end
    end

    if not glassHandled then
        tab.Token += 1
        tab.Page.Visible = true
        tab.Page.Position = UDim2.fromOffset(instant and 0 or 28, 0)
        tab.PageScale.Scale = instant and 1 or 0.975
        if not instant then
            tween(tab.Page, 0.39, {
                Position = UDim2.fromOffset(0, 0),
            }, Enum.EasingStyle.Quint)
            tween(tab.PageScale, 0.43, {Scale = 1}, Enum.EasingStyle.Quint)
        end
    end

    safeCall(self.Config.TabChanged, tab.Name, tab)
    if previousTab and not instant then
        self:Notify("NAVIGATION", string.upper(tab.Name) .. " selected.", "info")
    end
    return tab
end

function Tab:Select(instant)
    return self.Window:SelectTab(self.Id, instant)
end

function Tab:CreateSection(title, config)
    config = config or {}
    self.Order += 1
    local sectionParent = config.Parent or self.Page
    local requestedSize = config.Size or UDim2.new(1, 0, 0, 120)
    if config.AutoSize == true and requestedSize.Y.Scale == 0 and requestedSize.Y.Offset < 36 then
        requestedSize = UDim2.new(requestedSize.X.Scale, requestedSize.X.Offset, 0, 36)
    end
    local frame = new("Frame", {
        Name = "Section_" .. tostring(self.Order),
        Position = config.Position or UDim2.fromOffset(0, 0),
        Size = requestedSize,
        LayoutOrder = self.Order,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 7,
    }, sectionParent)

    local titleLabel
    local bodyTop = 0
    if title and title ~= "" then
        titleLabel = makeLabel(frame, string.upper(tostring(title)), config.TitleSize or 10, {
            Position = UDim2.fromOffset(1, 0),
            Size = UDim2.new(1, -2, 0, 16),
            Font = Enum.Font.GothamBold,
            TextColor3 = PALETTE.Muted,
            ZIndex = 8,
        })
        bodyTop = 21
    end

    local bodyProperties = {
        Name = "SectionBody",
        Position = UDim2.fromOffset(0, bodyTop),
        Size = UDim2.new(1, 0, 1, -bodyTop),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 8,
    }
    local body
    if config.Scrollable == true then
        body = new("ScrollingFrame", bodyProperties, frame)
        body.AutomaticCanvasSize = Enum.AutomaticSize.Y
        body.CanvasSize = UDim2.new(0, 0, 0, 0)
        body.ScrollingDirection = Enum.ScrollingDirection.Y
        body.ScrollBarThickness = 3
        body.ScrollBarImageColor3 = PALETTE.RedSoft
        body.Active = true
        body.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    else
        body = new("Frame", bodyProperties, frame)
    end

    local columns = math.max(1, math.floor(tonumber(config.Columns) or 1))
    local gap = math.max(0, tonumber(config.Gap) or 8)
    local layout
    if columns > 1 then
        layout = new("UIGridLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            CellPadding = UDim2.fromOffset(gap, gap),
            CellSize = UDim2.new(1 / columns, -((columns - 1) * gap) / columns, 0, tonumber(config.CellHeight) or 68),
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
        }, body)
    else
        layout = new("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, gap),
        }, body)
    end

    local sectionScale = new("UIScale", {Scale = 1}, frame)
    local section = setmetatable({
        Tab = self,
        Frame = frame,
        Scale = sectionScale,
        AnimatedItems = {},
        Body = body,
        Title = titleLabel,
        Layout = layout,
        Columns = columns,
        Order = 0,
        Config = config,
        MotionSystem = LiquidMotion,
    }, Section)
    if config.AutoSize == true and config.Scrollable ~= true then
        local resizeConnection
        local function resizeSection()
            if not frame.Parent then return end
            local contentHeight = layout.AbsoluteContentSize.Y
            frame.Size = UDim2.new(frame.Size.X.Scale, frame.Size.X.Offset, 0, bodyTop + contentHeight + 14)
        end
        resizeConnection = layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(resizeSection)
        frame.Destroying:Connect(function()
            if resizeConnection then resizeConnection:Disconnect(); resizeConnection = nil end
        end)
        task.defer(resizeSection)
    end
    table.insert(self.Sections, section)
    return section
end

-- Two-column tab layout. Each column is independently scrollable and accepts
-- the same Section control API, matching the paired-panel arrangement in the
-- supplied settings screenshot.
function Tab:CreateColumns(config)
    config = config or {}
    local gap = math.max(6, tonumber(config.Gap) or 12)
    local host = new("Frame", {
        Name = config.Name or "LiquidTwoColumnLayout",
        Position = config.Position or UDim2.fromOffset(0, 0),
        Size = config.Size or UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        ZIndex = config.ZIndex or 7,
    }, self.Page)
    local hostScale = new("UIScale", {Scale = 1}, host)
    local function makeColumn(name, position)
        local frame = new("ScrollingFrame", {
            Name = name,
            Position = position,
            Size = UDim2.new(0.5, -gap * 0.5, 1, 0),
            BackgroundColor3 = PALETTE.Surface,
            BackgroundTransparency = 0.04,
            BorderSizePixel = 0,
            CanvasPosition = Vector2.zero,
            CanvasSize = UDim2.fromOffset(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = PALETTE.Red,
            ScrollBarImageTransparency = 0.40,
            ClipsDescendants = true,
            ZIndex = config.ZIndex or 7,
        }, host)
        corner(frame, 15)
        gradientStops(frame, {
            Color3.fromRGB(106, 28, 50),
            Color3.fromRGB(65, 28, 44),
            Color3.fromRGB(38, 22, 35),
        }, 90)
        outline(frame, PALETTE.RedSoft, 0.40, 1)
        new("UIPadding", {
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
        }, frame)
        local list = new("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, gap),
        }, frame)
        local column = {Frame = frame, Tab = self, Name = name, Layout = list, MotionSystem = LiquidMotion}
        function column:CreateSection(title, sectionConfig)
            local options = {}
            for key, value in pairs(sectionConfig or {}) do options[key] = value end
            options.Parent = frame
            options.Position = options.Position or UDim2.fromOffset(0, 0)
            options.ZIndex = options.ZIndex or ((config.ZIndex or 7) + 1)
            options.Size = options.Size or UDim2.new(1, -20, 0, tonumber(options.Height) or tonumber(config.SectionHeight) or 148)
            if options.AutoSize == nil then options.AutoSize = true end
            return self.Tab:CreateSection(title, options)
        end
        function column:_getShortcutSection(title)
            if not self.ShortcutSection or not self.ShortcutSection.Frame.Parent then
                self.ShortcutSection = self:CreateSection(title or "CONTROLS", {
                    AutoSize = true,
                    Size = UDim2.new(1, -20, 0, 0),
                })
            end
            return self.ShortcutSection
        end
        function column:CreateButton(options) return self:_getShortcutSection("ACTIONS"):CreateButton(options) end
        function column:CreateToggle(options) return self:_getShortcutSection("OPTIONS"):CreateToggle(options) end
        function column:CreateSlider(options) return self:_getShortcutSection("OPTIONS"):CreateSlider(options) end
        function column:CreateDropdown(options) return self:_getShortcutSection("OPTIONS"):CreateDropdown(options) end
        function column:CreateParagraph(options) return self:_getShortcutSection("INFO"):CreateParagraph(options) end
        function column:CreateLabel(value) return self:_getShortcutSection("INFO"):CreateLabel(value) end
        return column
    end
    local left = makeColumn("LeftColumn", UDim2.fromOffset(0, 0))
    local right = makeColumn("RightColumn", UDim2.new(0.5, gap * 0.5, 0, 0))
    local api = {
        Instance = host,
        Frame = host,
        Scale = hostScale,
        Left = left,
        Right = right,
        Columns = {left, right},
        Gap = gap,
        MotionSystem = LiquidMotion,
    }
    self.ColumnLayouts = self.ColumnLayouts or {}
    table.insert(self.ColumnLayouts, api)
    return api
end

function Section:_makeCard(config, height)
    self.Order += 1
    config = config or {}
    local wrapper = new("Frame", {
        Name = "ActionCard_" .. tostring(self.Order),
        Size = UDim2.new(1, 0, 0, height or config.Height or 62),
        BackgroundTransparency = 1,
        LayoutOrder = self.Order,
        ZIndex = 9,
    }, self.Body)
    local wrapperScale = new("UIScale", {Scale = 1}, wrapper)
    local cardSurface = new("Frame", {
        Name = "ActionCardSurface",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = config.BackgroundColor or PALETTE.Surface,
        BackgroundTransparency = config.BackgroundTransparency or 0.02,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 9,
        Active = false,
    }, wrapper)
    corner(cardSurface, config.Radius or 13)
    local edge = outline(cardSurface, config.Accent or PALETTE.RedSoft, 0.20, 1.2)
    if type(config.GradientStops) == "table" then
        gradientStops(cardSurface, config.GradientStops, config.GradientRotation or 0)
    else
        gradient(cardSurface, config.GradientFrom or PALETTE.CardStart, config.GradientTo or PALETTE.CardEnd, config.GradientRotation or 0)
    end
    local sheen = new("Frame", {
        Name = "CardGradientSheen",
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.new(1, 0, 0.44, 0),
        BackgroundColor3 = Color3.fromRGB(255, 229, 235),
        BackgroundTransparency = 0.92,
        BorderSizePixel = 0,
        ZIndex = 9,
        Active = false,
    }, cardSurface)
    corner(sheen, config.Radius or 13)

    local card = makeButton(wrapper, {
        Name = config.Id or ("Action_" .. self.Order),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Text = "",
        Active = true,
        Selectable = true,
        ZIndex = 10,
    })
    corner(card, config.Radius or 13)
    new("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.42),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, sheen)

    local iconBox = new("Frame", {
        Name = "IconGlyph",
        Position = UDim2.fromOffset(10, 10),
        Size = UDim2.fromOffset(config.IconSize or 29, config.IconSize or 29),
        BackgroundColor3 = PALETTE.IconBox,
        BorderSizePixel = 0,
        ZIndex = 11,
    }, card)
    corner(iconBox, 8)
    gradient(iconBox, config.IconGradientFrom or PALETTE.IconStart, config.IconGradientTo or PALETTE.IconEnd, 45)
    local iconKind = config.IconKind or tostring(config.Icon or "*")
    if not drawVectorIcon(iconBox, iconKind, config.IconSize or 29, PALETTE.IconText) then
        makeLabel(iconBox, tostring(config.Icon or "*"), 15, {
            Name = "IconLabel",
            Size = UDim2.fromScale(1, 1),
            TextXAlignment = Enum.TextXAlignment.Center,
            Font = Enum.Font.GothamBold,
            TextColor3 = PALETTE.IconText,
            ZIndex = 12,
        })
    end

    local title = makeLabel(card, tostring(config.Name or config.Title or "Action"), config.TitleSize or 11, {
        Position = UDim2.fromOffset(48, 9),
        Size = UDim2.new(1, -58, 0, 17),
        Font = Enum.Font.GothamBold,
        TextColor3 = PALETTE.Text,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 12,
    })
    local description = makeLabel(card, tostring(config.Description or "Open module"), config.DescriptionSize or 9, {
        Position = UDim2.fromOffset(48, 28),
        Size = UDim2.new(1, -58, 0, math.max(14, (height or config.Height or 62) - 31)),
        Font = Enum.Font.Gotham,
        TextColor3 = Color3.fromRGB(245, 241, 243),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextStrokeTransparency = 0.16,
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top,
        ZIndex = 12,
    })
    if config.Badge then
        local badge = makeLabel(card, tostring(config.Badge), 8, {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -9, 0, 7),
            Size = UDim2.fromOffset(50, 13),
            TextXAlignment = Enum.TextXAlignment.Right,
            Font = Enum.Font.GothamBold,
            TextColor3 = PALETTE.AccentText,
            ZIndex = 12,
        })
        title.Size = UDim2.new(1, -110, 0, 17)
        description.Size = UDim2.new(1, -60, 0, math.max(14, (height or config.Height or 62) - 31))
    end

    card.MouseEnter:Connect(function()
        tween(cardSurface, 0.14, {BackgroundTransparency = 0.005}, Enum.EasingStyle.Quint)
        tween(edge, 0.14, {Transparency = 0.16})
    end)
    card.MouseLeave:Connect(function()
        tween(cardSurface, 0.18, {BackgroundTransparency = config.BackgroundTransparency or 0.035})
        tween(edge, 0.18, {Transparency = 0.20})
    end)

    table.insert(self.Tab.AnimatedItems, wrapper)
    table.insert(self.AnimatedItems, wrapper)
    local pressMotion
    if config.PressEffect ~= false then
        pressMotion = LiquidMotion.AttachControl(card, wrapperScale, {PressScale = 0.986})
    end
    local api = {
        Instance = wrapper,
        Surface = cardSurface,
        Button = card,
        Title = title,
        Description = description,
        Config = config,
        Motion = pressMotion,
        MotionSystem = LiquidMotion,
    }
    function api:SetText(value)
        title.Text = tostring(value or "")
    end
    function api:SetDescription(value)
        description.Text = tostring(value or "")
    end
    function api:SetDesc(value)
        return self:SetDescription(value)
    end
    function api:SetVisible(value)
        wrapper.Visible = value == true
    end
    function api:SetEnabled(value)
        card.Active = value == true
        card.AutoButtonColor = false
        tween(cardSurface, 0.16, {BackgroundTransparency = value and (config.BackgroundTransparency or 0.02) or 0.32})
        tween(edge, 0.16, {Transparency = value and 0.30 or 0.72})
        title.TextTransparency = value and 0 or 0.42
        description.TextTransparency = value and 0 or 0.48
    end
    card.Activated:Connect(function()
        if card.Active == false or config.SuppressDefault then return end
        local window = self.Tab.Window
        local previousToastToken = window.ToastToken or 0
        if type(config.Callback) == "function" then
            safeCall(config.Callback, api)
        elseif type(window.Config.OnAction) == "function" then
            safeCall(window.Config.OnAction, config.Id or config.Name or config.Title, config)
        end
        if (window.ToastToken or 0) == previousToastToken then
            local actionName = tostring(config.Name or config.Title or "Action")
            window:Notify("ACTION", actionName .. " selected.", "info")
        end
    end)
    return api
end

function Section:CreateButton(config)
    config = config or {}
    return self:_makeCard(config, config.Height or (self.Columns > 1 and 68 or 52))
end

function Section:CreateParagraph(config)
    config = config or {}
    self.Order += 1
    local wrapper = new("Frame", {
        Name = "Paragraph_" .. self.Order,
        Size = UDim2.new(1, 0, 0, config.Height or 54),
        BackgroundColor3 = PALETTE.Surface,
        BackgroundTransparency = 0.04,
        BorderSizePixel = 0,
        LayoutOrder = self.Order,
        ZIndex = 9,
    }, self.Body)
    corner(wrapper, 11)
    gradient(wrapper, PALETTE.CardStart, PALETTE.CardEnd, 0)
    outline(wrapper, PALETTE.RedSoft, 0.46, 1)
    table.insert(self.AnimatedItems, wrapper)
    new("UIScale", {Scale = 1}, wrapper)
    makeLabel(wrapper, tostring(config.Title or ""), 11, {
        Position = UDim2.fromOffset(12, 6),
        Size = UDim2.new(1, -24, 0, 16),
        Font = Enum.Font.GothamBold,
        TextColor3 = PALETTE.Text,
        ZIndex = 10,
    })
    local bodyLabel = makeLabel(wrapper, tostring(config.Content or config.Description or ""), 9, {
        Position = UDim2.fromOffset(12, 23),
        Size = UDim2.new(1, -24, 1, -28),
        Font = Enum.Font.Gotham,
        TextColor3 = PALETTE.TextSecondary,
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top,
        ZIndex = 10,
    })
    return {Instance = wrapper, Content = bodyLabel, MotionSystem = LiquidMotion}
end

function Section:CreateLabel(value)
    self.Order += 1
    local label = makeLabel(self.Body, tostring(value or ""), 10, {
        Size = UDim2.new(1, 0, 0, 22),
        LayoutOrder = self.Order,
        TextColor3 = PALETTE.Muted,
        ZIndex = 9,
    })
    return {Instance = label, Label = label, MotionSystem = LiquidMotion}
end

function Section:CreateToggle(config)
    config = config or {}
    local state = config.Default == true
    local api = self:_makeCard({
        Name = config.Name or "Toggle",
        Description = config.Description or "Enable / disable",
        Icon = config.Icon or "o",
        IconKind = config.IconKind,
        Height = config.Height or 54,
        Callback = nil,
        SuppressDefault = true,
        PressEffect = false,
    }, config.Height or 54)

    local trackFrame = new("Frame", {
        Name = "LiquidGlassToggleTrack",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(38, 21),
        BackgroundColor3 = PALETTE.Surface2,
        BackgroundTransparency = 0.60,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        ZIndex = 13,
    }, api.Button)
    corner(trackFrame, 11)
    local trackStroke = outline(trackFrame, PALETTE.TextSecondary, 0.42, 1)

    -- iOS 26-inspired interaction: the thumb itself becomes a brighter,
    -- translucent Liquid Glass surface while pressed, then glides and settles.
    -- There is intentionally no separate red bloom/halo layer.
    local knob = new("Frame", {
        Name = "LiquidGlassTogglePill",
        Position = UDim2.new(0, 3, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.fromOffset(15, 15),
        BackgroundColor3 = Color3.fromRGB(250, 249, 251),
        BackgroundTransparency = 0.18,
        BorderSizePixel = 0,
        ZIndex = 15,
    }, trackFrame)
    local knobCorner = corner(knob, 999)
    local knobStroke = outline(knob, Color3.fromRGB(255, 255, 255), 0.30, 1.05)
    new("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.48, Color3.fromRGB(244, 247, 252)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(204, 215, 232)),
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.04),
            NumberSequenceKeypoint.new(0.55, 0.10),
            NumberSequenceKeypoint.new(1, 0.28),
        }),
    }, knob)
    local knobSheen = new("Frame", {
        Name = "ToggleGlassSheen",
        Position = UDim2.fromOffset(2, 2),
        Size = UDim2.new(1, -4, 0, 4),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.42,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 16,
    }, knob)
    corner(knobSheen, 4)
    new("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.02),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, knobSheen)

    local offTrack = PALETTE.Surface2
    local onTrack = PALETTE.RedSoft
    local offKnob = Color3.fromRGB(244, 243, 246)
    local onKnob = Color3.fromRGB(255, 255, 255)
    local offTransparency, onTransparency = 0.30, 0.20
    local initialProgress = state and 1 or 0
    local toggleStretchAmount = 0
    local toggleGlassAmount = 0
    local toggleProgress = initialProgress
    local toggleSettleToken = 0
    local toggleCommitPending = false

    local function renderToggle(progress)
        if progress ~= nil then toggleProgress = math.clamp(progress, 0, 1) end
        local p = toggleProgress
        local stretch = math.abs(toggleStretchAmount)
        local glass = math.clamp(toggleGlassAmount, 0, 1)
        -- The thumb grows slightly beyond the rail on contact, then contracts
        -- while travelling to its destination endpoint.
        local knobWidth = 15 + 4 * p + 5 * glass + 3 * stretch
        local knobHeight = 15 + 3 * glass - 1.5 * stretch
        local trackWidth = trackFrame.Size.X.Offset
        local travel = math.max(0, trackWidth - knobWidth - 6)
        local x = 3 + travel * p
        knob.Position = UDim2.new(0, x, 0.5, 0)
        knob.Size = UDim2.fromOffset(knobWidth, knobHeight)
        knobCorner.CornerRadius = UDim.new(0, knobHeight * 0.5)
        knob.Rotation = (toggleStretchAmount < 0 and -1 or 1) * 2.2 * stretch

        knob.BackgroundColor3 = offKnob:Lerp(onKnob, p)
        knob.BackgroundTransparency = 0.18 - 0.08 * glass
        knobStroke.Color = Color3.fromRGB(255, 255, 255)
        knobStroke.Transparency = 0.30 - 0.19 * glass
        knobStroke.Thickness = 1.05 + 0.20 * glass
        knobSheen.BackgroundTransparency = 0.42 - 0.22 * glass
        trackFrame.BackgroundColor3 = offTrack:Lerp(onTrack, p)
        trackFrame.BackgroundTransparency = offTransparency + (onTransparency - offTransparency) * p
        trackStroke.Color = PALETTE.TextSecondary:Lerp(Color3.fromRGB(255, 224, 230), p)
        trackStroke.Transparency = 0.48 - 0.12 * p
    end

    local toggleSpring = LiquidMotion.CreateSpring("Toggle", initialProgress, renderToggle)
    local toggleElastic = LiquidMotion.CreateStretch("ToggleElastic", function(amount)
        toggleStretchAmount = amount
        renderToggle()
    end)
    local toggleGlassSpring = LiquidMotion.CreateSpring("ToggleElastic", 0, function(amount)
        toggleGlassAmount = math.clamp(amount, 0, 1)
        renderToggle()
    end, 0.001, {Stiffness = 540, Damping = 34, Epsilon = 0.001})
    local window = self.Tab.Window

    local function settleToggleContact(token)
        if Destroyed or token ~= toggleSettleToken then return end
        toggleCommitPending = false
        toggleGlassSpring:Set(0)
        toggleElastic:Release()
    end

    local function beginToggleContact()
        toggleSettleToken += 1
        toggleCommitPending = false
        toggleGlassSpring:Set(0.92)
    end

    local function animateToggle()
        toggleSettleToken += 1
        local token = toggleSettleToken
        toggleCommitPending = true
        local targetProgress = state and 1 or 0
        toggleSpring:Set(targetProgress)
        toggleElastic:Pull(state and 0.30 or -0.30)

        -- Short contact expansion, followed by a progressive contraction while
        -- the glass thumb is still moving. This replaces the old red-bloom pulse.
        toggleGlassSpring:Set(1)
        task.delay(0.10, function()
            if Destroyed or token ~= toggleSettleToken then return end
            toggleGlassSpring:Set(0.42)
        end)
        task.delay(0.24, function()
            if Destroyed or token ~= toggleSettleToken then return end
            toggleGlassSpring:Set(0)
        end)
        task.delay(0.48, function()
            settleToggleContact(token)
        end)
    end

    api.Value = state
    api.Type = "Toggle"
    function api:Set(value, silent)
        state = value == true
        api.Value = state
        animateToggle()
        if not silent then
            local previousToastToken = window.ToastToken or 0
            safeCall(config.Callback, state)
            if (window.ToastToken or 0) == previousToastToken then
                window:Notify("SETTING", tostring(config.Name or "Toggle") .. (state and " enabled." or " disabled."), "info")
            end
        end
    end
    function api:Get()
        return state
    end
    function api:SetLiquidGlassVisible(visible)
        local enabled = visible == true
        trackFrame.Visible = enabled
        if api.LiquidGlass then api.LiquidGlass.Enabled = enabled end
    end
    api.LiquidGlass = {Track = trackFrame, Thumb = knob, Stroke = knobStroke, Enabled = true, Motion = toggleElastic}
    api.Motion = toggleElastic
    api.MotionSystem = LiquidMotion
    api.Button.Activated:Connect(function()
        api:Set(not state)
    end)
    api.Button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            beginToggleContact()
        end
    end)
    api.Button.InputEnded:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local token = toggleSettleToken
        task.delay(0.12, function()
            if token == toggleSettleToken and not toggleCommitPending then settleToggleContact(token) end
        end)
    end)
    return api
end

function Section:CreateSlider(config)
    config = config or {}
    local minValue = tonumber(config.Min) or 0
    local maxValue = tonumber(config.Max) or 100
    if maxValue <= minValue then maxValue = minValue + 1 end
    local decimals = math.clamp(math.floor(tonumber(config.Decimals) or 0), 0, 6)
    local roundingScale = 10 ^ decimals
    local value = math.clamp(tonumber(config.Default) or minValue, minValue, maxValue)
    value = math.floor(value * roundingScale + 0.5) / roundingScale

    local api = self:_makeCard({
        Name = config.Name or "Slider",
        Description = config.Description or "Adjust value",
        Icon = config.Icon or "<>",
        IconKind = config.IconKind,
        Height = config.Height or 64,
        Callback = nil,
        SuppressDefault = true,
        PressEffect = false,
    }, config.Height or 64)
    local valueLabel = makeLabel(api.Button, tostring(value) .. tostring(config.Suffix or ""), 9, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 7),
        Size = UDim2.fromOffset(48, 14),
        TextXAlignment = Enum.TextXAlignment.Right,
        TextColor3 = PALETTE.AccentText,
        Font = Enum.Font.GothamBold,
        ZIndex = 14,
    })
    local trackFrame = new("Frame", {
        Name = "SliderInputTrack",
        Position = UDim2.new(0, 48, 1, -15),
        Size = UDim2.new(1, -62, 0, 6),
        BackgroundColor3 = PALETTE.Border,
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        Active = true,
        ZIndex = 13,
    }, api.Button)
    corner(trackFrame, 3)
    local fill = new("Frame", {
        Name = "LiquidSliderFill",
        Size = UDim2.new((value - minValue) / (maxValue - minValue), 0, 1, 0),
        BackgroundColor3 = PALETTE.Red,
        BorderSizePixel = 0,
        ZIndex = 14,
    }, trackFrame)
    corner(fill, 3)

    -- The thumb and its softer trailing capsule are local GUI objects, not a
    -- BlurEffect. A shared Spring worker keeps the gesture fluid without
    -- creating one RenderStepped connection per slider.
    local liquidEnabled = config.LiquidGlass ~= false
    local initialAlpha = (value - minValue) / (maxValue - minValue)
    local liquidTrail = new("Frame", {
        Name = "LiquidGlassSliderTrail",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(initialAlpha, 0, 0.5, 0),
        Size = UDim2.fromOffset(30, 12),
        BackgroundColor3 = Color3.fromRGB(176, 133, 148),
        BackgroundTransparency = 0.78,
        BorderSizePixel = 0,
        Active = false,
        Visible = liquidEnabled,
        ZIndex = 15,
    }, trackFrame)
    corner(liquidTrail, 8)
    local trailGradient = gradientStops(liquidTrail, {
        Color3.fromRGB(255, 218, 229),
        Color3.fromRGB(188, 104, 130),
        Color3.fromRGB(92, 44, 60),
    }, 0)
    trailGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.24),
        NumberSequenceKeypoint.new(0.55, 0.40),
        NumberSequenceKeypoint.new(1, 0.58),
    })

    local liquidThumb = new("Frame", {
        Name = "LiquidGlassSliderThumb",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(initialAlpha, 0, 0.5, 0),
        Size = UDim2.fromOffset(23, 18),
        BackgroundColor3 = Color3.fromRGB(245, 238, 242),
        BackgroundTransparency = 0.54,
        BorderSizePixel = 0,
        Active = true,
        Visible = liquidEnabled,
        ZIndex = 16,
    }, trackFrame)
    local thumbCorner = corner(liquidThumb, 9)
    local thumbGradient = gradientStops(liquidThumb, {
        Color3.fromRGB(255, 246, 250),
        Color3.fromRGB(218, 187, 198),
        Color3.fromRGB(128, 91, 106),
    }, 0)
    thumbGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.18),
        NumberSequenceKeypoint.new(0.52, 0.34),
        NumberSequenceKeypoint.new(1, 0.48),
    })
    local thumbStroke = outline(liquidThumb, Color3.fromRGB(255, 246, 250), 0.12, 1)
    local thumbSheen = new("Frame", {
        Name = "LiquidGlassThumbSheen",
        Position = UDim2.fromOffset(3, 2),
        Size = UDim2.new(1, -6, 0, 5),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.28,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 17,
    }, liquidThumb)
    corner(thumbSheen, 4)
    new("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.12),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, thumbSheen)

    local sliderStretchAmount, sliderDragDirection = 0, 1
    local sliderContactScale = 1
    local function renderSliderThumb(alpha)
        if not liquidThumb.Parent then return end
        local stretch = math.abs(sliderStretchAmount)
        -- 0 = idle, 1 = finger fully on the thumb. The thumb swells (wider AND taller) on touch,
        -- gets more glassy, and keeps that size while it is dragged back and forth.
        local contact = math.clamp((sliderContactScale - 1) / 0.30, 0, 1.4)
        local extraWidth = 15 * stretch
        local backwardOffset = -sliderDragDirection * extraWidth * 0.18
        local width = 23 + extraWidth + 11 * contact
        local height = 18 - 4 * stretch + 8 * contact
        liquidThumb.Position = UDim2.new(math.clamp(alpha, 0, 1), backwardOffset, 0.5, 0)
        liquidThumb.Size = UDim2.fromOffset(width, height)
        thumbCorner.CornerRadius = UDim.new(0, height * 0.5)
        liquidThumb.Rotation = -sliderDragDirection * 7 * stretch
        liquidThumb.BackgroundTransparency = 0.54 - 0.24 * math.min(contact, 1)
        thumbStroke.Transparency = 0.12 - 0.08 * math.min(contact, 1)
        if thumbSheen and thumbSheen.Parent then
            thumbSheen.Size = UDim2.new(1, -6, 0, math.max(3, 5 - stretch) + 2 * math.min(contact, 1))
        end
        if liquidTrail.Parent then
            liquidTrail.Size = UDim2.fromOffset(30 + 12 * stretch + 12 * contact, 12 - 2 * stretch + 6 * contact)
        end
    end
    local thumbSpring = LiquidMotion.CreateSpring("Slider", initialAlpha, renderSliderThumb)
    -- Slightly under-damped so the thumb "pops" a little past its touched size, then settles.
    local sliderContactSpring = LiquidMotion.CreateSpring("SliderElastic", 1, function(scale)
        sliderContactScale = math.clamp(scale, 1, 1.42)
        renderSliderThumb(thumbSpring and thumbSpring.Value or initialAlpha)
    end, 0.001, {Stiffness = 640, Damping = 21, Epsilon = 0.001})
    local trailSpring = LiquidMotion.CreateSpring("SliderTrail", initialAlpha, function(alpha)
        if liquidTrail.Parent then
            liquidTrail.Position = UDim2.new(math.clamp(alpha, 0, 1), 0, 0.5, 0)
        end
    end)
    local shapeSpring = LiquidMotion.CreateStretch("SliderElastic", function(amount)
        sliderStretchAmount = amount
        renderSliderThumb(thumbSpring and thumbSpring.Value or initialAlpha)
    end)
    local dragging = false
    local lastPointerX, lastPointerAt = nil, nil
    local function normalizeValue(valueNow)
        local nextValue = math.clamp(tonumber(valueNow) or minValue, minValue, maxValue)
        return math.floor(nextValue * roundingScale + 0.5) / roundingScale
    end
    local function updateSlider(valueNow, notifyCallback)
        value = normalizeValue(valueNow)
        api.Value = value
        local alpha = (value - minValue) / (maxValue - minValue)
        tween(fill, 0.07, {Size = UDim2.new(alpha, 0, 1, 0)}, Enum.EasingStyle.Quad)
        if liquidEnabled then
            thumbSpring:Set(alpha)
            trailSpring:Set(alpha)
        end
        valueLabel.Text = tostring(value) .. tostring(config.Suffix or "")
        if notifyCallback then safeCall(config.Callback, value) end
    end
    local function updateFromPointer(screenX)
        local width = math.max(1, trackFrame.AbsoluteSize.X)
        local alpha = math.clamp((screenX - trackFrame.AbsolutePosition.X) / width, 0, 1)
        updateSlider(minValue + (maxValue - minValue) * alpha, true)
        local now = os.clock()
        if lastPointerX and lastPointerAt then
            local elapsed = math.max(1 / 240, now - lastPointerAt)
            local deltaX = screenX - lastPointerX
            local speed = math.abs(deltaX) / elapsed
            sliderDragDirection = deltaX >= 0 and 1 or -1
            if liquidEnabled then shapeSpring:Set(math.clamp(speed / 1350, 0, 1) * sliderDragDirection) end
        end
        lastPointerX, lastPointerAt = screenX, now
    end

    local function beginSliderDrag(input)
        if dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        dragging = true
        lastPointerX, lastPointerAt = nil, nil
        if liquidEnabled then
            -- Finger contact enlarges the glass thumb before/while it tracks the pointer.
            sliderContactSpring:Set(1.30)
            shapeSpring:Set(0.35)
        end
        updateFromPointer(input.Position.X)
    end
    trackFrame.InputBegan:Connect(beginSliderDrag)
    liquidThumb.InputBegan:Connect(beginSliderDrag)
    table.insert(trackAllSliderInput, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromPointer(input.Position.X)
        end
    end)
    table.insert(trackAllSliderEnd, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            lastPointerX, lastPointerAt = nil, nil
            if liquidEnabled then
                -- Thumb grows on contact, stretches along travel, then softly contracts on release.
                sliderContactSpring:Set(1)
                shapeSpring:Release()
            end
        end
    end)

    api.Value = value
    api.Type = "Slider"
    function api:Set(valueNow, silent)
        value = normalizeValue(valueNow)
        api.Value = value
        local alpha = (value - minValue) / (maxValue - minValue)
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        if liquidEnabled then
            thumbSpring:Snap(alpha)
            trailSpring:Snap(alpha)
            shapeSpring:Snap(0)
            sliderContactSpring:Snap(1)
        end
        valueLabel.Text = tostring(value) .. tostring(config.Suffix or "")
        if not silent then safeCall(config.Callback, value) end
    end
    function api:Get() return value end
    function api:SetLiquidGlassVisible(visible)
        liquidEnabled = visible == true
        liquidThumb.Visible = liquidEnabled
        liquidTrail.Visible = liquidEnabled
        if liquidEnabled then
            local alpha = (value - minValue) / (maxValue - minValue)
            thumbSpring:Snap(alpha)
            trailSpring:Snap(alpha)
            shapeSpring:Snap(0)
            sliderContactSpring:Snap(1)
        else
            activeSprings[thumbSpring] = nil
            activeSprings[trailSpring] = nil
            activeSprings[sliderContactSpring] = nil
            if shapeSpring and shapeSpring.Spring then activeSprings[shapeSpring.Spring] = nil end
        end
        api.LiquidGlass.Enabled = liquidEnabled
    end
    function api:IsLiquidGlassEnabled() return liquidEnabled end
    api.Track = trackFrame
    api.Thumb = liquidThumb
    api.Motion = shapeSpring
    api.ContactMotion = sliderContactSpring
    api.MotionSystem = LiquidMotion
    api.LiquidGlass = {Enabled = liquidEnabled, Thumb = liquidThumb, Trail = liquidTrail, Motion = shapeSpring, ContactMotion = sliderContactSpring}
    return api
end

-- Tab-level convenience APIs share one vertical section rather than spawning
-- overlapping full-page sections on every CreateButton/CreateToggle call.
function Tab:_GetShortcutSection(title)
    if not self.ShortcutSection or not self.ShortcutSection.Frame.Parent then
        self.ShortcutSection = self:CreateSection(title or "CONTROLS", {
            Position = UDim2.fromOffset(16, 18),
            Size = UDim2.new(1, -32, 1, -34),
            Gap = 8,
            Scrollable = true,
        })
    end
    return self.ShortcutSection
end
function Tab:CreateButton(config) return self:_GetShortcutSection("ACTIONS"):CreateButton(config) end
function Tab:CreateToggle(config) return self:_GetShortcutSection("OPTIONS"):CreateToggle(config) end
function Tab:CreateSlider(config) return self:_GetShortcutSection("OPTIONS"):CreateSlider(config) end
function Tab:CreateParagraph(config) return self:_GetShortcutSection("INFO"):CreateParagraph(config) end
function Tab:CreateLabel(value) return self:_GetShortcutSection("INFO"):CreateLabel(value) end

-- =========================== VEHICLE DATA ================================
local CAR_CENTER = Vector3.new(-42.6250, 2.8440, 51.0150)
local DATA = {
	{cls="Model",name="chassis",par=0},
	{cls="Model",name="Wheels",par=1},
	{cls="Part",name="RL",par=2,cf={-46.12,1.688,56.41, 0,-1,0, 0,0,-1, 1,0,0},sz={2.75, 2.75, 2.75},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Ball"},
	{cls="Model",name="Parts",par=3},
	{cls="Model",name="tire3",par=4},
	{cls="MeshPart",name="MeshPart",par=5,cf={-46.12,1.687,56.41, 1,0,0, 0,1,0, 0,0,1},sz={1.343, 2.779, 2.779},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266058589",ms={29.09, 60.18, 60.18}},
	{cls="Decal",name="Decal",par=6,tr=0,tex="rbxassetid://1211244820",face="Front"},
	{cls="Decal",name="Decal",par=6,tr=0,tex="rbxassetid://1211244820",face="Top"},
	{cls="Decal",name="Decal",par=6,tr=0,tex="rbxassetid://1211244820",face="Back"},
	{cls="Decal",name="Decal",par=6,tr=0,tex="rbxassetid://1211244820",face="Bottom"},
	{cls="Decal",name="Decal",par=6,tr=0,tex="rbxassetid://1266067303",face="Left"},
	{cls="Decal",name="Decal",par=6,tr=0,tex="rbxassetid://1266067303",face="Right"},
	{cls="MeshPart",name="MeshPart",par=5,cf={-46.29,1.687,56.41, -1,0,0, 0,-1,0, 0,0,1},sz={0.06465, 1.803, 1.793},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1115765687",tid="rbxassetid://1115765763",ms={8.645, 36.1, 36.1}},
	{cls="MeshPart",name="MeshPart",par=5,cf={-46.13,1.687,56.41, 1,0,0, 0,1,0, 0,0,1},sz={1.379, 2.299, 2.299},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266034993",tid="rbxassetid://1266035050",ms={29.86, 49.78, 49.78}},
	{cls="UnionOperation",name="Heat",par=4,cf={-46.29,1.688,56.41, 0,1,8.6e-05, -1,0,0, 0,-8.6e-05,1},sz={1.734, 0.1825, 1.734},col={196, 40, 28},mat="Neon",tr=1},
	{cls="PointLight",name="L",par=15,br=1,rg=0},
	{cls="Model",name="Fixed",par=3},
	{cls="Model",name="Model",par=17},
	{cls="MeshPart",name="MeshPart",par=18,cf={-46.26,1.82,56.34, 1,0,0, 0,1,0, 0,0,1},sz={0.3842, 1.134, 1.911},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266057329",tid="rbxassetid://1266056003",ms={8.32, 24.56, 41.38}},
	{cls="CylinderMesh",name="Mesh",par=3},
	{cls="Part",name="FR",par=2,cf={-39.18,1.626,45.4, 0,1,0, 0,0,-1, -1,0,0},sz={2.7, 2.7, 2.7},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Ball"},
	{cls="Model",name="Parts",par=21},
	{cls="Model",name="tire2",par=22},
	{cls="MeshPart",name="MeshPart",par=23,cf={-39.18,1.625,45.4, -1,0,0, 0,-0.9705,-0.2411, 0,-0.2411,0.9705},sz={1.294, 2.676, 2.676},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266058589",ms={29.09, 60.18, 60.18}},
	{cls="Decal",name="Decal",par=24,tr=0,tex="rbxassetid://1211244820",face="Front"},
	{cls="Decal",name="Decal",par=24,tr=0,tex="rbxassetid://1211244820",face="Top"},
	{cls="Decal",name="Decal",par=24,tr=0,tex="rbxassetid://1211244820",face="Back"},
	{cls="Decal",name="Decal",par=24,tr=0,tex="rbxassetid://1211244820",face="Bottom"},
	{cls="Decal",name="Decal",par=24,tr=0,tex="rbxassetid://1266067303",face="Left"},
	{cls="Decal",name="Decal",par=24,tr=0,tex="rbxassetid://1266067303",face="Right"},
	{cls="MeshPart",name="MeshPart",par=23,cf={-39.02,1.625,45.4, 1,0,0, 0,0.9705,-0.2411, 0,0.2411,0.9705},sz={0.06226, 1.736, 1.727},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1115765687",tid="rbxassetid://1115765763",ms={8.645, 36.1, 36.1}},
	{cls="MeshPart",name="MeshPart",par=23,cf={-39.18,1.625,45.4, -1,0,0, 0,-0.9705,-0.2411, 0,-0.2411,0.9705},sz={1.328, 2.214, 2.214},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266034993",tid="rbxassetid://1266035050",ms={29.86, 49.78, 49.78}},
	{cls="UnionOperation",name="Heat",par=22,cf={-39.02,1.626,45.4, 0,1,8.6e-05, -1,0,0, 0,-8.6e-05,1},sz={1.734, 0.1825, 1.734},col={196, 40, 28},mat="Neon",tr=1},
	{cls="PointLight",name="L",par=33,br=1,rg=0},
	{cls="Model",name="Fixed",par=21},
	{cls="Model",name="Model",par=35},
	{cls="MeshPart",name="MeshPart",par=36,cf={-39.04,1.543,46.17, -1,0,0, 0,-0.9705,-0.2411, 0,-0.2411,0.9705},sz={0.37, 1.105, 0.4207},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266055934",tid="rbxassetid://1266056003",ms={8.32, 24.84, 9.46}},
	{cls="CylinderMesh",name="Mesh",par=21},
	{cls="Part",name="RR",par=2,cf={-39.08,1.688,56.41, 0,1,0, 0,0,-1, -1,0,0},sz={2.75, 2.75, 2.75},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Ball"},
	{cls="Model",name="Parts",par=39},
	{cls="Model",name="tire4",par=40},
	{cls="MeshPart",name="MeshPart",par=41,cf={-39.08,1.687,56.41, -1,0,0, 0,-0.8616,-0.5076, 0,-0.5076,0.8616},sz={1.343, 2.779, 2.779},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266058589",ms={29.09, 60.18, 60.18}},
	{cls="Decal",name="Decal",par=42,tr=0,tex="rbxassetid://1211244820",face="Front"},
	{cls="Decal",name="Decal",par=42,tr=0,tex="rbxassetid://1211244820",face="Top"},
	{cls="Decal",name="Decal",par=42,tr=0,tex="rbxassetid://1211244820",face="Back"},
	{cls="Decal",name="Decal",par=42,tr=0,tex="rbxassetid://1211244820",face="Bottom"},
	{cls="Decal",name="Decal",par=42,tr=0,tex="rbxassetid://1266067303",face="Left"},
	{cls="Decal",name="Decal",par=42,tr=0,tex="rbxassetid://1266067303",face="Right"},
	{cls="MeshPart",name="MeshPart",par=41,cf={-38.92,1.687,56.41, 1,0,0, 0,0.8616,-0.5076, 0,0.5076,0.8616},sz={0.06465, 1.803, 1.793},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1115765687",tid="rbxassetid://1115765763",ms={8.645, 36.1, 36.1}},
	{cls="MeshPart",name="MeshPart",par=41,cf={-39.08,1.687,56.41, -1,0,0, 0,-0.8616,-0.5076, 0,-0.5076,0.8616},sz={1.379, 2.299, 2.299},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266034993",tid="rbxassetid://1266035050",ms={29.86, 49.78, 49.78}},
	{cls="UnionOperation",name="Heat",par=40,cf={-38.92,1.688,56.41, 0,1,8.6e-05, -1,0,0, 0,-8.6e-05,1},sz={1.734, 0.1825, 1.734},col={196, 40, 28},mat="Neon",tr=1},
	{cls="PointLight",name="L",par=51,br=1,rg=0},
	{cls="Model",name="Fixed",par=39},
	{cls="Model",name="Model",par=53},
	{cls="MeshPart",name="MeshPart",par=54,cf={-38.94,1.608,56.28, -1,0,0, 0,-0.8616,-0.5076, 0,-0.5076,0.8616},sz={0.3842, 1.134, 1.911},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266057329",tid="rbxassetid://1266056003",ms={8.32, 24.56, 41.38}},
	{cls="CylinderMesh",name="Mesh",par=39},
	{cls="Part",name="FL",par=2,cf={-46.05,1.626,45.4, 0,-1,0, 0,0,-1, 1,0,0},sz={2.7, 2.7, 2.7},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Ball"},
	{cls="Model",name="Fixed",par=57},
	{cls="Model",name="Model",par=58},
	{cls="MeshPart",name="MeshPart",par=59,cf={-46.18,1.518,46.17, 1,0,0, 0,1,0, 0,0,1},sz={0.37, 1.105, 0.4207},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266055934",tid="rbxassetid://1266056003",ms={8.32, 24.84, 9.46}},
	{cls="Model",name="Parts",par=57},
	{cls="UnionOperation",name="Heat",par=61,cf={-46.2,1.626,45.4, 0,1,8.6e-05, -1,0,0, 0,-8.6e-05,1},sz={1.734, 0.1825, 1.734},col={196, 40, 28},mat="Neon",tr=1},
	{cls="PointLight",name="L",par=62,br=1,rg=0},
	{cls="Model",name="tire1",par=61},
	{cls="MeshPart",name="MeshPart",par=64,cf={-46.05,1.625,45.4, 1,0,0, 0,1,0, 0,0,1},sz={1.294, 2.676, 2.676},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266058589",ms={29.09, 60.18, 60.18}},
	{cls="Decal",name="Decal",par=65,tr=0,tex="rbxassetid://1211244820",face="Front"},
	{cls="Decal",name="Decal",par=65,tr=0,tex="rbxassetid://1211244820",face="Top"},
	{cls="Decal",name="Decal",par=65,tr=0,tex="rbxassetid://1211244820",face="Back"},
	{cls="Decal",name="Decal",par=65,tr=0,tex="rbxassetid://1211244820",face="Bottom"},
	{cls="Decal",name="Decal",par=65,tr=0,tex="rbxassetid://1266067303",face="Left"},
	{cls="Decal",name="Decal",par=65,tr=0,tex="rbxassetid://1266067303",face="Right"},
	{cls="MeshPart",name="MeshPart",par=64,cf={-46.2,1.625,45.4, -1,0,0, 0,-1,0, 0,0,1},sz={0.06226, 1.736, 1.727},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1115765687",tid="rbxassetid://1115765763",ms={8.645, 36.1, 36.1}},
	{cls="MeshPart",name="MeshPart",par=64,cf={-46.05,1.625,45.4, 1,0,0, 0,1,0, 0,0,1},sz={1.328, 2.214, 2.214},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266034993",tid="rbxassetid://1266035050",ms={29.86, 49.78, 49.78}},
	{cls="CylinderMesh",name="Mesh",par=57},
	{cls="Model",name="Body",par=1},
	{cls="Part",name="SW",par=75,cf={-44.15,3.141,48.94, 0.006776,-0.9995,-0.03021, 0.9688,-0.0009281,0.248, -0.2479,-0.03095,0.9683},sz={0.8, 0.8, 0.05},col={248, 248, 248},mat="Plastic",tr=1,shape="Block"},
	{cls="Model",name="Exhaust",par=75},
	{cls="Part",name="Backfire2",par=77,cf={-43.17,1.586,59.62, 1,0,0, 0,0,-1, 0,1,0},sz={0.1768, 0.4897, 0.1768},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="Part",name="BFLight2",par=77,cf={-43.17,1.705,59.49, 1,0,0, 0,0,-1, 0,1,0},sz={0.1768, 0.1768, 0.1768},col={163, 162, 165},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="SpotLight",name="SpotLight",par=79,face="Top",br=70,rg=7,ag=120},
	{cls="SpecialMesh",name="Mesh",par=79,sc={0.9565, 0.9565, 0.9565},off={0, 0, 0}},
	{cls="Part",name="Backfire1",par=77,cf={-42.07,1.586,59.62, 1,0,0, 0,0,-1, 0,1,0},sz={0.1768, 0.4897, 0.1768},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="Part",name="BFLight1",par=77,cf={-42.07,1.705,59.49, 1,0,0, 0,0,-1, 0,1,0},sz={0.1768, 0.1768, 0.1768},col={163, 162, 165},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="SpotLight",name="SpotLight",par=83,face="Top",br=70,rg=7,ag=120},
	{cls="SpecialMesh",name="Mesh",par=83,sc={0.9565, 0.9565, 0.9565},off={0, 0, 0}},
	{cls="Model",name="Exhaust2",par=75},
	{cls="Part",name="Backfire1",par=86,cf={-42.62,1.706,59.62, 1,0,0, 0,0,-1, 0,1,0},sz={0.1768, 0.4897, 0.1768},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="Part",name="BFLight1",par=86,cf={-42.62,1.825,59.49, 1,0,0, 0,0,-1, 0,1,0},sz={0.1768, 0.1768, 0.1768},col={163, 162, 165},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="SpotLight",name="SpotLight",par=88,face="Top",br=70,rg=7,ag=120},
	{cls="SpecialMesh",name="Mesh",par=88,sc={0.9565, 0.9565, 0.9565},off={0, 0, 0}},
	{cls="Seat",name="Seat",par=75,cf={-41.09,1.009,51.28, 1,0,0, 0,1,0, 0,0,1},sz={0.94, 0.05, 0.9},col={27, 42, 53},mat="Plastic",tr=1,shape="Block"},
	{cls="Model",name="Model",par=75},
	{cls="Model",name="engine",par=92},
	{cls="MeshPart",name="MeshPart",par=93,cf={-43.89,3.589,54.97, 1,0,0, 0,1,0, 0,0,1},sz={2.394, 1.468, 3.766},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265572116",tid="rbxassetid://1265672665",ms={58.59, 35.93, 92.16}},
	{cls="MeshPart",name="MeshPart",par=93,cf={-41.88,3.548,54.97, 1,0,0, 0,1,0, 0,0,1},sz={3.358, 1.55, 3.766},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265571251",tid="rbxassetid://1265672665",ms={82.18, 37.93, 92.16}},
	{cls="MeshPart",name="engine",par=93,cf={-42.62,3.366,56.35, 1,0,0, 0,1,0, 0,0,1},sz={7.153, 2.64, 6.843},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265569846",tid="rbxassetid://1265672665",ms={175.1, 64.61, 167.5}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.15,42.13, 1,0,0, 0,1,0, 0,0,1},sz={7.915, 0.9565, 3.681},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264626444",ms={193.7, 23.41, 90.1}},
	{cls="Decal",name="Decal",par=97,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=97,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=97,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=97,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=97,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=97,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.78,53.28, 1,0,0, 0,1,0, 0,0,1},sz={8.424, 3.831, 12.97},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264718809",ms={206.2, 93.77, 317.4}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.73,2.9,43.93, 1,0,0, 0,1,0, 0,0,1},sz={4.526, 0.8662, 1.481},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265407769",ms={110.8, 21.2, 36.25}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.298,44.6, 1,0,0, 0,1,0, 0,0,1},sz={8.198, 2.381, 5.812},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264733961",ms={200.6, 58.27, 142.2}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,3.908,48.12, 1,0,0, 0,1,0, 0,0,1},sz={9.202, 0.9153, 0.9304},col={248, 248, 248},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265388620",ms={225.2, 22.4, 22.77}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,3.982,48.15, 1,0,0, 0,1,0, 0,0,1},sz={7.101, 1.647, 6.987},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265400728",ms={173.8, 40.31, 171}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,4.679,53.34, 1,0,0, 0,1,0, 0,0,1},sz={4.284, 0.3726, 2.094},col={159, 161, 172},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265414171",ms={104.8, 9.12, 51.26}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.013,43.7, 1,0,0, 0,1,0, 0,0,1},sz={8.104, 1.725, 1.792},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264709608",ms={198.3, 42.23, 43.86}},
	{cls="Decal",name="Decal",par=110,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=110,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=110,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=110,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=110,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=110,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-40.55,2.061,58.62, 1,0,0, 0,1,0, 0,0,1},sz={4.15, 2.691, 3.536},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264699422",ms={101.6, 65.87, 86.55}},
	{cls="Decal",name="Decal",par=117,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="Decal",name="Decal",par=117,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=117,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=117,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=117,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=117,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Model",name="Model",par=92},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.38,3.328,45, 1,0,0, 0,1,0, 0,0,1},sz={5.921, 0.3265, 1.249},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265402871",ms={144.9, 7.99, 30.58}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.862,58.41, 1,0,0, 0,1,0, 0,0,1},sz={3.188, 0.7224, 1.41},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265428932",ms={78.02, 17.68, 34.51}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.474,49.48, 1,0,0, 0,1,0, 0,0,1},sz={8.178, 2.692, 5.91},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264779651",ms={200.2, 65.88, 144.6}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.088,58.13, 1,0,0, 0,1,0, 0,0,1},sz={2.622, 0.713, 2.222},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264707209",ms={64.16, 17.45, 54.38}},
	{cls="Decal",name="Decal",par=128,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="Decal",name="Decal",par=128,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=128,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=128,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=128,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=128,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.86,42.38, 1,0,0, 0,1,0, 0,0,1},sz={8.133, 1.933, 4.1},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264735687",ms={199, 47.32, 100.3}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-46.33,3.293,52.83, 1,0,0, 0,1,0, 0,0,1},sz={0.1226, 0.266, 0.6488},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264750334",ms={3, 6.51, 15.88}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,3.894,48.33, 1,0,0, 0,1,0, 0,0,1},sz={6.938, 1.434, 6.686},col={17, 17, 17},mat="SmoothPlastic",tr=0.8,mid="rbxassetid://1266003124",ms={169.8, 35.09, 163.6}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.695,50.94, 1,0,0, 0,1,0, 0,0,1},sz={8.222, 4.017, 18.1},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265365362",ms={201.2, 98.31, 442.9}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.81,42.43, 1,0,0, 0,1,0, 0,0,1},sz={7.537, 2.037, 3.657},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265386516",ms={184.5, 49.85, 89.49}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.868,51.12, 1,0,0, 0,1,0, 0,0,1},sz={9.286, 2.157, 7.776},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264739866",ms={227.3, 52.78, 190.3}},
	{cls="Decal",name="Decal",par=140,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="Decal",name="Decal",par=140,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=140,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=140,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=140,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=140,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.034,50.89, 1,0,0, 0,1,0, 0,0,1},sz={8.416, 0.704, 8.275},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264651729",ms={206, 17.23, 202.5}},
	{cls="Decal",name="Decal",par=147,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=147,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=147,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=147,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=147,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=147,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-44.7,2.061,58.62, 1,0,0, 0,1,0, 0,0,1},sz={4.15, 2.691, 3.536},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264701433",ms={101.6, 65.87, 86.55}},
	{cls="Decal",name="Decal",par=154,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=154,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=154,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=154,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=154,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=154,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.903,59.41, 1,0,0, 0,1,0, 0,0,1},sz={4.085, 1.177, 1.878},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264768120",ms={99.98, 28.81, 45.97}},
	{cls="Decal",name="Decal",par=161,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=161,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=161,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=161,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=161,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=161,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-43.62,2.269,47.79, 1,0,0, 0,1,0, 0,0,1},sz={5.816, 2.842, 6.697},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265609703",tid="rbxassetid://1265590396",ms={142.3, 69.55, 163.9}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-40.48,2.771,48.8, 1,0,0, 0,1,0, 0,0,1},sz={3.824, 3.934, 7.633},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265643321",tid="rbxassetid://1265590396",ms={93.59, 96.29, 186.8}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-44.1,2.705,47.91, 1,0,0, 0,1,0, 0,0,1},sz={5.071, 3.779, 5.947},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265645074",tid="rbxassetid://1265590396",ms={124.1, 92.49, 145.6}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,3.688,55.11, 1,0,0, 0,1,0, 0,0,1},sz={3.37, 0.4572, 3.746},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265649871",ms={82.48, 11.19, 91.69}},
	{cls="Decal",name="Decal",par=171,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=171,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=171,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=171,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=171,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=171,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.63,49.02, 1,0,0, 0,1,0, 0,0,1},sz={8.159, 3.6, 6.846},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265651183",ms={199.7, 88.1, 167.6}},
	{cls="Decal",name="Decal",par=178,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="Decal",name="Decal",par=178,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=178,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=178,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=178,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=178,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-38.63,2.085,43.73, 1,0,0, 0,1,0, 0,0,1},sz={0.05761, 0.1692, 0.6276},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265846414",tid="rbxassetid://1265844960",ms={1.41, 4.14, 15.36}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.124,48.38, 1,0,0, 0,1,0, 0,0,1},sz={5.626, 0.5255, 1.138},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265812621",tid="rbxassetid://1265812695",ms={137.7, 12.86, 27.86}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.757,43.19, 1,0,0, 0,1,0, 0,0,1},sz={5.594, 1.442, 3.846},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265654280",ms={136.9, 35.3, 94.12}},
	{cls="Decal",name="Decal",par=187,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="Decal",name="Decal",par=187,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=187,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=187,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=187,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=187,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.755,55.25, 1,0,0, 0,1,0, 0,0,1},sz={8.325, 3.835, 10.03},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265477455",ms={203.7, 93.87, 245.6}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-44.31,2.772,50.81, 1,0,0, 0,1,0, 0,0,1},sz={4.737, 3.935, 4.574},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265646052",tid="rbxassetid://1265590396",ms={115.9, 96.31, 111.9}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.598,59.39, 1,0,0, 0,1,0, 0,0,1},sz={1.983, 1.179, 1.793},col={159, 161, 172},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265439122",ms={48.54, 28.85, 43.89}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.73,58.41, 1,0,0, 0,1,0, 0,0,1},sz={7.165, 1.121, 0.05308},col={91, 93, 105},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265470704",ms={175.4, 27.44, 0}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.749,53.57, 1,0,0, 0,1,0, 0,0,1},sz={8.178, 3.058, 13.53},col={163, 162, 165},mat="SmoothPlastic",tr=0.1,mid="rbxassetid://1265546863",tid="rbxassetid://1265533877",ms={200.1, 74.83, 331.2}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.526,55.96, 1,0,0, 0,1,0, 0,0,1},sz={7.637, 2.47, 4.884},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265576254",tid="rbxassetid://1265576264",ms={186.9, 60.46, 119.5}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-44.1,2.749,50.17, 1,0,0, 0,1,0, 0,0,1},sz={4.593, 3.639, 3.948},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265638662",tid="rbxassetid://1265590396",ms={112.4, 89.05, 96.63}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.981,40.84, 1,0,0, 0,1,0, 0,0,1},sz={0.2721, 0.1777, 0.2586},col={163, 162, 165},mat="SmoothPlastic",tr=0.1,mid="rbxassetid://1265533811",tid="rbxassetid://1265533877",ms={6.66, 4.35, 6.33}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,3.568,54.72, 1,0,0, 0,1,0, 0,0,1},sz={1.13, 0.344, 2.445},col={163, 162, 165},mat="SmoothPlastic",tr=0.1,mid="rbxassetid://1265535701",tid="rbxassetid://1265533877",ms={27.66, 8.42, 59.83}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.366,42.59, 1,0,0, 0,1,0, 0,0,1},sz={7.513, 0.8817, 2.027},col={248, 248, 248},mat="SmoothPlastic",tr=0.9,mid="rbxassetid://1265989771",tid="rbxassetid://192248506",ms={183.9, 21.58, 49.6}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,3.904,48.33, 1,0,0, 0,1,0, 0,0,1},sz={6.971, 1.437, 6.691},col={17, 17, 17},mat="SmoothPlastic",tr=0.4,mid="rbxassetid://1265555585",ms={170.6, 35.18, 163.8}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.61,2.289,50.45, 1,0,0, 0,1,0, 0,0,1},sz={5.239, 2.595, 3.068},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265601985",tid="rbxassetid://1265590396",ms={128.2, 63.52, 75.09}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.041,49.21, 1,0,0, 0,1,0, 0,0,1},sz={5.293, 2.553, 5.762},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265603713",tid="rbxassetid://1265590396",ms={129.5, 62.48, 141}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.373,43.01, 1,0,0, 0,1,0, 0,0,1},sz={8.124, 0.8634, 2.859},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265580091",ms={198.8, 21.13, 69.97}},
	{cls="Decal",name="Decal",par=207,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="Decal",name="Decal",par=207,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=207,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=207,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=207,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=207,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.204,43.62, 1,0,0, 0,1,0, 0,0,1},sz={6.651, 2.561, 3.982},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265599389",tid="rbxassetid://1265590396",ms={162.8, 62.69, 97.46}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-41.06,2.757,48.55, 1,0,0, 0,1,0, 0,0,1},sz={4.682, 3.59, 7.254},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265606520",tid="rbxassetid://1265590396",ms={114.6, 87.86, 177.5}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.355,58.78, 1,0,0, 0,1,0, 0,0,1},sz={3.188, 1.866, 2.162},col={91, 93, 105},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265442067",ms={78.02, 45.67, 52.92}},
	{cls="Model",name="hood",par=92},
	{cls="MeshPart",name="trunk",par=217,cf={-42.62,4.087,56.23, 1,0,0, 0,1,0, 0,0,1},sz={3.685, 0.4719, 2.192},col={17, 17, 17},mat="SmoothPlastic",tr=0.4,mid="rbxassetid://1265554617",ms={90.18, 11.55, 53.65}},
	{cls="MeshPart",name="trunk",par=217,cf={-42.62,4.105,56.36, 1,0,0, 0,1,0, 0,0,1},sz={4.034, 0.7469, 3.589},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264773654",ms={98.74, 18.28, 87.83}},
	{cls="Decal",name="Decal",par=219,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="Decal",name="Decal",par=219,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=219,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=219,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=219,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=219,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=219,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="MeshPart",name="trunk",par=217,cf={-42.62,4.088,56.07, 1,0,0, 0,1,0, 0,0,1},sz={4.698, 1.242, 6.108},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264786616",ms={115, 30.4, 149.5}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-45.55,2.374,42.78, 1,0,0, 0,1,0, 0,0,1},sz={1.699, 0.9103, 2.315},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265978412",tid="rbxassetid://1265844960",ms={41.59, 22.28, 56.66}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-39.7,2.374,42.78, 1,0,0, 0,1,0, 0,0,1},sz={1.699, 0.9103, 2.315},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265977421",tid="rbxassetid://1265844960",ms={41.59, 22.28, 56.66}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,4.262,53.19, 1,0,0, 0,1,0, 0,0,1},sz={6.19, 1.448, 3.147},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265999894",ms={151.5, 35.45, 77.03}},
	{cls="Decal",name="Decal",par=230,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=230,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=230,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=230,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=230,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=230,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.583,55.36, 1,0,0, 0,1,0, 0,0,1},sz={8.165, 1.431, 9.772},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265975926",tid="rbxassetid://1265844960",ms={199.8, 35.03, 239.2}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-46.62,2.085,43.73, 1,0,0, 0,1,0, 0,0,1},sz={0.05761, 0.1692, 0.6276},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265844884",tid="rbxassetid://1265844960",ms={1.41, 4.14, 15.36}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.762,49.39, 1,0,0, 0,1,0, 0,0,1},sz={6.973, 2.048, 4.213},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266082037",ms={170.7, 50.13, 103.1}},
	{cls="Decal",name="Decal",par=239,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=239,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=239,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=239,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=239,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=239,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,1.444,59.41, 1,0,0, 0,1,0, 0,0,1},sz={0.6848, 0.1565, 0.2063},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265997336",tid="rbxassetid://1265997343",ms={16.76, 3.83, 5.05}},
	{cls="Model",name="Picture Frame",par=92},
	{cls="Part",name="Picture",par=247,cf={-42.62,1.796,43.15, -0.9999,-0.003523,0.01315, 0,0.9659,0.2588, -0.01361,0.2588,-0.9658},sz={0.8, 1.2, 0.2},col={241, 231, 199},mat="SmoothPlastic",tr=0,shape="Block"},
	{cls="Decal",name="Decal",par=248,tr=0,tex="rbxassetid://1267195008",face="Back"},
	{cls="Part",name="Box",par=247,cf={-42.62,1.846,43.2, -0.9999,0,0.01361, 0,1,0, -0.01361,0,-0.9999},sz={1, 1.5, 1},col={163, 162, 165},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="UnionOperation",name="Frame",par=247,cf={-42.62,1.809,43.1, -0.9999,-0.003523,0.01315, 0,0.9659,0.2588, -0.01361,0.2588,-0.9658},sz={1, 1.4, 0.2},col={90, 76, 66},mat="Wood",tr=0},
	{cls="UnionOperation",name="Stand",par=247,cf={-42.62,1.396,43.35, -0.9999,0.003523,0.01315, 0,0.9659,-0.2588, -0.01361,-0.2588,-0.9658},sz={0.7, 0.6, 0.1},col={27, 42, 53},mat="SmoothPlastic",tr=0},
	{cls="Part",name="Back",par=247,cf={-42.62,1.783,43.2, -0.9999,-0.003523,0.01315, 0,0.9659,0.2588, -0.01361,0.2588,-0.9658},sz={0.85, 1.25, 0.2},col={90, 76, 66},mat="Wood",tr=0,shape="Block"},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.554,49.92, 1,0,0, 0,1,0, 0,0,1},sz={5.965, 1.024, 2.435},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265809803",ms={146, 25.05, 59.59}},
	{cls="MeshPart",name="MeshPart",par=92,cf={-42.62,2.677,51.86, 1,0,0, 0,1,0, 0,0,1},sz={8.187, 1.353, 16.89},col={248, 248, 248},mat="SmoothPlastic",tr=0.9,mid="rbxassetid://1265990926",ms={200.4, 33.11, 413.3}},
	{cls="Model",name="TK",par=75},
	{cls="MeshPart",name="RB",par=256,cf={-40.2,3.022,59.41, 1,0,0, 0,1,0, 0,0,1},sz={2.651, 0.4719, 1.547},col={151, 0, 0},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265855231",ms={64.89, 11.55, 37.85}},
	{cls="SurfaceLight",name="Light",par=257,face="Back",br=3,rg=15,ag=50},
	{cls="MeshPart",name="Brake",par=256,cf={-45.04,3.022,59.44, 1,0,0, 0,1,0, 0,0,1},sz={2.657, 0.4719, 1.567},col={151, 0, 0},mat="SmoothPlastic",tr=0.6,mid="rbxassetid://1265969997",ms={65.02, 11.55, 38.36}},
	{cls="SurfaceLight",name="Light",par=259,face="Back",br=3,rg=15,ag=50},
	{cls="MeshPart",name="RLeft",par=256,cf={-45.04,3.022,59.43, 1,0,0, 0,1,0, 0,0,1},sz={2.657, 0.4719, 1.567},col={196, 40, 28},mat="SmoothPlastic",tr=1,mid="rbxassetid://1265969997",ms={65.02, 11.55, 38.36}},
	{cls="MeshPart",name="Reverse",par=256,cf={-43.52,2.888,59.9, 1,0,0, 0,1,0, 0,0,1},sz={0.2452, 0.05308, 0.05308},col={248, 248, 248},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265974479",ms={6, 0.5, 0.01001}},
	{cls="SpotLight",name="Light",par=262,face="Back",br=1,rg=16,ag=90},
	{cls="MeshPart",name="RRight",par=256,cf={-40.2,3.022,59.43, 1,0,0, 0,1,0, 0,0,1},sz={2.651, 0.4719, 1.547},col={196, 40, 28},mat="SmoothPlastic",tr=1,mid="rbxassetid://1265855231",ms={64.89, 11.55, 37.85}},
	{cls="Model",name="Lights",par=75},
	{cls="MeshPart",name="RunR",par=265,cf={-39.69,2.415,42.42, 1,0,0, 0,1,0, 0,0,1},sz={1.274, 0.5067, 1.308},col={248, 248, 248},mat="Neon",tr=1,mid="rbxassetid://1265824551",ms={31.17, 12.4, 32.02}},
	{cls="MeshPart",name="RunL",par=265,cf={-45.56,2.415,42.42, 1,0,0, 0,1,0, 0,0,1},sz={1.274, 0.5067, 1.315},col={248, 248, 248},mat="Neon",tr=1,mid="rbxassetid://1265825518",ms={31.17, 12.4, 32.18}},
	{cls="MeshPart",name="Brake",par=265,cf={-42.62,3.333,59.83, 1,0,0, 0,1,0, 0,0,1},sz={1.58, 0.05308, 0.05557},col={151, 0, 0},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265971832",ms={38.66, 0.97, 1.36}},
	{cls="MeshPart",name="HB",par=265,cf={-42.62,2.459,42.36, 1,0,0, 0,1,0, 0,0,1},sz={6.608, 0.297, 0.9095},col={248, 248, 248},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265839664",ms={161.7, 7.27, 22.26}},
	{cls="Part",name="L",par=265,cf={-42.63,1.698,42.26, 1,-1.058e-08,0.000149, -3.638e-12,1,7.1e-05, -0.000149,-7.1e-05,1},sz={1.107, 0.7793, 0.2002},col={248, 248, 248},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=270},
	{cls="SurfaceLight",name="SpotLight",par=270,face="Front",br=3,rg=10,ag=100},
	{cls="Part",name="L2",par=265,cf={-42.63,1.698,42.16, 1,-1.058e-08,0.000149, -3.638e-12,1,7.1e-05, -0.000149,-7.1e-05,1},sz={1.107, 0.7793, 0.2002},col={248, 248, 248},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="SurfaceLight",name="SpotLight",par=273,face="Front",br=3,rg=30,ag=100},
	{cls="BlockMesh",name="Mesh",par=273},
	{cls="MeshPart",name="B",par=265,cf={-45.56,2.415,42.42, 1,0,0, 0,1,0, 0,0,1},sz={1.274, 0.5067, 1.315},col={248, 248, 248},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265825518",ms={31.17, 12.4, 32.18}},
	{cls="Model",name="TK2",par=75},
	{cls="MeshPart",name="Brake",par=277,cf={-40.2,3.022,59.44, 1,0,0, 0,1,0, 0,0,1},sz={2.651, 0.4719, 1.547},col={151, 0, 0},mat="SmoothPlastic",tr=0.6,mid="rbxassetid://1265855231",ms={64.89, 11.55, 37.85}},
	{cls="SurfaceLight",name="Light",par=278,face="Back",br=3,rg=15,ag=50},
	{cls="MeshPart",name="RB",par=277,cf={-45.04,3.022,59.41, 1,0,0, 0,1,0, 0,0,1},sz={2.657, 0.4719, 1.567},col={151, 0, 0},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265969997",ms={65.02, 11.55, 38.36}},
	{cls="SurfaceLight",name="Light",par=280,face="Back",br=3,rg=15,ag=50},
	{cls="MeshPart",name="RRight",par=277,cf={-40.2,3.022,59.43, 1,0,0, 0,1,0, 0,0,1},sz={2.651, 0.4719, 1.547},col={196, 40, 28},mat="SmoothPlastic",tr=1,mid="rbxassetid://1265855231",ms={64.89, 11.55, 37.85}},
	{cls="MeshPart",name="RLeft",par=277,cf={-45.04,3.022,59.43, 1,0,0, 0,1,0, 0,0,1},sz={2.657, 0.4719, 1.567},col={196, 40, 28},mat="SmoothPlastic",tr=1,mid="rbxassetid://1265969997",ms={65.02, 11.55, 38.36}},
	{cls="MeshPart",name="Reverse",par=277,cf={-43.52,2.888,59.9, 1,0,0, 0,1,0, 0,0,1},sz={0.2452, 0.05308, 0.05308},col={248, 248, 248},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265974479",ms={6, 0.5, 0.01001}},
	{cls="SpotLight",name="Light",par=284,face="Back",br=1,rg=16,ag=90},
	{cls="Model",name="Lights2",par=75},
	{cls="MeshPart",name="RunR",par=286,cf={-39.69,2.415,42.42, 1,0,0, 0,1,0, 0,0,1},sz={1.274, 0.5067, 1.308},col={248, 248, 248},mat="Neon",tr=1,mid="rbxassetid://1265824551",ms={31.17, 12.4, 32.02}},
	{cls="MeshPart",name="RunL",par=286,cf={-45.56,2.415,42.42, 1,0,0, 0,1,0, 0,0,1},sz={1.274, 0.5067, 1.315},col={248, 248, 248},mat="Neon",tr=1,mid="rbxassetid://1265825518",ms={31.17, 12.4, 32.18}},
	{cls="MeshPart",name="Brake",par=286,cf={-42.62,3.333,59.83, 1,0,0, 0,1,0, 0,0,1},sz={1.58, 0.05308, 0.05557},col={151, 0, 0},mat="SmoothPlastic",tr=1,mid="rbxassetid://1265971832",ms={38.66, 0.97, 1.36}},
	{cls="MeshPart",name="HB",par=286,cf={-42.62,2.459,42.36, 1,0,0, 0,1,0, 0,0,1},sz={6.608, 0.297, 0.9095},col={248, 248, 248},mat="SmoothPlastic",tr=1,mid="rbxassetid://1265839664",ms={161.7, 7.27, 22.26}},
	{cls="Part",name="L",par=286,cf={-42.63,1.698,42.26, 1,-1.058e-08,0.000149, -3.638e-12,1,7.1e-05, -0.000149,-7.1e-05,1},sz={1.107, 0.7793, 0.2002},col={248, 248, 248},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=291},
	{cls="SurfaceLight",name="SpotLight",par=291,face="Front",br=3,rg=10,ag=100},
	{cls="Part",name="L2",par=286,cf={-42.63,1.698,42.16, 1,-1.058e-08,0.000149, -3.638e-12,1,7.1e-05, -0.000149,-7.1e-05,1},sz={1.107, 0.7793, 0.2002},col={248, 248, 248},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="SurfaceLight",name="SpotLight",par=294,face="Front",br=3,rg=30,ag=100},
	{cls="BlockMesh",name="Mesh",par=294},
	{cls="MeshPart",name="B",par=286,cf={-39.69,2.415,42.42, 1,0,0, 0,1,0, 0,0,1},sz={1.274, 0.5067, 1.308},col={248, 248, 248},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265824551",ms={31.17, 12.4, 32.02}},
	{cls="Part",name="HK",par=75,cf={-42.63,3.305,44.93, 0,0,1, 0,1,-0, -1,0,0},sz={0.2, 0.2, 0.2},col={117, 0, 0},mat="Plastic",tr=1,shape="Block"},
	{cls="Model",name="Misc",par=1},
	{cls="Model",name="SW",par=299},
	{cls="Model",name="Model",par=300},
	{cls="MeshPart",name="steering wheel",par=301,cf={-44.15,3.231,48.94, 1,0,0, 0,1,0, 0,0,1},sz={1.459, 1.37, 0.6762},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265596479",tid="rbxassetid://1265590396",ms={35.72, 33.53, 16.55}},
	{cls="MeshPart",name="steering wheel",par=301,cf={-44.15,2.903,49, 1,0,0, 0,1,0, 0,0,1},sz={1.135, 0.7134, 0.5516},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1266079886",ms={27.79, 17.46, 13.5}},
	{cls="Decal",name="Decal",par=303,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=303,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=303,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=303,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=303,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=303,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="steering wheel",par=301,cf={-44.16,3.257,49.14, 1,0,0, 0,1,0, 0,0,1},sz={0.1516, 0.152, 0.05308},col={163, 162, 165},mat="SmoothPlastic",tr=0.1,mid="rbxassetid://1265539844",tid="rbxassetid://1265533877",ms={3.71, 3.72, 1.24}},
	{cls="Part",name="SS",par=300,cf={-44.15,3.141,48.94, 0.006731,-0.9995,-0.03018, 0.9688,-0.0009624,0.248, -0.2479,-0.0309,0.9683},sz={0.8, 0.8, 0.06},col={248, 248, 248},mat="Plastic",tr=1,shape="Block"},
	{cls="Model",name="Spoiler",par=299},
	{cls="Model",name="Wing",par=312},
	{cls="UnionOperation",name="Union",par=313,cf={-42.62,3.455,59.41, -1.382e-10,-1,2.419e-10, -0.8873,0,-0.4611, 0.4611,3.141e-10,-0.8873},sz={0.07317, 2.173, 0.3752},col={91, 93, 105},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Color",par=313,cf={-42.62,3.605,59.34, -1,7.276e-11,2.701e-10, 0,0.9722,-0.2344, 3.141e-10,-0.2344,-0.9722},sz={5.227, 0.4086, 0.8188},col={151, 0, 0},mat="SmoothPlastic",tr=1},
	{cls="MeshPart",name="spoiler",par=313,cf={-42.62,3.492,59.62, 1,0,0, 0,1,0, 0,0,1},sz={5.522, 0.2104, 1.393},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264771106",ms={135.1, 5.15, 34.1}},
	{cls="Model",name="A",par=312},
	{cls="Part",name="A1",par=317,cf={-42.63,1.712,61.19, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=318},
	{cls="Part",name="A3",par=317,cf={-42.63,1.712,61.19, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=320},
	{cls="Part",name="A2",par=317,cf={-42.63,2.835,59.73, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=322},
	{cls="Part",name="D",par=312,cf={-42.62,3.02,59.62, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=324},
	{cls="Model",name="B",par=312},
	{cls="Part",name="B3",par=326,cf={-42.62,3.309,59.87, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=327},
	{cls="Part",name="B1",par=326,cf={-42.62,3.309,59.87, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=329},
	{cls="Part",name="B2",par=326,cf={-42.62,2.284,59.08, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=331},
	{cls="UnionOperation",name="B",par=326,cf={-42.62,3.422,59.72, -2.256e-10,2.146e-10,1, -0.6237,-0.7817,0, 0.7817,-0.6237,-3.141e-10},sz={0.5219, 0.06614, 2.161},col={27, 42, 53},mat="SmoothPlastic",tr=1},
	{cls="Model",name="C",par=312},
	{cls="UnionOperation",name="C",par=334,cf={-42.62,2.96,59.66, -2.256e-10,-1,2.146e-10, -0.6237,0,-0.7817, 0.7817,3.141e-10,-0.6237},sz={0.4341, 2.127, 0.06614},col={91, 93, 105},mat="SmoothPlastic",tr=1},
	{cls="Part",name="C1",par=334,cf={-42.62,2.974,59.7, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=336},
	{cls="Part",name="C3",par=334,cf={-42.62,2.974,59.7, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=338},
	{cls="Part",name="C2",par=334,cf={-42.62,1.949,58.91, -5.9e-05,-6.7e-05,1, -0.6085,-0.7936,-8.907e-05, 0.7936,-0.6085,6.054e-06},sz={0.2185, 0.2185, 0.2185},col={17, 17, 17},mat="SmoothPlastic",tr=1,shape="Block"},
	{cls="BlockMesh",name="Mesh",par=340},
	{cls="Model",name="Base",par=312},
	{cls="UnionOperation",name="Union",par=342,cf={-43.66,2.316,59.15, -2.256e-10,2.146e-10,1, -0.6237,-0.7817,0, 0.7817,-0.6237,-3.141e-10},sz={0.1701, 1.563, 0.01664},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-43.66,2.896,59.26, 2.547e-10,-1,-1.965e-10, 0.6219,0,0.7831, -0.7831,3.141e-10,0.6219},sz={0.1281, 0.01642, 0.1621},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-43.66,2.461,58.93, 2.547e-10,-1,-1.965e-10, 0.6219,0,0.7831, -0.7831,3.141e-10,0.6219},sz={0.1488, 0.0124, 0.8942},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-43.65,2.899,59.26, 2.547e-10,-1,-1.965e-10, 0.6219,0,0.7831, -0.7831,3.141e-10,0.6219},sz={0.1281, 0.01642, 0.1621},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-43.65,2.462,58.94, 2.547e-10,1,1.965e-10, 0.6219,0,-0.7831, -0.7831,-3.141e-10,-0.6219},sz={0.1488, 0.0124, 0.8942},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-41.59,2.316,59.15, -2.256e-10,2.146e-10,1, -0.6237,-0.7817,0, 0.7817,-0.6237,-3.141e-10},sz={0.1701, 1.563, 0.01664},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-41.58,2.896,59.26, 2.547e-10,-1,-1.965e-10, 0.6219,0,0.7831, -0.7831,3.141e-10,0.6219},sz={0.1281, 0.01642, 0.1621},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-41.58,2.461,58.94, 2.547e-10,1,1.965e-10, 0.6219,0,-0.7831, -0.7831,-3.141e-10,-0.6219},sz={0.1488, 0.0124, 0.8942},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-41.59,2.899,59.26, 2.547e-10,-1,-1.965e-10, 0.6219,0,0.7831, -0.7831,3.141e-10,0.6219},sz={0.1281, 0.01642, 0.1621},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-41.59,2.462,58.94, 2.547e-10,-1,-1.965e-10, 0.6219,0,0.7831, -0.7831,3.141e-10,0.6219},sz={0.1488, 0.0124, 0.8942},col={17, 17, 17},mat="SmoothPlastic",tr=1},
	{cls="UnionOperation",name="Union",par=342,cf={-42.62,2.44,59.08, -2.256e-10,2.146e-10,1, -0.6237,-0.7817,0, 0.7817,-0.6237,-3.141e-10},sz={0.501, 1.656, 2.179},col={163, 162, 165},mat="SmoothPlastic",tr=1},
	{cls="MeshPart",name="spoiler",par=342,cf={-42.62,2.936,59.22, 1,0,0, 0,1,0, 0,0,1},sz={4.322, 1.033, 1.256},col={17, 17, 17},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265461421",ms={105.8, 25.29, 30.74}},
	{cls="Model",name="HK",par=299},
	{cls="Part",name="SS",par=355,cf={-42.63,3.305,44.93, 0,0,1, 0,1,-0, -1,0,0},sz={0.2, 0.2, 0.2},col={117, 0, 0},mat="Plastic",tr=1,shape="Block"},
	{cls="MeshPart",name="MeshPart",par=355,cf={-42.62,2.83,43.19, 1,0,0, 0,1,0, 0,0,1},sz={5.555, 1.299, 3.822},col={199, 212, 228},mat="SmoothPlastic",tr=0,mid="rbxassetid://1264784895",ms={136, 31.8, 93.55}},
	{cls="MeshPart",name="MeshPart",par=355,cf={-42.62,2.566,42.86, 1,0,0, 0,1,0, 0,0,1},sz={4.7, 0.5994, 1.074},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265652651",ms={115, 14.67, 26.28}},
	{cls="Decal",name="Decal",par=358,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=358,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=358,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=358,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=358,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=358,tr=0,tex="rbxassetid://652553983",face="Top"},
	{cls="MeshPart",name="MeshPart",par=355,cf={-42.62,2.822,43.19, 1,0,0, 0,1,0, 0,0,1},sz={5.555, 1.283, 3.82},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265590339",tid="rbxassetid://1265590396",ms={136, 31.41, 93.48}},
	{cls="MeshPart",name="MeshPart",par=355,cf={-42.62,2.561,42.86, 1,0,0, 0,1,0, 0,0,1},sz={4.639, 0.5847, 1.042},col={163, 162, 165},mat="SmoothPlastic",tr=0,mid="rbxassetid://1265578613",ms={113.5, 14.31, 25.5}},
	{cls="Decal",name="Decal",par=366,tr=0,tex="rbxassetid://652553983",face="Left"},
	{cls="Decal",name="Decal",par=366,tr=0,tex="rbxassetid://652553983",face="Front"},
	{cls="Decal",name="Decal",par=366,tr=0,tex="rbxassetid://652553983",face="Bottom"},
	{cls="Decal",name="Decal",par=366,tr=0,tex="rbxassetid://652553983",face="Back"},
	{cls="Decal",name="Decal",par=366,tr=0,tex="rbxassetid://652553983",face="Right"},
	{cls="Decal",name="Decal",par=366,tr=0,tex="rbxassetid://652553983",face="Top"}
}

local meshCache = {}
local buildingCar = false
local function getMeshTemplate(meshId)
    if meshCache[meshId] ~= nil then
        return meshCache[meshId] or nil
    end
    local ok, meshPart = pcall(function()
        return AssetService:CreateMeshPartAsync(Content.fromUri(meshId))
    end)
    if ok and typeof(meshPart) == "Instance" and meshPart:IsA("MeshPart") then
        meshCache[meshId] = meshPart
        return meshPart
    end
    meshCache[meshId] = false
    return nil
end

local function orthoCFrame(c, ox, oy, oz)
    local position = Vector3.new(c[1] - ox, c[2] - oy, c[3] - oz)
    local xAxis = Vector3.new(c[4], c[7], c[10])
    local yAxis = Vector3.new(c[5], c[8], c[11])
    if xAxis.Magnitude < 1e-6 or yAxis.Magnitude < 1e-6 then
        return CFrame.new(position)
    end
    xAxis = xAxis.Unit
    yAxis = yAxis - xAxis * xAxis:Dot(yAxis)
    if yAxis.Magnitude < 1e-6 then
        return CFrame.new(position)
    end
    return CFrame.fromMatrix(position, xAxis, yAxis.Unit)
end

-- Re-map the supplied silver concept-car palette into the cinematic crimson/black
-- finish seen in the reference. Keep saturated signal colors (lamps) intact.
-- [STAGE11.5] Night-Z paint recipe taken from the car of the 57 s video (frame 1.0 s):
-- gloss-black glass/roof/deck, body panels running from near-black at the nose to vivid red at the tail,
-- graphite trim that warms toward the tail, white neon day-running lights, red bounce light on the floor.
-- Parts are REPAINTED by position (nose -> tail), not tinted with one colour.
local VEHICLE_PALETTE = {
    -- Vehicle-only finish, deliberately independent of PALETTE and all UI controls.
    -- Gloss black glass/roof, richer metallic crimson body, graphite trim and white running lights.
    Nose = Color3.fromRGB(43, 8, 15),
    Mid = Color3.fromRGB(145, 8, 23),
    Rear = Color3.fromRGB(232, 17, 39),
    Roof = Color3.fromRGB(12, 11, 14),
    Glass = Color3.fromRGB(5, 6, 9),
    Trim = Color3.fromRGB(31, 22, 26),
    TrimWarm = Color3.fromRGB(88, 9, 20),
    Ambient = Color3.fromRGB(112, 83, 88),
    Light = Color3.fromRGB(255, 226, 218),
    LightDir = Vector3.new(-0.56, 0.34, -0.24),
    Glow = Color3.fromRGB(232, 8, 28),
}
local VEHICLE_DISPLAY = {
    -- ViewportFrame transparency only affects the showcased car; it is unrelated to UI opacity.
    HomeImageTransparency = 0,
    PageImageTransparency = 0.22,
    AboutImageTransparency = 0.38,
}
local CAR_LAMP_NAMES = {HB = true, B = true, RunL = true, RunR = true}

local function nightCarPaint(data)
    local rgb = data.col or {18, 18, 20}
    local r, g, b = rgb[1], rgb[2], rgb[3]
    local maxChannel = math.max(r, g, b)
    local minChannel = math.min(r, g, b)
    local saturation = maxChannel - minChannel
    local relY = data.cf and (tonumber(data.cf[2]) - CAR_CENTER.Y) or 0
    local relZ = data.cf and (tonumber(data.cf[3]) - CAR_CENTER.Z) or 0
    local t = math.clamp((relZ + 8.5) / 17, 0, 1) -- 0 = nose (front is -Z), 1 = tail

    -- Emissive parts keep their authored colours.
    if data.mat == "Neon" then
        return Color3.fromRGB(r, g, b), Enum.Material.Neon, 0
    end

    if saturation < 40 and maxChannel >= 240 then
        if CAR_LAMP_NAMES[data.name] then
            return Color3.fromRGB(255, 255, 255), Enum.Material.Neon, 0
        end
        return VEHICLE_PALETTE.Glass, Enum.Material.Metal, 0.30
    elseif saturation < 40 and maxChannel >= 190 then
        if relY > 1.0 then
            return VEHICLE_PALETTE.Roof, Enum.Material.Metal, 0.25
        end
        local body
        if t < 0.5 then
            body = VEHICLE_PALETTE.Nose:Lerp(VEHICLE_PALETTE.Mid, t / 0.5)
        else
            body = VEHICLE_PALETTE.Mid:Lerp(VEHICLE_PALETTE.Rear, (t - 0.5) / 0.5)
        end
        return body, Enum.Material.Metal, 0.18
    elseif saturation < 42 and maxChannel >= 130 then
        return VEHICLE_PALETTE.Trim:Lerp(VEHICLE_PALETTE.TrimWarm, t * t * 0.9), Enum.Material.Metal, 0.12
    elseif maxChannel <= 32 then
        return Color3.fromRGB(6, 7, 10), Enum.Material.SmoothPlastic, 0.025
    elseif saturation > 55 and r > g * 1.25 and r > b * 1.18 then
        return Color3.fromRGB(math.max(150, r), math.floor(g * 0.82), math.floor(b * 0.86)), Enum.Material.Neon, 0
    end
    return Color3.fromRGB(r, g, b), Enum.Material.SmoothPlastic, 0.04
end

local function buildCarModel()
    if buildingCar then
        error("Car model is already being created")
    end
    buildingCar = true

    local ok, result = xpcall(function()
        -- Preload unique mesh templates with bounded concurrency. The interface
        -- is already visible while this worker runs in the background.
        local uniqueIds = {}
        for index = 2, #DATA do
            local meshId = DATA[index].mid
            if meshId then uniqueIds[meshId] = true end
        end
        local queue = {}
        for meshId in pairs(uniqueIds) do
            table.insert(queue, meshId)
        end
        local nextIndex = 1
        local workerCount = math.min(6, #queue)
        local finishedWorkers = 0
        for worker = 1, workerCount do
            task.spawn(function()
                while true do
                    local index = nextIndex
                    nextIndex += 1
                    local meshId = queue[index]
                    if not meshId then break end
                    pcall(getMeshTemplate, meshId)
                end
                finishedWorkers += 1
            end)
        end
        local deadline = os.clock() + 18
        while finishedWorkers < workerCount and os.clock() < deadline do
            task.wait(0.05)
        end
        -- Remaining workers are not joined indefinitely; unavailable templates
        -- safely fall back to SpecialMesh/Part so the UI never depends on assets.

        local instances = {}
        local model = Instance.new("Model")
        model.Name = "ThanhduyHub_VisionGT_Showcase"
        instances[1] = model

        for index = 2, #DATA do
            local data = DATA[index]
            local instance
            if data.cls == "MeshPart" or data.cls == "Part" or data.cls == "UnionOperation" or data.cls == "Seat" then
                local isRealMesh = false
                if data.mid then
                    local template = meshCache[data.mid]
                    if template then
                        local cloned, copy = pcall(function() return template:Clone() end)
                        if cloned then instance = copy; isRealMesh = instance ~= nil end
                    end
                end
                if not instance then
                    instance = Instance.new("Part")
                end
                instance.Name = data.name
                if data.sz then instance.Size = Vector3.new(data.sz[1], data.sz[2], data.sz[3]) end
                if data.cf then instance.CFrame = orthoCFrame(data.cf, CAR_CENTER.X, CAR_CENTER.Y, CAR_CENTER.Z) end
                if data.col then
                    local paintColor, paintMaterial, paintReflectance = nightCarPaint(data)
                    instance.Color = paintColor
                    pcall(function()
                        instance.Material = paintMaterial
                        instance.Reflectance = paintReflectance
                    end)
                elseif data.mat then
                    pcall(function() instance.Material = Enum.Material[data.mat] end)
                end
                if data.tr then instance.Transparency = tonumber(data.tr) end
                if data.shape and not isRealMesh then
                    pcall(function() instance.Shape = Enum.PartType[data.shape] end)
                end
                instance.Anchored = true
                instance.CanCollide = false
                instance.CanTouch = false
                instance.CanQuery = false
                instance.Massless = true
                if isRealMesh then
                    if data.tid then pcall(function() instance.TextureID = data.tid end) end
                elseif data.mid then
                    local specialMesh = Instance.new("SpecialMesh")
                    specialMesh.MeshType = Enum.MeshType.FileMesh
                    specialMesh.MeshId = data.mid
                    if data.tid then specialMesh.TextureId = data.tid end
                    if data.sz and data.ms then
                        local function ratio(axis)
                            return data.ms[axis] > 1e-4 and data.sz[axis] / data.ms[axis] or 1
                        end
                        specialMesh.Scale = Vector3.new(ratio(1), ratio(2), ratio(3))
                    end
                    specialMesh.Parent = instance
                end
            elseif data.cls == "Model" then
                instance = Instance.new("Model")
                instance.Name = data.name
            elseif data.cls == "Decal" or data.cls == "Texture" then
                local parentData = DATA[data.par]
                if not (parentData and parentData.mid) then
                    instance = Instance.new(data.cls)
                    instance.Name = data.name
                    if data.tex then instance.Texture = data.tex end
                    if data.face then pcall(function() instance.Face = Enum.NormalId[data.face] end) end
                    if data.tr then instance.Transparency = tonumber(data.tr) end
                end
            elseif data.cls == "PointLight" or data.cls == "SpotLight" or data.cls == "SurfaceLight" then
                instance = Instance.new(data.cls)
                instance.Name = data.name
                if data.br then instance.Brightness = tonumber(data.br) end
                if data.rg then instance.Range = tonumber(data.rg) end
                if data.ag then instance.Angle = tonumber(data.ag) end
                if data.face then pcall(function() instance.Face = Enum.NormalId[data.face] end) end
            elseif data.cls == "BlockMesh" or data.cls == "CylinderMesh" or data.cls == "SpecialMesh" then
                instance = Instance.new(data.cls)
                instance.Name = data.name
                if data.cls == "SpecialMesh" then instance.MeshType = Enum.MeshType.Brick end
                if data.sc then instance.Scale = Vector3.new(data.sc[1], data.sc[2], data.sc[3]) end
                if data.off then instance.Offset = Vector3.new(data.off[1], data.off[2], data.off[3]) end
            else
                instance = Instance.new("Folder")
                instance.Name = data.name
            end
            instances[index] = instance
        end

        for index = 2, #DATA do
            local instance = instances[index]
            if instance then
                local parent = instances[DATA[index].par]
                instance.Parent = parent or model
            end
        end

        -- [STAGE16.12] Vehicle-local lamp enhancement only.
        -- Make the authored front lamps visibly white and the rear lamp lenses
        -- visibly red; tune only the existing light objects so no external glow
        -- geometry or global Lighting changes are introduced.
        local headlampWhite = Color3.fromRGB(255, 248, 238)
        local tailLampRed = Color3.fromRGB(255, 24, 42)
        for index = 2, #DATA do
            local data = DATA[index]
            local instance = instances[index]
            if instance and instance:IsA("BasePart") then
                if data.name == "RunL" or data.name == "RunR" or data.name == "HB" or data.name == "B" then
                    instance.Color = headlampWhite
                    instance.Material = Enum.Material.Neon
                    instance.Transparency = math.min(instance.Transparency, 0.10)
                elseif data.name == "Brake" or data.name == "RB" or data.name == "RLeft" or data.name == "RRight" then
                    instance.Color = tailLampRed
                    instance.Material = Enum.Material.Neon
                    instance.Transparency = math.min(instance.Transparency, 0.12)
                end
            elseif instance and (instance:IsA("SurfaceLight") or instance:IsA("SpotLight") or instance:IsA("PointLight")) then
                local parentData = DATA[data.par]
                local parentName = parentData and parentData.name or ""
                local parentZ = parentData and parentData.cf and tonumber(parentData.cf[3]) or 0
                if parentName == "L" or parentName == "L2" or parentName == "HB" or parentName == "B" or parentName == "RunL" or parentName == "RunR" or parentZ < (CAR_CENTER.Z - 3) then
                    instance.Color = headlampWhite
                    instance.Brightness = math.max(instance.Brightness, 4.0)
                    instance.Range = math.max(instance.Range, 22)
                    if instance:IsA("SurfaceLight") or instance:IsA("SpotLight") then
                        instance.Angle = math.max(instance.Angle, 100)
                        instance.Face = Enum.NormalId.Front
                    end
                elseif parentName == "Brake" or parentName == "RB" or parentName == "RLeft" or parentName == "RRight" or parentName == "BFLight1" or parentName == "BFLight2" or parentZ > (CAR_CENTER.Z + 3) then
                    instance.Color = tailLampRed
                    instance.Brightness = math.min(math.max(instance.Brightness, 1.4), 2.2)
                    instance.Range = math.min(math.max(instance.Range, 7), 12)
                    if instance:IsA("SurfaceLight") or instance:IsA("SpotLight") then
                        instance.Angle = math.min(math.max(instance.Angle, 55), 85)
                        instance.Face = Enum.NormalId.Back
                    end
                end
            end
        end

        -- Center the complete assembled car in its viewport without changing
        -- each source part's relative transform.
        local boxCFrame = model:GetBoundingBox()
        local pivot = model:GetPivot()
        model:PivotTo(CFrame.new(-boxCFrame.Position) * pivot)

        -- [STAGE11.5] red floor bounce light (visible in the reference under the wheels). The camera framing
        -- keeps using the car's own size, stored in CoreSize, so the glow never changes the zoom.
        local _, coreSize = model:GetBoundingBox()
        model:SetAttribute("CoreSize", coreSize)
        local floorY = -coreSize.Y * 0.5 + 0.05
        for index, spec in ipairs({
            {Width = 1.55, Length = 1.20, Transparency = 0.80},
            {Width = 1.05, Length = 0.92, Transparency = 0.62},
        }) do
            local disc = Instance.new("Part")
            disc.Name = "FloorGlow" .. tostring(index)
            disc.Size = Vector3.new(coreSize.X * spec.Width, 0.1, coreSize.Z * spec.Length)
            disc.Position = Vector3.new(0, floorY, 0)
            disc.Color = VEHICLE_PALETTE.Glow
            disc.Material = Enum.Material.Neon
            disc.Transparency = spec.Transparency
            disc.Anchored = true
            disc.CanCollide = false
            disc.CanTouch = false
            disc.CanQuery = false
            disc.Massless = true
            local flat = Instance.new("SpecialMesh")
            flat.MeshType = Enum.MeshType.Sphere
            flat.Scale = Vector3.new(1, 1, 1)
            flat.Parent = disc
            disc.Parent = model
        end
        return model
    end, debug.traceback)

    buildingCar = false
    if not ok then
        error(result, 0)
    end
    return result
end

-- ============================ VEHICLE VIEWS ===============================
local carModel = nil
local carBounds = Vector3.new(12, 4, 6)
local carTarget = Vector3.new(0, 1.5, 0)
local carYaw = math.rad(38)
local carPitch = math.rad(16)
local carZoom = 1.0
local carDragging = false
local dragOrigin = nil
local dragStartYaw = 0
local dragStartPitch = 0
local currentVehicleView = nil
local vehicleViews = {}
local carAboutBlend = 0
local carMetricsReady = false
local carAboutTarget = 0

local function createVehicleView(tabName, parent, position, size, isAbout)
    local viewport = new("ViewportFrame", {
        Name = "VisionGT_" .. tabName,
        Position = position,
        Size = size,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Ambient = VEHICLE_PALETTE.Ambient,
        LightColor = VEHICLE_PALETTE.Light,
        LightDirection = VEHICLE_PALETTE.LightDir,
        Active = true,
        ZIndex = 4,
    }, parent)
    local world = new("WorldModel", {Name = "VehicleWorld"}, viewport)
    local camera = new("Camera", {
        Name = "VehicleCamera",
        FieldOfView = isAbout and 31 or 34,
    }, viewport)
    viewport.CurrentCamera = camera
    local view = {
        TabName = tabName,
        Frame = viewport,
        World = world,
        Camera = camera,
        IsAbout = isAbout,
    }
    vehicleViews[tabName] = view

    viewport.InputBegan:Connect(function(input)
        if not carModel or not viewport.Visible then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            carDragging = true
            currentVehicleView = view
            dragOrigin = input.Position
            dragStartYaw = carYaw
            dragStartPitch = carPitch
        elseif input.UserInputType == Enum.UserInputType.MouseWheel then
            carZoom = math.clamp(carZoom - input.Position.Z * 0.08, 0.68, 2.2)
        end
    end)
    return view
end

local function attachCarToView(tabName)
    local view = vehicleViews[tabName] or vehicleViews.Home
    if not view or not carModel then return end
    -- All root tabs point at one persistent ViewportFrame/WorldModel. The model
    -- therefore never hops between worlds during rapid navigation.
    if carModel.Parent ~= view.World then
        carModel.Parent = view.World
    end
    if not carMetricsReady then
        local coreSize = carModel:GetAttribute("CoreSize")
        if typeof(coreSize) == "Vector3" then
            carBounds = coreSize
            carTarget = Vector3.zero
        else
            local ok, boxCFrame, bounds = pcall(function()
                local cf, sizeNow = carModel:GetBoundingBox()
                return cf, sizeNow
            end)
            if ok and typeof(bounds) == "Vector3" then
                carBounds = bounds
                carTarget = boxCFrame.Position
            end
        end
        carMetricsReady = true
    end
    currentVehicleView = view
end

local function updateVehicleCamera(view, dt)
    if not view or not carModel or not carModel.Parent or not view.Frame.Visible then return end
    local aspect = math.max(0.25, view.Frame.AbsoluteSize.X / math.max(1, view.Frame.AbsoluteSize.Y))
    local radius = math.max(2, carBounds.Magnitude * 0.5)
    local about = math.clamp(carAboutBlend, 0, 1)
    local targetFov = 34 - 3 * about
    view.Camera.FieldOfView = targetFov
    local fov = math.rad(targetFov * 0.5)
    local zoomFactor = 0.56 + 0.08 * about
    local distance = radius / math.max(0.2, math.sin(fov)) * carZoom * zoomFactor
    local activeYaw = carYaw
    local orbit = Vector3.new(
        math.sin(activeYaw) * distance * math.cos(carPitch),
        math.sin(carPitch) * distance + carBounds.Y * 0.06,
        -math.cos(activeYaw) * math.cos(carPitch) * distance * math.max(0.85, 1 / math.min(1, aspect))
    )
    local lookOffset = Vector3.new(carBounds.X * 0.34 * about, 0, 0)
    local lookTarget = carTarget + lookOffset + Vector3.new(0, carBounds.Y * 0.03, 0)
    view.Camera.CFrame = CFrame.lookAt(lookTarget + orbit, lookTarget)
end

-- ========================== SHARED VEHICLE BACKDROP =========================
-- Home and Page share one ViewportFrame / WorldModel; About has its own showcase
-- viewport. The same car model moves between these worlds instead of being rebuilt.
local sharedVehicleView = createVehicleView(
    "SharedBackground",
    content,
    UDim2.fromOffset(0, 0),
    UDim2.fromScale(1, 1),
    false
)
sharedVehicleView.Frame.ZIndex = 5
sharedVehicleView.Frame.BackgroundTransparency = 1
vehicleViews.Home = sharedVehicleView
vehicleViews.Page = sharedVehicleView
vehicleViews.About = sharedVehicleView
sharedVehicleView.Frame.Visible = true
sharedVehicleView.Frame.ZIndex = 5
-- One stable WorldModel is kept behind every root tab to prevent model reparent jitter.

-- One NumberValue drives the complete circle-to-panel morph. The circle is
-- anchored at the trigger; size, position, corner radius and opacity all use
-- the same progress value, following the Maru WABloomRun principle.
createBloomDropdown = function(parent, trigger, choices, onSelect, onAfterClose, options)
    options = options or {}
    assert(type(choices) == "table" and #choices > 0, "Dropdown requires at least one choice")
    local state = {
        Open = false,
        Closing = false,
        Menu = nil,
        Catcher = nil,
        Driver = nil,
        DriverConnection = nil,
        Motion = nil,
        Token = 0,
        Connections = {},
        Selected = math.clamp(math.floor(tonumber(options.DefaultIndex) or 1), 1, math.max(1, #choices)),
        Value = nil,
        LastCommit = 0,
        PillSpring = nil,
        ScrollFrame = nil,
        PillBloom = nil,
        Progress = 0,
        CloseStartProgress = nil,
    }
    state.Value = choices[state.Selected] and choices[state.Selected].Id or nil

    local dropdownTrackName = tostring(options.Title or (trigger and trigger.Name) or "Dropdown")
    local function trackDropdown(phase)
        if uiWindow and uiWindow.Tracker then
            uiWindow.Tracker:Track("Dropdown", dropdownTrackName .. ":" .. phase)
        end
    end

    -- Whole-UI blur (Boncuti look) for as long as this dropdown is open or animating.
    local function dimUi(on)
        if on then
            if not state.DimVeil then
                state.DimVeil = LiquidMotion.GlassBlur.CreateVeil(parent, {
                    Name = "DropdownUiBlurVeil",
                    ZIndex = 39,
                    Radius = 16,
                    MaxOpacity = 0.5,
                })
            end
            state.DimVeil:Raise(1)
            uiWindow.DimUsers[state] = true
            if uiWindow.HeaderDimVeil and parent ~= windowFrame then uiWindow.HeaderDimVeil:Raise(1) end
        else
            if state.DimVeil then state.DimVeil:Release() end
            uiWindow.DimUsers[state] = nil
            if next(uiWindow.DimUsers) == nil and uiWindow.HeaderDimVeil then uiWindow.HeaderDimVeil:Release() end
        end
    end

    local function clearConnections()
        for _, connection in ipairs(state.Connections) do
            pcall(function() connection:Disconnect() end)
        end
        table.clear(state.Connections)
    end

    local function destroyMenu(restoreTrigger)
        if state.Motion then
            pcall(function() state.Motion:Cancel() end)
            state.Motion = nil
        end
        if state.DriverConnection then
            state.DriverConnection:Disconnect()
            state.DriverConnection = nil
        end
        clearConnections()
        if state.PillSpring then
            activeSprings[state.PillSpring] = nil
            state.PillSpring = nil
        end
        if state.OverSpring then
            activeSprings[state.OverSpring] = nil
            state.OverSpring = nil
        end
        state.Over = 0
        state.ScrollFrame = nil
        if state.PillBloom then
            pcall(function() state.PillBloom:Destroy() end)
            state.PillBloom = nil
        end
        if state.Driver then
            pcall(function() state.Driver:Destroy() end)
            state.Driver = nil
        end
        if state.Catcher then
            pcall(function() state.Catcher:Destroy() end)
            state.Catcher = nil
        end
        if state.MistKey then
            LiquidMotion.GlassBlur.Screen:Boost(state.MistKey, 0)
            state.MistKey = nil
        end
        state.Mist = nil
        if state.Menu then
            pcall(function() state.Menu:Destroy() end)
            state.Menu = nil
        end
        state.Open = false
        state.Closing = false
        trackDropdown("Closed")
        dimUi(false)
        if restoreTrigger and trigger and trigger.Parent then
            trigger.Visible = true
            if options.Container and options.Container.Parent then
                options.Container.Visible = true
            end
        end
    end

    local function inside(gui, screenPoint)
        if not gui or not gui.Parent then return false end
        local p = gui.AbsolutePosition
        local z = gui.AbsoluteSize
        return screenPoint.X >= p.X and screenPoint.X <= p.X + z.X
            and screenPoint.Y >= p.Y and screenPoint.Y <= p.Y + z.Y
    end

    local function commit(index)
        if not state.Open or state.Closing then return end
        index = math.clamp(math.floor(tonumber(index) or state.Selected), 1, #choices)
        state.Selected = index
        state.Value = choices[index] and choices[index].Id
        if state.PillSpring then state.PillSpring:Set((index - 1) * 44) end
        local choice = choices[index]
        if type(onSelect) == "function" then
            local ok, err = pcall(onSelect, choice.Id, trigger, true)
            if not ok then warn("[Thanhduy Hub dropdown select] " .. tostring(err)) end
        end
        state.LastCommit = os.clock()
        state.Close(options.RestoreTriggerOnSelect ~= false, index, function()
            if type(onAfterClose) == "function" then
                local ok, err = pcall(onAfterClose, choice, trigger)
                if not ok then warn("[Thanhduy Hub dropdown close] " .. tostring(err)) end
            end
        end)
    end

    local function openMenu()
        if state.Open or state.Closing or Destroyed or not parent.Parent or not trigger.Parent then
            return
        end
        if state.Menu or state.Catcher then destroyMenu(false) end

        state.Open = true
        state.Closing = false
        state.Token += 1
        local ticket = state.Token

        local factor = math.max(0.1, windowScale.Scale)
        local parentPosition = parent.AbsolutePosition
        local parentSize = parent.AbsoluteSize / factor
        local triggerPosition = trigger.AbsolutePosition
        local triggerSize = trigger.AbsoluteSize
        local originX = (triggerPosition.X + triggerSize.X * 0.5 - parentPosition.X) / factor
        local originY = (triggerPosition.Y + triggerSize.Y * 0.5 - parentPosition.Y) / factor
        -- Measure first; only then hide the inline card so its parent list does not reflow the bloom origin.
        trigger.Visible = false
        if options.Container and options.Container.Parent then
            options.Container.Visible = false
        end

        -- Keep the panel in the trigger's local area. Its reveal anchor is inside
        -- the final rectangle, so the circle grows in place instead of drifting
        -- toward the center of the page.
        local menuWidth = math.min(tonumber(options.Width) or 332, math.max(250, parentSize.X - 20))
        local optionHeight, gap = 38, 6
        local selectionStep = optionHeight + gap
        local railHeight = #choices * optionHeight + (math.max(0, #choices - 1) * gap)
        local visibleOptionCount = math.max(1, math.floor(tonumber(options.VisibleOptions) or 5))
        visibleOptionCount = math.min(visibleOptionCount, math.max(1, #choices))
        local visibleRailHeight = math.min(railHeight, visibleOptionCount * optionHeight
            + (math.max(0, visibleOptionCount - 1) * gap))
        local computedHeight = 57 + visibleRailHeight + 18
        local maxPanelHeight = math.max(120, parentSize.Y - 16)
        local menuHeight = math.min(maxPanelHeight, math.max(tonumber(options.Height) or computedHeight, computedHeight))
        local scrollHeight = math.max(optionHeight, math.min(visibleRailHeight, menuHeight - 75))
        local scrollNeeded = railHeight > scrollHeight + 1
        local scrollBarThickness = scrollNeeded and 3 or 0
        local finalX = math.clamp(originX - menuWidth * 0.90, 8, math.max(8, parentSize.X - menuWidth - 8))
        local finalY = math.clamp(originY - 18, 8, math.max(8, parentSize.Y - menuHeight - 8))
        local anchorX = math.clamp(originX - finalX, 0, menuWidth)
        local anchorY = math.clamp(originY - finalY, 0, menuHeight)
        local anchorFactorX = anchorX / menuWidth
        local anchorFactorY = anchorY / menuHeight

        -- A transparent modal catcher makes the intended interaction explicit:
        -- tap anywhere outside the dropdown to close it. It sits below the menu.
        local catcher = makeButton(parent, {
            Name = "DropdownOutsideCatcher",
                Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "",
            Active = true,
            Selectable = false,
                ZIndex = 40,
        })
        state.Catcher = catcher
        catcher.Activated:Connect(function()
            if state.Open and not state.Closing then state.Close(true) end
        end)

        -- The menu begins as a small circular seed at the trigger and expands
        -- into an opaque red-black panel. The reveal stays clipped to its tab page.
        local panelBaseColor = options.PanelColor or Color3.fromRGB(34, 9, 17)
        local panelGradient = options.PanelGradient or {
            Color3.fromRGB(147, 30, 55),
            Color3.fromRGB(83, 28, 49),
            Color3.fromRGB(37, 22, 34),
        }
        local panelBorderColor = options.PanelBorderColor or PALETTE.DropdownBorder
        local panelBorderTransparency = tonumber(options.PanelBorderTransparency) or 0.12
        local mistColors = options.MistColors or {
            Color3.fromRGB(34, 35, 42),
            Color3.fromRGB(14, 15, 20),
            Color3.fromRGB(4, 4, 7),
        }
        local seedFlat = options.SeedColor or panelGradient[1] or panelBaseColor
        local gradMid = options.GradientMiddle or panelGradient[2] or panelBaseColor
        local gradEnd = options.GradientEnd or panelGradient[3] or panelBaseColor

        local menu = new("Frame", {
            Name = "ThanhduyRadialWorkspacePicker",
            AnchorPoint = Vector2.zero,
            Position = UDim2.fromOffset(originX - anchorFactorX * 10, originY - anchorFactorY * 10),
            Size = UDim2.fromOffset(10, 10),
            BackgroundColor3 = panelBaseColor,
            BackgroundTransparency = 0.025,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Active = true,
            ZIndex = 42,
        }, parent)
        corner(menu, 8)
        -- Default dropdowns keep their original red material; chrome menus can request dark glass.
        outline(menu, panelBorderColor, panelBorderTransparency, 1.6)
        gradientStops(menu, panelGradient, 90)
        state.Menu = menu
        -- Frost layer (dropdown mist): blurred while the bud is small, clears as it blooms open,
        -- and frosts again while it collapses back (same progress value, so both directions mirror).
        state.Mist = LiquidMotion.GlassBlur.CreateMist(menu, {
            Name = "DropdownGlassMist",
            ZIndex = 60,
            MaxOpacity = tonumber(options.MistOpacity) or 0.5,
            Radius = 22,
            Stops = mistColors,
        })
        state.MistKey = {}
        trackDropdown("Open")
        dimUi(true)

        -- LiquidMotion.PillBloom (hệ thống phụ animation bung tròn ra / bung tròn vô).
        -- Dropdown-only: the trigger's own long pill is the source lobe of the gooey bloom.
        local bloomCfg = {
            Closing = false,
            OriginX = originX, OriginY = originY,
            FinalX = finalX, FinalY = finalY,
            Width = menuWidth, Height = menuHeight,
            PillWidth = triggerSize.X / factor,
            PillHeight = triggerSize.Y / factor,
            PanelRadius = 22,
            Segments = 9,
        }
        state.BloomCfg = bloomCfg
        if options.Metaball == true then
            -- ZIndex 41 = under the panel (42). ZIndexBehavior is Sibling, so a layer above the panel
            -- would also paint over its labels.
            state.PillBloom = LiquidMotion.PillBloom.Create(parent, {
                Segments = bloomCfg.Segments,
                ZIndex = 41,
                BaseColor = options.MetaballBaseColor or panelBaseColor,
                FlatColor = options.SeedColor or seedFlat,
            })
        end

        local content = new("Frame", {
            Name = "BloomContent",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = 44,
        }, menu)
        state.Content = content
        state.ContentAlpha = 1
        local function applyContentAlpha(alpha)
            alpha = math.clamp(tonumber(alpha) or 0, 0, 1)
            state.ContentAlpha = alpha
            if not content.Parent then return end
            for _, descendant in ipairs(content:GetDescendants()) do
                if descendant:IsA("TextLabel") or descendant:IsA("TextBox") then
                    descendant.TextTransparency = alpha
                    descendant.TextStrokeTransparency = math.max(alpha, 0.04)
                end
            end
        end

        makeLabel(content, tostring(options.Title or "SELECT WORKSPACE"), 9, {
            Position = UDim2.fromOffset(16, 10),
            Size = UDim2.new(1, -32, 0, 17),
            Font = Enum.Font.GothamBold,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = options.TextStrokeColor or Color3.fromRGB(72, 0, 14),
            TextStrokeTransparency = 0.00,
            TextTransparency = 0,
            ZIndex = 46,
        })
        makeLabel(content, tostring(options.Hint or "DRAG TO SELECT  ·  RELEASE TO OPEN"), 8, {
            Position = UDim2.fromOffset(16, 29),
            Size = UDim2.new(1, -32, 0, 14),
            Font = Enum.Font.GothamMedium,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = options.TextStrokeColor or Color3.fromRGB(72, 0, 14),
            TextStrokeTransparency = 0.00,
            TextTransparency = 0,
            ZIndex = 46,
        })

        local railWidth = menuWidth - 32 - (scrollBarThickness > 0 and 5 or 0)
        local optionWidth = railWidth
        local maxPillY = math.max(0, (#choices - 1) * selectionStep)
        local scrollFrame = new("ScrollingFrame", {
            Name = "WorkspaceScroll",
            Position = UDim2.fromOffset(16, 57),
            Size = UDim2.new(1, -32, 0, scrollHeight),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            CanvasPosition = Vector2.zero,
            CanvasSize = UDim2.fromOffset(0, railHeight),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollingEnabled = scrollNeeded,
            ScrollBarThickness = scrollBarThickness,
            ScrollBarImageColor3 = options.ScrollBarColor or PALETTE.Red,
            ScrollBarImageTransparency = 0.48,
            -- One controlled LiquidMotion rubber-band owns the boundary rebound.
            ElasticBehavior = Enum.ElasticBehavior.Never,
            Active = true,
            ClipsDescendants = true,
            ZIndex = 45,
        }, content)
        state.ScrollFrame = scrollFrame
        local rail = new("Frame", {
            Name = "WorkspaceRail",
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromOffset(railWidth, railHeight),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = 45,
        }, scrollFrame)

        -- The selected pill is a solid red gradient surface, kept inside the dropdown rail.
        local livePill = new("Frame", {
            Name = "LiveGlassPill",
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromOffset(optionWidth, optionHeight),
            BackgroundColor3 = PALETTE.Red,
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Active = false,
            ZIndex = 46,
        }, rail)
        corner(livePill, 12)
        gradientStops(livePill, options.SelectionGradient or {
            Color3.fromRGB(255, 67, 83),
            Color3.fromRGB(219, 35, 58),
            Color3.fromRGB(130, 22, 43),
        }, 90)
        outline(livePill, options.SelectionBorderColor or Color3.fromRGB(255, 86, 103),
            tonumber(options.SelectionBorderTransparency) or 0.08, 1.25)

        local function applySelection(value)
            if not livePill.Parent then return end
            state.PillRaw = value
            local y = math.clamp(value, 0, maxPillY)
            local velocityStretch = math.min(8, math.abs(state.PillSpring and state.PillSpring.Velocity or 0) * 0.004)
            -- Dragged past an end of the list: the highlight leans out of the rail and rubber-bands back.
            local o = math.clamp(state.Over or 0, -48, 48)
            local lean = 0
            if (o < 0 and y <= 0) or (o > 0 and y >= maxPillY) then
                lean = o * 0.48
                velocityStretch = velocityStretch + math.abs(o) * 0.34
            end
            state.PillY = y
            livePill.Size = UDim2.fromOffset(optionWidth, optionHeight + velocityStretch)
            livePill.Position = UDim2.fromOffset(0, y + lean - velocityStretch * 0.5)
        end
        state.PillSpring = LiquidMotion.CreateSpring("Dropdown", (state.Selected - 1) * selectionStep, applySelection)

        local function keepSelectionVisible(index)
            if not scrollFrame.Parent then return end
            local top = (index - 1) * selectionStep
            local bottom = top + optionHeight
            local canvasY = scrollFrame.CanvasPosition.Y
            local viewBottom = canvasY + scrollFrame.AbsoluteSize.Y
            if top < canvasY then
                scrollFrame.CanvasPosition = Vector2.new(0, top)
            elseif bottom > viewBottom then
                scrollFrame.CanvasPosition = Vector2.new(0, math.max(0, bottom - scrollFrame.AbsoluteSize.Y))
            end
        end

        local function setSelected(index)
            index = math.clamp(math.floor(tonumber(index) or state.Selected), 1, #choices)
            state.Selected = index
            if state.PillSpring then state.PillSpring:Set((index - 1) * selectionStep) end
            keepSelectionVisible(index)
        end
        setSelected(state.Selected)
        task.delay(0.04, function()
            if state.Open and state.ScrollFrame == scrollFrame then keepSelectionVisible(state.Selected) end
        end)
        for index, choice in ipairs(choices) do
            local option = makeButton(rail, {
                Name = "WorkspaceChoice_" .. tostring(choice.Id),
                Position = UDim2.fromOffset(0, (index - 1) * selectionStep),
                Size = UDim2.fromOffset(optionWidth, optionHeight),
                BackgroundTransparency = 1,
                Text = "",
                TextSize = 10,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = options.TextStrokeColor or Color3.fromRGB(72, 0, 14),
                TextStrokeTransparency = 0.00,
                TextTransparency = 0,
                ZIndex = 48,
            })
            local choiceIcon = new("Frame", {
                Name = "ChoiceVectorIcon",
                Position = UDim2.fromOffset(10, 9),
                Size = UDim2.fromOffset(20, 20),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Active = false,
                ZIndex = 49,
            }, option)
            local choiceIconKind = choice.IconKind or ({
                Farm = "blades", Config = "sliders", Boss = "crown", Sea = "waves",
            })[tostring(choice.Id)]
            if not drawVectorIcon(choiceIcon, choiceIconKind, 20, PALETTE.Text) then
                makeLabel(choiceIcon, "•", 14, {
                    Size = UDim2.fromScale(1, 1),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextStrokeColor3 = options.TextStrokeColor or Color3.fromRGB(72, 0, 14),
                    TextStrokeTransparency = 0.02,
                    TextTransparency = 0,
                    ZIndex = 50,
                })
            end
            makeLabel(option, string.upper(tostring(choice.Name)), 10, {
                Name = "ChoiceTitle",
                Position = UDim2.fromOffset(39, 3),
                Size = UDim2.new(1, -52, 0, 15),
                Font = Enum.Font.GothamBold,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = options.TextStrokeColor or Color3.fromRGB(72, 0, 14),
                TextStrokeTransparency = 0.00,
                TextTransparency = 0,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 50,
            })
            makeLabel(option, tostring(choice.Description or "OPEN WORKSPACE"), 7, {
                Name = "ChoiceDescription",
                Position = UDim2.fromOffset(39, 19),
                Size = UDim2.new(1, -52, 0, 13),
                Font = Enum.Font.GothamMedium,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = options.TextStrokeColor or Color3.fromRGB(72, 0, 14),
                TextStrokeTransparency = 0.00,
                TextTransparency = 0,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 50,
            })
            local optionScale = new("UIScale", {Scale = 1}, option)
            LiquidMotion.AttachControl(option, optionScale, {PressScale = 0.982})
            option.Activated:Connect(function()
                if not state.Open or state.Closing or os.clock() - state.LastCommit < 0.18 then return end
                setSelected(index)
                commit(index)
            end)
            option.MouseEnter:Connect(function()
                if state.Open and not state.Closing then setSelected(index) end
            end)
        end

        -- Single NumberValue drives the circle-to-panel and panel-to-circle
        -- morph. A continuous value lets closure begin from any interrupted
        -- opening frame without a size/position snap.
        local driver = Instance.new("NumberValue")
        driver.Name = "DropdownBloomProgress"
        driver.Value = 0
        driver.Parent = menu
        state.Driver = driver

        -- One solver drives BOTH directions (LiquidMotion.PillBloom, dropdown-only): opening feeds it
        -- 0 -> 1, closing feeds it start -> 0, so "bung tròn ra" and "bung tròn vô" mirror each other.
        local menuCorner = menu:FindFirstChildOfClass("UICorner")
        local menuStroke = menu:FindFirstChildOfClass("UIStroke")
        local menuGradient = menu:FindFirstChildOfClass("UIGradient")
        local bounce = options.Bounce ~= false
        local solution = {}

        local function applyShape(p)
            if not menu.Parent then return end
            local g = LiquidMotion.PillBloom.Solve(p, bloomCfg, solution)
            -- Overscroll rubber band (finger dragged past the first/last item): the panel stretches
            -- toward the drag and springs back with an overshoot. Only while fully open.
            local over = (state.Open and not state.Closing and g.Progress >= 0.999)
                and math.clamp(state.Over or 0, -48, 48) or 0
            -- The panel follows the finger slightly while stretching at the pulled edge.
            -- Positive = pull down from the top; negative = pull up from the bottom.
            menu.Position = UDim2.fromOffset(g.X, g.Y + over * 0.52)
            menu.Size = UDim2.fromOffset(g.Width, g.Height + math.abs(over) * 0.46)
            if state.Closing and state.RestoreTrigger and not state.TriggerShown and g.Fade < 0.9 then
                -- The pill is long again and fading: put the real trigger underneath so it is already
                -- there when the lobe disappears (no pop).
                state.TriggerShown = true
                if trigger and trigger.Parent then trigger.Visible = true end
                if options.Container and options.Container.Parent then options.Container.Visible = true end
            end
            if menuCorner then menuCorner.CornerRadius = UDim.new(0, g.Radius) end
            -- Flat single colour while liquid, real gradient + red rim once it is a panel.
            if menuGradient then
                menuGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, seedFlat),
                    ColorSequenceKeypoint.new(0.5, seedFlat:Lerp(gradMid, g.Mix)),
                    ColorSequenceKeypoint.new(1, seedFlat:Lerp(gradEnd, g.Mix)),
                })
            end
            if menuStroke then menuStroke.Transparency = 1 - 0.88 * g.RimFade end
            menu.BackgroundColor3 = panelBaseColor
            menu.BackgroundTransparency = 1 - (1 - 0.035) * g.Fade
            applyContentAlpha(1 - g.ContentFade)
            content.Position = UDim2.fromOffset(0, (1 - g.ContentFade) * 8)
            local mist = state.Mist
            if mist then
                local mistAmount = 1 - bloomSmooth((g.Progress - 0.10) / 0.80)
                mist:Render(mistAmount, g.Radius)
                LiquidMotion.GlassBlur.Screen:Boost(state.MistKey, mistAmount)
            end
            local bloom = state.PillBloom
            if bloom then bloom:Render(g) end
        end
        local function applyBloom(raw)
            if not menu.Parent then return end
            if state.Closing then
                local start = state.CloseStartProgress or 1
                local q = start * (1 - LiquidMotion.PillBloom.Ease("Close", raw, bounce))
                state.Progress = math.clamp(q, 0, 1)
                applyShape(q)
            else
                local e = LiquidMotion.PillBloom.Ease("Open", raw, bounce)
                state.Progress = math.clamp(e, 0, 1)
                applyShape(e)
            end
        end
        state.DriverConnection = driver.Changed:Connect(applyBloom)
        applyBloom(0)
        -- Linear driver: the easing lives in LiquidMotion.PillBloom.Ease so the phases stay readable.
        local openDuration = (bounce and 0.80 or 0.70) / 1.2 -- slowed a little (was x1.5 faster)
        local opening = LiquidMotion.Tween(driver, openDuration, {Value = 1}, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
        state.Motion = opening
        opening.Completed:Connect(function(playbackState)
            if ticket == state.Token and state.Motion == opening then
                state.Motion = nil
            end
        end)

        -- Dropdown drag overscroll uses the SAME LiquidMotion RubberBand spring as
        -- the selection pill and panel. It detects both pointer pull beyond the
        -- first/last logical item, including continued drag while the finger
        -- remains inside the visible scroll viewport.
        state.Over = 0
        state.OverSpring = LiquidMotion.CreateSpring("RubberBand", 0, function(value)
            state.Over = math.clamp(value, -48, 48)
            if state.PillRaw then applySelection(state.PillRaw) end
            -- Always redraw while open, including the final near-zero frames. The
            -- old code skipped this callback at zero and could leave the menu offset.
            if state.Open and not state.Closing and menu.Parent and state.Progress >= 0.999 then
                applyShape(1)
            end
        end, 0.035, {Stiffness = 500, Damping = 24})

        local dragging = false
        local dragInputType = nil
        local dragTouchInput = nil
        local dragLastPosition = nil
        local dragLastTime = 0
        local dragVelocityY = 0
        local dragEdgePull = 0

        local function matchesDragInput(input, ending)
            if not dragging or not input then return false end
            if dragInputType == Enum.UserInputType.Touch then
                -- Roblox keeps the same InputObject alive for the entire touch gesture.
                return input.UserInputType == Enum.UserInputType.Touch and input == dragTouchInput
            end
            if ending then
                return input.UserInputType == Enum.UserInputType.MouseButton1
            end
            return input.UserInputType == Enum.UserInputType.MouseMovement
                and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        end

        local function resistedPull(raw)
            if math.abs(raw) < 0.5 then return 0 end
            local limit = 46
            local magnitude = limit * (1 - math.exp(-math.abs(raw) / 42))
            return (raw < 0 and -1 or 1) * magnitude
        end

        local function dragTo(position)
            if not scrollFrame.Parent or state.Closing or not dragging then return end
            local now = os.clock()
            local previous = dragLastPosition or position
            local deltaY = position.Y - previous.Y
            local dt = math.max(1 / 240, now - dragLastTime)
            dragVelocityY = deltaY / dt
            dragLastPosition = position
            dragLastTime = now
            local top = scrollFrame.AbsolutePosition.Y
            local rel = position.Y - top
            local canvasY = scrollFrame.CanvasPosition.Y
            local logicalY = rel + canvasY
            local index = math.clamp(math.floor(logicalY / selectionStep) + 1, 1, #choices)
            setSelected(index)

            -- Direct pointer overflow is used only after the real first/last item.
            local rawPull = 0
            if logicalY < 0 then
                rawPull = logicalY
                dragEdgePull = 0
            elseif logicalY > railHeight then
                rawPull = logicalY - railHeight
                dragEdgePull = 0
            else
                -- Continue to resist at the logical first/last item even when
                -- the finger remains inside the visible ScrollingFrame. Direction
                -- matters: upward past item 1, downward past the final item.
                local nearFirst = index == 1 and logicalY <= optionHeight * 0.55
                local nearLast = index == #choices and logicalY >= railHeight - optionHeight * 0.55
                if nearFirst and deltaY < 0 then
                    dragEdgePull = math.min(0, dragEdgePull) + deltaY
                elseif nearLast and deltaY > 0 then
                    dragEdgePull = math.max(0, dragEdgePull) + deltaY
                else
                    dragEdgePull = dragEdgePull * 0.72
                    if math.abs(dragEdgePull) < 0.5 then dragEdgePull = 0 end
                end
                rawPull = dragEdgePull
            end
            if state.OverSpring then state.OverSpring:Set(resistedPull(rawPull)) end
        end

        table.insert(state.Connections, UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1
                and input.UserInputType ~= Enum.UserInputType.Touch then return end
            if not state.Open or state.Closing or not inside(scrollFrame, input.Position) then return end
            dragging = true
            dragInputType = input.UserInputType
            dragTouchInput = dragInputType == Enum.UserInputType.Touch and input or nil
            dragLastPosition = input.Position
            dragLastTime = os.clock()
            dragVelocityY = 0
            dragEdgePull = 0
        end))

        table.insert(state.Connections, UserInputService.InputChanged:Connect(function(input)
            if not matchesDragInput(input, false) then return end
            if input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseMovement then
                dragTo(input.Position)
            end
        end))

        table.insert(state.Connections, UserInputService.InputEnded:Connect(function(input)
            if not matchesDragInput(input, true) then return end
            dragging = false
            local over = state.Over or 0
            if state.OverSpring then
                -- Carry a small amount of release velocity into the spring so the
                -- panel first follows the finger, then rebounds instead of snapping.
                if math.abs(over) > 0.5 then
                    state.OverSpring.Velocity = math.clamp(dragVelocityY * 0.010, -8, 8)
                    state.OverSpring:Set(0)
                else
                    state.OverSpring.Velocity = 0
                    state.OverSpring:Set(0)
                end
            end
            dragInputType = nil
            dragTouchInput = nil
            dragLastPosition = nil
            dragLastTime = 0
            dragVelocityY = 0
            dragEdgePull = 0
        end))

        -- Do not ignore processed UI input. That was the reason tapping another
        -- tab/control could fail to dismiss the previous menu.
        table.insert(state.Connections, UserInputService.InputBegan:Connect(function(input)
            if not state.Open or state.Closing then return end
            if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.Escape then
                state.Close(true)
                return
            end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1
                and input.UserInputType ~= Enum.UserInputType.Touch then return end
            if not inside(menu, input.Position) then
                state.Close(true)
            end
        end))

    end

    function state.Close(restoreTrigger, selectedIndex, afterClose)
        if not state.Open or state.Closing then return end
        state.Open = false
        state.Closing = true
        trackDropdown("Closing")
        dimUi(false)
        state.Token += 1
        local ticket = state.Token
        state.Selected = math.clamp(selectedIndex or state.Selected, 1, #choices)
        if state.Catcher then state.Catcher.Active = false end
        if state.Motion then
            pcall(function() state.Motion:Cancel() end)
            state.Motion = nil
        end

        if not state.Driver or not state.Menu then
            destroyMenu(restoreTrigger)
            if afterClose then afterClose() end
            return
        end

        state.CloseStartProgress = math.clamp(tonumber(state.Progress) or 1, 0, 1)
        state.RestoreTrigger = restoreTrigger
        state.TriggerShown = false
        if state.BloomCfg then state.BloomCfg.Closing = true end
        if state.OverSpring then state.OverSpring:Snap(0) end
        state.Over = 0
        -- Closing re-uses applyShape() in reverse (LiquidMotion.PillBloom, dropdown-only), starting from the
        -- exact frame the open reached, so interrupting mid-bloom never snaps:
        -- panel -> round bud -> neck re-forms -> drop swells back into the original long pill.
        state.Driver.Value = 0
        -- PillBloom close is a calmer mirror of the open; the page lifecycle still waits DROPDOWN_CLOSE_DURATION.
        local closeDuration = math.min(DROPDOWN_CLOSE_DURATION, (options.Bounce == false and 0.58 or 0.64) / 1.2) -- slowed a little (was x1.5 faster)
        local closing = LiquidMotion.Tween(state.Driver, closeDuration, {Value = 1}, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
        state.Motion = closing
        local completedConnection
        completedConnection = closing.Completed:Connect(function(playbackState)
            if completedConnection then completedConnection:Disconnect() end
            if playbackState ~= Enum.PlaybackState.Completed or ticket ~= state.Token then return end
            if state.Motion == closing then state.Motion = nil end
            destroyMenu(restoreTrigger)
            if type(afterClose) == "function" then
                local ok, err = pcall(afterClose)
                if not ok then warn("[Thanhduy Hub dropdown afterClose] " .. tostring(err)) end
            end
        end)
    end

    function state.OpenMenu() openMenu() end
    function state.Toggle()
        if state.Open and not state.Closing then state.Close(true) else openMenu() end
    end
    function state.Destroy()
        state.Token += 1
        state.Open = false
        state.Closing = false
        destroyMenu(true)
    end
    if options.ManualTrigger ~= true then
        trigger.Activated:Connect(function()
            state.Toggle()
        end)
    end
    return state
end

-- The dropdown is part of the public Tab API; each root tab can create its own
-- anchored radial picker without duplicating the bloom/gesture implementation.
local function createDropdownAPI(owner, triggerParent, bloomParent, config)
    config = config or {}
    assert(type(createBloomDropdown) == "function", "Bloom dropdown API is not ready")
    assert(type(config.Choices) == "table" and #config.Choices > 0, "Dropdown API requires at least one choice")
    local trigger = makeButton(triggerParent, {
        Name = config.Id or ("Dropdown_" .. tostring(config.Name or "Picker")),
        AnchorPoint = config.AnchorPoint or Vector2.new(1, 0),
        Position = config.Position or UDim2.new(1, -18, 0, 28),
        Size = config.Size or UDim2.fromOffset(150, 34),
        BackgroundColor3 = PALETTE.Surface2,
        BackgroundTransparency = 0.02,
        Text = tostring(config.Text or string.upper(tostring(config.Name or "OPTIONS"))),
        TextSize = config.TextSize or 9,
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        ZIndex = config.ZIndex or 15,
    })
    corner(trigger, config.Radius or 16)
    local triggerScale = new("UIScale", {Scale = 1}, trigger)
    local triggerPressMotion = LiquidMotion.AttachControl(trigger, triggerScale, {PressScale = 0.98})
    gradientStops(trigger, {
        Color3.fromRGB(190, 34, 57),
        Color3.fromRGB(112, 25, 45),
        Color3.fromRGB(48, 23, 34),
    }, 0)
    outline(trigger, Color3.fromRGB(255, 92, 110), 0.24, 1.15)
    local state = createBloomDropdown(bloomParent or triggerParent, trigger, config.Choices or {},
        config.OnSelect, config.OnClose, {
            Width = config.MenuWidth,
            Height = config.MenuHeight,
            Title = config.MenuTitle,
            Hint = config.MenuHint,
            VisibleOptions = config.VisibleOptions or 5,
            DefaultIndex = config.DefaultIndex,
            Container = config.TriggerContainer,
            RestoreTriggerOnSelect = config.RestoreTriggerOnSelect ~= false,
            Metaball = config.Metaball ~= false,
            Bounce = config.Bounce ~= false,
        })
    owner.Dropdowns = owner.Dropdowns or {}
    table.insert(owner.Dropdowns, state)
    local api = {
        Instance = trigger,
        Trigger = trigger,
        State = state,
        Owner = owner,
        Motion = state,
        PressMotion = triggerPressMotion,
        LiquidMotion = LiquidMotion,
        MotionSystem = LiquidMotion,
    }
    function api:Open() state.OpenMenu() end
    function api:Close(restoreTrigger) state.Close(restoreTrigger ~= false) end
    function api:Toggle() state.Toggle() end
    function api:Destroy() state.Destroy() end
    function api:GetState() return state.Open end

    -- Live choice management. `choices` is the SAME table the open menu reads, so tabs declared later
    -- (Page API) show up in the premium dropdown straight away and stay selectable.
    local choices = config.Choices
    local function findChoice(value)
        for index, choice in ipairs(choices) do
            if tostring(choice.Id) == tostring(value) or choice.Name == tostring(value) then
                return index, choice
            end
        end
    end
    function api:Get() return state.Value end
    function api:Set(value, silent)
        local index, choice = findChoice(value)
        if not index or choice.Id == "__none" then return false end
        state.Selected = index
        state.Value = choice.Id
        if state.PillSpring then state.PillSpring:Set((index - 1) * 44) end
        if not silent and type(config.OnSelect) == "function" then
            safeCall(config.OnSelect, choice.Id, trigger, false)
        end
        return true
    end
    function api:SetValue(value, silent) return self:Set(value, silent) end
    function api:SetValues(values)
        if type(values) ~= "table" then return false, "Dropdown values must be a table." end
        local list = {}
        for index, entry in ipairs(values) do -- copy first: `values` may be the live choices table itself
            if type(entry) == "table" then
                list[#list + 1] = {
                    Id = entry.Id ~= nil and entry.Id or entry.Name or entry.Title or tostring(index),
                    Name = tostring(entry.Name or entry.Title or entry.Id or index),
                    Description = tostring(entry.Description or entry.Desc or "SELECT OPTION"),
                    IconKind = entry.IconKind,
                    Icon = entry.Icon,
                    Source = entry.Source or entry,
                }
            else
                list[#list + 1] = {Id = tostring(entry), Name = tostring(entry), Description = "SELECT OPTION", Source = entry}
            end
        end
        if #list == 0 then
            list[1] = {Id = "__none", Name = "NO TABS YET", Description = "DECLARE ONE WITH THE PAGE API", IconKind = "sliders"}
        end
        if state.Open or state.Closing then state.Close(true) end
        table.clear(choices)
        for _, entry in ipairs(list) do choices[#choices + 1] = entry end
        state.Selected = math.clamp(state.Selected or 1, 1, #choices)
        state.Value = choices[state.Selected] and choices[state.Selected].Id or nil
        return true
    end
    function api:Refresh() return self:SetValues(choices) end
    return api
end

-- Dropdown API (thường). Opens with LiquidMotion.PillBloom (hệ thống phụ animation bung tròn ra /
-- bung tròn vô): ONLY the dropdown APIs use it (Tab:CreateDropdown, Tab:CreateDropdownTab,
-- Section:CreateDropdown). Toggles, sliders and other controls must not.
function Tab:CreateDropdown(config)
    return createDropdownAPI(self, self.Page, self.Page, config)
end

-- High-level workspace selector: a tab-like dropdown with five visible choices;
-- additional workspaces stay in the native vertical ScrollingFrame.
-- Dropdown tab cao cấp: same PillBloom subsystem (bung tròn ra / bung tròn vô), dropdown-only.
function Tab:CreateDropdownTab(config)
    config = config or {}
    local options = {}
    for key, value in pairs(config) do options[key] = value end
    options.VisibleOptions = 5
    options.RestoreTriggerOnSelect = false
    options.Metaball = true
    options.Bounce = true
    return createDropdownAPI(self, self.Page, self.Page, options)
end

-- A normal Dropdown is a card row in the same SectionBody flow as Toggle,
-- Slider and Paragraph controls. Its menu opens on the page to avoid clipping.
-- Dropdown thường trong Section: its full-width card row is the long pill that LiquidMotion.PillBloom
-- gathers into a bubble (bung tròn ra) and reforms into on close (bung tròn vô). Dropdown-only subsystem.
function Section:CreateDropdown(config)
    config = config or {}
    local choices = {}
    for index, entry in ipairs(config.Choices or config.Options or {}) do
        if type(entry) == "table" then
            choices[#choices + 1] = {
                Id = entry.Id ~= nil and entry.Id or entry.Name or entry.Title or tostring(index),
                Name = tostring(entry.Name or entry.Title or entry.Id or index),
                Description = tostring(entry.Description or entry.Desc or "SELECT OPTION"),
                IconKind = entry.IconKind,
                Source = entry,
            }
        else
            choices[#choices + 1] = {
                Id = tostring(entry),
                Name = tostring(entry),
                Description = "SELECT OPTION",
                Source = entry,
            }
        end
    end
    local hasChoices = #choices > 0
    if not hasChoices then
        choices[1] = {
            Id = "__THD_EMPTY_OPTIONS__",
            Name = tostring(config.Placeholder or "No options available"),
            Description = "NO OPTIONS",
            Source = nil,
        }
    end

    local card = self:_makeCard({
        Id = config.Id,
        Name = config.Name or config.Title or "Dropdown",
        Description = config.Description or "Choose an option",
        Icon = config.Icon or "o",
        IconKind = config.IconKind,
        Height = config.Height or 54,
        PressEffect = config.PressEffect ~= false,
        SuppressDefault = true,
        BackgroundTransparency = config.BackgroundTransparency,
    }, config.Height or 54)
    card.Description.Size = UDim2.new(1, -88, 0, math.max(14, (config.Height or 54) - 31))
    local chevron = makeLabel(card.Button, "v", 14, {
        Name = "DropdownChevron",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(22, 24),
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(45, 4, 14),
        TextStrokeTransparency = 0.08,
        ZIndex = 14,
    })

    local selectedIndex = 1
    local requestedValue = config.Default ~= nil and config.Default or config.Value
    if requestedValue ~= nil then
        for index, choice in ipairs(choices) do
            if tostring(choice.Id) == tostring(requestedValue) or choice.Name == tostring(requestedValue) then
                selectedIndex = index
                break
            end
        end
    end
    local selectedValue = hasChoices
        and not (config.AllowNull == true and requestedValue == nil)
        and choices[selectedIndex].Id or nil
    local function updateDisplay(index)
        local choice = index and choices[index] or nil
        if not choice or choice.Id == "__THD_EMPTY_OPTIONS__" then
            selectedValue = nil
            card.Description.Text = tostring(config.Placeholder or "Select an option")
            return
        end
        selectedValue = choice.Id
        card.Description.Text = choice.Name
    end
    updateDisplay(hasChoices and selectedIndex or nil)
    if not hasChoices then card:SetEnabled(false) end

    local api
    local state = createBloomDropdown(self.Tab.Page, card.Button, choices, function(id, origin, deferred)
        for index, choice in ipairs(choices) do
            if tostring(choice.Id) == tostring(id) then
                selectedIndex = index
                updateDisplay(index)
                api.Value = selectedValue
                break
            end
        end
        if type(config.OnSelect) == "function" then
            safeCall(config.OnSelect, id, origin, deferred)
        elseif type(config.Callback) == "function" then
            safeCall(config.Callback, id, choices[selectedIndex] and choices[selectedIndex].Source)
        end
    end, config.OnClose, {
        Width = config.MenuWidth or 300,
        Height = config.MenuHeight,
        Title = config.MenuTitle or string.upper(tostring(config.Name or config.Title or "SELECT OPTION")),
        Hint = config.MenuHint or "SCROLL TO SEE MORE OPTIONS",
        VisibleOptions = 5,
        DefaultIndex = selectedIndex,
        Container = card.Instance,
        RestoreTriggerOnSelect = true,
        Metaball = true,
    })
    self.Dropdowns = self.Dropdowns or {}
    table.insert(self.Dropdowns, state)
    if config.AllowNull == true and requestedValue == nil then
        selectedValue = nil
        state.Value = nil
        updateDisplay(nil)
    end

    api = {
        Instance = card.Instance,
        Button = card.Button,
        Trigger = card.Button,
        Card = card,
        Chevron = chevron,
        State = state,
        Owner = self,
        Motion = card.Motion,
        LiquidMotion = LiquidMotion,
        MotionSystem = LiquidMotion,
    }
    api.Value = selectedValue
    api.Type = "Dropdown"
    api.Multi = config.Multi == true
    function api:Get() return selectedValue end
    function api:Open() if hasChoices then state.OpenMenu() end end
    function api:Close(restoreTrigger) state.Close(restoreTrigger ~= false) end
    function api:Toggle() state.Toggle() end
    function api:Destroy() state.Destroy() end
    function api:GetState() return state.Open end
    function api:Set(value, silent)
        if value == nil and config.AllowNull == true then
            selectedValue = nil
            api.Value = nil
            selectedIndex = 1
            state.Selected = 1
            state.Value = nil
            updateDisplay(nil)
            return true
        end
        for index, choice in ipairs(choices) do
            if choice.Id ~= "__THD_EMPTY_OPTIONS__" and (tostring(choice.Id) == tostring(value) or choice.Name == tostring(value)) then
                selectedIndex = index
                state.Selected = index
                state.Value = choice.Id
                if state.PillSpring then state.PillSpring:Set((index - 1) * 44) end
                updateDisplay(index)
                api.Value = selectedValue
                if not silent then
                    if type(config.OnSelect) == "function" then
                        safeCall(config.OnSelect, choice.Id, card.Button, false)
                    elseif type(config.Callback) == "function" then
                        safeCall(config.Callback, choice.Id, choice.Source)
                    end
                end
                return true
            end
        end
        return false
    end
    function api:SetValue(value, silent)
        return self:Set(value, silent)
    end
    function api:SetValues(values)
        if type(values) ~= "table" then return false, "Dropdown values must be a table." end
        if state.Open or state.Closing then state.Close(true) end
        table.clear(choices)
        for index, entry in ipairs(values) do
            if type(entry) == "table" then
                choices[#choices + 1] = {
                    Id = entry.Id ~= nil and entry.Id or entry.Name or entry.Title or tostring(index),
                    Name = tostring(entry.Name or entry.Title or entry.Id or index),
                    Description = tostring(entry.Description or entry.Desc or "SELECT OPTION"),
                    IconKind = entry.IconKind,
                    Source = entry,
                }
            else
                choices[#choices + 1] = {
                    Id = tostring(entry),
                    Name = tostring(entry),
                    Description = "SELECT OPTION",
                    Source = entry,
                }
            end
        end
        hasChoices = #choices > 0
        if not hasChoices then
            choices[1] = {
                Id = "__THD_EMPTY_OPTIONS__",
                Name = tostring(config.Placeholder or "No options available"),
                Description = "NO OPTIONS",
                Source = nil,
            }
        end
        selectedIndex = 1
        selectedValue = nil
        api.Value = nil
        state.Selected = 1
        state.Value = nil
        updateDisplay(nil)
        card:SetEnabled(hasChoices)
        return true
    end
    function api:SetEnabled(enabled)
        card:SetEnabled(enabled)
        if not enabled then state.Close(true) end
    end
    return api
end

-- ================================= HOME ===================================
local homeTab = uiWindow:CreateTab({Name = "Home", Id = "Home", NavWidth = 68})
local homeContent = homeTab.Page
makeLabel(homeContent, "W E L C O M E   T O", 9, {
    Position = UDim2.fromOffset(20, 9),
    Size = UDim2.fromOffset(240, 17),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.TextSecondary,
    ZIndex = 8,
})
uiWindow.IdentityLabels = uiWindow.IdentityLabels or {}
local homeHeroTitleLabel = makeLabel(homeContent, "YOUR HUB NAME", 31, {
    Position = UDim2.fromOffset(18, 26),
    Size = UDim2.new(1, -36, 0, 43),
    Font = Enum.Font.GothamBlack,
    RichText = true,
    TextColor3 = PALETTE.Text,
    TextWrapped = false,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 8,
})
uiWindow.IdentityLabels.HomeTitle = homeHeroTitleLabel
new("Frame", {
    Position = UDim2.fromOffset(22, 78),
    Size = UDim2.fromOffset(31, 2),
    BackgroundColor3 = PALETTE.Red,
    BorderSizePixel = 0,
    ZIndex = 8,
}, homeContent)
uiWindow.IdentityLabels.Tagline = makeLabel(homeContent, "BEST SCRIPT IN 2026", 9, {
    Position = UDim2.fromOffset(61, 70),
    Size = UDim2.fromOffset(320, 18),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.AccentText,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 8,
})
makeLabel(homeContent, "REDLINE VISION GT  ·  CINEMATIC SHOWCASE", 8, {
    Position = UDim2.fromOffset(20, 99),
    Size = UDim2.fromOffset(310, 15),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.TextSecondary,
    ZIndex = 8,
})

local pageTab
local openPageCategory
local categoryTrigger
local quickTabs = homeTab:CreateSection("FOUR HIGH-TIER DESTINATIONS", {
    Position = UDim2.new(0, 14, 1, -92),
    Size = UDim2.new(1, -28, 0, 88),
    Columns = 4,
    CellHeight = 64,
    Gap = 8,
})
-- Four empty slots: the Page API fills them with the tabs declared in Page (hidden until then).
local quickActions = {}
for slot = 1, 4 do
    quickActions[slot] = {Name = "TAB", Description = "", Icon = "*", IconKind = "sliders", Id = ""}
end
uiWindow.HomeCards = {}
for _, item in ipairs(quickActions) do
    table.insert(uiWindow.HomeCards, quickTabs:CreateButton({
        Name = item.Name,
        Description = item.Description,
        Icon = item.Icon,
        IconKind = item.IconKind,
        Id = item.Id,
        Height = 64,
        TitleSize = 10,
        DescriptionSize = 8,
        Badge = "MAIN",
        Accent = item.Accent,
        GradientFrom = item.GradientFrom,
        GradientTo = item.GradientTo,
        GradientStops = item.GradientStops,
        IconGradientFrom = item.IconGradientFrom,
        IconGradientTo = item.IconGradientTo,
        Callback = function(api)
            if not (api and api.Config and api.Config.Id ~= "") then return end
            uiWindow:SelectTab("Page")
            task.delay(0.23, function()
                if not Destroyed and pageTab and uiWindow.ActiveTab == pageTab and openPageCategory then
                    -- The card can be re-bound to another Page tab by the rotation, so read the id live.
                    openPageCategory(api and api.Config and api.Config.Id or item.Id, api and api.Button)
                end
            end)
        end,
    }))
end
for _, card in ipairs(uiWindow.HomeCards) do card:SetVisible(false) end

-- ================================= PAGE ===================================
pageTab = uiWindow:CreateTab({Name = "Page", Id = "Page", NavWidth = 68})
makeLabel(pageTab.Page, "P A G E  /  ADVANCED", 9, {
    Position = UDim2.fromOffset(18, 5),
    Size = UDim2.fromOffset(230, 18),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.AccentText,
    ZIndex = 8,
})
makeLabel(pageTab.Page, "HIGH-TIER MODULES", 25, {
    Position = UDim2.fromOffset(18, 22),
    Size = UDim2.fromOffset(350, 38),
    Font = Enum.Font.GothamBlack,
    TextColor3 = PALETTE.Text,
    ZIndex = 8,
})
local pageSubtitle = makeLabel(pageTab.Page, "NO HIGH-TIER TABS YET", 8, {
    Position = UDim2.fromOffset(20, 60),
    Size = UDim2.fromOffset(330, 15),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.Muted,
    ZIndex = 8,
})


local moduleGrid = pageTab:CreateSection("PRIMARY MODULES", {
    Position = UDim2.fromOffset(16, 91),
    Size = UDim2.new(1, -32, 1, -100),
    Columns = 2,
    CellHeight = 122,
    Gap = 12,
    Scrollable = true, -- tabs added through the Page API can exceed four cards
})

local backButton = makeButton(pageTab.Page, {
    Name = "BackToModules",
    Position = UDim2.fromOffset(16, 78),
    Size = UDim2.fromOffset(44, 44),
    BackgroundColor3 = Color3.fromRGB(174, 181, 195),
    BackgroundTransparency = 0.14,
    Image = "",
    ImageTransparency = 1,
    Active = true,
    Selectable = true,
    Visible = false,
    ZIndex = 40,
})
corner(backButton, 19)
gradientStops(backButton, {
    Color3.fromRGB(220, 226, 238),
    Color3.fromRGB(126, 132, 149),
    Color3.fromRGB(49, 48, 61),
}, 90)
outline(backButton, Color3.fromRGB(255, 255, 255), 0.18, 1.25)
local backGlassHighlight = new("Frame", {
    Name = "BackLiquidGlassHighlight",
    Position = UDim2.fromOffset(4, 3),
    Size = UDim2.new(1, -8, 0, 11),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.78,
    BorderSizePixel = 0,
    Active = false,
    ZIndex = 41,
}, backButton)
corner(backGlassHighlight, 8)
new("UIGradient", {
    Rotation = 90,
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.14),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, backGlassHighlight)
local function drawBackSegment(parent, x1, y1, x2, y2, thickness)
    local dx, dy = x2 - x1, y2 - y1
    local length = math.sqrt(dx * dx + dy * dy)
    local stroke = new("Frame", {
        Name = "HandDrawnBackArrowStroke",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5),
        Size = UDim2.fromOffset(length, thickness or 2.3),
        Rotation = math.deg(math.atan2(dy, dx)),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 42,
    }, parent)
    corner(stroke, 2)
    return stroke
end
drawBackSegment(backButton, 29, 22, 14, 22, 2.5)
drawBackSegment(backButton, 14, 22, 23, 13, 2.5)
drawBackSegment(backButton, 14, 22, 23, 31, 2.5)
local backButtonScale = new("UIScale", {Scale = 1}, backButton)
local backButtonMotion
local backBasePosition = UDim2.fromOffset(16, 78)
local backBaseSize = Vector2.new(44, 44)
local backStretch = LiquidMotion.CreateStretch("BackElastic", function(amount)
    local magnitude = math.abs(amount)
    local extra = magnitude * 9
    backButton.Size = UDim2.fromOffset(backBaseSize.X + extra, backBaseSize.Y - magnitude * 1.5)
    backButton.Position = UDim2.fromOffset(backBasePosition.X.Offset - (amount < 0 and extra or 0), backBasePosition.Y.Offset)
    backButton.Rotation = amount * 1.6
end)
backButtonMotion = LiquidMotion.AttachControl(backButton, backButtonScale, {
    PressScale = 0.982,
    Stretch = backStretch,
    Axis = "x",
    MaxVelocity = 1150,
})

local categorySections = {}
local selectedCategory = nil
categoryDropdown = nil

local function setCategorySection(id, visible)
    local entry = categorySections[id]
    if entry and entry.Section and entry.Section.Frame then
        entry.Section.Frame.Visible = visible
    end
end

local function showModuleGrid()
    selectedCategory = nil
    uiWindow.Tracker:Track("Workspace", "Modules")
    moduleGrid.Frame.Visible = true
    backButton.Visible = false
    categoryTrigger.Visible = true
    if categoryDropdown then categoryDropdown.Close(true) end
    if uiWindow.SyncCategoryDropdown then uiWindow:SyncCategoryDropdown(nil) end
    pageSubtitle.Text = uiWindow.PageSubtitleText or "NO HIGH-TIER TABS YET"
    for id in pairs(categorySections) do setCategorySection(id, false) end
end

local function revealCategorySection(section)
    if not section or not section.Frame or not section.Frame.Parent then return end
    section.Frame.Visible = true
    if section.Scale then section.Scale.Scale = 0.94 end
    if section.Scale then tween(section.Scale, 0.42, {Scale = 1}, Enum.EasingStyle.Quint) end
    for index, item in ipairs(section.AnimatedItems or {}) do
        if item and item.Parent then
            local itemScale = item:FindFirstChildOfClass("UIScale")
            if itemScale then itemScale.Scale = 0.92 end
            task.delay(math.min((index - 1) * 0.045, 0.24), function()
                if Destroyed or not item.Parent or not section.Frame.Visible then return end
                if itemScale then tween(itemScale, 0.34, {Scale = 1}, Enum.EasingStyle.Quint) end
            end)
        end
    end
end

local function openCategory(id, origin)
    if uiWindow.BootLock then uiWindow.PendingStartupTab = id return end
    if uiWindow.ActiveTab ~= pageTab then uiWindow:SelectTab("Page", false, nil, true) end
    local entry = categorySections[id]
    if not entry then return end
    selectedCategory = id
    if uiWindow.SyncCategoryDropdown then uiWindow:SyncCategoryDropdown(id) end
    uiWindow:GlassPulse(0.62, function()
        if selectedCategory ~= id then return end -- a newer workspace request already replaced this one
        uiWindow.Tracker:Track("Workspace", id)
        moduleGrid.Frame.Visible = false
        backButton.Visible = true
        categoryTrigger.Visible = false
        pageSubtitle.Text = string.upper(entry.Title) .. "  ·  FREEMIUM WORKSPACE"
        for key in pairs(categorySections) do setCategorySection(key, key == id) end
        revealCategorySection(entry.Section)
    end)
    uiWindow:Notify("WORKSPACE", string.upper(entry.Title) .. " opened.", "success")
end
openPageCategory = openCategory

local backBusy = false
local function activateBack()
    if Destroyed or backBusy or not backButton.Visible or uiWindow.ActiveTab ~= pageTab then return end
    backBusy = true
    uiWindow:GlassPulse(0.62, function()
    showModuleGrid()
    if moduleGrid.Scale then
        moduleGrid.Scale.Scale = 0.94
        tween(moduleGrid.Scale, 0.40, {Scale = 1}, Enum.EasingStyle.Quint)
    end
    for index, item in ipairs(moduleGrid.AnimatedItems) do
        if item and item.Parent then
            local itemScale = item:FindFirstChildOfClass("UIScale")
            if itemScale then itemScale.Scale = 0.92 end
            task.delay(math.min((index - 1) * 0.04, 0.18), function()
                if Destroyed or not item.Parent or not moduleGrid.Frame.Visible then return end
                if itemScale then tween(itemScale, 0.32, {Scale = 1}, Enum.EasingStyle.Quint) end
            end)
        end
    end
    end)
    uiWindow:Notify("NAVIGATION", "Returned to all modules.", "info")
    task.delay(0.18, function() backBusy = false end)
end
backButton.Activated:Connect(activateBack)
-- Explicit touch/mouse release fallback keeps Back reliable on mobile clients.
local backPointerState
backButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        backPointerState = {Input = input, Type = input.UserInputType, TouchId = input.TouchId}
    end
end)
track(UserInputService.InputEnded:Connect(function(input)
    local state = backPointerState
    if not state then return end
    local samePointer = input == state.Input
        or (input.UserInputType == state.Type and (state.Type == Enum.UserInputType.MouseButton1
            or state.TouchId == nil or input.TouchId == state.TouchId))
    if not samePointer then return end
    backPointerState = nil
    if not backButton.Visible then return end
    local p = input.Position
    local a, z = backButton.AbsolutePosition, backButton.AbsoluteSize
    if p.X >= a.X and p.X <= a.X + z.X and p.Y >= a.Y and p.Y <= a.Y + z.Y then
        activateBack()
    end
end))


-- Live list of every high-tier tab declared in Page (filled by the Page API). The placeholder only exists
-- because a dropdown needs one choice; the first declared tab replaces it.
uiWindow.CategoryChoices = {
    {Name = "NO TABS YET", Description = "DECLARE ONE WITH THE PAGE API", Id = "__none", IconKind = "sliders"},
}
-- The "SELECT WORKSPACE" dropdown was removed: workspaces open from the PRIMARY MODULES cards / Home cards.
-- These stubs keep every old reference (showModuleGrid, openCategory, AddTab) valid.
local categoryDropdownApi = nil
categoryTrigger = {Visible = false}
categoryDropdown = nil

function uiWindow:SyncCategoryDropdown(id)
    local api = categoryDropdownApi
    if not api or type(api.Set) ~= "function" then return false end
    local targetId = id
    if targetId == nil then
        local firstChoice = self.CategoryChoices and self.CategoryChoices[1]
        targetId = firstChoice and firstChoice.Id or nil
    end
    if targetId == nil then return false end
    return api:Set(targetId, true)
end

-- ================================= ABOUT ====================================
local aboutTab = uiWindow:CreateTab({Name = "About", Id = "About", NavWidth = 68})
makeLabel(aboutTab.Page, "VEHICLE SHOWCASE", 9, {
    Position = UDim2.fromOffset(18, 7),
    Size = UDim2.fromOffset(190, 17),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.Text,
    ZIndex = 8,
})

-- About reuses the persistent background viewport. It stays behind Page_About's
-- transparent root and all higher-ZIndex About labels/cards; the car is never reparented.

local aboutRightX = 0.61
uiWindow.IdentityLabels.AboutTitle = makeLabel(aboutTab.Page, "YOUR HUB NAME", 25, {
    Position = UDim2.new(aboutRightX, 0, 0, 29),
    Size = UDim2.new(0.37, -2, 0, 48),
    Font = Enum.Font.GothamBlack,
    TextColor3 = PALETTE.Text,
    RichText = true,
    TextWrapped = true,
    TextYAlignment = Enum.TextYAlignment.Center,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 8,
})
uiWindow.IdentityLabels.AboutSubtitle = makeLabel(aboutTab.Page, "", 8, {
    Position = UDim2.new(aboutRightX, 1, 0, 85),
    Size = UDim2.new(0.37, -2, 0, 15),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.TextSecondary,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Visible = false,
    ZIndex = 8,
})

local freemiumCard = new("Frame", {
    Name = "FreemiumAccessCard",
    Position = UDim2.new(aboutRightX, 0, 0, 112),
    Size = UDim2.new(0.37, -2, 0, 153),
    BackgroundColor3 = PALETTE.Surface,
    BackgroundTransparency = 0.02,
    BorderSizePixel = 0,
    ZIndex = 10,
}, aboutTab.Page)
corner(freemiumCard, 17)
gradientStops(freemiumCard, {
    Color3.fromRGB(93, 15, 30),
    Color3.fromRGB(42, 12, 20),
    Color3.fromRGB(18, 12, 17),
}, 0)
outline(freemiumCard, PALETTE.Red, 0.18, 1.35)

-- Hand-drawn gold star with a restrained gold halo; independent of text glyph support.
local function drawGoldStar(parent, size)
    local glow = new("Frame", {
        Name = "GoldStarGlow",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(size + 12, size + 12),
        BackgroundColor3 = Color3.fromRGB(255, 204, 50),
        BackgroundTransparency = 0.78,
        BorderSizePixel = 0,
        ZIndex = 12,
    }, parent)
    corner(glow, math.floor((size + 12) / 2))
    local holder = new("Frame", {
        Name = "HandDrawnGoldStar",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 1),
        Size = UDim2.fromOffset(size, size),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 13,
    }, parent)
    local cx, cy, outerR = size / 2, size / 2, size / 2
    local innerR = outerR * 0.382
    local pts = {}
    for i = 0, 9 do
        local angle = math.rad(-90 + i * 36)
        local r = (i % 2 == 0) and outerR or innerR
        pts[i + 1] = Vector2.new(cx + math.cos(angle) * r, cy + math.sin(angle) * r)
    end
    local top, bottom = 0, math.ceil(cy + outerR * 0.809)
    for row = top, bottom - 1 do
        local y, xs = row + 0.5, {}
        for i = 1, 10 do
            local a, b = pts[i], pts[i % 10 + 1]
            if (a.Y <= y and b.Y > y) or (b.Y <= y and a.Y > y) then
                xs[#xs + 1] = a.X + (y - a.Y) / (b.Y - a.Y) * (b.X - a.X)
            end
        end
        table.sort(xs)
        local t = row / math.max(1, bottom - 1)
        local color = Color3.fromRGB(255, math.floor(232 - 45 * t), math.floor(89 - 34 * t))
        for k = 1, #xs - 1, 2 do
            local x0, x1 = math.floor(xs[k]), math.ceil(xs[k + 1])
            if x1 > x0 then
                new("Frame", {
                    Position = UDim2.fromOffset(x0, row),
                    Size = UDim2.fromOffset(x1 - x0, 1),
                    BackgroundColor3 = color,
                    BorderSizePixel = 0,
                    ZIndex = 13,
                }, holder)
            end
        end
    end
    return holder
end

local starBadge = new("Frame", {
    Name = "FreemiumGoldStarBadge",
    Position = UDim2.fromOffset(13, 41),
    Size = UDim2.fromOffset(50, 50),
    BackgroundColor3 = Color3.fromRGB(56, 39, 18),
    BorderSizePixel = 0,
    ZIndex = 12,
}, freemiumCard)
corner(starBadge, 15)
gradient(starBadge, Color3.fromRGB(75, 53, 22), Color3.fromRGB(25, 17, 12), 90)
outline(starBadge, Color3.fromRGB(255, 205, 63), 0.18, 1.25)
drawGoldStar(starBadge, 34)

makeLabel(freemiumCard, "FREEMIUM", 16, {
    Position = UDim2.fromOffset(75, 18),
    Size = UDim2.new(1, -135, 0, 24),
    Font = Enum.Font.GothamBlack,
    TextColor3 = Color3.fromRGB(255, 222, 70),
    TextStrokeColor3 = Color3.fromRGB(31, 20, 8),
    TextStrokeTransparency = 0.16,
    ZIndex = 13,
})
makeLabel(freemiumCard, "COMMUNITY ACCESS  ·  FREE TIER", 7, {
    Position = UDim2.fromOffset(77, 43),
    Size = UDim2.new(1, -91, 0, 15),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.Text,
    ZIndex = 13,
})
local freeBadge = new("Frame", {
    Name = "FreeBadge",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -10, 0, 12),
    Size = UDim2.fromOffset(42, 20),
    BackgroundColor3 = Color3.fromRGB(104, 72, 25),
    BorderSizePixel = 0,
    ZIndex = 13,
}, freemiumCard)
corner(freeBadge, 10)
gradient(freeBadge, Color3.fromRGB(158, 111, 37), Color3.fromRGB(70, 42, 15), 0)
outline(freeBadge, Color3.fromRGB(255, 214, 84), 0.24, 1)
makeLabel(freeBadge, "FREE", 8, {
    Size = UDim2.fromScale(1, 1),
    TextXAlignment = Enum.TextXAlignment.Center,
    Font = Enum.Font.GothamBlack,
    TextColor3 = Color3.fromRGB(255, 231, 117),
    TextStrokeColor3 = Color3.fromRGB(39, 24, 8),
    TextStrokeTransparency = 0.12,
    ZIndex = 14,
})
makeLabel(freemiumCard, "•  Four main workspaces\n•  Community updates\n•  Optional features may arrive later", 8, {
    Position = UDim2.fromOffset(77, 67),
    Size = UDim2.new(1, -91, 0, 72),
    Font = Enum.Font.GothamMedium,
    TextColor3 = PALETTE.Text,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
    ZIndex = 13,
})

local discordInvite = "https://discord.gg/q22wGCMfZ"
local copyInviteButton = makeButton(aboutTab.Page, {
    Name = "CopyDiscordInvite",
    Position = UDim2.new(aboutRightX, 0, 0, 280),
    Size = UDim2.new(0.37, -2, 0, 32),
    BackgroundColor3 = PALETTE.Red,
    Text = "COPY DISCORD INVITE",
    TextSize = 9,
    Font = Enum.Font.GothamBlack,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextStrokeColor3 = Color3.fromRGB(63, 5, 15),
    TextStrokeTransparency = 0.12,
    ZIndex = 12,
})
corner(copyInviteButton, 11)
gradientStops(copyInviteButton, {
    Color3.fromRGB(237, 34, 57),
    Color3.fromRGB(135, 13, 32),
    Color3.fromRGB(46, 9, 17),
}, 0)
outline(copyInviteButton, Color3.fromRGB(255, 83, 101), 0.18, 1.2)
local copyInviteScale = new("UIScale", {Scale = 1}, copyInviteButton)

local inviteField = new("TextBox", {
    Name = "DiscordInviteFallback",
    Position = UDim2.new(aboutRightX, 0, 0, 320),
    Size = UDim2.new(0.37, -2, 0, 27),
    BackgroundColor3 = PALETTE.Surface,
    BackgroundTransparency = 0.02,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
    TextEditable = true,
    Text = discordInvite,
    PlaceholderText = "Discord invite",
    Font = Enum.Font.GothamMedium,
    TextSize = 8,
    TextColor3 = PALETTE.Text,
    TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
    TextStrokeTransparency = 0.26,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 12,
}, aboutTab.Page)
corner(inviteField, 9)
gradient(inviteField, Color3.fromRGB(42, 12, 20), Color3.fromRGB(14, 10, 14), 0)
outline(inviteField, PALETTE.Border, 0.20, 1)

local function bounceCopyButton()
    tween(copyInviteScale, 0.09, {Scale = 0.994}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.09, function()
        if Destroyed or not copyInviteScale.Parent then return end
        tween(copyInviteScale, 0.15, {Scale = 1.014}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        task.delay(0.14, function()
            if not Destroyed and copyInviteScale.Parent then
                tween(copyInviteScale, 0.12, {Scale = 1}, Enum.EasingStyle.Quint)
            end
        end)
    end)
end

copyInviteButton.Activated:Connect(function()
    local copier = nil
    if type(setclipboard) == "function" then
        copier = setclipboard
    elseif type(toclipboard) == "function" then
        copier = toclipboard
    end
    if copier then
        local ok = pcall(copier, discordInvite)
        if ok then
            bounceCopyButton()
            uiWindow:Notify("DISCORD", "Invite link copied to clipboard.", "success")
            return
        end
    end
    inviteField:CaptureFocus()
    inviteField.CursorPosition = #discordInvite + 1
    bounceCopyButton()
    uiWindow:Notify("DISCORD", "Clipboard API unavailable here. Select and copy the invite from the field.", "warn")
end)

makeLabel(aboutTab.Page, "DRAG TO ROTATE  ·  SCROLL TO ZOOM", 8, {
    Position = UDim2.new(0, 18, 1, -20),
    Size = UDim2.new(0.58, -20, 0, 13),
    Font = Enum.Font.GothamBold,
    TextColor3 = PALETTE.TextSecondary,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 8,
})

-- Update the shared vehicle camera mode when the root tab changes.
local oldTabChanged = uiWindow.Config.TabChanged
uiWindow.Config.TabChanged = function(name, tab)
    if name ~= "Page" and categoryDropdown then categoryDropdown.Close(true) end
    if sharedVehicleView and sharedVehicleView.Frame then
        -- A tab switch terminates any in-progress drag; navigation never adds
        -- a yaw pulse, so the showcase keeps its steady orbit without shaking.
        carDragging = false
        dragOrigin = nil
        carAboutTarget = name == "About" and 1 or 0
        sharedVehicleView.Frame.Visible = true
        local targetImageTransparency = VEHICLE_DISPLAY.HomeImageTransparency
        if name == "Page" then
            targetImageTransparency = VEHICLE_DISPLAY.PageImageTransparency
        elseif name == "About" then
            targetImageTransparency = VEHICLE_DISPLAY.AboutImageTransparency
        end
        tween(sharedVehicleView.Frame, 0.34, {
            ImageTransparency = targetImageTransparency,
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        if carModel then attachCarToView(name) end
    end
    safeCall(oldTabChanged, name, tab)
end

showModuleGrid()
-- ============================== WINDOW API ================================
local floatingToggle = makeButton(screenGui, {
    Name = "ThanhduyHubRestore",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 17, 0.5, 0),
    Size = UDim2.fromOffset(44, 44),
    BackgroundColor3 = Color3.fromRGB(24, 10, 16),
    BackgroundTransparency = 0.05,
    Text = "T",
    TextSize = 20,
    Font = Enum.Font.GothamBlack,
    TextColor3 = PALETTE.Text,
    Visible = false,
    ZIndex = 80,
})
corner(floatingToggle, 22)
outline(floatingToggle, PALETTE.Red, 0.2, 1)
local floatingToggleScale = new("UIScale", {Scale = 1}, floatingToggle)
local floatingToggleMotion = LiquidMotion.AttachControl(floatingToggle, floatingToggleScale, {PressScale = 0.96})
uiWindow:EnableDrag(floatingToggle, {Axis = "both", LongPress = 0.16, Deadzone = 5, Snap = 4})

function Window:Show()
    if Destroyed or self.Visible then return end
    self.TransitionToken += 1 -- invalidate a delayed Hide fade if the user reopens the hub
    self.Visible = true
    overlay.Visible = true
    LiquidMotion.GlassBlur.Screen:Enable(self.AcrylicEnabled ~= false)
    dimmer.BackgroundTransparency = 1
    windowFrame.Position = UDim2.new(0.5, 0, 0.5, 13)
    floatingToggle.Visible = false
    tween(dimmer, 0.24, {BackgroundTransparency = 0.40}, Enum.EasingStyle.Quint)
    if self.MorphIn and self.MorphAnim ~= false then
        self.MorphIn() -- [ISL17-2] morph tu island (boncuti)
    else
        windowMotion:Snap(0.94)
        windowMotion:Set(1)
        tween(windowFrame, 0.34, {Position = UDim2.fromScale(0.5, 0.5)}, Enum.EasingStyle.Quint)
    end
    self:Notify("WINDOW", "Hub opened.", "info")
    if self.ActiveTab then
        local view = vehicleViews[self.ActiveTab.Id]
        if view and carModel then attachCarToView(self.ActiveTab.Id) end
    end
end

function Window:Hide()
    if Destroyed or not self.Visible then return end
    if self.ClosePromptOpen and type(self.DismissClosePrompt) == "function" then self.DismissClosePrompt() end
    if type(self.CancelResize) == "function" then self:CancelResize() end
    local dropdownClosing = self:CloseAllDropdowns()
    self.Visible = false
    self.TransitionToken += 1
    local ticket = self.TransitionToken
    local function finishHide()
        if Destroyed or self.Visible or self.TransitionToken ~= ticket then return end
        LiquidMotion.GlassBlur.Screen:Enable(false)
        tween(dimmer, 0.2, {BackgroundTransparency = 1}, Enum.EasingStyle.Quint)
        local morphOut = self.MorphOut and self.MorphAnim ~= false
        if morphOut then
            self.MorphOut() -- [ISL17-2] thu ve island (boncuti)
        else
            windowMotion:Set(0.965)
            tween(windowFrame, 0.2, {Position = UDim2.new(0.5, 0, 0.5, 9)}, Enum.EasingStyle.Quint)
        end
        task.delay(morphOut and 0.46 or 0.22, function()
            if not Destroyed and not self.Visible and self.TransitionToken == ticket then
                overlay.Visible = false
                floatingToggle.Visible = true
            end
        end)
    end
    if dropdownClosing then
        task.delay(DROPDOWN_CLOSE_DURATION + 0.055, finishHide)
    else
        finishHide()
    end
end

function Window:Toggle()
    if self.ClosePromptOpen and type(self.DismissClosePrompt) == "function" then
        self.DismissClosePrompt()
        return self.Visible
    end
    if self.Visible then self:Hide() else self:Show() end
    return self.Visible
end

function Window:SetToggleKey(keyCode)
    if typeof(keyCode) == "EnumItem" and keyCode.EnumType == Enum.KeyCode then
        self.ToggleKey = keyCode
    end
end

function Window:Destroy()
    if Destroyed then return end
    if type(self.CancelResize) == "function" then self:CancelResize() end
    self:DestroyAllDropdowns()
    Destroyed = true
    if self.ClosePromptVeil then pcall(function() self.ClosePromptVeil:Destroy() end); self.ClosePromptVeil = nil end
    if self.ResizeVeil then pcall(function() self.ResizeVeil:Destroy() end); self.ResizeVeil = nil end
    LiquidMotion.GlassBlur.Screen:Destroy()
    for handle in pairs(activePressBindings) do
        if handle and type(handle.Destroy) == "function" then pcall(function() handle:Destroy() end) end
    end
    disconnectAll()
    table.clear(activePressBindings)
    table.clear(activeSprings)
    if carModel then
        pcall(function() carModel:Destroy() end)
        carModel = nil
    end
    if screenGui and screenGui.Parent then
        screenGui:Destroy()
    end
end

floatingToggle.Activated:Connect(function()
    if floatingToggle:GetAttribute("ThanhduyDragMoved") == true then
        floatingToggle:SetAttribute("ThanhduyDragMoved", false)
        return
    end
    uiWindow:Show()
end)

track(UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == uiWindow.ToggleKey then
        uiWindow:Toggle()
    elseif input.KeyCode == Enum.KeyCode.Escape and uiWindow.Visible then
        if uiWindow.ClosePromptOpen and type(uiWindow.DismissClosePrompt) == "function" then
            uiWindow.DismissClosePrompt()
        elseif not uiWindow:CloseAllDropdowns() then
            uiWindow:Hide()
        end
    end
end))

track(UserInputService.InputChanged:Connect(function(input)
    for _, update in ipairs(trackAllSliderInput) do
        pcall(update, input)
    end
    if carDragging and dragOrigin and currentVehicleView and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragOrigin
        carYaw = dragStartYaw - math.rad(delta.X * 0.48)
        carPitch = math.clamp(dragStartPitch + math.rad(delta.Y * 0.24), math.rad(-8), math.rad(35))
    elseif input.UserInputType == Enum.UserInputType.MouseWheel and currentVehicleView and currentVehicleView.Frame.Visible then
        carZoom = math.clamp(carZoom - input.Position.Z * 0.08, 0.68, 2.2)
    end
end))

track(UserInputService.InputEnded:Connect(function(input)
    for _, finish in ipairs(trackAllSliderEnd) do
        pcall(finish, input)
    end
    if carDragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        carDragging = false
        dragOrigin = nil
    end
end))

-- One shared RenderStepped worker; no individual update loops per widget.
track(RunService.RenderStepped:Connect(function(dt)
    stepSprings(dt)
    if Destroyed or not uiWindow.Visible or not carModel then return end
    local active = uiWindow.ActiveTab
    if not active then return end
    local view = vehicleViews[active.Id]
    if not view or not view.Frame.Visible then return end
    local blendAlpha = 1 - math.exp(-math.min(dt, 0.05) / 0.46)
    carAboutBlend += (carAboutTarget - carAboutBlend) * blendAlpha
    if not carDragging then
        carYaw = (carYaw + math.min(dt, 0.05) * 0.115) % (math.pi * 2)
    end
    updateVehicleCamera(view, dt)
end))

-- Responsive scaling is recalculated only when the viewport changes.
local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewportSize = camera.ViewportSize
    local baseWidth = math.max(1, windowFrame.Size.X.Offset)
    local baseHeight = math.max(1, windowFrame.Size.Y.Offset)
    responsiveScale = math.max(0.42, math.min((viewportSize.X - 28) / baseWidth, (viewportSize.Y - 28) / baseHeight, 1))
    windowScale.Scale = responsiveScale * windowMotion.Value
    if uiWindow.ActiveTab then uiWindow:MoveIndicator(uiWindow.ActiveTab, true) end
end
if workspace.CurrentCamera then
    track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale))
end
track(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    local camera = workspace.CurrentCamera
    if camera then
        track(camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale))
        updateScale()
    end
end))
updateScale()

-- Keep chrome-only locals in a private closure so the existing top-level Hub does not
-- approach Luau/Lua's per-function local-register limit.
;(function()
-- ======================= macOS WINDOW CHROME ==============================
-- Three traffic-light controls reuse Thanh Duy's LiquidMotion press/stretch
-- system. The yellow control is tap-to-hide / long-press-to-size-menu.
local trafficDock = new("Frame", {
    Name = "MacTrafficLightDock",
    Position = UDim2.fromOffset(0, 8),
    Size = UDim2.fromOffset(78, 27),
    BackgroundColor3 = Color3.fromRGB(242, 244, 250),
    BackgroundTransparency = 0.56,
    BorderSizePixel = 0,
    ZIndex = 13,
}, header)
corner(trafficDock, 14)
gradientStops(trafficDock, {
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(224, 228, 238),
    Color3.fromRGB(190, 196, 210),
}, 90)
outline(trafficDock, Color3.fromRGB(255, 255, 255), 0.42, 1)

local trafficSpecs = {
    {Name = "Close", X = 7, Color = Color3.fromRGB(255, 95, 87), Glyph = "close", Ink = Color3.fromRGB(96, 18, 14)},
    {Name = "Minimize", X = 32, Color = Color3.fromRGB(254, 188, 46), Glyph = "minimize", Ink = Color3.fromRGB(110, 70, 0)},
    {Name = "Expand", X = 57, Color = Color3.fromRGB(40, 200, 64), Glyph = "expand", Ink = Color3.fromRGB(10, 78, 22)},
}
local trafficButtons = {}
for _, spec in ipairs(trafficSpecs) do
    local button = makeButton(trafficDock, {
        Name = "MacTraffic_" .. spec.Name,
        Position = UDim2.fromOffset(spec.X, 7),
        Size = UDim2.fromOffset(14, 14),
        BackgroundColor3 = spec.Color,
        BackgroundTransparency = 0,
        Text = "",
        TextSize = 10,
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(45, 45, 50),
        TextStrokeTransparency = 1,
        TextTransparency = 1,
        ZIndex = 14,
    })
    corner(button, 8)
    outline(button, Color3.fromRGB(255, 255, 255), 0.62, 0.8)
    local scale = new("UIScale", {Scale = 1}, button)
    local stretch = LiquidMotion.CreateStretch("NavigationElastic", function(value)
        if button.Parent then
            local delta = math.abs(value) * 1.6
            button.Size = UDim2.fromOffset(14 + delta, 14 - delta * 0.28)
        end
    end)
    LiquidMotion.AttachControl(button, scale, {
        PressScale = 0.83,
        Stretch = stretch,
        Axis = "x",
        MaxVelocity = 1450,
    })
    -- Hand-drawn glyphs (always visible, also on touch): X, dash, plus. Built from thin rounded bars.
    local function glyphBar(rotation, length)
        local bar = new("Frame", {
            Name = "GlyphBar",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(length or 8, 1.8),
            Rotation = rotation or 0,
            BackgroundColor3 = spec.Ink,
            BackgroundTransparency = 0.12,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = 15,
        }, button)
        corner(bar, 1)
        return bar
    end
    if spec.Glyph == "close" then
        glyphBar(45, 8.5)
        glyphBar(-45, 8.5)
    elseif spec.Glyph == "minimize" then
        glyphBar(0, 8)
    else
        glyphBar(0, 8)
        glyphBar(90, 8)
    end
    trafficButtons[spec.Name] = button
end

-- Metaball necks between the three lights. They stay hidden at rest, swell while the lights fuse,
-- and pinch off (thin out, then vanish) while the lights pop apart again.
local BRIDGE_X_OPEN = {Close = 7, Minimize = 32, Expand = 57}
local BRIDGE_X_MERGED = {Close = 9, Minimize = 16, Expand = 23}
local mergeBridges = {}
for index, pair in ipairs({
    {A = "Close", B = "Minimize", ColorA = Color3.fromRGB(255, 95, 87), ColorB = Color3.fromRGB(254, 188, 46)},
    {A = "Minimize", B = "Expand", ColorA = Color3.fromRGB(254, 188, 46), ColorB = Color3.fromRGB(40, 200, 64)},
}) do
    local startA, startB = BRIDGE_X_OPEN[pair.A] + 7, BRIDGE_X_OPEN[pair.B] + 7
    local frame = new("Frame", {
        Name = "MetaballBridge_" .. index,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset((startA + startB) * 0.5, 14),
        Size = UDim2.fromOffset(startB - startA, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 13,
    }, trafficDock)
    corner(frame, 8)
    gradientStops(frame, {pair.ColorA, pair.ColorA:Lerp(pair.ColorB, 0.5), pair.ColorB}, 0)
    mergeBridges[index] = {Frame = frame, A = pair.A, B = pair.B}
end

-- The title/logo was moved right so the new dock does not collide with it.
-- A white bottom handle is intentionally a larger invisible hit area around a thin visible pill.
local moveHitbox = new("Frame", {
    Name = "WindowMoveHitbox",
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -1),
    Size = UDim2.fromOffset(126, 22),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Active = true,
    ZIndex = 91,
}, windowFrame)
local movePill = new("Frame", {
    Name = "WindowMovePill",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.54),
    Size = UDim2.fromOffset(70, 4),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.20,
    BorderSizePixel = 0,
    ZIndex = 92,
}, moveHitbox)
corner(movePill, 3)
outline(movePill, Color3.fromRGB(255, 255, 255), 0.68, 0.65)
uiWindow:EnableDrag(moveHitbox, {
    Target = windowFrame,
    Axis = "both",
    LongPress = 0,
    Deadzone = 3,
    Snap = 1,
})

-- Bottom-right quarter-circle grip mirrors Maru's resizer placement.
local resizeHitbox = makeButton(windowFrame, {
    Name = "WindowResizeHitbox",
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -3, 1, -2),
    Size = UDim2.fromOffset(40, 40),
    BackgroundTransparency = 1,
    Text = "",
    ZIndex = 93,
})
local resizeScale = new("UIScale", {Scale = 1}, resizeHitbox)
LiquidMotion.AttachControl(resizeHitbox, resizeScale, {PressScale = 0.94})
local arcClip = new("Frame", {
    Name = "ResizeArcClip",
    Position = UDim2.fromOffset(12, 12),
    Size = UDim2.fromOffset(23, 23),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Active = false,
    ZIndex = 95,
}, resizeHitbox)
local arcOuter = new("Frame", {
    Name = "ResizeArcOuter",
    Position = UDim2.fromOffset(-10, -10),
    Size = UDim2.fromOffset(34, 34),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 96,
}, arcClip)
corner(arcOuter, 17)
outline(arcOuter, Color3.fromRGB(255, 255, 255), 0.14, 1.65)
local arcInner = new("Frame", {
    Name = "ResizeArcInner",
    Position = UDim2.fromOffset(-5, -5),
    Size = UDim2.fromOffset(23, 23),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 96,
}, arcClip)
corner(arcInner, 12)
outline(arcInner, Color3.fromRGB(255, 255, 255), 0.50, 0.9)

-- A veil frosts every Hub layer only while resizing. The shared BlurEffect
-- continues to blur the 3D scene behind the glass; CreateVeil supplies the
-- screen-space frost because Roblox cannot blur ScreenGui descendants directly.
local resizeVeil = LiquidMotion.GlassBlur.CreateVeil(windowFrame, {
    Name = "WindowResizeGlassVeil",
    ZIndex = 88,
    Radius = 25,
    MaxOpacity = 0.5,
})
uiWindow.ResizeVeil = resizeVeil

local resizeState = nil
local resizeQueued = false
local pendingResizeSize = nil
local pendingResizePosition = nil
local function clampResizeSize(width, height, factor)
    local cameraNow = workspace.CurrentCamera
    local viewport = cameraNow and cameraNow.ViewportSize or Vector2.new(760, 500)
    factor = math.max(0.42, tonumber(factor) or windowScale.Scale)
    local absoluteTopLeft = windowFrame.AbsolutePosition
    local availableWidth = math.max(560, viewport.X - absoluteTopLeft.X)
    local availableHeight = math.max(350, viewport.Y - absoluteTopLeft.Y)
    local maxWidth = math.clamp(availableWidth / factor, 560, 1320)
    local maxHeight = math.clamp(availableHeight / factor, 350, 1800)
    return math.clamp(width, 560, maxWidth), math.clamp(height, 350, maxHeight)
end
local function queueResizeApply()
    if resizeQueued then return end
    resizeQueued = true
    task.defer(function()
        resizeQueued = false
        if Destroyed or not windowFrame.Parent then return end
        local size = pendingResizeSize
        local position = pendingResizePosition
        if size then windowFrame.Size = size end
        if position then windowFrame.Position = position end
    end)
end
local function finishWindowResize()
    if not resizeState then return end
    resizeState = nil
    resizeHitbox:SetAttribute("ThanhduyResizeActive", false)
    resizeVeil:Release()
    task.delay(0.055, function()
        if not Destroyed then updateScale() end
    end)
end
uiWindow.CancelResize = function()
    finishWindowResize()
end
resizeHitbox.InputBegan:Connect(function(input)
    if Destroyed or not uiWindow.Visible then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    if resizeState then return end
    local startSize = windowFrame.Size
    local startPosition = windowFrame.Position
    resizeState = {
        Input = input,
        StartPointer = input.Position,
        StartWidth = startSize.X.Offset,
        StartHeight = startSize.Y.Offset,
        StartPosition = startPosition,
        Scale = math.max(0.42, windowScale.Scale),
    }
    resizeHitbox:SetAttribute("ThanhduyResizeActive", true)
    resizeVeil:Raise(0.88)
end)
track(UserInputService.InputChanged:Connect(function(input)
    local state = resizeState
    if not state then return end
    local matches = input == state.Input
        or (state.Input.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseMovement
            and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1))
    if not matches then return end
    local delta = input.Position - state.StartPointer
    local width, height = clampResizeSize(
        state.StartWidth + delta.X / state.Scale,
        state.StartHeight + delta.Y / state.Scale,
        state.Scale
    )
    pendingResizeSize = UDim2.fromOffset(width, height)
    -- Keep the top-left corner fixed while the bottom-right grip follows the pointer.
    local dx, dy = width - state.StartWidth, height - state.StartHeight
    pendingResizePosition = UDim2.new(
        state.StartPosition.X.Scale, state.StartPosition.X.Offset + dx * 0.5,
        state.StartPosition.Y.Scale, state.StartPosition.Y.Offset + dy * 0.5
    )
    queueResizeApply()
end))
track(UserInputService.InputEnded:Connect(function(input)
    local state = resizeState
    if not state then return end
    local ended = input == state.Input
        or (state.Input.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseButton1)
    if ended then finishWindowResize() end
end))

local function resizeWindowBy(widthDelta, heightDelta)
    if Destroyed or not windowFrame.Parent then return end
    local currentW, currentH = windowFrame.Size.X.Offset, windowFrame.Size.Y.Offset
    local width, height = clampResizeSize(currentW + widthDelta, currentH + heightDelta, windowScale.Scale)
    local dx, dy = width - currentW, height - currentH
    local nextPosition = UDim2.new(
        windowFrame.Position.X.Scale, windowFrame.Position.X.Offset + dx * 0.5,
        windowFrame.Position.Y.Scale, windowFrame.Position.Y.Offset + dy * 0.5
    )
    tween(windowFrame, 0.30, {
        Size = UDim2.fromOffset(width, height),
        Position = nextPosition,
    }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    task.delay(0.32, function()
        if not Destroyed then updateScale() end
    end)
end

-- Holding the yellow light opens this liquid/metaball dropdown. The three lights first fuse into one blob
-- (red + yellow + green), and that blob is the source lobe of the bloom. Dark frosted glass, white labels.
uiWindow.ChromeDropdowns = uiWindow.ChromeDropdowns or {}
local windowSizeDropdown = createBloomDropdown(windowFrame, trafficDock, {
    {Id = "Grow", Name = "MỞ RỘNG NHẸ", Description = "Tăng kích thước cửa sổ", IconKind = "sliders"},
    {Id = "Shrink", Name = "THU NHỎ NHẸ", Description = "Giảm kích thước cửa sổ", IconKind = "sliders"},
}, function(id)
    if id == "Grow" then
        resizeWindowBy(72, 46)
    elseif id == "Shrink" then
        resizeWindowBy(-72, -46)
    end
end, nil, {
    Width = 272,
    Height = 174,
    VisibleOptions = 2,
    Title = "WINDOW SIZE",
    Hint = "DRAG TO SELECT  ·  TAP TO APPLY",
    DefaultIndex = 1,
    Metaball = true,
    Bounce = true,
    ManualTrigger = true,
    PanelColor = Color3.fromRGB(18, 20, 26),
    PanelGradient = {
        Color3.fromRGB(49, 53, 64),
        Color3.fromRGB(27, 30, 39),
        Color3.fromRGB(12, 14, 19),
    },
    PanelBorderColor = Color3.fromRGB(242, 245, 255),
    PanelBorderTransparency = 0.48,
    MistOpacity = 0.5,
    MistColors = {
        Color3.fromRGB(34, 35, 42),
        Color3.fromRGB(14, 15, 20),
        Color3.fromRGB(4, 4, 7),
    },
    MetaballBaseColor = Color3.fromRGB(24, 27, 35),
    SeedColor = Color3.fromRGB(196, 202, 216),
    GradientMiddle = Color3.fromRGB(72, 78, 91),
    GradientEnd = Color3.fromRGB(18, 21, 29),
    SelectionGradient = {
        Color3.fromRGB(234, 238, 247),
        Color3.fromRGB(176, 184, 199),
        Color3.fromRGB(105, 114, 132),
    },
    SelectionBorderColor = Color3.fromRGB(255, 255, 255),
    SelectionBorderTransparency = 0.45,
    ScrollBarColor = Color3.fromRGB(224, 230, 242),
    TextStrokeColor = Color3.fromRGB(18, 20, 27),
})
table.insert(uiWindow.ChromeDropdowns, windowSizeDropdown)

-- Traffic-light hover glyphs are subtle on desktop; colour remains visible on touch devices.
local isMaximized = false
local restoreSize = nil
local function toggleMaximize()
    if Destroyed then return end
    if isMaximized and restoreSize then
        isMaximized = false
        local restore = restoreSize
        restoreSize = nil
        tween(windowFrame, 0.34, {
            Size = restore,
            Position = UDim2.fromScale(0.5, 0.5),
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    else
        restoreSize = windowFrame.Size
        isMaximized = true
        local cameraNow = workspace.CurrentCamera
        local viewport = cameraNow and cameraNow.ViewportSize or Vector2.new(760, 500)
        local factor = math.max(0.42, responsiveScale)
        local maxW = math.clamp((viewport.X - 38) / factor, 560, 1320)
        local maxH = math.clamp((viewport.Y - 70) / factor, 350, 1800)
        tween(windowFrame, 0.34, {
            Size = UDim2.fromOffset(maxW, maxH),
            Position = UDim2.fromScale(0.5, 0.5),
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    end
    task.delay(0.36, function()
        if not Destroyed then updateScale() end
    end)
end

-- Confirmation uses the same live blur + a dark frost veil. Red closes only after Yes.
local closePromptBackdrop = makeButton(overlay, {
    Name = "CloseWindowConfirmationBackdrop",
    Position = UDim2.fromScale(0, 0),
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 1,
    Text = "",
    Visible = false,
    ZIndex = 110,
})
local closePromptCard = new("CanvasGroup", {
    Name = "CloseWindowConfirmationCard",
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.fromOffset(324, 174),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255), -- gray-white comes from the gradient (white x gradient)
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    GroupTransparency = 0,
    Active = true,
    Visible = false,
    ZIndex = 112,
}, overlay)
local closePromptCorner = corner(closePromptCard, 24)
local closePromptGradient = gradientStops(closePromptCard, {
    Color3.fromRGB(255, 120, 112),
    Color3.fromRGB(230, 70, 64),
    Color3.fromRGB(170, 40, 40),
}, 90)
local closePromptStroke = outline(closePromptCard, Color3.fromRGB(255, 255, 255), 0.42, 1.25)
-- Fixed-size content layer: the card grows like a drop from the red light, the text fades in late.
local closePromptContent = new("CanvasGroup", {
    Name = "ConfirmationContent",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(324, 174),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    GroupTransparency = 1,
    ZIndex = 113,
}, closePromptCard)
local closePromptBloom = LiquidMotion.PillBloom.Create(overlay, {
    ZIndex = 111,
    BaseColor = Color3.fromRGB(255, 255, 255),
    FlatColor = Color3.fromRGB(255, 95, 87),
    Segments = 9,
})
local closePromptCfg = nil
local closePromptGeometry = {}
local PROMPT_RED = {Color3.fromRGB(255, 120, 112), Color3.fromRGB(230, 70, 64), Color3.fromRGB(170, 40, 40)}
local PROMPT_GRAY = {Color3.fromRGB(150, 154, 164), Color3.fromRGB(112, 116, 127), Color3.fromRGB(78, 81, 92)}
local function renderClosePrompt(progress)
    if not closePromptCfg or not closePromptCard.Parent then return end
    local g = LiquidMotion.PillBloom.Solve(progress, closePromptCfg, closePromptGeometry)
    closePromptCard.Visible = progress > 0.006
    -- The red light is the source lobe: hidden while the prompt blooms, back when the drop returns into it.
    if closePromptCfg.Closing and progress < 0.14 then trafficButtons.Close.Visible = true end
    closePromptCard.Position = UDim2.fromOffset(g.X, g.Y)
    closePromptCard.Size = UDim2.fromOffset(g.Width, g.Height)
    closePromptCard.BackgroundTransparency = 0.2 * g.Mix
    closePromptCorner.CornerRadius = UDim.new(0, g.Radius)
    closePromptContent.GroupTransparency = 1 - g.ContentFade
    closePromptStroke.Transparency = 1 - 0.58 * g.RimFade
    closePromptGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, PROMPT_RED[1]:Lerp(PROMPT_GRAY[1], g.Mix)),
        ColorSequenceKeypoint.new(0.5, PROMPT_RED[2]:Lerp(PROMPT_GRAY[2], g.Mix)),
        ColorSequenceKeypoint.new(1, PROMPT_RED[3]:Lerp(PROMPT_GRAY[3], g.Mix)),
    })
    closePromptBloom:Render(g)
end
local closePromptSpring = LiquidMotion.CreateSpring("Window", 0, renderClosePrompt, 0.0005, {Stiffness = 140, Damping = 18})
makeLabel(closePromptContent, "Do you want close window?", 15, {
    Position = UDim2.fromOffset(20, 23),
    Size = UDim2.new(1, -40, 0, 27),
    Font = Enum.Font.GothamBold,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextStrokeTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 114,
})
uiWindow.IdentityLabels.ClosePrompt = makeLabel(closePromptContent, "This hub will close for this session.", 10, {
    Position = UDim2.fromOffset(18, 54),
    Size = UDim2.new(1, -36, 0, 23),
    Font = Enum.Font.GothamMedium,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextStrokeTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 114,
})
local promptButtons = new("Frame", {
    Name = "ConfirmationButtons",
    Position = UDim2.fromOffset(16, 110),
    Size = UDim2.new(1, -32, 0, 42),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 114,
}, closePromptContent)
local noCloseButton = makeButton(promptButtons, {
    Name = "NoCloseWindow",
    Position = UDim2.new(0, 0, 0, 0),
    Size = UDim2.new(0.5, -5, 1, 0),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.04,
    Text = "NO",
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    TextColor3 = Color3.fromRGB(16, 18, 24),
    TextStrokeTransparency = 1,
    ZIndex = 115,
})
corner(noCloseButton, 14)
gradientStops(noCloseButton, {
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(244, 246, 251),
    Color3.fromRGB(222, 227, 238),
}, 90)
outline(noCloseButton, Color3.fromRGB(255, 255, 255), 0.30, 1)
local yesCloseButton = makeButton(promptButtons, {
    Name = "YesCloseWindow",
    Position = UDim2.new(0.5, 5, 0, 0),
    Size = UDim2.new(0.5, -5, 1, 0),
    BackgroundColor3 = Color3.fromRGB(208, 48, 62),
    BackgroundTransparency = 0.12,
    Text = "YES",
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextStrokeTransparency = 1,
    ZIndex = 115,
})
corner(yesCloseButton, 14)
gradientStops(yesCloseButton, {
    Color3.fromRGB(255, 91, 102),
    Color3.fromRGB(210, 48, 64),
    Color3.fromRGB(139, 24, 42),
}, 90)
outline(yesCloseButton, Color3.fromRGB(255, 220, 224), 0.34, 1)
local noCloseScale = new("UIScale", {Scale = 1}, noCloseButton)
local yesCloseScale = new("UIScale", {Scale = 1}, yesCloseButton)
local noCloseStretch = LiquidMotion.CreateStretch("NavigationElastic", function(value)
    if noCloseButton.Parent then noCloseButton.Size = UDim2.new(0.5, -5 + math.abs(value) * 2, 1, 0) end
end)
local yesCloseStretch = LiquidMotion.CreateStretch("NavigationElastic", function(value)
    if yesCloseButton.Parent then yesCloseButton.Size = UDim2.new(0.5, -5 + math.abs(value) * 2, 1, 0) end
end)
LiquidMotion.AttachControl(noCloseButton, noCloseScale, {
    PressScale = 0.88, Stretch = noCloseStretch, Axis = "x", MaxVelocity = 1500,
})
LiquidMotion.AttachControl(yesCloseButton, yesCloseScale, {
    PressScale = 0.88, Stretch = yesCloseStretch, Axis = "x", MaxVelocity = 1500,
})
local closePromptOpen = false
local promptToken = 0
local closePromptVeil = LiquidMotion.GlassBlur.CreateVeil(overlay, {
    Name = "CloseWindowLiveBlurVeil",
    ZIndex = 108,
    Radius = 25,
    MaxOpacity = 0.40,
    Stops = {
        Color3.fromRGB(30, 32, 39),
        Color3.fromRGB(16, 18, 24),
        Color3.fromRGB(5, 6, 9),
    },
})
uiWindow.ClosePromptVeil = closePromptVeil

local function dismissClosePrompt()
    if not closePromptOpen then return end
    closePromptOpen = false
    uiWindow.ClosePromptOpen = false
    promptToken += 1
    local token = promptToken
    tween(closePromptBackdrop, 0.20, {BackgroundTransparency = 1}, Enum.EasingStyle.Quint)
    if closePromptCfg then closePromptCfg.Closing = true end
    closePromptSpring:Set(0) -- drop shrinks back into the red light
    closePromptVeil:Release()
    LiquidMotion.GlassBlur.Screen:Enable(uiWindow.Visible and uiWindow.AcrylicEnabled ~= false)
    task.delay(0.62, function()
        if token == promptToken and not closePromptOpen then
            closePromptBackdrop.Visible = false
            closePromptCard.Visible = false
            trafficButtons.Close.Visible = true
        end
    end)
end
uiWindow.DismissClosePrompt = dismissClosePrompt

local function openClosePrompt()
    if Destroyed or closePromptOpen then return end
    if windowSizeDropdown.Open then windowSizeDropdown.Close(true) end
    closePromptOpen = true
    uiWindow.ClosePromptOpen = true
    promptToken += 1
    closePromptBackdrop.Visible = true
    closePromptBackdrop.BackgroundTransparency = 1
    trafficButtons.Close.Visible = false
    -- Bloom origin = centre of the red light; target = centre of the screen.
    local redButton = trafficButtons.Close
    local origin = redButton.AbsolutePosition - overlay.AbsolutePosition + redButton.AbsoluteSize * 0.5
    local screen = overlay.AbsoluteSize
    closePromptCfg = {
        OriginX = origin.X, OriginY = origin.Y,
        PillWidth = redButton.AbsoluteSize.X, PillHeight = redButton.AbsoluteSize.Y,
        FinalX = screen.X * 0.5 - 162, FinalY = screen.Y * 0.5 - 87,
        Width = 324, Height = 174, PanelRadius = 24, Segments = 9, Closing = false,
    }
    closePromptSpring:Snap(0)
    closePromptSpring:Set(1)
    closePromptVeil:Raise(0.82)
    LiquidMotion.GlassBlur.Screen:Enable(true)
    tween(closePromptBackdrop, 0.24, {BackgroundTransparency = 0.5}, Enum.EasingStyle.Quint)
end

closePromptBackdrop.Activated:Connect(dismissClosePrompt)
noCloseButton.Activated:Connect(dismissClosePrompt)
yesCloseButton.Activated:Connect(function()
    if not closePromptOpen or Destroyed then return end
    dismissClosePrompt()
    task.delay(0.23, function()
        if not Destroyed then uiWindow:Destroy() end
    end)
end)
trafficButtons.Close.Activated:Connect(openClosePrompt)
trafficButtons.Expand.Activated:Connect(toggleMaximize)

-- Yellow light: a short press has no official function yet (reserved for the Dynamic Island stage).
-- A held press fuses the three lights into one blob, then blooms the window-size dropdown from it.
local DOCK_OPEN_WIDTH, DOCK_MERGED_WIDTH = 78, 46
local dockOpenX = {Close = 7, Minimize = 32, Expand = 57}
local dockMergedX = {Close = 9, Minimize = 16, Expand = 23}
local function setDockMerged(merged, duration, bounce)
    if Destroyed or not trafficDock.Parent then return end
    local width = merged and DOCK_MERGED_WIDTH or DOCK_OPEN_WIDTH
    local style = bounce and Enum.EasingStyle.Back or Enum.EasingStyle.Quint
    tween(trafficDock, duration, {
        Size = UDim2.fromOffset(width, 27),
        Position = UDim2.fromOffset((DOCK_OPEN_WIDTH - width) * 0.5, 8),
        BackgroundTransparency = merged and 0.30 or 0.56,
    }, style, Enum.EasingDirection.Out)
    local targets = merged and dockMergedX or dockOpenX
    for name, x in pairs(targets) do
        local button = trafficButtons[name]
        if button and button.Parent then
            tween(button, duration, {Position = UDim2.fromOffset(x, 7)}, style, Enum.EasingDirection.Out)
        end
    end
    for _, bridge in ipairs(mergeBridges) do
        if bridge.Frame.Parent then
            local xs = merged and BRIDGE_X_MERGED or BRIDGE_X_OPEN
            local centerA, centerB = xs[bridge.A] + 7, xs[bridge.B] + 7
            tween(bridge.Frame, duration, {
                Position = UDim2.fromOffset((centerA + centerB) * 0.5, 14),
                Size = UDim2.fromOffset((centerB - centerA) + (merged and 8 or 0), merged and 11 or 1),
                BackgroundTransparency = merged and 0.06 or 1,
            }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end
    end
end

local sizeMenuBusy = false
local function openSizeMenu()
    if Destroyed or sizeMenuBusy or closePromptOpen or windowSizeDropdown.Open or windowSizeDropdown.Closing then return end
    if not uiWindow.Visible then return end
    sizeMenuBusy = true
    setDockMerged(true, 0.22)
    task.delay(0.23, function()
        if Destroyed then return end
        if not uiWindow.Visible or closePromptOpen then
            setDockMerged(false, 0.24)
            sizeMenuBusy = false
            return
        end
        windowSizeDropdown.OpenMenu()
        task.spawn(function()
            local waited = 0
            while not Destroyed and waited < 0.6 and not windowSizeDropdown.Open do
                task.wait(0.03)
                waited += 0.03
            end
            while not Destroyed and (windowSizeDropdown.Open or windowSizeDropdown.Closing) do
                task.wait(0.05)
            end
            if Destroyed then return end
            setDockMerged(false, 0.5, true) -- the three lights pop back apart
            sizeMenuBusy = false
        end)
    end)
end

local yellowGesture = nil
trafficButtons.Minimize.InputBegan:Connect(function(input)
    if Destroyed or not uiWindow.Visible then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    yellowGesture = {
        Input = input,
        Start = input.Position,
        Moved = false,
        LongFired = false,
    }
    local state = yellowGesture
    task.delay(0.48, function()
        if yellowGesture ~= state or state.Moved or state.LongFired or Destroyed or not uiWindow.Visible then return end
        state.LongFired = true
        openSizeMenu()
    end)
end)
track(UserInputService.InputChanged:Connect(function(input)
    local state = yellowGesture
    if not state then return end
    local matches = input == state.Input
        or (state.Input.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseMovement
            and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1))
    if matches and (input.Position - state.Start).Magnitude >= 9 and not state.LongFired then
        state.Moved = true
    end
end))
track(UserInputService.InputEnded:Connect(function(input)
    local state = yellowGesture
    if not state then return end
    local ended = input == state.Input
        or (state.Input.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseButton1)
    if ended then
        yellowGesture = nil
        -- [ISL17] nut vang bam nhanh = dong UI, bubble "toggle dynamic island" hien ben phai island | gan tai: yellowGesture InputEnded
        if not state.LongFired and not state.Moved and not sizeMenuBusy and not Destroyed
            and uiWindow.Visible and uiWindow.YellowHides ~= false and uiWindow.Island then
            task.defer(function()
                if not Destroyed and uiWindow.Visible then uiWindow:Hide() end
            end)
        end
    end
end))

-- Restore the default button order after a green maximize animation.
-- The title dock remains stationary; only the window's outer geometry changes.

end)()

-- Build the model after the UI is on screen; model load errors remain isolated
-- from the navigation and tab animation system.
task.spawn(function()
    local ok, modelOrError = xpcall(buildCarModel, debug.traceback)
    if not ok then
        warn("[Thanhduy Hub vehicle] " .. tostring(modelOrError))
        uiWindow:Notify("3D MODEL", "Không tải được mesh trên client; tab và animation vẫn hoạt động.", "warn")
        return
    end
    if Destroyed then
        modelOrError:Destroy()
        return
    end
    carModel = modelOrError
    if uiWindow.ActiveTab then
        attachCarToView(uiWindow.ActiveTab.Id)
    end
    uiWindow:Notify("HUB", "Giao diện và mô hình xe đã khởi tạo.", "success")
end)

-- Start on Home with the same short rise + spring-like Back settle as Boncuti.
uiWindow:SelectTab("Home", true)
uiWindow.Visible = true
overlay.Visible = true
dimmer.BackgroundTransparency = 1
windowMotion:Snap(0.965)
windowMotion:Set(1)
tween(dimmer, 0.42, {BackgroundTransparency = 0.40}, Enum.EasingStyle.Quint)
LiquidMotion.GlassBlur.Screen:Enable(true)

-- =============================== HOME LOADER ================================
-- Stage17.28 loader: the whole window starts BLACK, with the real 3D Aventador (same model as the Home tab) parked in the dark.
--   W  wait       thin red scan line + spaced title while the car mesh finishes loading (min 1.0 s, max 6 s)
--   A  0.00-0.80  the black car fades in from a FRONT view; every lamp is OFF, the viewport ambient is near zero
--   B  0.90-1.90  headlights ignite: DRL flicker -> steady, glow discs bloom around each lamp, main beams ramp up
--   C  1.50-2.50  the light "spreads": viewport ambient/light colour rises to the Home palette, a crimson wash opens
--                 behind the car, tail lamps + floor glow come alive (UI palette brightens with it)
--   D  1.90-2.90  car yaws from the front to its showcase angle (ease in-out)
--   E  2.40-3.00  black cover dissolves, hero title + quick cards slide up, loader removes itself
-- Skip it with `_G.THANHDUY_SKIP_LOADER = true` before loading the hub.
;(function()
    if _G.THANHDUY_SKIP_LOADER == true then return end
    local vf = sharedVehicleView.Frame
    local layer = new("Frame", {
        Name = "ThanhduyHomeLoader",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Active = true, -- swallow input while loading
        ClipsDescendants = true,
        ZIndex = 90,
    }, windowFrame)
    corner(layer, 27)

    -- the car viewport rides above the cover while the loader runs (moved back into TabContent at the end)
    vf.Parent = windowFrame
    vf.Position = UDim2.fromOffset(18, 67)
    vf.Size = UDim2.new(1, -36, 1, -83)
    vf.ZIndex = 91
    vf.Active = false
    tween(vf, 0.01, {ImageTransparency = 1}, Enum.EasingStyle.Linear) -- cancel the tab-switch fade, then hold at 1
    vf.ImageTransparency = 1
    local palAmbient, palLight = vf.Ambient, vf.LightColor
    local OFF_AMBIENT, OFF_LIGHT = Color3.fromRGB(5, 5, 7), Color3.fromRGB(14, 11, 13)
    vf.Ambient, vf.LightColor = OFF_AMBIENT, OFF_LIGHT

    -- crimson wash (under the car, inside the cover) + bloom glows (above the car)
    local wash = new("Frame", {
        Name = "Wash",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.62),
        Size = UDim2.fromOffset(0, 0),
        BackgroundColor3 = Color3.fromRGB(150, 6, 22),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 90,
    }, layer)
    new("UICorner", {CornerRadius = UDim.new(0.5, 0)}, wash)
    local washInner = new("Frame", {
        Name = "WashInner",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.62),
        Size = UDim2.fromOffset(0, 0),
        BackgroundColor3 = Color3.fromRGB(235, 20, 44),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 90,
    }, layer)
    new("UICorner", {CornerRadius = UDim.new(0.5, 0)}, washInner)

    local glowLayer = new("Frame", {
        Name = "LoaderGlow",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 92,
    }, windowFrame)
    local GLOW_LAYERS = {
        {r = 150, base = 0.94, color = Color3.fromRGB(255, 40, 60)},
        {r = 96, base = 0.88, color = Color3.fromRGB(255, 90, 100)},
        {r = 58, base = 0.78, color = Color3.fromRGB(255, 170, 170)},
        {r = 30, base = 0.55, color = Color3.fromRGB(255, 235, 230)},
        {r = 13, base = 0.15, color = Color3.fromRGB(255, 255, 255)},
    }
    local glows = {}
    for side = 1, 2 do
        local g = {Discs = {}, X = 0, Y = 0}
        for i, spec in ipairs(GLOW_LAYERS) do
            local d = new("Frame", {
                Name = "Glow" .. side .. "_" .. i,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(0, 0),
                BackgroundColor3 = spec.color,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 92,
            }, glowLayer)
            new("UICorner", {CornerRadius = UDim.new(0.5, 0)}, d)
            g.Discs[i] = d
        end
        glows[side] = g
    end

    -- waiting indicator (before the car is ready)
    local title = new("TextLabel", {
        Name = "LoaderTitle",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.47),
        Size = UDim2.fromOffset(300, 22),
        BackgroundTransparency = 1,
        Text = "T H A N H D U Y",
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextColor3 = Color3.fromRGB(226, 30, 52),
        TextTransparency = 1,
        ZIndex = 93,
    }, layer)
    local track = new("Frame", {
        Name = "LoaderTrack",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.54),
        Size = UDim2.fromOffset(150, 2),
        BackgroundColor3 = Color3.fromRGB(34, 8, 12),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 93,
    }, layer)
    local sweep = new("Frame", {
        Name = "Sweep",
        Size = UDim2.fromOffset(46, 2),
        BackgroundColor3 = Color3.fromRGB(240, 36, 60),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 94,
    }, track)

    local function smooth(x) x = math.clamp(x, 0, 1) return x * x * (3 - 2 * x) end
    local function outCubic(x) x = math.clamp(x, 0, 1) return 1 - (1 - x) ^ 3 end
    local function inOutQuart(x)
        x = math.clamp(x, 0, 1)
        if x < 0.5 then return 8 * x ^ 4 end
        return 1 - ((-2 * x + 2) ^ 4) / 2
    end
    local function lerp(a, b, k) return a + (b - a) * k end
    local function lerpColor(a, b, k) return Color3.new(lerp(a.R, b.R, k), lerp(a.G, b.G, k), lerp(a.B, b.B, k)) end

    local startYaw, startPitch, startZoom = carYaw, carPitch, carZoom
    local FRONT_YAW, FRONT_PITCH = 0, math.rad(7)
    local state = {T = 0, TD = nil, Finished = false, UiRevealed = false, HasCar = false, Bound = false}
    local HOLD_MIN, HOLD_MAX = 1.0, 6.0

    -- lamp bookkeeping: front lamps ignite first, tail lamps / floor glow join with the colour spread
    local frontParts, tailParts, floorParts, frontLights, tailLights = {}, {}, {}, {}, {}
    local DARK_LAMP = Color3.fromRGB(18, 18, 22)
    local function bindCar()
        state.Bound = true
        local ok = pcall(function()
            for _, d in ipairs(carModel:GetDescendants()) do
                if d:IsA("BasePart") then
                    local n = d.Name
                    local rec = {Part = d, Color = d.Color, Material = d.Material, Transparency = d.Transparency}
                    if n == "RunL" or n == "RunR" or n == "HB" or n == "B" then
                        rec.Key = n
                        frontParts[#frontParts + 1] = rec
                        d.Color, d.Material = DARK_LAMP, Enum.Material.SmoothPlastic
                    elseif n == "Brake" or n == "RB" or n == "RLeft" or n == "RRight" then
                        tailParts[#tailParts + 1] = rec
                        d.Color, d.Material = DARK_LAMP, Enum.Material.SmoothPlastic
                    elseif string.sub(n, 1, 9) == "FloorGlow" then
                        floorParts[#floorParts + 1] = rec
                        d.Transparency = 1
                    end
                elseif d:IsA("PointLight") or d:IsA("SpotLight") or d:IsA("SurfaceLight") then
                    local rec = {Light = d, Brightness = d.Brightness}
                    local c = d.Color
                    local isRed = c.R > 0.8 and c.G < 0.35
                    if isRed then tailLights[#tailLights + 1] = rec else frontLights[#frontLights + 1] = rec end
                    d.Brightness = 0
                end
            end
        end)
        return ok
    end

    -- ignition curve: 0 off ... flicker ... 1 steady (e = seconds since ignition start)
    local IGN = {{0, 0}, {0.06, 0.7}, {0.12, 0.05}, {0.22, 0.9}, {0.30, 0.25}, {0.42, 1.0}, {0.55, 0.78}, {0.80, 1.0}}
    local function ignition(e)
        if e <= 0 then return 0 end
        for i = 2, #IGN do
            if e <= IGN[i][1] then
                local a, b = IGN[i - 1], IGN[i]
                return lerp(a[2], b[2], (e - a[1]) / (b[1] - a[1]))
            end
        end
        return 1
    end

    local function setFront(k)
        for _, r in ipairs(frontParts) do
            local isMain = (r.Key == "HB" or r.Key == "B")
            local kk = isMain and smooth((k - 0.35) / 0.65) or k
            r.Part.Color = lerpColor(DARK_LAMP, r.Color, kk)
            r.Part.Material = kk > 0.08 and r.Material or Enum.Material.SmoothPlastic
        end
        for _, r in ipairs(frontLights) do r.Light.Brightness = r.Brightness * k end
    end
    local function setTail(k)
        for _, r in ipairs(tailParts) do
            r.Part.Color = lerpColor(DARK_LAMP, r.Color, k)
            r.Part.Material = k > 0.08 and r.Material or Enum.Material.SmoothPlastic
        end
        for _, r in ipairs(tailLights) do r.Light.Brightness = r.Brightness * k end
        for _, r in ipairs(floorParts) do r.Part.Transparency = lerp(1, r.Transparency, k) end
    end
    local function restoreCar()
        pcall(function()
            for _, r in ipairs(frontParts) do r.Part.Color, r.Part.Material, r.Part.Transparency = r.Color, r.Material, r.Transparency end
            for _, r in ipairs(tailParts) do r.Part.Color, r.Part.Material, r.Part.Transparency = r.Color, r.Material, r.Transparency end
            for _, r in ipairs(floorParts) do r.Part.Transparency = r.Transparency end
            for _, r in ipairs(frontLights) do r.Light.Brightness = r.Brightness end
            for _, r in ipairs(tailLights) do r.Light.Brightness = r.Brightness end
        end)
        vf.Ambient, vf.LightColor = palAmbient, palLight
    end

    local function projectLamps()
        local cam = sharedVehicleView.Camera
        local size = vf.AbsoluteSize
        local found = 0
        for _, r in ipairs(frontParts) do
            if (r.Key == "RunL" or r.Key == "RunR") and found < 2 then
                local ok, v, vis = pcall(function()
                    local p, visible = cam:WorldToViewportPoint(r.Part.Position)
                    return p, visible
                end)
                if ok and v then
                    found += 1
                    local vs = cam.ViewportSize
                    local sx = size.X / math.max(1, vs.X)
                    local sy = size.Y / math.max(1, vs.Y)
                    glows[found].X = 18 + v.X * sx
                    glows[found].Y = 67 + v.Y * sy
                    glows[found].Vis = vis
                end
            end
        end
        return found
    end

    local function drawGlows(k, spread)
        local n = projectLamps()
        for side = 1, 2 do
            local g = glows[side]
            local show = side <= n and k > 0.01 and g.Vis ~= false
            for i, d in ipairs(g.Discs) do
                d.Visible = show
                if show then
                    local spec = GLOW_LAYERS[i]
                    local radius = spec.r * (0.35 + 0.65 * k) * (1 + 0.45 * spread)
                    d.Size = UDim2.fromOffset(radius * 2, radius * 2)
                    d.Position = UDim2.fromOffset(g.X, g.Y)
                    d.BackgroundTransparency = 1 - (1 - spec.base) * k
                end
            end
        end
    end

    local titleHome, quickHome = nil, nil
    local function revealUi()
        state.UiRevealed = true
        if homeHeroTitleLabel then
            titleHome = homeHeroTitleLabel.Position
            homeHeroTitleLabel.Position = titleHome + UDim2.fromOffset(0, 26)
            homeHeroTitleLabel.TextTransparency = 1
            tween(homeHeroTitleLabel, 0.7, {Position = titleHome, TextTransparency = 0}, Enum.EasingStyle.Quint)
        end
        if quickTabs and quickTabs.Frame then
            quickHome = quickTabs.Frame.Position
            quickTabs.Frame.Position = quickHome + UDim2.fromOffset(0, 46)
            task.delay(0.12, function()
                if Destroyed or not quickTabs.Frame.Parent then return end
                tween(quickTabs.Frame, 0.75, {Position = quickHome}, Enum.EasingStyle.Quint)
            end)
        end
    end

    local connection
    local function finish()
        if state.Finished then return end
        state.Finished = true
        if connection then connection:Disconnect() end
        restoreCar()
        carYaw, carPitch, carZoom = startYaw, startPitch, startZoom
        vf.Parent = content
        vf.Position = UDim2.fromOffset(0, 0)
        vf.Size = UDim2.fromScale(1, 1)
        vf.ZIndex = 5
        vf.Active = true
        vf.ImageTransparency = 0
        if glowLayer.Parent then glowLayer:Destroy() end
        if layer.Parent then layer:Destroy() end
        uiWindow.Loader = nil
    end

    local function step(dt)
        if Destroyed or state.Finished then return end
        dt = math.min(dt, 0.05)
        state.T += dt
        local t = state.T
        if carModel and not state.Bound then bindCar() end

        -- W: waiting indicator until the car is ready (or we give up)
        if not state.TD then
            local a = smooth(t / 0.6)
            title.TextTransparency = 1 - 0.55 * a
            track.BackgroundTransparency = 1 - 0.9 * a
            sweep.BackgroundTransparency = 1 - a
            sweep.Position = UDim2.fromOffset(((t * 0.9) % 1) * (150 + 46) - 46, 0)
            if t >= HOLD_MIN then
                if carModel and state.Bound then
                    state.TD = t
                    state.HasCar = true
                elseif t >= HOLD_MAX then
                    state.TD = t
                    state.HasCar = false
                end
            end
            if not state.TD then return end
        end

        local e = t - state.TD
        -- the waiting indicator melts away as soon as the car starts to appear
        local waitFade = smooth(e / 0.35)
        title.TextTransparency = lerp(0.45, 1, waitFade)
        track.BackgroundTransparency = lerp(0.1, 1, waitFade)
        sweep.BackgroundTransparency = lerp(0, 1, waitFade)

        -- A: black car fades in from the front, lamps off
        local fadeIn = smooth(e / 0.8)
        if state.HasCar then
            vf.ImageTransparency = 1 - fadeIn
            carZoom = startZoom * (1 + 0.10 * (1 - outCubic(e / 1.1)))
            carYaw, carPitch = FRONT_YAW, FRONT_PITCH
        end

        -- B: ignition
        local ign = state.HasCar and ignition(e - 0.9) or 0
        if state.HasCar then setFront(ign) end

        -- C: colour spread
        local sp = smooth((e - 1.5) / 1.0)
        if state.HasCar then
            vf.Ambient = lerpColor(OFF_AMBIENT, palAmbient, sp)
            vf.LightColor = lerpColor(OFF_LIGHT, palLight, sp)
            setTail(smooth((e - 1.7) / 0.8))
            drawGlows(ign, sp)
        end
        local washSize = 120 + 1500 * outCubic((e - 1.0) / 1.6)
        local washK = smooth((e - (state.HasCar and 1.0 or 0.2)) / 0.9)
        wash.Size = UDim2.fromOffset(washSize, washSize * 0.62)
        wash.BackgroundTransparency = 1 - 0.30 * washK * (1 - sp * 0.35)
        washInner.Size = UDim2.fromOffset(washSize * 0.45, washSize * 0.28)
        washInner.BackgroundTransparency = 1 - 0.26 * washK * (1 - sp * 0.5)

        -- D: yaw to the showcase angle
        local gStart = state.HasCar and 2.4 or 1.1
        if state.HasCar then
            local f = inOutQuart((e - 1.9) / 1.0)
            carYaw = FRONT_YAW + (startYaw - FRONT_YAW) * f
            carPitch = FRONT_PITCH + (startPitch - FRONT_PITCH) * f
        end

        -- E: dissolve the cover, reveal the UI
        local g = e - gStart
        if g >= 0 and not state.UiRevealed then revealUi() end
        if g >= 0 then
            local k = smooth(g / 0.6)
            layer.BackgroundTransparency = k
            wash.BackgroundTransparency = math.max(wash.BackgroundTransparency, k)
            washInner.BackgroundTransparency = math.max(washInner.BackgroundTransparency, k)
            for side = 1, 2 do
                for i, d in ipairs(glows[side].Discs) do
                    d.BackgroundTransparency = math.max(d.BackgroundTransparency, k)
                end
            end
        end
        if g >= 0.65 then finish() end
    end

    connection = RunService.RenderStepped:Connect(function(dt) step(dt) end)
    table.insert(Connections, connection)
    uiWindow.Loader = {Step = step, State = state, Skip = finish}
    step(0)
end)()

-- Expose the Stage 11 shared Window/Tab/Section interaction API. The four high-tier workspaces remain UI-only.
-- No gameplay automation or Dynamic Island is included in this stage.
_G.THANHDUY_HUB = uiWindow
uiWindow.CloseHandlers = uiWindow.CloseHandlers or {}
function uiWindow:OnClose(fn)
    if type(fn) == "function" then table.insert(self.CloseHandlers, fn) end
    return fn
end
_G.NIGHT_HUB_STAGE1 = uiWindow -- compatibility alias for existing integration scripts

screenGui.Destroying:Connect(function()
    if not Destroyed then
        -- [17.28] the window is closing for good: let the host script shut every feature down first
        local handlers = uiWindow.CloseHandlers
        uiWindow.CloseHandlers = {}
        for _, fn in ipairs(handlers or {}) do
            local ok, err = pcall(fn)
            if not ok then warn("[Thanhduy OnClose] " .. tostring(err)) end
        end
        Destroyed = true
        if uiWindow.ClosePromptVeil then pcall(function() uiWindow.ClosePromptVeil:Destroy() end); uiWindow.ClosePromptVeil = nil end
        if uiWindow.ResizeVeil then pcall(function() uiWindow.ResizeVeil:Destroy() end); uiWindow.ResizeVeil = nil end
        LiquidMotion.GlassBlur.Screen:Destroy()
        for handle in pairs(activePressBindings) do
            if handle and type(handle.Destroy) == "function" then pcall(function() handle:Destroy() end) end
        end
        disconnectAll()
        table.clear(activePressBindings)
        table.clear(activeSprings)
        uiWindow:DestroyAllDropdowns()
        if carModel then pcall(function() carModel:Destroy() end) end
    end
end)

print("[Thanhduy New Gen Hub] Stage 16.33 initialized. Dynamic Title/About, CreateWindow Highlight, synchronized Page workspace dropdown, Save/Interface Manager and liquid-glass controls are active.")

-- ============================================================================
-- FLUENT-COMPATIBLE PUBLIC API (Thanh Duy Hub)
-- This layer reuses the existing window, sections and LiquidMotion controls.
-- It intentionally does not implement a Notify API; Window:Notify remains a no-op.
-- ============================================================================

uiWindow.Options = uiWindow.Options or {}
uiWindow.OptionTypes = uiWindow.OptionTypes or {}
uiWindow.Config = uiWindow.Config or {}

local function copyConfig(source)
    local result = {}
    if type(source) == "table" then
        for key, value in pairs(source) do
            result[key] = value
        end
    end
    return result
end

local function normalizeHexColor(value)
    if typeof(value) == "Color3" then
        return string.format("#%02X%02X%02X",
            math.floor(math.clamp(value.R, 0, 1) * 255 + 0.5),
            math.floor(math.clamp(value.G, 0, 1) * 255 + 0.5),
            math.floor(math.clamp(value.B, 0, 1) * 255 + 0.5))
    end
    if type(value) == "string" then
        local hex = value:gsub("^#", "")
        if #hex == 6 and hex:match("^%x%x%x%x%x%x$") then
            return "#" .. string.upper(hex)
        end
    end
    return nil
end

local function escapeRichText(value)
    value = tostring(value or "")
    value = value:gsub("&", "&amp;")
    value = value:gsub("<", "&lt;")
    value = value:gsub(">", "&gt;")
    value = value:gsub('"', "&quot;")
    value = value:gsub("'", "&apos;")
    return value
end

local titleText = "YOUR HUB NAME"
local titleHighlights = {}

local function renderRichTitle()
    local chunks = {}
    local cursor = 1
    local titleLength = #titleText
    while cursor <= titleLength do
        local bestStart, bestEnd, bestHighlight
        for _, highlight in ipairs(titleHighlights) do
            local startAt, endAt = string.find(titleText, highlight.Text, cursor, true)
            if startAt and (not bestStart or startAt < bestStart
                or (startAt == bestStart and (endAt - startAt) > (bestEnd - bestStart))) then
                bestStart, bestEnd, bestHighlight = startAt, endAt, highlight
            end
        end
        if not bestStart then
            chunks[#chunks + 1] = escapeRichText(string.sub(titleText, cursor))
            break
        end
        if bestStart > cursor then
            chunks[#chunks + 1] = escapeRichText(string.sub(titleText, cursor, bestStart - 1))
        end
        chunks[#chunks + 1] = '<font color="' .. bestHighlight.Color .. '">'
            .. escapeRichText(string.sub(titleText, bestStart, bestEnd)) .. "</font>"
        cursor = bestEnd + 1
    end
    local rendered = table.concat(chunks)
    if homeHeroTitleLabel and homeHeroTitleLabel.Parent then
        homeHeroTitleLabel.RichText = true
        homeHeroTitleLabel.Text = rendered
        local size = math.clamp(31 - math.max(0, #titleText - 18) * 0.42, 17, 31)
        homeHeroTitleLabel.TextSize = size
    end
    local labels = uiWindow.IdentityLabels
    if labels then
        local aboutTitle = labels.AboutTitle
        if aboutTitle and aboutTitle.Parent then
            aboutTitle.RichText = true
            aboutTitle.Text = rendered
            aboutTitle.TextSize = math.clamp(25 - math.max(0, #titleText - 13) * 0.58, 12, 25)
        end
        local subtitle = tostring(uiWindow.SubTitle or "")
        if labels.Tagline and labels.Tagline.Parent then
            labels.Tagline.Text = subtitle ~= "" and string.upper(subtitle) or "BEST SCRIPT IN 2026"
        end
        if labels.AboutSubtitle and labels.AboutSubtitle.Parent then
            labels.AboutSubtitle.Text = subtitle
            labels.AboutSubtitle.Visible = subtitle ~= ""
        end
        if labels.ClosePrompt and labels.ClosePrompt.Parent then
            labels.ClosePrompt.Text = (titleText ~= "" and titleText or "This hub")
                .. " will close for this session."
        end
    end
end

local function iconGlyph(icon)
    if icon == nil then return nil end
    local key = string.lower(tostring(icon))
    local known = {
        home = "H", house = "H", settings = "S", gear = "S", sliders = "☷",
        user = "U", users = "U", info = "i", star = "*", crown = "♛",
        sword = "⚔", shield = "+", globe = "◎", search = "?", bookmark = "+",
    }
    if known[key] then return known[key] end
    if #key <= 4 then return tostring(icon) end
    return "•"
end

local function refreshNavigationLayout()
    local visibleTabs = {}
    for _, tab in ipairs(uiWindow.Tabs) do
        if tab.Nav and tab.Nav.Visible then visibleTabs[#visibleTabs + 1] = tab end
    end
    local count = #visibleTabs
    if count == 0 then return end
    local available = math.max(180, header.AbsoluteSize.X - 288)
    local desired = math.clamp(tonumber(uiWindow.Config.TabWidth) or 68, 48, 160)
    local spacing = 7
    local calculated = math.floor((available - spacing * math.max(0, count - 1)) / count)
    local width = math.max(48, math.min(desired, calculated))
    for _, tab in ipairs(visibleTabs) do
        if tab.Nav and tab.Nav.Parent then
            tab.Nav.Size = UDim2.fromOffset(width, 31)
            if tab.NavText then
                tab.NavText.TextTruncate = Enum.TextTruncate.AtEnd
                tab.NavText.TextWrapped = false
                tab.NavText.TextSize = width < 74 and 8 or (width < 96 and 9 or 10)
            end
        end
    end
    local used = count * width + spacing * math.max(0, count - 1)
    navHolder.Size = UDim2.fromOffset(used, 36)
    navBackdrop.Size = UDim2.fromOffset(used + 10, 36)
    if uiWindow.ActiveTab then
        uiWindow:MoveIndicator(uiWindow.ActiveTab, true)
    end
end

function Window:SetTitle(value)
    titleText = tostring(value or "")
    titleHighlights = {}
    self.Title = titleText

    local highlightText = tostring(self.Highlight or "")
    if highlightText ~= "" then
        local highlightColor = normalizeHexColor(self.HighlightColor or Color3.fromRGB(235, 35, 53))
        if highlightColor and string.find(titleText, highlightText, 1, true) then
            titleHighlights[#titleHighlights + 1] = {Text = highlightText, Color = highlightColor}
        else
            warn("[Thanhduy Hub API] Highlight text was not found in Title or HighlightColor is invalid.")
        end
    end

    renderRichTitle()
    return true
end

function Window:SetSubTitle(value)
    self.SubTitle = tostring(value or "")
    renderRichTitle()
    return true
end

function Window:LocalTextColor(text, color)
    text = tostring(text or "")
    if text == "" or not string.find(titleText, text, 1, true) then
        return false, "The requested text was not found in the current title."
    end
    local hex = normalizeHexColor(color)
    if not hex then
        return false, "Color must be a Color3 value or a six-digit hex string."
    end
    titleHighlights[#titleHighlights + 1] = {Text = text, Color = hex}
    renderRichTitle()
    return true
end

function Window:ClearLocalTextColors()
    table.clear(titleHighlights)
    self.Highlight = nil
    self.HighlightColor = nil
    renderRichTitle()
    return true
end

-- Startup lock: right after the script is executed the hub must sit on Home. Scripts commonly end with
-- Window:SelectTab(1) (Fluent habit) which would jump to the first Page workspace, so until the first real
-- pointer input (or 4 s) every non-Home navigation request is parked in uiWindow.PendingStartupTab.
uiWindow.BootLock = true
function uiWindow:UnlockStartup()
    if not self.BootLock then return end
    self.BootLock = false
end
task.delay(4, function() uiWindow:UnlockStartup() end)
track(UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        uiWindow:UnlockStartup()
    end
end))

local originalSelectTab = Window.SelectTab
function Window:SelectTab(id, ...)
    if self.BootLock then
        local isHome = type(id) == "string" and string.lower(id) == "home"
        if not isHome then
            self.PendingStartupTab = id
            local home = self.TabMap and self.TabMap.Home
            if home and self.ActiveTab ~= home then return originalSelectTab(self, "Home", true) end
            return home
        end
    end
    if type(id) == "number" then
        -- Numeric indexes follow the Fluent-created AddTab sequence when one
        -- exists; the original Home/Page/About tabs remain addressable by id.
        local customTabs = self.FluentTabs
        local hasCustomTabs = type(customTabs) == "table" and #customTabs > 0
        local indexed = hasCustomTabs and customTabs[id] or (not hasCustomTabs and self.Tabs[id])
        if not indexed then return nil end
        if indexed.IsPageWorkspace then return openPageCategory(indexed.Id) end
        id = indexed.Id
    elseif type(id) == "table" then
        if id.IsPageWorkspace then return openPageCategory(id.Id) end
        id = id.Id or id.Name
    elseif type(id) == "string" and self.PageWorkspaces and self.PageWorkspaces[id] then
        return openPageCategory(id)
    end
    return originalSelectTab(self, id, ...)
end

-- Tab creation is locked: Home / Page / About are built once by the hub itself. Whatever API creates a tab
-- (AddTab, CreateTab, the managers' Window targets) the tab is created INSIDE the Page tab, never anywhere else.
function Window:GetPage()
    return self.PageApi
end
function Window:AddTab(config)
    return self.PageApi:AddTab(config)
end
function Window:CreateTab(config)
    return self.PageApi:AddTab(config)
end

function Window:OpenWorkspace(id)
    if self.BootLock then
        self.PendingStartupTab = id
        return false, "Startup lock: the hub stays on Home until first input."
    end
    local targetId = id
    if type(id) == "table" then
        targetId = id.Id
    elseif type(id) == "number" then
        local entry = self.PageTabs and self.PageTabs[id]
        targetId = entry and entry.Id or nil
    end
    if targetId ~= nil and categorySections[tostring(targetId)] and openPageCategory then
        openPageCategory(tostring(targetId))
        return true
    end
    return false, "Workspace not found."
end

;(function()
    local RESERVED = {home = true, page = true, about = true}
    local HOME_SLOTS = 4
    local ROTATE_SECONDS = 300 -- Home re-checks its four tabs every 5 minutes
    local TIMEOUT_SECONDS = 600 -- a tab taken off Home rests this long before it can come back
    local rng = Random.new()
    local pool, poolById = {}, {}
    local homeShown, timeoutUntil = {}, {}
    local pageApi = {Window = uiWindow}
    uiWindow.PageApi = pageApi
    uiWindow.PageTabs = pool
    uiWindow.PageWorkspaces = {}

    local function addPoolEntry(entry)
        table.insert(pool, entry)
        poolById[entry.Id] = entry
    end
    -- ---- Home: the four cards are slots that show tabs taken from the Page pool ----
    local function bindHomeCard(slot, entry)
        local card = uiWindow.HomeCards[slot]
        if not card or not card.Button.Parent then return end
        card:SetVisible(true)
        card.Config.Id = entry.Id
        card.Config.Name = entry.Name
        card:SetText(entry.Name)
        card:SetDescription(entry.HomeDescription or entry.Description)
        local box = card.Button:FindFirstChild("IconGlyph")
        if box then
            for _, child in ipairs(box:GetChildren()) do
                if not child:IsA("UICorner") and not child:IsA("UIGradient") then child:Destroy() end
            end
            local kind = entry.IconKind or tostring(entry.Icon or "*")
            if not drawVectorIcon(box, kind, 29, PALETTE.IconText) then
                makeLabel(box, tostring(entry.Icon or "*"), 15, {
                    Name = "IconLabel",
                    Size = UDim2.fromScale(1, 1),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    Font = Enum.Font.GothamBold,
                    TextColor3 = PALETTE.IconText,
                    ZIndex = 12,
                })
            end
        end
    end
    -- Slots are RESERVED the moment a change is requested (homeShown), the visual bind is deferred and batched.
    -- (Stage 16.33 only wrote homeShown inside the delayed frost pulse, so two tabs declared back-to-back both
    -- picked slot 1 and Home showed one card instead of two.)
    local pendingHome, homeFlushQueued = {}, false
    local function applyHomeChanges(changes)
        if #changes == 0 then return end
        for _, change in ipairs(changes) do
            homeShown[change.Slot] = change.Entry.Id
            pendingHome[change.Slot] = change.Entry
        end
        if homeFlushQueued then return end
        homeFlushQueued = true
        task.defer(function()
            homeFlushQueued = false
            if Destroyed then return end
            local batch = pendingHome
            pendingHome = {}
            local function run()
                for slot = 1, HOME_SLOTS do
                    if batch[slot] then bindHomeCard(slot, batch[slot]) end
                end
            end
            if uiWindow.Visible and uiWindow.ActiveTab == homeTab then
                uiWindow:GlassPulse(0.5, run) -- same frost flash as a tab switch, once per batch
            else
                run()
            end
        end)
    end
    local function shownSet()
        local set = {}
        for slot = 1, HOME_SLOTS do
            if homeShown[slot] then set[homeShown[slot]] = true end
        end
        return set
    end
    -- Check the current tabs, then change a random number of random slots after the 5 minute interval.
    local function rotateHome()
        if Destroyed or #pool <= HOME_SLOTS then return end
        local now = os.time()
        local changes = {}
        local set = shownSet()
        for slot = 1, HOME_SLOTS do -- a slot whose tab no longer exists must be refilled first
            if not homeShown[slot] or not poolById[homeShown[slot]] then
                homeShown[slot] = nil
            end
        end
        local candidates = {}
        for _, entry in ipairs(pool) do
            if not set[entry.Id] and (timeoutUntil[entry.Id] or 0) <= now then
                table.insert(candidates, entry)
            end
        end
        if #candidates == 0 then
            -- Everything not on Home is still resting: release the one that rested longest so rotation never stalls.
            local oldest
            for _, entry in ipairs(pool) do
                if not set[entry.Id] and (not oldest or (timeoutUntil[entry.Id] or 0) < (timeoutUntil[oldest.Id] or 0)) then
                    oldest = entry
                end
            end
            if oldest then table.insert(candidates, oldest) end
        end
        if #candidates == 0 then return end
        local slots = {}
        for slot = 1, HOME_SLOTS do table.insert(slots, slot) end
        for index = #slots, 2, -1 do -- shuffle the slots
            local swap = rng:NextInteger(1, index)
            slots[index], slots[swap] = slots[swap], slots[index]
        end
        local count = rng:NextInteger(1, math.min(#candidates, HOME_SLOTS))
        for k = 1, count do
            local slot = slots[k]
            local pick = table.remove(candidates, rng:NextInteger(1, #candidates))
            local old = homeShown[slot]
            if old then timeoutUntil[old] = now + TIMEOUT_SECONDS end
            table.insert(changes, {Slot = slot, Entry = pick})
        end
        applyHomeChanges(changes)
    end
    task.spawn(function()
        while not Destroyed do
            task.wait(ROTATE_SECONDS)
            if Destroyed then break end
            local ok, err = pcall(rotateHome)
            if not ok then warn("[Thanhduy Hub] Home rotation failed: " .. tostring(err)) end
        end
    end)

    -- ---- Page API: the only place where a tab can be created ----
    function pageApi:AddTab(config)
        config = copyConfig(config)
        local title = tostring(config.Title or config.Name or ("Tab " .. tostring(#pool + 1)))
        local id = tostring(config.Id or title)
        if RESERVED[string.lower(id)] or RESERVED[string.lower(title)] then
            error("Thanh Duy Hub: '" .. title .. "' is a reserved high-tier tab. API tabs can only be created inside the Page tab, with another name.", 2)
        end
        if poolById[id] then error("Duplicate Thanh Duy Hub Page tab: " .. id, 2) end
        local upper = string.upper(title)
        local description = tostring(config.Description or config.Content or "Custom pageTabObject")
        local glyph = iconGlyph(config.Icon)

        local host = new("Frame", {
            Name = id .. "PageTabWorkspace",
            Position = UDim2.fromOffset(16, 122),
            Size = UDim2.new(1, -32, 1, -136),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = false,
            Visible = false,
            ZIndex = 7,
        }, pageTab.Page)
        local hostScale = new("UIScale", {Scale = 1}, host)
        local pageTabObject = setmetatable({
            Window = uiWindow, Name = title, Title = title, Id = id, Config = config,
            Page = pageTab.Page, Sections = {}, AnimatedItems = {}, Order = 0,
            MotionSystem = LiquidMotion, IsPageWorkspace = true,
        }, Tab)
        -- One scrollable section holds every control added to this tab (the shortcut section of a normal Tab).
        function pageTabObject:_GetShortcutSection()
            if not self.ShortcutSection or not self.ShortcutSection.Frame.Parent then
                self.ShortcutSection = Tab.CreateSection(self, upper, {
                    Parent = host,
                    Position = UDim2.fromOffset(0, 0),
                    Size = UDim2.fromScale(1, 1),
                    Gap = 8,
                    Scrollable = true,
                })
            end
            return self.ShortcutSection
        end
        function pageTabObject:AddSection(sectionTitle)
            local section = self:_GetShortcutSection()
            if sectionTitle and sectionTitle ~= "" then section:CreateLabel(string.upper(tostring(sectionTitle))) end
            return section
        end
        pageTabObject:_GetShortcutSection()

        categorySections[id] = {
            Section = {Frame = host, Scale = hostScale, AnimatedItems = pageTabObject.AnimatedItems, Sections = pageTabObject.Sections, MotionSystem = LiquidMotion},
            Title = upper,
            Subtitle = description,
        }
        uiWindow.PageWorkspaces[id] = pageTabObject
        uiWindow.FluentTabs = uiWindow.FluentTabs or {}
        table.insert(uiWindow.FluentTabs, pageTabObject)
        pageTabObject.FluentIndex = #uiWindow.FluentTabs

        addPoolEntry({Id = id, Name = upper, Description = description, HomeDescription = description, Icon = glyph, IconKind = config.IconKind})
        if uiWindow.CategoryChoices[1] and uiWindow.CategoryChoices[1].Id == "__none" then
            table.remove(uiWindow.CategoryChoices, 1)
        end
        table.insert(uiWindow.CategoryChoices, {Name = upper, Description = string.upper(description), Id = id, IconKind = config.IconKind or "sliders"})
        if categoryDropdownApi and categoryDropdownApi.SetValues then
            categoryDropdownApi:SetValues(uiWindow.CategoryChoices)
            if uiWindow.SyncCategoryDropdown then
                uiWindow:SyncCategoryDropdown(selectedCategory)
            end
        end
        moduleGrid:CreateButton({
            Name = upper,
            Description = description,
            Icon = glyph or "*",
            IconKind = config.IconKind,
            Id = id,
            Height = 122,
            TitleSize = 12,
            DescriptionSize = 9,
            Badge = "HIGH TIER",
            Callback = function(api)
                openPageCategory(id, api and api.Button)
            end,
        })
        for slot = 1, HOME_SLOTS do -- Home takes the declared tab straight away while it has a free slot
            if not homeShown[slot] then
                applyHomeChanges({{Slot = slot, Entry = poolById[id]}})
                break
            end
        end
        uiWindow.PageSubtitleText = "CHOOSE ONE OF " .. tostring(#pool) .. " PRIMARY CATEGORIES"
        if moduleGrid.Frame.Visible then pageSubtitle.Text = uiWindow.PageSubtitleText end
        return pageTabObject
    end
end)()

function Tab:AddSection(title, config)
    return self:CreateSection(title, config)
end

local function normalizeFluentControlConfig(id, config)
    if type(id) == "table" then
        config = id
        id = nil
    end
    config = copyConfig(config)
    if config.Name == nil then config.Name = config.Title end
    local optionId = id or config.Id or config.Name or config.Title
    if optionId ~= nil then optionId = tostring(optionId) end
    if config.Id == nil and optionId then config.Id = optionId end
    return optionId, config
end

local function registerOption(tab, optionId, optionType, control)
    if optionId and optionId ~= "" then
        local options = tab.Window.Options
        if options[optionId] and options[optionId] ~= control then
            error("Duplicate Thanh Duy Hub option id: " .. optionId, 3)
        end
        options[optionId] = control
        tab.Window.OptionTypes[optionId] = optionType
        control.OptionName = optionId
        control.OptionType = optionType
        control.Type = optionType
        if type(control.Set) == "function" and type(control.SetValue) ~= "function" then
            control.SetValue = function(self, nextValue, ...) return self:Set(nextValue, ...) end
        end
    end
    return control
end

function Tab:AddButton(config)
    local _, normalized = normalizeFluentControlConfig(nil, config)
    return self:CreateButton(normalized)
end

function Tab:AddToggle(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    local control = self:CreateToggle(normalized)
    return registerOption(self, optionId, "Toggle", control)
end

function Tab:AddSlider(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    if normalized.Decimals == nil and normalized.Rounding ~= nil then
        normalized.Decimals = tonumber(normalized.Rounding) or 0
    end
    local control = self:CreateSlider(normalized)
    return registerOption(self, optionId, "Slider", control)
end

function Tab:AddDropdown(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    if normalized.Multi == true then
        error("Thanh Duy Hub Dropdown currently supports single selection only (Multi=false).", 2)
    end
    local values = normalized.Values or normalized.Choices or normalized.Options
    if normalized.Choices == nil and values ~= nil then normalized.Choices = values end
    if type(normalized.Default) == "number" and type(values) == "table" then
        local entry = values[normalized.Default]
        if type(entry) == "table" then
            normalized.Default = entry.Id or entry.Name or entry.Title
        elseif entry ~= nil then
            normalized.Default = entry
        end
    end
    local control = self:CreateDropdown(normalized)
    return registerOption(self, optionId, "Dropdown", control)
end

function Tab:AddParagraph(config)
    local _, normalized = normalizeFluentControlConfig(nil, config)
    return self:CreateParagraph(normalized)
end

function Tab:AddLabel(value)
    return self:CreateLabel(value)
end

-- Input = editable TextBox + draggable green Liquid Glass confirmation button.
-- The confirm button is free-positioned inside its row so Window:EnableDrag can
-- clamp it to that row; the press/bounce effect is supplied by shared LiquidMotion.
function Section:CreateInput(config)
    config = config or {}
    self.Order += 1
    local height = math.max(78, tonumber(config.Height) or 82)
    local wrapper = new("Frame", {
        Name = "LiquidGlassInput_" .. tostring(self.Order),
        Size = UDim2.new(1, 0, 0, height),
        BackgroundColor3 = PALETTE.Surface,
        BackgroundTransparency = 0.035,
        BorderSizePixel = 0,
        LayoutOrder = self.Order,
        ZIndex = 9,
    }, self.Body)
    corner(wrapper, 13)
    gradient(wrapper, PALETTE.CardStart, PALETTE.CardEnd, 0)
    outline(wrapper, Color3.fromRGB(78, 214, 142), 0.58, 1)
    table.insert(self.Tab.AnimatedItems, wrapper)
    table.insert(self.AnimatedItems, wrapper)

    local titleLabel = makeLabel(wrapper, tostring(config.Name or config.Title or "Input"), 10, {
        Position = UDim2.fromOffset(10, 6),
        Size = UDim2.new(1, -20, 0, 14),
        Font = Enum.Font.GothamBold,
        TextColor3 = PALETTE.Text,
        ZIndex = 10,
    })
    local descriptionText = tostring(config.Description or "Type a value, then press the green check button.")
    local description = makeLabel(wrapper, descriptionText, 8, {
        Position = UDim2.fromOffset(10, 21),
        Size = UDim2.new(1, -20, 0, 12),
        Font = Enum.Font.Gotham,
        TextColor3 = PALETTE.TextSecondary,
        ZIndex = 10,
    })
    local inputRow = new("Frame", {
        Name = "InputRow",
        Position = UDim2.new(0, 8, 1, -39),
        Size = UDim2.new(1, -16, 0, 32),
        BackgroundColor3 = Color3.fromRGB(14, 22, 20),
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        ZIndex = 11,
        Active = true,
    }, wrapper)
    corner(inputRow, 10)
    outline(inputRow, Color3.fromRGB(72, 181, 125), 0.70, 1)

    local textBox = new("TextBox", {
        Name = "TextInput",
        Position = UDim2.fromOffset(8, 2),
        Size = UDim2.new(1, -54, 1, -4),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Text = tostring(config.Default == nil and "" or config.Default),
        PlaceholderText = tostring(config.Placeholder or "Type here..."),
        PlaceholderColor3 = Color3.fromRGB(147, 168, 157),
        TextColor3 = Color3.fromRGB(238, 255, 245),
        TextSize = 10,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = false,
        MultiLine = false,
        ZIndex = 12,
    }, inputRow)

    local confirmButton = new("ImageButton", {
        Name = "LiquidGlassConfirm",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -3, 0.5, 0),
        Size = UDim2.fromOffset(35, 27),
        BackgroundColor3 = Color3.fromRGB(35, 145, 91),
        BackgroundTransparency = 0.10,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Active = true,
        Selectable = true,
        ZIndex = 14,
    }, inputRow)
    corner(confirmButton, 9)
    local confirmStroke = outline(confirmButton, Color3.fromRGB(148, 255, 197), 0.22, 1.1)
    gradientStops(confirmButton, {
        Color3.fromRGB(113, 255, 174),
        Color3.fromRGB(40, 190, 116),
        Color3.fromRGB(18, 104, 70),
    }, 90)
    local glassSheen = new("Frame", {
        Name = "ConfirmGlassSheen",
        Position = UDim2.fromOffset(3, 2),
        Size = UDim2.new(1, -6, 0, 6),
        BackgroundColor3 = Color3.fromRGB(238, 255, 246),
        BackgroundTransparency = 0.52,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 15,
    }, confirmButton)
    corner(glassSheen, 5)
    local checkLabel = makeLabel(confirmButton, "v", 16, {
        Name = "ConfirmGlyph",
        Size = UDim2.fromScale(1, 1),
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextColor3 = Color3.fromRGB(244, 255, 248),
        TextStrokeColor3 = Color3.fromRGB(4, 60, 34),
        TextStrokeTransparency = 0.28,
        Active = false,
        ZIndex = 16,
    })

    local buttonScale = new("UIScale", {Scale = 1}, confirmButton)
    local pressMotion = LiquidMotion.AttachControl(confirmButton, buttonScale, {PressScale = 0.92})
    local dragHandle = self.Tab.Window:EnableDrag(confirmButton, {
        Target = confirmButton,
        Axis = "x",
        LongPress = 0.14,
        Deadzone = 5,
        Snap = 2,
    })

    local enabled = true
    local value = textBox.Text
    local callback = config.Callback or config.OnSubmit
    local api = {
        Instance = wrapper,
        Frame = wrapper,
        TextBox = textBox,
        Input = textBox,
        ConfirmButton = confirmButton,
        Checkmark = checkLabel,
        Description = description,
        Title = titleLabel,
        Motion = pressMotion,
        Drag = dragHandle,
        MotionSystem = LiquidMotion,
        LiquidMotion = LiquidMotion,
        Config = config,
        Value = textBox.Text,
        Type = "Input",
    }

    function api:Get()
        return textBox.Text
    end
    function api:Set(nextValue, silent)
        value = tostring(nextValue == nil and "" or nextValue)
        api.Value = value
        textBox.Text = value
        if not silent and type(callback) == "function" then safeCall(callback, value) end
        return true
    end
    function api:SetValue(nextValue, silent)
        return self:Set(nextValue, silent)
    end
    function api:Confirm()
        if not enabled or not textBox.TextEditable then return false end
        value = textBox.Text
        api.Value = value
        if config.Numeric == true and value ~= "" and tonumber(value) == nil then
            tween(confirmButton, 0.10, {BackgroundColor3 = Color3.fromRGB(165, 52, 61)})
            task.delay(0.22, function()
                if confirmButton.Parent then
                    tween(confirmButton, 0.16, {BackgroundColor3 = Color3.fromRGB(35, 145, 91)})
                end
            end)
            return false
        end
        if value == "" and config.AllowEmpty ~= true then return false end
        if type(callback) == "function" then safeCall(callback, value) end
        if config.ClearOnSubmit == true then textBox.Text = ""; value = ""; api.Value = "" end
        tween(confirmStroke, 0.10, {Transparency = 0.04})
        task.delay(0.20, function()
            if confirmStroke and confirmStroke.Parent then
                tween(confirmStroke, 0.18, {Transparency = 0.22})
            end
        end)
        return true
    end
    function api:SetEnabled(state)
        enabled = state == true
        textBox.TextEditable = enabled
        textBox.TextTransparency = enabled and 0 or 0.48
        confirmButton.Active = enabled
        confirmButton.Selectable = enabled
        confirmButton.BackgroundTransparency = enabled and 0.10 or 0.55
        checkLabel.TextTransparency = enabled and 0 or 0.55
    end
    function api:Destroy()
        if dragHandle then dragHandle:Disconnect(); dragHandle = nil end
        if pressMotion then pressMotion:Destroy(); pressMotion = nil end
        if wrapper.Parent then wrapper:Destroy() end
    end

    textBox:GetPropertyChangedSignal("Text"):Connect(function()
        value = textBox.Text
        api.Value = value
    end)
    confirmButton.Activated:Connect(function()
        if confirmButton:GetAttribute("ThanhduyDragMoved") == true then
            confirmButton:SetAttribute("ThanhduyDragMoved", false)
            return
        end
        api:Confirm()
    end)
    textBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then api:Confirm() end
    end)
    wrapper.Destroying:Connect(function()
        if dragHandle then dragHandle:Disconnect(); dragHandle = nil end
        if pressMotion then pressMotion:Destroy(); pressMotion = nil end
    end)
    return api
end

function Tab:AddInput(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    local control = self:_GetShortcutSection("INPUTS"):CreateInput(normalized)
    return registerOption(self, optionId, "Input", control)
end

-- Fluent-style Keybind control. It uses the same card and LiquidMotion layer as other controls.
function Section:CreateKeybind(config)
    config = config or {}
    local initial = config.Default or Enum.KeyCode.RightShift
    if type(initial) == "string" then initial = Enum.KeyCode[initial] end
    if typeof(initial) ~= "EnumItem" or initial.EnumType ~= Enum.KeyCode then
        initial = Enum.KeyCode.RightShift
    end

    local card = self:_makeCard({
        Name = config.Name or config.Title or "Keybind",
        Description = config.Description or "Click the key field and press a keyboard key.",
        Icon = config.Icon or "K",
        Height = config.Height or 58,
        SuppressDefault = true,
        PressEffect = false,
    }, config.Height or 58)
    local keyChip = new("TextButton", {
        Name = "KeybindCapture",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -11, 0.5, 0),
        Size = UDim2.fromOffset(105, 30),
        BackgroundColor3 = PALETTE.Surface2,
        BackgroundTransparency = 0.04,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        Active = true,
        Selectable = true,
        ZIndex = 14,
    }, card.Button)
    corner(keyChip, 9)
    outline(keyChip, PALETTE.RedSoft, 0.28, 1)
    gradient(keyChip, PALETTE.CardStart, PALETTE.CardEnd, 90)
    local keyLabel = makeLabel(keyChip, initial.Name, 9, {
        Size = UDim2.fromScale(1, 1),
        Font = Enum.Font.GothamBold,
        TextColor3 = PALETTE.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = 15,
    })

    local keyCode = initial
    local ownerWindow = self.Tab.Window
    local mode = tostring(config.Mode or "Toggle")
    local listening = false
    local listeners = {}
    local captureConnection
    local api = {
        Instance = card.Instance,
        Button = card.Button,
        KeyButton = keyChip,
        KeyLabel = keyLabel,
        Card = card,
        Value = keyCode,
        Mode = mode,
        Type = "Keybind",
        MotionSystem = LiquidMotion,
    }

    local function stopCapture()
        listening = false
        if captureConnection then
            captureConnection:Disconnect()
            captureConnection = nil
        end
        if keyChip.Parent then
            keyLabel.Text = keyCode.Name
            keyChip.BackgroundColor3 = PALETTE.Surface2
        end
    end

    local function notifyChanged()
        safeCall(config.Callback, keyCode, mode)
        for _, listener in ipairs(listeners) do
            safeCall(listener, keyCode, mode)
        end
    end

    function api:SetValue(nextKey, nextMode, silent)
        if type(nextKey) == "string" then nextKey = Enum.KeyCode[nextKey] end
        if typeof(nextKey) ~= "EnumItem" or nextKey.EnumType ~= Enum.KeyCode then
            return false, "Keybind value must be an Enum.KeyCode or its name."
        end
        keyCode = nextKey
        api.Value = keyCode
        if nextMode ~= nil then
            mode = tostring(nextMode)
            api.Mode = mode
        end
        if config.AffectsToggleKey == true then
            ownerWindow:SetToggleKey(keyCode)
        end
        stopCapture()
        if not silent then notifyChanged() end
        return true
    end
    function api:Set(nextKey, nextMode, silent)
        return self:SetValue(nextKey, nextMode, silent)
    end
    function api:Get()
        return keyCode
    end
    function api:OnChanged(callback)
        if type(callback) ~= "function" then return nil end
        table.insert(listeners, callback)
        local active = true
        return {
            Disconnect = function()
                if not active then return end
                active = false
                for index, listener in ipairs(listeners) do
                    if listener == callback then table.remove(listeners, index); break end
                end
            end,
        }
    end
    function api:Destroy()
        stopCapture()
        table.clear(listeners)
        if card.Instance and card.Instance.Parent then card.Instance:Destroy() end
    end

    keyChip.Activated:Connect(function()
        if listening then stopCapture(); return end
        listening = true
        keyLabel.Text = "PRESS KEY"
        keyChip.BackgroundColor3 = Color3.fromRGB(80, 38, 50)
        captureConnection = UserInputService.InputBegan:Connect(function(input)
            if not listening or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
            if input.KeyCode == Enum.KeyCode.Unknown then return end
            if input.KeyCode == Enum.KeyCode.Escape then stopCapture(); return end
            api:SetValue(input.KeyCode, mode, false)
        end)
        track(captureConnection)
    end)
    card.Instance.Destroying:Connect(stopCapture)
    if config.AffectsToggleKey == true then self.Tab.Window:SetToggleKey(keyCode) end
    return api
end

-- Fluent Section API: Manager controls live in a dedicated Section, not in a shortcut section.
function Section:AddButton(config)
    local _, normalized = normalizeFluentControlConfig(nil, config)
    return self:CreateButton(normalized)
end
function Section:AddParagraph(config)
    local _, normalized = normalizeFluentControlConfig(nil, config)
    return self:CreateParagraph(normalized)
end
function Section:AddLabel(value)
    return self:CreateLabel(value)
end
function Section:AddInput(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    local control = self:CreateInput(normalized)
    return registerOption(self.Tab, optionId, "Input", control)
end
function Section:AddToggle(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    return registerOption(self.Tab, optionId, "Toggle", self:CreateToggle(normalized))
end
function Section:AddSlider(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    if normalized.Decimals == nil and normalized.Rounding ~= nil then normalized.Decimals = tonumber(normalized.Rounding) or 0 end
    return registerOption(self.Tab, optionId, "Slider", self:CreateSlider(normalized))
end
function Section:AddDropdown(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    if normalized.Values ~= nil and normalized.Choices == nil then normalized.Choices = normalized.Values end
    if normalized.Multi == true then error("Thanh Duy Hub Dropdown currently supports single selection only (Multi=false).", 2) end
    if type(normalized.Default) == "number" and type(normalized.Values or normalized.Choices) == "table" then
        local values = normalized.Values or normalized.Choices
        local selected = values[normalized.Default]
        if type(selected) == "table" then normalized.Default = selected.Id or selected.Name or selected.Title
        elseif selected ~= nil then normalized.Default = selected end
    end
    return registerOption(self.Tab, optionId, "Dropdown", self:CreateDropdown(normalized))
end
function Section:AddKeybind(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    return registerOption(self.Tab, optionId, "Keybind", self:CreateKeybind(normalized))
end

function Tab:AddKeybind(id, config)
    local optionId, normalized = normalizeFluentControlConfig(id, config)
    local control = self:_GetShortcutSection("KEYBINDS"):CreateKeybind(normalized)
    return registerOption(self, optionId, "Keybind", control)
end

-- Resolve Window/Tab references just as the Fluent managers accept either a
-- window-like object or a tab for their interface/configuration builders.
local Thanhduy
local function resolveTab(target, createSettings)
    if target == nil then target = uiWindow end
    if target == uiWindow or target == Thanhduy then
        local settings = uiWindow:GetTab("Settings") or uiWindow:GetTab("settings")
        if settings then return settings end
        if createSettings then
            return uiWindow:AddTab({Title = "Settings", Id = "Settings", Icon = "settings"})
        end
        return nil
    end
    if type(target) == "table" and target.Page and target.Window == uiWindow then
        return target
    end
    if type(target) == "table" and target.Window == uiWindow and target.Id then
        return target
    end
    if type(target) == "table" and target.Window == uiWindow and target.Tab then
        return target.Tab
    end
    if type(target) == "table" and target.Window and target.Window == uiWindow then
        return target
    end
    return nil
end

local function sanitizeFolderName(value, fallback)
    local name = tostring(value or fallback or "ThanhduyHub")
    name = name:gsub("[\\/:*?\"<>|]", "_"):gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" or name == "." or name == ".." then name = fallback or "ThanhduyHub" end
    return name
end

local function sanitizeFolderPath(value, fallback)
    local raw = tostring(value or fallback or "ThanhduyHub"):gsub("\\", "/")
    local parts = {}
    for part in raw:gmatch("[^/]+") do
        part = part:gsub("[\\:*?\"<>|]", "_"):gsub("^%s+", ""):gsub("%s+$", "")
        if part ~= "" and part ~= "." and part ~= ".." then
            parts[#parts + 1] = part
        end
    end
    if #parts == 0 then return fallback or "ThanhduyHub" end
    return table.concat(parts, "/")
end

local function safeEnsureFolder(path)
    if type(makefolder) ~= "function" then
        return false, "Executor does not expose makefolder/isfolder."
    end
    local normalized = tostring(path or ""):gsub("\\", "/")
    local currentParts = {}
    for part in normalized:gmatch("[^/]+") do
        if part == "." or part == ".." then
            return false, "Unsafe folder path segment."
        end
        currentParts[#currentParts + 1] = part
        local currentPath = table.concat(currentParts, "/")
        local exists = false
        if type(isfolder) == "function" then
            local existsOk, result = pcall(isfolder, currentPath)
            exists = existsOk and result == true
        end
        if not exists then
            local ok, err = pcall(makefolder, currentPath)
            if not ok then
                if type(isfolder) == "function" then
                    local existsOk, result = pcall(isfolder, currentPath)
                    if existsOk and result == true then
                        -- A concurrent call created this directory; continue safely.
                    else
                        return false, tostring(err)
                    end
                else
                    return false, tostring(err)
                end
            end
        end
    end
    if #currentParts == 0 then return false, "Folder path is empty." end
    return true
end

local function safeWriteFile(path, contents)
    if type(writefile) ~= "function" then
        return false, "Executor does not expose writefile; settings cannot be persisted here."
    end
    local ok, err = pcall(writefile, path, contents)
    if not ok then return false, tostring(err) end
    return true
end

local function safeReadFile(path)
    if type(readfile) ~= "function" then
        return nil, "Executor does not expose readfile."
    end
    if type(isfile) == "function" then
        local ok, exists = pcall(isfile, path)
        if not ok or not exists then return nil, "File not found: " .. path end
    end
    local ok, result = pcall(readfile, path)
    if not ok then return nil, tostring(result) end
    if type(result) ~= "string" then return nil, "File content was not text." end
    return result
end

local SaveManager = {
    Library = nil,
    Options = uiWindow.Options,
    Folder = "FluentSettings",
    Ignore = {},
    AutoloadConfig = nil,
    ConfigSection = nil,
    ConfigControls = nil,
}

SaveManager.Parser = {
    Toggle = {
        Save = function(idx, object)
            return {type = "Toggle", idx = idx, value = object.Value == true}
        end,
        Load = function(idx, data)
            local option = SaveManager.Options and SaveManager.Options[idx]
            if option and type(option.SetValue) == "function" then
                option:SetValue(data.value, true)
            end
        end,
    },
    Slider = {
        Save = function(idx, object)
            return {type = "Slider", idx = idx, value = tostring(object.Value)}
        end,
        Load = function(idx, data)
            local option = SaveManager.Options and SaveManager.Options[idx]
            if option and type(option.SetValue) == "function" then
                option:SetValue(data.value, true)
            end
        end,
    },
    Dropdown = {
        Save = function(idx, object)
            return {type = "Dropdown", idx = idx, value = object.Value, mutli = object.Multi == true}
        end,
        Load = function(idx, data)
            local option = SaveManager.Options and SaveManager.Options[idx]
            if option and type(option.SetValue) == "function" then
                option:SetValue(data.value, true)
            end
        end,
    },
    Colorpicker = {
        Save = function(idx, object)
            return {
                type = "Colorpicker",
                idx = idx,
                value = object.Value:ToHex(),
                transparency = object.Transparency,
            }
        end,
        Load = function(idx, data)
            local option = SaveManager.Options and SaveManager.Options[idx]
            if option and type(option.SetValueRGB) == "function" and type(data.value) == "string" then
                option:SetValueRGB(Color3.fromHex(data.value), data.transparency)
            end
        end,
    },
    Keybind = {
        Save = function(idx, object)
            local key = object.Value
            if typeof(key) == "EnumItem" and key.EnumType == Enum.KeyCode then
                key = key.Name
            end
            return {type = "Keybind", idx = idx, mode = object.Mode, key = tostring(key)}
        end,
        Load = function(idx, data)
            local option = SaveManager.Options and SaveManager.Options[idx]
            local key = type(data.key) == "string" and Enum.KeyCode[data.key] or data.key
            if option and key and type(option.SetValue) == "function" then
                option:SetValue(key, data.mode, true)
            end
        end,
    },
    Input = {
        Save = function(idx, object)
            return {type = "Input", idx = idx, text = tostring(object.Value or "")}
        end,
        Load = function(idx, data)
            local option = SaveManager.Options and SaveManager.Options[idx]
            if option and type(data.text) == "string" and type(option.SetValue) == "function" then
                option:SetValue(data.text, true)
            end
        end,
    },
}

function SaveManager:SetIgnoreIndexes(list)
    if type(list) ~= "table" then return self end
    for key, value in next, list do
        if type(key) == "number" then
            self.Ignore[tostring(value)] = true
        elseif value == true then
            self.Ignore[tostring(key)] = true
        end
    end
    return self
end

function SaveManager:SetFolder(folder)
    self.Folder = sanitizeFolderPath(folder, "FluentSettings")
    return self:BuildFolderTree()
end

function SaveManager:BuildFolderTree()
    local ok, err = safeEnsureFolder(self.Folder)
    if not ok then return false, err end
    return safeEnsureFolder(self.Folder .. "/settings")
end

function SaveManager:SetLibrary(library)
    self.Library = library
    if type(library) == "table" then
        self.Options = library.Options
            or (type(library.Window) == "table" and library.Window.Options)
            or uiWindow.Options
    else
        self.Options = uiWindow.Options
    end
    return true
end

function SaveManager:_getOptions()
    if type(self.Options) == "table" then return self.Options end
    return uiWindow.Options
end

function SaveManager:_configPath(name)
    local safeName = sanitizeFolderName(name, "")
    if safeName == "" then return nil, "no config file is selected" end
    return self.Folder .. "/settings/" .. safeName .. ".json"
end

function SaveManager:Save(name)
    if name == nil or tostring(name):gsub("%s", "") == "" then
        return false, "no config file is selected"
    end
    local folderOk, folderError = self:BuildFolderTree()
    if not folderOk then return false, folderError end
    local fullPath, pathError = self:_configPath(name)
    if not fullPath then return false, pathError end

    local data = {objects = {}}
    for idx, option in next, self:_getOptions() do
        local optionType = type(option) == "table" and option.Type or nil
        local parser = optionType and self.Parser[optionType]
        if parser and not self.Ignore[tostring(idx)] then
            local ok, record = pcall(parser.Save, tostring(idx), option)
            if not ok then
                return false, "failed to serialize option " .. tostring(idx) .. ": " .. tostring(record)
            end
            table.insert(data.objects, record)
        end
    end

    local encodeOk, encoded = pcall(HttpService.JSONEncode, HttpService, data)
    if not encodeOk then return false, "failed to encode data: " .. tostring(encoded) end
    local writeOk, writeError = safeWriteFile(fullPath, encoded)
    if not writeOk then return false, writeError end
    return true
end

function SaveManager:Load(name)
    if name == nil or tostring(name):gsub("%s", "") == "" then
        return false, "no config file is selected"
    end
    local fullPath, pathError = self:_configPath(name)
    if not fullPath then return false, pathError end
    local fileText, readError = safeReadFile(fullPath)
    if not fileText then return false, "invalid file: " .. tostring(readError) end

    local decodeOk, decoded = pcall(HttpService.JSONDecode, HttpService, fileText)
    if not decodeOk or type(decoded) ~= "table" or type(decoded.objects) ~= "table" then
        return false, "decode error"
    end

    for _, record in next, decoded.objects do
        if type(record) == "table" and type(record.type) == "string" then
            local parser = self.Parser[record.type]
            if parser then
                local idx = tostring(record.idx or "")
                task.spawn(function()
                    local ok, err = pcall(parser.Load, idx, record)
                    if not ok then
                        warn("[Thanhduy SaveManager] Failed to load option " .. idx .. ": " .. tostring(err))
                    end
                end)
            end
        end
    end
    return true
end

function SaveManager:IgnoreThemeSettings()
    self:SetIgnoreIndexes({
        "InterfaceTheme", "AcrylicToggle", "TransparentToggle", "MenuKeybind",
    })
    return self
end

function SaveManager:RefreshConfigList()
    local ok, files = pcall(function()
        if type(listfiles) ~= "function" then error("Executor does not expose listfiles.") end
        return listfiles(self.Folder .. "/settings")
    end)
    local out = {}
    if not ok or type(files) ~= "table" then
        self.ConfigList = out
        return out, tostring(files)
    end
    for _, file in ipairs(files) do
        local name = tostring(file):match("([^/\\]+)%.json$")
        if name and name ~= "options" then
            out[#out + 1] = name
        end
    end
    table.sort(out)
    self.ConfigList = out
    return out
end

function SaveManager:LoadAutoloadConfig()
    local path = self.Folder .. "/settings/autoload.txt"
    local name, readError = safeReadFile(path)
    if not name then return false, readError end
    name = name:gsub("^[%s\r\n]+", ""):gsub("[%s\r\n]+$", "")
    if name == "" then return false, "autoload config name is empty" end
    local ok, err = self:Load(name)
    if not ok then
        warn("[Thanhduy SaveManager] Failed to load autoload config: " .. tostring(err))
        return false, err
    end
    self.AutoloadConfig = name
    return true
end

function SaveManager:BuildConfigSection(target)
    local tab = resolveTab(target, true)
    if not tab then return nil, "BuildConfigSection expects a Thanh Duy Hub Window or Tab." end
    if self.ConfigControls and self.ConfigControls.Tab == tab
        and self.ConfigControls.Section and self.ConfigControls.Section.Frame
        and self.ConfigControls.Section.Frame.Parent then
        return self.ConfigControls.Section
    end

    local section = tab:AddSection("Configuration", {
        AutoSize = true,
        Size = UDim2.new(1, 0, 0, 0),
        Gap = 8,
    })
    local configName = section:AddInput("SaveManager_ConfigName", {
        Title = "Config name",
        Description = "Name the configuration file to create or overwrite.",
        Default = "",
        Placeholder = "my-config",
        AllowEmpty = false,
        Finished = true,
    })
    local configList = section:AddDropdown("SaveManager_ConfigList", {
        Title = "Config list",
        Description = "Select a saved configuration.",
        Values = self:RefreshConfigList(),
        Multi = false,
        AllowNull = true,
        Placeholder = "Select a config",
        Default = nil,
    })
    self:SetIgnoreIndexes({"SaveManager_ConfigName", "SaveManager_ConfigList"})

    local createButton = section:AddButton({
        Title = "Create config",
        Description = "Save the current supported controls as a new JSON configuration.",
        Icon = "v",
        Callback = function()
            local name = configName.Value
            if tostring(name or ""):gsub("%s", "") == "" then
                warn("[Thanhduy SaveManager] Invalid config name (empty).")
                return
            end
            local ok, err = self:Save(name)
            if not ok then
                warn("[Thanhduy SaveManager] Failed to save config: " .. tostring(err))
                return
            end
            configList:SetValues(self:RefreshConfigList())
            configList:SetValue(nil, true)
        end,
    })

    local loadButton = section:AddButton({
        Title = "Load config",
        Description = "Load the selected configuration.",
        Icon = "R",
        Callback = function()
            local name = configList.Value
            local ok, err = self:Load(name)
            if not ok then warn("[Thanhduy SaveManager] Failed to load config: " .. tostring(err)) end
        end,
    })

    local overwriteButton = section:AddButton({
        Title = "Overwrite config",
        Description = "Replace the selected configuration with current values.",
        Icon = "#",
        Callback = function()
            local name = configList.Value
            local ok, err = self:Save(name)
            if not ok then warn("[Thanhduy SaveManager] Failed to overwrite config: " .. tostring(err)) end
            configList:SetValues(self:RefreshConfigList())
        end,
    })

    local refreshButton = section:AddButton({
        Title = "Refresh list",
        Description = "Rescan the settings folder for JSON configurations.",
        Icon = "R",
        Callback = function()
            configList:SetValues(self:RefreshConfigList())
            configList:SetValue(nil, true)
        end,
    })

    local autoloadButton
    autoloadButton = section:AddButton({
        Title = "Set as autoload",
        Description = "Current autoload config: none",
        Icon = "+",
        Callback = function()
            local name = configList.Value
            if not name then
                warn("[Thanhduy SaveManager] Select a configuration before setting autoload.")
                return
            end
            local path = self.Folder .. "/settings/autoload.txt"
            local folderOk, folderError = self:BuildFolderTree()
            if not folderOk then
                warn("[Thanhduy SaveManager] " .. tostring(folderError))
                return
            end
            local writeOk, writeError = safeWriteFile(path, tostring(name))
            if not writeOk then
                warn("[Thanhduy SaveManager] Failed to set autoload: " .. tostring(writeError))
                return
            end
            self.AutoloadConfig = tostring(name)
            autoloadButton:SetDesc("Current autoload config: " .. tostring(name))
        end,
    })

    local autoloadPath = self.Folder .. "/settings/autoload.txt"
    local currentAutoload = safeReadFile(autoloadPath)
    if currentAutoload then
        currentAutoload = currentAutoload:gsub("^[%s\r\n]+", ""):gsub("[%s\r\n]+$", "")
        if currentAutoload ~= "" then
            autoloadButton:SetDesc("Current autoload config: " .. currentAutoload)
        end
    end

    self.ConfigSection = section
    self.ConfigControls = {
        Tab = tab,
        Section = section,
        ConfigName = configName,
        ConfigList = configList,
        Create = createButton,
        Load = loadButton,
        Overwrite = overwriteButton,
        Refresh = refreshButton,
        Autoload = autoloadButton,
    }
    self.ConfigNameInput = configName
    self.ConfigListDropdown = configList
    return section
end

local folderReady, folderError = SaveManager:BuildFolderTree()
if not folderReady then
    warn("[Thanhduy SaveManager] Folder setup unavailable: " .. tostring(folderError))
end

local InterfaceManager = {
    Library = nil,
    Folder = "FluentSettings",
    Settings = {
        Theme = "Dark",
        Acrylic = true,
        Transparency = true,
        MenuKeybind = uiWindow.ToggleKey.Name,
    },
    Controls = nil,
}

function InterfaceManager:SetLibrary(library)
    self.Library = library
    return true
end

function InterfaceManager:SetFolder(folder)
    self.Folder = sanitizeFolderPath(folder, "FluentSettings")
    return self:BuildFolderTree()
end

function InterfaceManager:BuildFolderTree()
    local ok, err = safeEnsureFolder(self.Folder)
    if not ok then return false, err end
    return safeEnsureFolder(self.Folder .. "/settings")
end

function InterfaceManager:SaveSettings()
    local folderOk, folderError = self:BuildFolderTree()
    if not folderOk then return false, folderError end
    local controls = self.Controls
    if controls then
        self.Settings.Theme = controls.Theme.Value or self.Settings.Theme
        self.Settings.Acrylic = controls.Acrylic and controls.Acrylic.Value == true or false
        self.Settings.Transparency = controls.Transparency.Value == true
        local key = controls.MenuKeybind.Value
        self.Settings.MenuKeybind = typeof(key) == "EnumItem" and key.Name or tostring(key)
    end
    local encodeOk, encoded = pcall(HttpService.JSONEncode, HttpService, self.Settings)
    if not encodeOk then return false, tostring(encoded) end
    return safeWriteFile(self.Folder .. "/options.json", encoded)
end

function InterfaceManager:LoadSettings()
    local content, readError = safeReadFile(self.Folder .. "/options.json")
    if not content then return false, readError end
    local decodeOk, decoded = pcall(HttpService.JSONDecode, HttpService, content)
    if not decodeOk or type(decoded) ~= "table" then
        return false, "interface settings JSON is invalid"
    end
    self.Settings.Theme = tostring(decoded.Theme or self.Settings.Theme or "Dark")
    self.Settings.Acrylic = decoded.Acrylic ~= false
    self.Settings.Transparency = decoded.Transparency ~= false
    self.Settings.MenuKeybind = tostring(decoded.MenuKeybind or self.Settings.MenuKeybind or uiWindow.ToggleKey.Name)
    if self.Library and type(self.Library.SetTheme) == "function" then
        local ok = self.Library:SetTheme(self.Settings.Theme)
        if not ok then self.Settings.Theme = "Dark" end
    end
    local keyCode = Enum.KeyCode[self.Settings.MenuKeybind]
    if keyCode then uiWindow:SetToggleKey(keyCode) end
    if self.Controls then
        self.Controls.Theme:SetValue(self.Settings.Theme, true)
        if self.Controls.Acrylic then self.Controls.Acrylic:Set(self.Settings.Acrylic, true) end
        self.Controls.Transparency:Set(self.Settings.Transparency, true)
        self.Controls.MenuKeybind:SetValue(keyCode or uiWindow.ToggleKey, nil, true)
    end
    uiWindow.AcrylicEnabled = self.Settings.Acrylic
    LiquidMotion.GlassBlur.Screen:Enable(uiWindow.Visible and self.Settings.Acrylic)
    windowFrame.BackgroundTransparency = self.Settings.Transparency and 0.22 or 0.04
    return true
end

function InterfaceManager:BuildInterfaceSection(target)
    assert(self.Library, "Must set InterfaceManager.Library")
    local tab = resolveTab(target, true)
    if not tab then return nil, "BuildInterfaceSection expects a Thanh Duy Hub Window or Tab." end
    if self.Controls and self.Controls.Tab == tab and self.Controls.Section
        and self.Controls.Section.Frame and self.Controls.Section.Frame.Parent then
        return self.Controls.Section
    end

    self:LoadSettings() -- if no settings file exists, retain built-in defaults.
    local section = tab:AddSection("Interface", {
        AutoSize = true,
        Size = UDim2.new(1, 0, 0, 0),
        Gap = 8,
    })
    local Settings = self.Settings
    local Library = self.Library

    local InterfaceTheme = section:AddDropdown("InterfaceTheme", {
        Title = "Theme",
        Description = "Changes the interface theme.",
        Values = Library.Themes or {"Dark"},
        Multi = false,
        Default = Settings.Theme,
        Callback = function(value)
            local ok, err = Library:SetTheme(value)
            if not ok then
                warn("[Thanhduy InterfaceManager] " .. tostring(err))
                return
            end
            Settings.Theme = value
            local saved, saveError = self:SaveSettings()
            if not saved then warn("[Thanhduy InterfaceManager] Save failed: " .. tostring(saveError)) end
        end,
    })

    local AcrylicToggle
    if Library.UseAcrylic then
        AcrylicToggle = section:AddToggle("AcrylicToggle", {
            Title = "Acrylic",
            Description = "Enable the live background blur.",
            Default = Settings.Acrylic,
            Callback = function(value)
                Library:ToggleAcrylic(value)
                Settings.Acrylic = value == true
                local saved, saveError = self:SaveSettings()
                if not saved then warn("[Thanhduy InterfaceManager] Save failed: " .. tostring(saveError)) end
            end,
        })
    end

    local TransparentToggle = section:AddToggle("TransparentToggle", {
        Title = "Transparency",
        Description = "Changes how much of the background glass shows through.",
        Default = Settings.Transparency,
        Callback = function(value)
            Library:ToggleTransparency(value)
            Settings.Transparency = value == true
            local saved, saveError = self:SaveSettings()
            if not saved then warn("[Thanhduy InterfaceManager] Save failed: " .. tostring(saveError)) end
        end,
    })

    local MenuKeybind = section:AddKeybind("MenuKeybind", {
        Title = "Minimize Bind",
        Description = "Select the keyboard key used to show or hide the Hub.",
        Default = Settings.MenuKeybind,
        AffectsToggleKey = true,
    })
    MenuKeybind:OnChanged(function()
        local selectedKey = MenuKeybind.Value
        Settings.MenuKeybind = typeof(selectedKey) == "EnumItem" and selectedKey.Name or tostring(selectedKey)
        local saved, saveError = self:SaveSettings()
        if not saved then warn("[Thanhduy InterfaceManager] Save failed: " .. tostring(saveError)) end
    end)

    self.Controls = {
        Tab = tab,
        Section = section,
        Theme = InterfaceTheme,
        Acrylic = AcrylicToggle,
        Transparency = TransparentToggle,
        MenuKeybind = MenuKeybind,
    }
    Library.MinimizeKeybind = MenuKeybind
    if AcrylicToggle then Library:ToggleAcrylic(Settings.Acrylic) end
    Library:ToggleTransparency(Settings.Transparency)
    MenuKeybind:SetValue(Enum.KeyCode[Settings.MenuKeybind] or uiWindow.ToggleKey, nil, true)
    InterfaceTheme:SetValue(Settings.Theme, true)
    return section
end

function InterfaceManager:GetTheme()
    return self.Settings.Theme
end

function InterfaceManager:SetTheme(theme)
    local normalized = string.lower(tostring(theme or ""))
    if normalized ~= "dark" and normalized ~= "night red" and normalized ~= "nightred" then
        return false, "Only the built-in Dark/Night Red palette is available in this Thanh Duy Hub build."
    end
    self.Settings.Theme = "Dark"
    return true
end

Thanhduy = {
    Name = "Thanh Duy Hub",
    Version = "1.1.0-fluent-manager-compatible",
    Window = uiWindow,
    Options = uiWindow.Options,
    LiquidMotion = LiquidMotion,
    SaveManager = SaveManager,
    InterfaceManager = InterfaceManager,
    Themes = {"Dark"},
    UseAcrylic = true,
}

function Thanhduy:SetTheme(theme)
    return InterfaceManager:SetTheme(theme)
end

function Thanhduy:ToggleAcrylic(enabled)
    uiWindow.AcrylicEnabled = enabled == true
    if uiWindow.Visible then
        LiquidMotion.GlassBlur.Screen:Enable(uiWindow.AcrylicEnabled)
    else
        LiquidMotion.GlassBlur.Screen:Enable(false)
    end
    InterfaceManager.Settings.Acrylic = uiWindow.AcrylicEnabled
    return true
end

function Thanhduy:ToggleTransparency(enabled)
    InterfaceManager.Settings.Transparency = enabled == true
    windowFrame.BackgroundTransparency = InterfaceManager.Settings.Transparency and 0.22 or 0.04
    return true
end

function Thanhduy:SetToggleKey(keyCode)
    if type(keyCode) == "string" then keyCode = Enum.KeyCode[keyCode] end
    uiWindow:SetToggleKey(keyCode)
    return true
end

function Thanhduy:CreateWindow(config)
    config = copyConfig(config)
    uiWindow.Config = uiWindow.Config or {}
    for key, value in pairs(config) do uiWindow.Config[key] = value end
    uiWindow.Config.TabWidth = math.clamp(tonumber(config.TabWidth) or tonumber(uiWindow.Config.TabWidth) or 88, 48, 160)

    if config.Highlight ~= nil then uiWindow.Highlight = tostring(config.Highlight or "") end
    if config.HighlightColor ~= nil then uiWindow.HighlightColor = config.HighlightColor end

    if config.Title ~= nil then
        uiWindow:SetTitle(config.Title)
    elseif config.Highlight ~= nil or config.HighlightColor ~= nil then
        uiWindow:SetTitle(titleText)
    else
        renderRichTitle()
    end
    if config.SubTitle ~= nil then uiWindow:SetSubTitle(config.SubTitle) end

    if typeof(config.Size) == "UDim2" then
        windowFrame.Size = config.Size
        updateScale()
    elseif config.Size ~= nil then
        warn("[Thanhduy Hub API] Size expects UDim2; existing window size was kept.")
    end

    if config.Acrylic ~= nil then
        InterfaceManager.Settings.Acrylic = config.Acrylic == true
        uiWindow.AcrylicEnabled = InterfaceManager.Settings.Acrylic
        LiquidMotion.GlassBlur.Screen:Enable(uiWindow.Visible and uiWindow.AcrylicEnabled)
    end
    if config.Theme ~= nil then
        local ok, err = self:SetTheme(config.Theme)
        if not ok then warn("[Thanhduy Hub API] " .. tostring(err)) end
    end
    if config.MinimizeKey ~= nil then
        local keyCode = config.MinimizeKey
        if type(keyCode) == "string" then keyCode = Enum.KeyCode[keyCode] end
        if typeof(keyCode) == "EnumItem" and keyCode.EnumType == Enum.KeyCode then
            uiWindow:SetToggleKey(keyCode)
            InterfaceManager.Settings.MenuKeybind = keyCode.Name
        else
            warn("[Thanhduy Hub API] MinimizeKey must be an Enum.KeyCode or its name.")
        end
    end
    refreshNavigationLayout()
    Thanhduy.Window = uiWindow
    Thanhduy.Options = uiWindow.Options
    return uiWindow
end

function Thanhduy:GetWindow()
    return uiWindow
end

function Thanhduy:CreateSaveManager()
    return SaveManager
end

function Thanhduy:CreateInterfaceManager()
    return InterfaceManager
end

function Thanhduy:Show() return uiWindow:Show() end
function Thanhduy:Hide() return uiWindow:Hide() end
function Thanhduy:Toggle() return uiWindow:Toggle() end
function Thanhduy:Destroy() return uiWindow:Destroy() end
function Thanhduy:OnClose(fn) return uiWindow:OnClose(fn) end
function Thanhduy:GetVersion() return self.Version end


-- [ISL17] Dynamic Island + Notify API + Overview/Music/Longxgen | nguon: maru_evolution_v9_2_PHASE154_QUESTHUD.lua (IS 1238-7628, LX 24946-26475, MusicX 57892-58450) | gan tai: truoc _G.THANHDUY_HUB_API
-- Island Maru giu NGUYEN VAN trong ham IS; chi them adapter nho (winShim/wuShim/Lib) noi vao uiWindow cua Thanhduy. Khong dung WindUI.
;(function()
local HubUI = Thanhduy
local Opts = uiWindow.Options
local Lib = { Options = Opts, Longxgen = nil, MusicIsland = nil }
local classShow, classHide, classDestroy = uiWindow.Show, uiWindow.Hide, uiWindow.Destroy
local ISL = { Enable = true, Island = nil, Boot = os.clock() }
HubUI.ISL = ISL
ISL.Lib = Lib

-- ---- window shim: island doc/ghi cac truong kieu WindUI, shim dich sang uiWindow cua Thanhduy
local winShim = {}
setmetatable(winShim, {
    __index = function(_, k)
        if k == "Closed" then return not uiWindow.Visible end
        if k == "Title" then return tostring(titleText or "Hub") end
        if k == "Author" then return tostring(uiWindow.SubTitle or "") end
        if k == "TabModule" then
            local tabs = {}
            for i, tab in ipairs(uiWindow.Tabs or {}) do
                tabs[i] = { Title = tostring(tab.Name or tab.Id or i), Index = i, Id = tab.Id }
            end
            return { Tabs = tabs }
        end
        return nil
    end,
})
winShim.Open = function(_, ...) return classShow(uiWindow, ...) end
winShim.Close = function(_, ...) return classHide(uiWindow, ...) end
winShim.Destroy = function(_, ...) return classDestroy(uiWindow, ...) end
winShim.Toggle = function()
    if uiWindow.Visible then uiWindow:Hide() else uiWindow:Show() end
end
winShim.SelectTab = function(_, index)
    local tab = (uiWindow.Tabs or {})[tonumber(index) or 0]
    if tab then return uiWindow:SelectTab(tab.Id) end
end

-- ---- WindUI shim: chi cung cap nhung gi island can (ScreenGui lam cha, Notify goc, theme)
local wuShim = {
    ScreenGui = screenGui,
    Creator = {},
    Notify = function() return { Close = function() end, Destroy = function() end } end,
    GetThemes = function() local out = {} for _, n in ipairs(HubUI.Themes or {}) do out[n] = true end return out end,
    SetTheme = function(_, name) return HubUI:SetTheme(name) end,
}
local Library, WindUI, Window = Lib, wuShim, winShim
Lib.Window, Lib.WindUI = winShim, wuShim

-- [ISL17-2] Liquid glass cho island (thay frosted phang cua Maru) | nguon: Thanhduy LiquidMotion (Spring/CreateSpring/GlassBlur) + boncuti Glass.Skin/Rim/Touch + BoncutiBlur | gan tai: wuShim.Creator (LGApply / FG.axisSkin / LiveBlur)
-- Moi be mat kinh = 1 CanvasGroup (sheen + caustic + depth + press) clip theo bo goc, + 1 vien rim UIStroke gradient o tren noi dung. Live blur = BlurEffect rieng "ISLLiveBlur" theo do mo rong cua island.
local LG = { Blur = nil, Last = -1, BlurMax = 12 }
local Creator = wuShim.Creator
local function kp(t, v) return NumberSequenceKeypoint.new(t, v) end
local function ensureBlur()
    if LG.Blur and LG.Blur.Parent then return LG.Blur end
    pcall(function()
        local old = Lighting:FindFirstChild("ISLLiveBlur")
        if old then old:Destroy() end
        LG.Blur = new("BlurEffect", { Name = "ISLLiveBlur", Size = 0, Enabled = false }, Lighting)
    end)
    return LG.Blur
end
LG.BlurSpring = LiquidMotion.CreateSpring("GlassBlur", 0, function(value)
    local b = LG.Blur
    if b and b.Parent then
        b.Size = math.max(0, value)
        b.Enabled = value > 0.05
    end
end)
function Creator.LiveBlur(amount)
    amount = math.clamp(tonumber(amount) or 0, 0, 1)
    if math.abs(amount - LG.Last) < 0.02 and not (amount == 0 and LG.Last ~= 0) then return end
    LG.Last = amount
    if amount > 0 then ensureBlur() end
    LG.BlurSpring:Set(amount * LG.BlurMax)
end
function LG.Destroy()
    pcall(function() LG.BlurSpring:Snap(0) end)
    pcall(function() if LG.Blur then LG.Blur:Destroy() end end)
    LG.Blur = nil
end

function Creator.LGApply(target, o)
    -- [ISL17-11] iOS 26 "Liquid Glass" lens (reference video): the body stays CLEAR; only the edge reads as glass.
    --   * rim      : 1.2px white stroke, bright at the top-left / bottom-right corners, almost gone in between
    --   * band     : inner refraction band (thicker stroke, inset) that bulges on press like a water droplet
    --   * specular : thin highlight along the top edge + a soft caustic along the bottom edge
    --   * press    : button swells (band thickens, specular brightens, light sweep) and springs back
    o = o or {}
    if not target or target:GetAttribute("ISLGlass") then return end
    target:SetAttribute("ISLGlass", true)
    local isIsland = target.Name == "Island"
    local isButton = target:IsA("GuiButton")
    local radius = o.corner or (o.rad and UDim.new(0, o.rad)) or UDim.new(0, 12)
    local group = new("CanvasGroup", { Name = "ISLGlass", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Active = false, ZIndex = 1 }, target)
    local gc = new("UICorner", { CornerRadius = radius }, group)
    local clear = (o.link == nil) -- island / toggle pills keep their plain rim; only buttons & panels get the full lens
    local body, band, bc, bstroke, spec, caus
    if clear then
    -- clear body: a barely-there top light, no milky sheen and no dark depth
    body = new("Frame", { Name = "Lens", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, Active = false, ZIndex = 1 }, group)
    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ kp(0, isIsland and 0.97 or 0.93), kp(0.55, 0.985), kp(1, 0.95) }) }, body)
    -- refraction band: stroke of an inset frame, clipped by the CanvasGroup so only the inner half remains
    band = new("Frame", { Name = "Refract", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = 2 }, group)
    bc = new("UICorner", { CornerRadius = radius }, band)
    bstroke = new("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Thickness = 4, Transparency = 0.84, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, band)
    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ kp(0, 0.35), kp(0.35, 0.9), kp(0.7, 0.9), kp(1, 0.25) }) }, bstroke)
    -- specular: thin bright line hugging the top edge; caustic: soft glow on the bottom edge
    spec = new("Frame", { Name = "Specular", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 2), Size = UDim2.new(0.62, 0, 0, 2), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, Active = false, ZIndex = 3 }, group)
    new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, spec)
    new("UIGradient", { Transparency = NumberSequence.new({ kp(0, 1), kp(0.5, 0.35), kp(1, 1) }) }, spec)
    caus = new("Frame", { Name = "Caustic", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -2), Size = UDim2.new(0.5, 0, 0, 3), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, Active = false, ZIndex = 3 }, group)
    new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, caus)
    new("UIGradient", { Transparency = NumberSequence.new({ kp(0, 1), kp(0.5, 0.7), kp(1, 1) }) }, caus)
    end
    local hl = new("Frame", { Name = "PressGlow", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = 3 }, group)
    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ kp(0, 0.2), kp(0.5, 0.75), kp(1, 0.25) }) }, hl)
    -- rim over the content: diagonal gradient, bright at opposite corners like the video
    local rimHost = new("Frame", { Name = "ISLGlassRim", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = 60 }, target)
    local rc = new("UICorner", { CornerRadius = radius }, rimHost)
    local stroke = new("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Thickness = 1.25, Transparency = 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, rimHost)
    local grad = new("UIGradient", { Rotation = 35, Transparency = NumberSequence.new({ kp(0, 0.05), kp(0.2, 0.55), kp(0.5, 0.88), kp(0.8, 0.55), kp(1, 0.05) }) }, stroke)
    if o.link then
        pcall(function()
            o.link:GetPropertyChangedSignal("CornerRadius"):Connect(function()
                gc.CornerRadius = o.link.CornerRadius
                if bc then bc.CornerRadius = o.link.CornerRadius end
                rc.CornerRadius = o.link.CornerRadius
            end)
        end)
    end
    if isIsland then
        pcall(function() -- slow rotating highlight (native tween, no Heartbeat)
            TweenService:Create(grad, TweenInfo.new(11, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 395 }):Play()
        end)
        -- live blur follows how far the island has expanded (narrow pill -> 0, Overview/Music/Longxgen -> max)
        pcall(function()
            target:GetPropertyChangedSignal("Size"):Connect(function()
                local okH, h = pcall(function() return target.Size.Y.Offset end)
                if okH and type(h) == "number" then Creator.LiveBlur((h - 46) / 150) end
            end)
        end)
    end
    if isButton and o.touch ~= false then
        -- press: the lens swells (band thickens, specular flares, light sweeps), then springs back
        local pressSpr = LiquidMotion.CreateSpring("ToggleElastic", 0, function(p)
            local q = math.clamp(p, 0, 1.4)
            hl.BackgroundTransparency = 1 - 0.16 * q
            stroke.Thickness = 1.25 + 1.3 * q
            if bstroke then
                bstroke.Thickness = 4 + 5 * q
                bstroke.Transparency = 0.84 - 0.3 * math.min(q, 1)
                spec.Size = UDim2.new(0.62 + 0.18 * q, 0, 0, 2 + 1.5 * q)
            end
            grad.Offset = Vector2.new(0.5 * math.clamp(p, -0.3, 1.3) - 0.25, 0)
        end)
        target.InputBegan:Connect(function(inp)
            local ut = inp.UserInputType
            if ut == Enum.UserInputType.MouseButton1 or ut == Enum.UserInputType.Touch then pressSpr:Set(1) end
        end)
        target.InputEnded:Connect(function(inp)
            local ut = inp.UserInputType
            if ut == Enum.UserInputType.MouseButton1 or ut == Enum.UserInputType.Touch then pressSpr:Set(0) end
        end)
    end
end
Creator.FGElastic = function() end -- IS da co pressFx scale rieng; glass tu lo xo trong LGApply, tranh 2 UIScale danh nhau

-- Dock + truc toggle keo (Overview / Music / Longxgen / Timer / Stopwatch): xay lai bang kinh + vien sang + vien nang giot nuoc khi keo
local function rubberX(x, lo, hi)
    if x < lo then return lo - 16 * (1 - math.exp(-(lo - x) / 16)) end
    if x > hi then return hi + 16 * (1 - math.exp(-(x - hi) / 16)) end
    return x
end
Creator.FG = {
    on = function() return true end,
    axisSkin = function(seg, sel, sheen, _rim, TAB_W, TAB_H)
        seg.BackgroundColor3 = Color3.fromRGB(14, 14, 20)
        seg.BackgroundTransparency = 0.38
        Creator.LGApply(seg, { corner = UDim.new(0, 15), touch = false, always = true })
        sel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        sel.BackgroundTransparency = 0.7
        Creator.LGApply(sel, { corner = UDim.new(0, 11), touch = false, always = true })
        local scl = sel:FindFirstChildOfClass("UIScale")
        local pressSpr = LiquidMotion.CreateSpring("ToggleElastic", 0, function(p)
            if scl then scl.Scale = 1 + 0.12 * p end
            sel.BackgroundTransparency = 0.7 - 0.2 * math.clamp(p, 0, 1.2)
        end)
        local last, stretch, tilt = nil, 0, 0
        return {
            press = function(down) pressSpr:Set(down and 1 or 0) end,
            rubber = rubberX,
            step = function(h, navX)
                local vel = last and (navX - last) / h or 0
                last = navX
                stretch = stretch + (math.clamp(math.abs(vel) / 900, 0, 1) - stretch) * math.min(1, h * 16)
                tilt = tilt + (math.clamp(vel * 0.0016, -4, 4) - tilt) * math.min(1, h * 14)
                local w = TAB_W + stretch * 10
                sel.Size = UDim2.fromOffset(w, TAB_H - stretch * 1.6)
                sel.Position = UDim2.fromOffset(navX - (w - TAB_W) / 2, 3 + stretch * 0.8)
                sel.Rotation = tilt
                sheen.Position = UDim2.new(0.5, math.clamp(vel * 0.012, -6, 6), 0, 1)
            end,
        }
    end,
}
local IS = (function()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local V2, U2, UD = Vector2.new, UDim2.new, UDim.new
local QUAD, BACK = Enum.EasingStyle.Quad, Enum.EasingStyle.Back
local EIN, EOUT = Enum.EasingDirection.In, Enum.EasingDirection.Out
local FONT, FONTB = Enum.Font.MontserratMedium, Enum.Font.MontserratBold
local BASE_H = 1008
local SPEC = {
        Idle = { W = 148, H = 38, R = 19 },
        MusicPill = { W = 244 },
        Wide = { W = 428, H = 100, R = 50 },
        Task = { W = 428, H = 150, R = 46 },
        Result = { W = 148, H = 150, R = 46 },
        Large = { W = 311, H = 170, R = 36 },
        Panel = { W = 311, H = 148, R = 34 },
        Square = { W = 70, H = 70, R = 22 },
        Card = { W = 340, H = 206, R = 38 },
        CardS = { W = 340, H = 194, R = 38 },
        TimerPill = { W = 184 },
        PillH = 38,
        Bubble = { D = 38, Gap = 17, Break = 11.5, Carve = 22 },
}
local SPR = {
        Expand = { r = 0.30, d = 0.80 },
        Shrink = { r = 0.22, d = 0.74 },
        Radius = { r = 0.22, d = 0.90 },
        Split = { r = 0.30, d = 0.50 },
        Merge = { r = 0.28, d = 0.92 },
        BubOpen = { r = 0.4056, d = 0.452 },
        BubClose = { r = 0.4056, d = 0.968 },
        Press = { r = 0.20, d = 0.72 },
}
local C = {
        Black = Color3.fromRGB(0, 0, 0),
        White = Color3.fromRGB(255, 255, 255),
        Sub = Color3.fromRGB(150, 150, 156),
        Dim = Color3.fromRGB(44, 44, 46),
        Tile = Color3.fromRGB(14, 28, 46),
        Track = Color3.fromRGB(70, 70, 74),
        Blue = Color3.fromRGB(74, 144, 226),
        Green = Color3.fromRGB(48, 209, 88),
        Red = Color3.fromRGB(255, 69, 58),
        Gold = Color3.fromRGB(247, 190, 64),
        GoldTile = Color3.fromRGB(34, 26, 8),
        StRed = Color3.fromRGB(254, 89, 87),
        StYellow = Color3.fromRGB(255, 200, 59),
        StGreen = Color3.fromRGB(80, 228, 130),
}
local IS = {}
local function new(class, props, kids)
        local o = Instance.new(class)
        local parent
        if class == "TextButton" or class == "ImageButton" then
                o.Selectable = false
        end
        for k, v in pairs(props or {}) do
                if k == "Parent" then
                        parent = v
                else
                        o[k] = v
                end
        end
        for _, c in ipairs(kids or {}) do
                c.Parent = o
        end
        if parent then
                o.Parent = parent
        end
        return o
end
local function frame(props, kids)
        if props.BorderSizePixel == nil then
                props.BorderSizePixel = 0
        end
        return new("Frame", props, kids)
end
local function corner(p, r)
        return new("UICorner", { CornerRadius = r and UD(0, r) or UD(0.5, 0), Parent = p })
end
local twReg = setmetatable({}, { __mode = "k" })
local function tw(o, t, props, style, dir)
        -- [PHASE134] TweenSupersede | chuyen trang/island lien tuc: tween cu cung thuoc tinh bi tween moi ghi de thi huy luon (it tween chay song song, khong doi ket qua nhin thay)
        local reg = twReg[o]
        if not reg then
                reg = {}
                twReg[o] = reg
        end
        for prop in pairs(props) do
                local old = reg[prop]
                if old and old.tween.PlaybackState == Enum.PlaybackState.Playing then
                        local covered = true
                        for p2 in pairs(old.props) do
                                if props[p2] == nil then
                                        covered = false
                                        break
                                end
                        end
                        if covered then
                                pcall(function() old.tween:Cancel() end)
                        end
                end
        end
        local tween = TweenService:Create(o, TweenInfo.new(t, style or QUAD, dir or EOUT), props)
        local rec = { tween = tween, props = props }
        for prop in pairs(props) do
                reg[prop] = rec
        end
        tween:Play()
        return tween
end
local function label(parent, p)
        p.BackgroundTransparency = 1
        p.Font = p.Font or FONT
        p.TextColor3 = p.TextColor3 or C.White
        p.Parent = parent
        return new("TextLabel", p)
end
local function textW(text, size, font)
        local ok, res = pcall(function()
                return TextService:GetTextSize(text, size, font, V2(1000, 100)).X
        end)
        if ok and res then
                return res
        end
        return #text * size * 0.62
end
local function fmt(t)
        t = math.max(0, math.floor(t))
        return string.format("%d:%02d", math.floor(t / 60), t % 60)
end
local RAINBOW7 = {
        Color3.fromRGB(255, 59, 48), Color3.fromRGB(255, 149, 0), Color3.fromRGB(255, 204, 0), Color3.fromRGB(52, 199, 89),
        Color3.fromRGB(10, 132, 255), Color3.fromRGB(88, 86, 214), Color3.fromRGB(175, 82, 222),
}
local function rainbowAt(t, period, fade)
        period, fade = period or 10, fade or 2
        local x = t / period
        local i = math.floor(x)
        local f = x - i
        local a = RAINBOW7[i % 7 + 1]
        local b = RAINBOW7[(i + 1) % 7 + 1]
        local k = math.clamp((f * period - (period - fade)) / fade, 0, 1)
        k = k * k * (3 - 2 * k)
        return a:Lerp(b, k)
end
local LUCIDE = {
        play = "play", pause = "pause", x = "x", check = "check", prev = "skip-back",
        next = "skip-forward", down = "chevron-down", menu = "menu", wind = "wind",
}
local function lucide(Creator, name)
        if not (Creator and Creator.Icon) then
                return nil
        end
        local ok, res = pcall(Creator.Icon, name)
        if ok and type(res) == "table" and res[1] and type(res[2]) == "table" and res[2].ImageRectPosition then
                return res
        end
        return nil
end
local function applyIcon(lbl, icon, Creator)
        if icon == nil or icon == "" then
                return false
        end
        local s = tostring(icon)
        if tonumber(s) then
                s = "rbxassetid://" .. s
        end
        if s:find("rbxassetid") or s:find("roblox%.com/asset") then
                lbl.Image = s
                lbl.ImageRectOffset = V2(0, 0)
                lbl.ImageRectSize = V2(0, 0)
                lbl.ImageColor3 = C.White
                return true, "asset"
        end
        local res = lucide(Creator, s)
        if res then
                lbl.Image = res[1]
                lbl.ImageRectOffset = res[2].ImageRectPosition
                lbl.ImageRectSize = res[2].ImageRectSize
                return true, "lucide"
        end
        return false
end
local function bar(h, cx, cy, len, rot, thick, color)
        local f = frame({
                BackgroundColor3 = color, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(cx, cy),
                Size = UDim2.fromOffset(len, thick), Rotation = rot, Parent = h,
        })
        corner(f)
        return f
end
local function glyph(parent, kind, px, color, Creator)
        local h = new("Frame", {
                Name = "Glyph_" .. kind, BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(px, px), Parent = parent,
        })
        local res = LUCIDE[kind] and lucide(Creator, LUCIDE[kind])
        if res then
                new("ImageLabel", {
                        BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = res[1],
                        ImageRectOffset = res[2].ImageRectPosition, ImageRectSize = res[2].ImageRectSize,
                        ImageColor3 = color, Parent = h,
                })
                return h
        end
        local t = math.max(2, px * 0.13)
        if kind == "x" then
                bar(h, 0.5, 0.5, px * 0.95, 45, t, color)
                bar(h, 0.5, 0.5, px * 0.95, -45, t, color)
        elseif kind == "check" then
                bar(h, 0.36, 0.62, px * 0.4, 45, t, color)
                bar(h, 0.6, 0.5, px * 0.78, -50, t, color)
        elseif kind == "pause" then
                for _, x in ipairs({ 0.34, 0.66 }) do
                        local b = frame({
                                BackgroundColor3 = color, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(x, 0.5),
                                Size = UDim2.fromOffset(px * 0.22, px * 0.8), Parent = h,
                        })
                        corner(b, 2)
                end
        elseif kind == "play" then
                bar(h, 0.32, 0.5, px * 0.82, 90, t, color)
                bar(h, 0.58, 0.3, px * 0.72, 34, t, color)
                bar(h, 0.58, 0.7, px * 0.72, -34, t, color)
        elseif kind == "prev" or kind == "next" then
                local d = kind == "prev" and -1 or 1
                for _, x in ipairs({ 0.36, 0.64 }) do
                        bar(h, x, 0.34, px * 0.5, d * -45, t, color)
                        bar(h, x, 0.66, px * 0.5, d * 45, t, color)
                end
        elseif kind == "down" then
                bar(h, 0.36, 0.5, px * 0.55, 45, t, color)
                bar(h, 0.64, 0.5, px * 0.55, -45, t, color)
        else
                for _, y in ipairs({ 0.25, 0.5, 0.75 }) do
                        bar(h, 0.5, y, px * 0.8, 0, t, color)
                end
        end
        return h
end
local function recolor(h, color)
        for _, d in ipairs(h:GetDescendants()) do
                if d:IsA("ImageLabel") then
                        d.ImageColor3 = color
                elseif d:IsA("Frame") then
                        d.BackgroundColor3 = color
                end
        end
end
local function isPress(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
local function pressFx(btn, scaleObj, amt)
        btn.InputBegan:Connect(function(i)
                if isPress(i) then
                        tw(scaleObj, 0.1, { Scale = amt })
                end
        end)
        btn.InputEnded:Connect(function(i)
                if isPress(i) then
                        tw(scaleObj, 0.28, { Scale = 1 }, BACK, EOUT)
                end
        end)
end
local Spring = {}
Spring.__index = Spring
function Spring.new(x, p)
        return setmetatable({ x = x, v = 0, t = x, resp = p and p.r or 0.45, damp = p and p.d or 0.8 }, Spring)
end
function Spring:to(t, p)
        self.t = t
        if p then
                self.resp, self.damp = p.r, p.d
        end
        if self.onTo then
                self.onTo()
        end
end
function Spring:snap(x)
        self.x, self.t, self.v = x, x, 0
        if self.onTo then
                self.onTo()
        end
end
function Spring:step(dt)
        local w = 2 * math.pi / self.resp
        local k, c = w * w, 2 * self.damp * w
        local n = math.max(1, math.ceil(dt / 0.005))
        local h = dt / n
        for _ = 1, n do
                local a = -k * (self.x - self.t) - c * self.v
                self.v = self.v + a * h
                self.x = self.x + self.v * h
        end
end
function IS.Attach(window, WindUI, userCfg)
        if userCfg == false then
                return nil
        end
        local cfg = {
                Top = 10, Scale = 1, Bubble = true, OpenPill = false, IdleText = "fps",
                ReplaceNotify = true, HoldTime = 0.38, DefaultDuration = 1.5,
                CollapseAfter = 1.5, LiveIntro = 3.2, BubbleIcon = nil,
        }
        if type(userCfg) == "table" then
                for k, v in pairs(userCfg) do
                        cfg[k] = v
                end
        end
        if cfg.Enabled == false then
                return nil
        end
        local Creator = WindUI and WindUI.Creator
        local Island = { Config = cfg, Spec = SPEC }
        local destroyed = false
        local parent = (WindUI and WindUI.ScreenGui and WindUI.ScreenGui.Parent)
                or (gethui and gethui())
                or Players.LocalPlayer:WaitForChild("PlayerGui")
        local old = parent:FindFirstChild("WindUI/DynamicIsland")
        if old then
                old:Destroy()
        end
        local gui = new("ScreenGui", {
                Name = "WindUI/DynamicIsland", ResetOnSpawn = false, IgnoreGuiInset = true,
                DisplayOrder = 999999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        pcall(function()
                gui.ScreenInsets = Enum.ScreenInsets.None
        end)
        local prot = protectgui or (syn and syn.protect_gui)
        if prot then
                pcall(prot, gui)
        end
        gui.Parent = parent
        Island.Gui = gui
        local root = new("Frame", {
                Name = "Root", BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0),
                Position = U2(0.5, 0, 0, 0), Parent = gui,
        })
        local uiScale = new("UIScale", { Scale = 1, Parent = root })
        local function boostOn()
                local f = _G.FARMX
                return cfg.TouchBoost ~= false and not (f and f.Enable and f.Enable.IslandTouchBoost == false)
        end
        local function fit()
                local cam = workspace.CurrentCamera
                local vp = cam and cam.ViewportSize or V2(1920, 1008)
                local s = (vp.Y / BASE_H) * cfg.Scale
                local lo = 0.45
                if boostOn() then
                        if UserInputService.TouchEnabled then
                                s = math.max(s * (cfg.TouchScale or 1.25), (cfg.MinTouchPx or 46) / SPEC.Bubble.D)
                                lo = 0.8
                        else
                                s = s * (cfg.PCScale or 1.08)
                        end
                end
                local maxS = (vp.X - 12) / (SPEC.Wide.W + 2 * (SPEC.Bubble.D + SPEC.Bubble.Gap))
                Island._base74 = math.clamp(math.min(s, maxS * cfg.Scale), lo, 2)
                uiScale.Scale = Island._base74 * (Island._k74 or 1) * (Island._lxShellOpen and (Island._lxShellScale or 1) or 1)
                root.Position = U2(0.5, 0, 0, cfg.Top * uiScale.Scale)
        end
        fit()
        local camConn
        if workspace.CurrentCamera then
                camConn = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
        end
        local island = frame({
                Name = "Island", BackgroundColor3 = C.Black, AnchorPoint = V2(0.5, 0),
                Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(SPEC.Idle.W, SPEC.Idle.H),
                ClipsDescendants = true, ZIndex = 2, Parent = root,
        })
        local islandCorner = corner(island, SPEC.Idle.R)
        if Creator and Creator.LGApply then
                pcall(Creator.LGApply, island, { corner = islandCorner.CornerRadius, link = islandCorner, sheen = false, touch = false, always = true })
        end
        local islandScale = new("UIScale", { Scale = 1, Parent = island })
        local GLOW = { frames = {}, corners = {}, pads = { 3, 6, 10, 15, 21, 28 }, trans = { 0.80, 0.86, 0.90, 0.93, 0.96, 0.985 }, on = false, color = nil, rimTween = nil }
        for gi = 1, #GLOW.pads do
                local gf = frame({
                        Name = "Glow" .. gi, BackgroundColor3 = Color3.fromRGB(215, 232, 245), BackgroundTransparency = 1,
                        AnchorPoint = V2(0.5, 0), Position = UDim2.fromOffset(0, -GLOW.pads[gi]), Size = UDim2.fromOffset(0, 0),
                        ZIndex = 1, Visible = false, Parent = root,
                })
                GLOW.corners[gi] = corner(gf, 20)
                GLOW.frames[gi] = gf
        end
        local rimStroke = new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = island })
        local rimGrad = new("UIGradient", {
                Rotation = 0,
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 160, 185)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)) }),
                Parent = rimStroke,
        })
        local RING_MARGIN = 4
        local RING_THICK = 2.5
        local ringHolder = new("Frame", {
                Name = "IslandRing", BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0),
                Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(SPEC.Idle.W, SPEC.Idle.H),
                Visible = false, ZIndex = 0, Parent = root,
        })
        local ringScale = new("UIScale", { Scale = 1, Parent = ringHolder })
        local ring = {
                holder = ringHolder, scale = ringScale, segments = {}, visible = false,
                progress = 1, mode = "drain", source = nil, color = C.White, dirty = true, token = 0,
        }
        local function ringMaskSeq(t, after)
                if t <= 0.002 then
                        return NumberSequence.new(after and 0 or 1)
                elseif t >= 0.998 then
                        return NumberSequence.new(after and 1 or 0)
                end
                local high = math.min(t + 0.002, 1)
                if after then
                        return NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                NumberSequenceKeypoint.new(t, 1),
                                NumberSequenceKeypoint.new(high, 0),
                                NumberSequenceKeypoint.new(1, 0),
                        })
                end
                return NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(t, 0),
                        NumberSequenceKeypoint.new(high, 1),
                        NumberSequenceKeypoint.new(1, 1),
                })
        end
        for i = 1, 5 do
                local vertical = (i == 2 or i == 4)
                local clip = frame({
                        Name = "RingClip" .. i, BackgroundTransparency = 1, ClipsDescendants = true,
                        Size = UDim2.fromOffset(0, 0), Visible = false, Parent = ringHolder,
                })
                local full = frame({
                        Name = "RingFull" .. i, BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), Parent = clip,
                })
                corner(full)
                local stroke = new("UIStroke", {
                        Thickness = RING_THICK, Color = C.White, Transparency = 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = full,
                })
                local mask = new("UIGradient", {
                        Transparency = NumberSequence.new(1), Rotation = vertical and 90 or 0, Parent = stroke,
                })
                ring.segments[i] = { clip = clip, full = full, stroke = stroke, mask = mask }
        end
        local function ringUpdate()
                local W = math.max(sp.W.x, 1)
                local H = math.max(sp.H.x, 1)
                local radius = H / 2
                local straight = math.max(W - H, 0)
                local half = straight / 2
                local arc = math.pi * radius
                local total = half * 2 + arc * 2 + straight
                local fill = ring.mode == "fill"
                local used = (fill and ring.progress or 1 - ring.progress) * total
                local margin = RING_MARGIN
                local starts = { 0, half, half + arc, half + arc + straight, half + arc * 2 + straight }
                local lengths = { half, arc, straight, arc, half }
                local boxes = {
                        { W / 2, -margin, half, radius + margin },
                        { W - radius, -margin, radius + margin, H + margin * 2 },
                        { radius, radius, straight, radius + margin },
                        { -margin, -margin, radius + margin, H + margin * 2 },
                        { radius, -margin, half, radius + margin },
                }
                for i = 1, 5 do
                        local seg = ring.segments[i]
                        local length = lengths[i]
                        local f
                        if length > 0.01 then
                                f = math.clamp((used - starts[i]) / length, 0, 1)
                        else
                                f = fill and 0 or 1
                        end
                        local hidden = (fill and f <= 0) or (not fill and f >= 1)
                        seg.clip.Visible = not hidden
                        if not hidden then
                                local b = boxes[i]
                                seg.clip.Position = UDim2.fromOffset(b[1], b[2])
                                seg.clip.Size = UDim2.fromOffset(b[3], b[4])
                                seg.full.Position = UDim2.fromOffset(-b[1], -b[2])
                                seg.full.Size = UDim2.fromOffset(W, H)
                                seg.stroke.Color = ring.color
                                local threshold, after
                                if i == 1 then
                                        threshold = (W / 2 + f * half) / W
                                        after = true
                                elseif i == 2 then
                                        threshold = radius * (1 - math.cos(f * math.pi)) / H
                                        after = true
                                elseif i == 3 then
                                        threshold = (W - radius - f * straight) / W
                                        after = false
                                elseif i == 4 then
                                        threshold = radius * (1 + math.cos(f * math.pi)) / H
                                        after = false
                                else
                                        threshold = (radius + f * half) / W
                                        after = true
                                end
                                if fill then after = not after end
                                seg.mask.Transparency = ringMaskSeq(threshold, after)
                        end
                end
                ring.dirty = false
        end
        local function ringShow(color, source, mode)
                local f = _G.FARMX
                if f and f.Enable and f.Enable.DimRing == false then return end
                ring.token = ring.token + 1
                ring.source = source
                ring.mode = mode or "drain"
                ring.progress = math.clamp(source and source() or 1, 0, 1)
                ring.color = color or C.White
                if not ring.visible then
                        ring.holder.Visible = true
                end
                ring.visible = true
                ring.dirty = true
                for _, seg in ipairs(ring.segments) do
                        seg.stroke.Color = ring.color
                        tw(seg.stroke, 0.3, { Transparency = 0 })
                end
                ringUpdate()
        end
        local function ringHide()
                if not ring.visible then return end
                ring.token = ring.token + 1
                local tok = ring.token
                for _, seg in ipairs(ring.segments) do
                        tw(seg.stroke, 0.25, { Transparency = 1 })
                end
                task.delay(0.32, function()
                        if ring.token == tok then
                                ring.visible = false
                                ring.holder.Visible = false
                        end
                end)
        end
        Island.Ring = { Show = ringShow, Hide = ringHide, Update = ringUpdate, ring = ring }
        local hit = new("TextButton", {
                Name = "Hit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = island,
        })
        local HITPAD = 8
        local hitPad = new("TextButton", {
                Name = "HitPad", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                AnchorPoint = V2(0.5, 0), Position = UDim2.fromOffset(0, -HITPAD),
                Size = UDim2.fromOffset(SPEC.Idle.W + HITPAD * 2, SPEC.Idle.H + HITPAD * 2), ZIndex = 1, Parent = root,
        })
        local neck = frame({
                Name = "Neck", BackgroundColor3 = C.Black, AnchorPoint = V2(0, 0.5), Visible = false, ZIndex = 1, Parent = root,
        })
        corner(neck)
        local XC = {} -- [ISL18] declared early: SetBubbleSkin needs XC.icon
        local bubble = new("TextButton", {
                Name = "MenuBubble", BackgroundColor3 = C.Black, AutoButtonColor = false, Text = "", AnchorPoint = V2(0.5, 0.5),
                Size = UDim2.fromOffset(SPEC.Bubble.D, SPEC.Bubble.D), BorderSizePixel = 0, Visible = false, ZIndex = 1, Parent = root,
        })
        local bubbleCorner = corner(bubble)
        if Creator and Creator.LGApply then
                pcall(Creator.LGApply, bubble, { corner = bubbleCorner.CornerRadius, link = bubbleCorner, sheen = false, touch = false, always = true })
        end
        local bubbleScale = new("UIScale", { Scale = 1, Parent = bubble })
        local bubblePad = new("TextButton", {
                Name = "BubblePad", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, HITPAD * 2, 1, HITPAD * 2), ZIndex = 1, Parent = bubble,
        })
        local bubbleIcon = new("ImageLabel", {
                BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(20, 20), ImageTransparency = 1, Parent = bubble,
        })
        local bubbleFallback
        if not (applyIcon(bubbleIcon, "rbxassetid://106345650859474", Creator) or applyIcon(bubbleIcon, cfg.BubbleIcon, Creator) or applyIcon(bubbleIcon, window.Icon, Creator) or applyIcon(bubbleIcon, "wind", Creator)) then
                bubbleIcon.Visible = false
                bubbleFallback = glyph(bubble, "menu", 16, C.White, Creator)
        end
        local DIM = { On = false, skin = nil, result = nil, downAt = 0, changedAt = 0, Glow = false, CycleSec = 3, MinShow = 0.35, Acts = nil, Promote = nil, Cards = false, Overview = false, Ctl = nil }
        local ACT_COL = {
                farm = Color3.fromRGB(255, 204, 0), track = Color3.fromRGB(10, 132, 255), media = Color3.fromRGB(255, 204, 0),
                timer = Color3.fromRGB(255, 204, 10), stopwatch = Color3.fromRGB(255, 204, 10), result = Color3.fromRGB(48, 209, 88),
                red = Color3.fromRGB(255, 69, 58), yellow = Color3.fromRGB(255, 204, 0), green = Color3.fromRGB(48, 209, 88),
        }
        Island.Dim = DIM
        DIM.Tick = function() end
        DIM.PromoteLive = function() end
        DIM.PlaceExtras = function() end
        DIM.Extras = {}
        DIM.SetGlow = function() end
        local bubbleRing = new("UIStroke", { Thickness = 2, Color = Color3.fromRGB(255, 204, 0), Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bubble })
        local bubbleAct = new("ImageLabel", {
                BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(18, 18), ImageTransparency = 1, Visible = false, Parent = bubble,
        })
        local bubbleActText = new("TextLabel", {
                BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(34, 18), Text = "", TextColor3 = C.White, TextSize = 12, Font = FONTB,
                TextTransparency = 1, Visible = false, Parent = bubble,
        })
        local actScaleI = new("UIScale", { Scale = 1, Parent = bubbleAct })
        local actScaleT = new("UIScale", { Scale = 1, Parent = bubbleActText })
        local MT_FALLBACK = { media = "M", track = ">", farm = "Q", result = "OK", timer = "T", stopwatch = "S" }
        local bubbleShownKey, bubbleShownText, bubbleShownColor
        function DIM.SetBubbleSkin(sk)
                -- One canonical Music surface at a time: never show the Music toggle
                -- while its long pill or the Music page is the active primary surface.
                if sk and sk.kind == "media" and Island._musicPrimaryVisible == true then
                        sk = nil
                end
                if sk == nil then
                        bubbleShownKey, bubbleShownText, bubbleShownColor = nil, nil, nil
                        bubbleAct.Visible, bubbleActText.Visible = false, false
                        if DIM.NativeCur then DIM.NativeCur.frame.Visible = false DIM.NativeCur = nil end
                        return
                end
                if sk.color ~= bubbleShownColor then
                        bubbleShownColor = sk.color
                        tw(bubbleRing, 0.2, { Color = sk.color or Color3.fromRGB(255, 204, 0) })
                end
                if sk.key ~= bubbleShownKey or sk.text ~= bubbleShownText then
                        if sk.key ~= bubbleShownKey then
                                actScaleI.Scale, actScaleT.Scale = 0.7, 0.7
                                tw(actScaleI, 0.3, { Scale = 1 }, BACK, EOUT)
                                tw(actScaleT, 0.3, { Scale = 1 }, BACK, EOUT)
                        end
                        bubbleShownKey, bubbleShownText = sk.key, sk.text
                        if sk.text then
                                bubbleAct.Visible = false
                                bubbleActText.Text = sk.text
                                bubbleActText.Visible = true
                        else
                                local NK = { farm = "sword", track = "click", media = "music", timer = "alarm", stopwatch = "stopwatch" }
                                local nk = NK[sk.kind]
                                DIM.NativeIcons = DIM.NativeIcons or {}
                                if DIM.NativeCur then DIM.NativeCur.frame.Visible = false DIM.NativeCur = nil end
                                if nk and XC.icon then
                                        local ni = DIM.NativeIcons[nk]
                                        if not ni then
                                                ni = XC.icon(nk, bubble, 20)
                                                ni.frame.AnchorPoint = V2(0.5, 0.5)
                                                ni.frame.Position = UDim2.fromScale(0.5, 0.5)
                                                ni.frame.ZIndex = 3
                                                DIM.NativeIcons[nk] = ni
                                        end
                                        if nk ~= "music" then ni:SetColor(sk.color or C.White) end
                                        ni.frame.Visible = true
                                        DIM.NativeCur = ni
                                        bubbleAct.Visible = false
                                        bubbleActText.Visible = false
                                else
                                        local okI = false
                                        pcall(function() okI = applyIcon(bubbleAct, sk.icon, Creator) and true or false end)
                                        bubbleAct.Visible = okI
                                        bubbleActText.Text = okI and "" or (MT_FALLBACK[sk.kind] or "")
                                        bubbleActText.Visible = not okI
                                end
                        end
                end
        end
        local sp = {
                W = Spring.new(SPEC.Idle.W, SPR.Expand), H = Spring.new(SPEC.Idle.H, SPR.Expand),
                R = Spring.new(SPEC.Idle.R, SPR.Radius), Bubble = Spring.new(0, SPR.Split),
                Press = Spring.new(1, SPR.Press), BPress = Spring.new(1, SPR.Press), Carve = Spring.new(0, SPR.Split),
        }
        for _, s in pairs(sp) do
                s.onTo = function()
                        local w = Island.Wake
                        if w then
                                w()
                        end
                end
        end
        local windowOpen = not (window.Closed == true)
        local compactNow = true
        local bubbleShown = false
        if not windowOpen and cfg.Bubble ~= false then
                sp.Bubble:snap(1)
                sp.Carve:snap(0)
                bubbleShown = true
        end
        local function setSize(W, H, R)
                local grow = (W * H) >= (sp.W.t * sp.H.t)
                local p = grow and SPR.Expand or SPR.Shrink
                sp.W:to(W, p)
                sp.H:to(H, p)
                sp.R:to(R, SPR.Radius)
        end
        local function refreshBubble()
                local shellOpen = Island._lxShellOpen == true or Island._lxShellTransition == true
                local activityBubble = DIM.On == true and DIM.skin ~= nil
                local carveTarget = cfg.Bubble ~= false and activityBubble and not shellOpen and 1 or 0
                if math.abs((sp.Carve.t or 0) - carveTarget) > 0.001 then
                        sp.Carve:to(carveTarget, SPR.Split)
                end
                local show = cfg.Bubble ~= false and not shellOpen and (not windowOpen or activityBubble)
                -- Reconcile both the cached target and the actual spring target. A stale
                -- cache must never leave the menu/activity bubble hidden after Shell closes.
                if show == bubbleShown and math.abs((sp.Bubble.t or 0) - (show and 1 or 0)) < 0.001 then
                        return
                end
                bubbleShown = show
                if show then
                        sp.Bubble:to(1, SPR.BubOpen)
                        sp.Press.v = -1.1
                else
                        sp.Bubble:to(0, SPR.BubClose)
                        sp.Press.v = -2.0
                end
        end
        local views = {}
        local currentView = nil
        local current, live = nil, nil
        local function makeView(name, W, H)
                local viewClass = name == "Card" and "Frame" or "CanvasGroup"
                local props = {
                        Name = name, BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H), Visible = false, ZIndex = 5, Parent = island,
                }
                if viewClass == "CanvasGroup" then props.GroupTransparency = 1 end
                local f = new(viewClass, props)
                local s = new("UIScale", { Scale = 1, Parent = f })
                return { name = name, frame = f, scale = s, W = W, H = H, token = 0 }
        end
        local function makeBody(v, bw, bh, k)
                local b = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(bw, bh), Parent = v.frame,
                })
                new("UIScale", { Scale = k, Parent = b })
                return b
        end
        local function navBar(parent, W, H, withChev)
                local hh = withChev and 22 or 12
                local holder = new("Frame", {
                        Name = "WANav", BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0),
                        Position = UDim2.fromOffset(W / 2, H - hh), Size = UDim2.fromOffset(64, hh), ZIndex = 10, Parent = parent,
                })
                holder.Active = false
                local bar = frame({
                        Name = "WANavBar", BackgroundColor3 = C.White, BackgroundTransparency = 0.38, AnchorPoint = V2(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, withChev and 13 or 3), Size = UDim2.fromOffset(46, 4), ZIndex = 10, Parent = holder,
                })
                bar.Active = false
                corner(bar)
                pcall(function()
                        TweenService:Create(bar, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.12 }):Play()
                end)
                if withChev then
                        local okG, chev = pcall(glyph, holder, "down", 10, C.White, Creator)
                        if okG and chev then
                                chev.Rotation = 180
                                chev.Position = UDim2.new(0.5, 0, 0, 8)
                                pcall(function()
                                        TweenService:Create(chev, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = UDim2.new(0.5, 0, 0, 3) }):Play()
                                end)
                        end
                end
                return holder
        end
        local function tweenViewAlpha(view, alpha, duration, style, direction)
                if view.frame:IsA("CanvasGroup") then
                        if math.abs(view.frame.GroupTransparency - alpha) > 0.02 then
                                tw(view.frame, duration, { GroupTransparency = alpha }, style or QUAD, direction or EOUT)
                        end
                        return
                end
                for _, child in ipairs(view.frame:GetChildren()) do
                        if child:IsA("CanvasGroup") and child.Visible and math.abs(child.GroupTransparency - alpha) > 0.02 then
                                tw(child, duration, { GroupTransparency = alpha }, style or QUAD, direction or EOUT)
                        end
                end
        end
        local function showView(v)
                if v == currentView then
                        if v and v.frame.Parent then
                                v.frame.Visible = true
                                tweenViewAlpha(v, 0, 0.14, QUAD, EOUT)
                                if math.abs(v.scale.Scale - 1) > 0.02 then
                                        tw(v.scale, 0.2, { Scale = 1 }, BACK, EOUT)
                                end
                        end
                        return
                end
                local oldv = currentView
                currentView = v
                do
                        -- [ISL17-8] live blur behind the Overview card (Boncuti-style frosted glass)
                        local isCard = v ~= nil and v.name == "Card"
                        Island._blurFx = Island._blurFx or nil
                        if not Island._blurMax then
                                -- weak devices (low graphics quality) get a lighter blur so the card stays smooth
                                Island._blurMax = 40
                                pcall(function()
                                        local q = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
                                        if q > 0 and q <= 4 then Island._blurMax = 22 end
                                end)
                        end
                        if isCard and not Island._blurFx then
                                pcall(function()
                                        local old = Lighting:FindFirstChild("ThanhduyIslandBlur")
                                        if old then old:Destroy() end
                                        Island._blurFx = new("BlurEffect", { Name = "ThanhduyIslandBlur", Size = 0, Parent = Lighting })
                                end)
                        end
                        if Island._blurFx then
                                pcall(function()
                                        TweenService:Create(Island._blurFx, TweenInfo.new(isCard and 0.4 or 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = isCard and (Island._blurMax or 40) or 0 }):Play()
                                end)
                        end
                        tw(island, isCard and 0.3 or 0.2, { BackgroundTransparency = isCard and 1 or 0 })
                end
                if oldv then
                        oldv.token = oldv.token + 1
                        local t = oldv.token
                        tweenViewAlpha(oldv, 1, 0.12, QUAD, EIN)
                        tw(oldv.scale, 0.16, { Scale = 0.92 }, QUAD, EIN)
                        task.delay(0.18, function()
                                if oldv.token == t then
                                        oldv.frame.Visible = false
                                end
                        end)
                end
                if v then
                        v.token = v.token + 1
                        local t = v.token
                        v.frame.Visible = true
                        tweenViewAlpha(v, 1, 0.01, QUAD, EIN)
                        v.scale.Scale = 0.88
                        task.delay(0.08, function()
                                if destroyed or v.token ~= t then
                                        return
                                end
                                tweenViewAlpha(v, 0, 0.2, QUAD, EOUT)
                                tw(v.scale, 0.34, { Scale = 1 }, BACK, EOUT)
                        end)
                end
        end
        local function present(v, W, H, R, opts)
                opts = opts or {}
                compactNow = opts.compact == true
                -- Track the rendered primary surface, not only queued activity state.
                -- This closes the one-frame race that could duplicate Music as a toggle pill.
                local musicPrimary = v and v.name == "Live"
                if v and v.name == "Card" and type(v.activeKind) == "function" then
                        local okPage, page = pcall(v.activeKind)
                        musicPrimary = okPage and page == "music"
                end
                Island._musicPrimaryVisible = musicPrimary == true
                setSize(W, H, R)
                showView(v)
                refreshBubble()
        end
        local function getView(name, builder)
                if not views[name] then
                        views[name] = builder()
                end
                return views[name]
        end
        local fpsAcc, fpsN, fpsVal = 0, 0, 60
        local function buildIdleClassic()
                local v = makeView("Idle", SPEC.Idle.W, SPEC.Idle.H)
                local f = v.frame
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(17, 17), ImageColor3 = C.Blue, Parent = f,
                })
                local ok, kind = applyIcon(icon, window.Icon, Creator)
                if not ok then
                        ok, kind = applyIcon(icon, "wind", Creator)
                end
                if ok and kind == "lucide" then
                        icon.ImageColor3 = C.Blue
                end
                local right = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(120, 18), Text = "",
                })
                local acc = 0.5
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.5 then
                                return
                        end
                        acc = 0
                        if cfg.IdleText == "fps" then
                                right.Text = tostring(math.floor(fpsVal + 0.5)) .. " fps"
                        elseif cfg.IdleText == "title" then
                                right.Text = tostring(window.Title or "")
                        else
                                right.Text = ""
                        end
                end
                return v
        end
        local function buildIdle()
                if cfg.IdleStyle == "classic" then
                        return buildIdleClassic()
                end
                local v = makeView("Idle", SPEC.Idle.W, SPEC.Idle.H)
                local f = v.frame
                local bg = frame({ BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1), Parent = f })
                new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(38, 38, 42), Color3.fromRGB(4, 4, 6)), Parent = bg })
                corner(bg, SPEC.Idle.R)
                new("UIStroke", { Thickness = 1.2, Color = Color3.new(1, 1, 1), Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bg })
                local idleSp = frame({ BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 2), Size = U2(1, -20, 0.4, 0), Parent = bg })
                idleSp.Active = false
                corner(idleSp)
                new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0, 1), Parent = idleSp })
                local dot = frame({
                        BackgroundColor3 = Color3.fromRGB(235, 235, 240), AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(12, 12), Parent = f,
                })
                corner(dot)
                local lab = label(f, {
                        Font = FONT, TextSize = 13, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 36, 0.5, 0), Size = UDim2.fromOffset(110, 18), Text = "FPS",
                })
                local right = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(80, 18), Text = "",
                })
                local acc = 0.5
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.5 then
                                return
                        end
                        acc = 0
                        if cfg.IdleText == "fps" then
                                local fv = math.floor(fpsVal + 0.5)
                                lab.Text, right.Text = "FPS", tostring(fv)
                                dot.BackgroundColor3 = fv >= 60 and C.StGreen or (fv >= 30 and C.StYellow or C.Red)
                        elseif cfg.IdleText == "title" then
                                lab.Text, right.Text = tostring(window.Title or ""), ""
                        else
                                lab.Text, right.Text = "", ""
                        end
                end
                return v
        end
        local function buildPill()
                local v = makeView("Pill", 330, SPEC.PillH)
                local f = v.frame
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(17, 17), Parent = f,
                })
                local lb = label(f, {
                        Font = FONTB, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0), Size = UDim2.fromOffset(100, 18),
                })
                local right = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(60, 18),
                })
                local bat = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0),
                        Size = UDim2.fromOffset(26, 13), Visible = false, Parent = f,
                })
                local shell = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(23, 13), Parent = bat })
                corner(shell, 4)
                new("UIStroke", { Color = C.White, Transparency = 0.65, Thickness = 1, Parent = shell })
                local fill = frame({
                        BackgroundColor3 = C.Green, Position = UDim2.fromOffset(2, 2), Size = UDim2.fromOffset(19, 9), Parent = shell,
                })
                corner(fill, 2.5)
                local cap = frame({
                        BackgroundColor3 = C.White, BackgroundTransparency = 0.65, Position = UDim2.fromOffset(24, 4.5),
                        Size = UDim2.fromOffset(2, 4), Parent = bat,
                })
                corner(cap, 1)
                local dotF = frame({
                        BackgroundColor3 = C.White, AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(13, 13), Visible = false, Parent = f,
                })
                corner(dotF, 7)
                local AL = {}
                do
                        local GL = Color3.fromRGB(12, 12, 16)
                        AL.glow = frame({ Name = "WAAlGlow", BackgroundColor3 = C.White, BackgroundTransparency = 0.8, AnchorPoint = V2(0.5, 0.5),
                                Position = U2(0, 38, 0.5, 0), Size = UDim2.fromOffset(70, 70), Visible = false, Parent = f })
                        corner(AL.glow)
                        AL.pulse = frame({ Name = "WAAlPulse", BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                                Position = U2(0, 38, 0.5, 0), Size = UDim2.fromOffset(48, 48), Visible = false, Parent = f })
                        corner(AL.pulse)
                        AL.pst = new("UIStroke", { Color = C.White, Thickness = 2, Transparency = 1, Parent = AL.pulse })
                        AL.disc = frame({ Name = "WAAlDisc", BackgroundColor3 = C.White, AnchorPoint = V2(0.5, 0.5),
                                Position = U2(0, 38, 0.5, 0), Size = UDim2.fromOffset(48, 48), Visible = false, Parent = f })
                        corner(AL.disc)
                        AL.grad = new("UIGradient", { Rotation = 45, Color = ColorSequence.new(Color3.fromRGB(139, 255, 204), Color3.fromRGB(18, 137, 91)), Parent = AL.disc })
                        AL.ds = new("UIScale", { Scale = 1, Parent = AL.disc })
                        AL.gi = new("ImageLabel", { BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                                Size = UDim2.fromOffset(20, 20), ImageColor3 = GL, Parent = AL.disc })
                        AL.gt = label(AL.disc, { Font = FONTB, TextSize = 16, TextColor3 = GL, Size = UDim2.fromScale(1, 1), Text = "", Visible = false })
                        AL.sub = label(f, { Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                                TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = U2(0, 50, 0.5, 9),
                                Size = UDim2.fromOffset(100, 14), Visible = false })
                        AL.bar = frame({ Name = "WAAlBar", BackgroundColor3 = C.White, BackgroundTransparency = 0.15, AnchorPoint = V2(0.5, 1),
                                Position = U2(0.5, 0, 1, -2), Size = U2(1, -36, 0, 2), Visible = false, Parent = f })
                        corner(AL.bar)
                        AL.badge = label(f, { Font = FONTB, TextSize = 11, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Right,
                                AnchorPoint = V2(1, 0), Position = U2(1, -12, 0, 5), Size = UDim2.fromOffset(30, 12), Text = "", Visible = false })
                        -- [QM-GL] P78 nen den + liquid glass sang dan ve cuoi pill (thay glass xam)
                        AL.glass = frame({ Name = "WAAlGlass", BackgroundColor3 = C.White, BackgroundTransparency = 0, Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = -1, Parent = f })
                        AL.glass.Active = false
                        new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = AL.glass })
                        new("UIGradient", {
                                Rotation = 0,
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.99), NumberSequenceKeypoint.new(0.78, 0.94), NumberSequenceKeypoint.new(1, 0.86) }),
                                Parent = AL.glass,
                        })
                        local alst = new("UIStroke", { Color = C.White, Thickness = 1, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = AL.glass })
                        new("UIGradient", {
                                Rotation = 0,
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.95), NumberSequenceKeypoint.new(0.8, 0.55), NumberSequenceKeypoint.new(1, 0.3) }),
                                Parent = alst,
                        })
                        AL.nat = {
                                green = XC.icon("check", AL.disc, 30, Color3.fromRGB(7, 13, 14)),
                                red = XC.icon("alert", AL.disc, 30, Color3.fromRGB(7, 13, 14)),
                                yellow = XC.icon("help", AL.disc, 30, Color3.fromRGB(35, 27, 8)),
                        }
                        for _, ni in pairs(AL.nat) do
                                ni.frame.AnchorPoint = V2(0.5, 0.5)
                                ni.frame.Position = UDim2.fromScale(0.5, 0.5)
                                ni.frame.Visible = false
                                ni.frame.ZIndex = 4
                        end
                        AL.tok = 0
                        AL.col = C.White
                        AL.kind = "green"
                end
                local AL_ICON = { red = "circle-alert", yellow = "circle-help", green = "check-circle" }
                local AL_TXT = { red = "!", yellow = "?", green = "v" }
                local function alertShow(b)
                        AL.glow.Visible, AL.pulse.Visible, AL.disc.Visible, AL.bar.Visible = b, b, b, b
                        AL.glass.Visible = b
                        if not b then
                                lb.TextSize = 13
                                AL.sub.TextSize = 11
                                AL.sub.Visible = false
                                AL.badge.Visible = false
                        end
                end
                function v.Squeeze()
                        pcall(function()
                                tw(AL.ds, 0.14, { Scale = 0.7 }, QUAD, EOUT)
                                local W0, H0 = f.Size.X.Offset, f.Size.Y.Offset
                                f.Size = UDim2.fromOffset(W0 * 1.04, H0 * 1.06)
                        end)
                end
                function v.Badge(n)
                        AL.badge.Visible = AL.disc.Visible and (n or 0) > 0
                        AL.badge.Text = "+" .. tostring(n or 0)
                end
                function v.Play(dur)
                        if not AL.disc.Visible then
                                return
                        end
                        AL.tok = AL.tok + 1
                        local tk = AL.tok
                        AL.ds.Scale = 0.3
                        tw(AL.ds, 0.5, { Scale = 1 }, BACK, EOUT)
                        AL.pulse.Size = UDim2.fromOffset(48, 48)
                        AL.pst.Transparency = 0.1
                        tw(AL.pulse, 0.7, { Size = UDim2.fromOffset(112, 112) }, QUAD, EOUT)
                        tw(AL.pst, 0.7, { Transparency = 1 }, QUAD, EOUT)
                        AL.glow.BackgroundTransparency = 0.45
                        tw(AL.glow, 0.9, { BackgroundTransparency = 0.82 }, QUAD, EOUT)
                        AL.bar.Size = U2(1, -36, 0, 2)
                        if dur and dur > 0 then
                                tw(AL.bar, dur, { Size = U2(0, 0, 0, 2) }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
                        end
                        local kd = AL.kind
                        if kd == "red" then
                                task.spawn(function()
                                        for _, dx in ipairs({ 6, -5, 4, -3, 2, 0 }) do
                                                if AL.tok ~= tk then return end
                                                AL.disc.Position = U2(0, 38 + dx, 0.5, 0)
                                                task.wait(0.045)
                                        end
                                end)
                        elseif kd == "yellow" then
                                task.spawn(function()
                                        for _, ang in ipairs({ -16, 13, -9, 5, 0 }) do
                                                if AL.tok ~= tk then return end
                                                AL.disc.Rotation = ang
                                                task.wait(0.06)
                                        end
                                end)
                        end
                end
                local function setAlert(d)
                        local col = d.Dot
                        do
                                local fxA = _G.FARMX
                                if not (fxA and fxA.Enable and fxA.Enable.AlertBlack == false) then
                                        col = Color3.fromRGB(236, 236, 240)
                                end
                        end
                        local kd = d.Kind or "green"
                        AL.col, AL.kind = col, kd
                        alertShow(true)
                        icon.Visible, dotF.Visible, bat.Visible = false, false, false
                        right.Text = ""
                        AL.disc.BackgroundColor3, AL.glow.BackgroundColor3, AL.pst.Color, AL.bar.BackgroundColor3 = col, col, col, col
                        local gradStops = {
                                green = { Color3.fromRGB(139, 255, 204), Color3.fromRGB(18, 137, 91) },
                                red = { Color3.fromRGB(255, 133, 139), Color3.fromRGB(174, 25, 45) },
                                yellow = { Color3.fromRGB(255, 239, 145), Color3.fromRGB(203, 137, 22) },
                        }
                        local gs = gradStops[kd] or gradStops.green
                        AL.grad.Color = ColorSequence.new(gs[1], gs[2])
                        AL.badge.TextColor3 = col
                        AL.disc.Rotation = 0
                        AL.disc.Position = U2(0, 38, 0.5, 0)
                        AL.gi.Visible, AL.gt.Visible = false, false
                        for k2, ni in pairs(AL.nat) do ni.frame.Visible = k2 == kd end
                        -- [QM-BC] P77 thong bao kieu boncuti: 2 dong (tieu de 14 + noi dung 12), cao 64, disc 36, rong 230..360
                        local title = tostring(d.Text or "")
                        local sub = d.Sub and tostring(d.Sub) or ""
                        v.hasSub = not (sub == "" or sub == title)
                        if sub == "" or sub == title then
                                sub = ({ red = "Có lỗi xảy ra", yellow = "Chú ý", green = "Hoàn tất" })[kd] or ""
                        end
                        local two = true
                        lb.Text, lb.TextColor3 = title, d.TextColor or C.White
                        lb.TextSize = 14
                        AL.sub.TextSize = 12
                        AL.sub.Text = sub
                        AL.sub.Visible = true
                        -- Capsule geometry: round ends like Boncuti, with extra room for two lines.
                        local H = 68
                        local x0 = 76
                        local lw = textW(title, 14, FONTB)
                        local sw = textW(sub, 12, FONT)
                        local W = math.clamp(x0 + math.max(lw, sw) + 30, 230, 360)
                        f.Size = UDim2.fromOffset(W, H)
                        lb.Position = U2(0, x0, 0.5, -12)
                        lb.Size = UDim2.fromOffset(W - x0 - 22, 20)
                        AL.sub.Position = U2(0, x0, 0.5, 12)
                        AL.sub.Size = UDim2.fromOffset(W - x0 - 22, 16)
                        v.W, v.H = W, H
                        return W
                end
                function v.Set(d)
                        if d.Dot ~= nil then
                                return setAlert(d)
                        end
                        alertShow(false)
                        v.H = nil
                        local hasIcon, kind = applyIcon(icon, d.Icon, Creator)
                        if hasIcon and kind == "lucide" then
                                icon.ImageColor3 = d.Color or C.Blue
                        end
                        local hasDot = d.Dot ~= nil
                        dotF.Visible = hasDot
                        if hasDot then
                                dotF.BackgroundColor3 = d.Dot
                                hasIcon = true
                        end
                        icon.Visible = hasIcon == true and not hasDot
                        local text = tostring(d.Text or "")
                        lb.Text = text
                        lb.TextColor3 = d.TextColor or C.White
                        local rt = d.Right
                        local hasBat = d.Value ~= nil
                        if hasBat then
                                local val = math.clamp(d.Value, 0, 1)
                                fill.Size = UDim2.fromOffset(math.max(2, 19 * val), 9)
                                fill.BackgroundColor3 = d.Color or C.Green
                                rt = rt or string.format("%d%%", math.floor(val * 100 + 0.5))
                        end
                        bat.Visible = hasBat
                        right.Text = rt or ""
                        right.TextColor3 = d.Color or (hasBat and C.Green or C.Blue)
                        local lw = textW(text, 13, FONTB)
                        local rw = rt and textW(rt, 14, FONTB) or 0
                        local x0 = 16 + (hasIcon and 27 or 0)
                        local extra = (rt and (rw + 14) or 0) + (hasBat and 32 or 0)
                        local W = math.clamp(x0 + lw + 16 + extra, 148, 300)
                        f.Size = UDim2.fromOffset(W, SPEC.PillH)
                        lb.Position = U2(0, x0, 0.5, 0)
                        lb.Size = UDim2.fromOffset(math.max(20, W - x0 - 16 - extra), 18)
                        right.Position = U2(1, -16 - (hasBat and 32 or 0), 0.5, 0)
                        right.Size = UDim2.fromOffset(rw + 4, 18)
                        v.W = W
                        return W
                end
                return v
        end
        local function buildWide()
                local v = makeView("Wide", SPEC.Wide.W, SPEC.Wide.H)
                local f = v.frame
                local tile = frame({
                        BackgroundColor3 = C.Tile, AnchorPoint = V2(0, 0.5), Position = U2(0, 28, 0.5, 0),
                        Size = UDim2.fromOffset(50, 50), Parent = f,
                })
                corner(tile, 14)
                local niClickW = XC.icon("click", tile, 28, C.Blue)
                niClickW.frame.AnchorPoint = V2(0.5, 0.5)
                niClickW.frame.Position = UDim2.fromScale(0.5, 0.5)
                local icon = { Visible = true }
                local letter = label(tile, {
                        Font = FONTB, TextSize = 22, TextColor3 = C.Blue, Size = UDim2.fromScale(1, 1), Text = "",
                })
                letter.Visible = false
                local title = label(f, {
                        Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 39), Size = UDim2.fromOffset(220, 20),
                })
                local sub = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 63),
                        Size = UDim2.fromOffset(220, 16),
                })
                local value = label(f, {
                        Font = FONTB, TextSize = 16, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(410, 42), Size = UDim2.fromOffset(90, 20),
                })
                local unit = label(f, {
                        Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(410, 63), Size = UDim2.fromOffset(90, 14),
                })
                function v.Set(d)
                        niClickW:SetColor(d.Color or C.Blue)
                        letter.Visible = false
                        title.Text = tostring(d.Title or "")
                        sub.Text = tostring(d.Content or "")
                        value.Text = tostring(d.Value or "")
                        unit.Text = tostring(d.Unit or "")
                        value.TextColor3 = d.Color or C.Blue
                        local hasRight = d.Value ~= nil and tostring(d.Value) ~= ""
                        local tw_ = hasRight and 220 or 300
                        title.Size = UDim2.fromOffset(tw_, 20)
                        sub.Size = UDim2.fromOffset(tw_, 16)
                        if not (d.Content and tostring(d.Content) ~= "") then
                                title.Position = UDim2.fromOffset(94, 50)
                        else
                                title.Position = UDim2.fromOffset(94, 39)
                        end
                end
                return v
        end
        local function buildVerify()
                local v = makeView("Verify", SPEC.Square.W, SPEC.Square.H)
                local f = v.frame
                local ring = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(32, 32), Parent = f,
                })
                corner(ring)
                local st = new("UIStroke", { Color = C.White, Thickness = 3, Parent = ring })
                local grad = new("UIGradient", {
                        Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.1),
                                NumberSequenceKeypoint.new(0.55, 0.95), NumberSequenceKeypoint.new(1, 0.9),
                        }),
                        Parent = st,
                })
                local okIcon = glyph(f, "check", 20, C.Green, Creator)
                local badIcon = glyph(f, "x", 18, C.Red, Creator)
                okIcon.Visible, badIcon.Visible = false, false
                local okScale = new("UIScale", { Scale = 0, Parent = okIcon })
                local badScale = new("UIScale", { Scale = 0, Parent = badIcon })
                v.state = "loading"
                function v.Set(state)
                        v.state = state
                        if state == "loading" then
                                grad.Enabled = true
                                st.Color = C.White
                                okIcon.Visible, badIcon.Visible = false, false
                        elseif state == "success" then
                                grad.Enabled = false
                                st.Color = C.Green
                                okIcon.Visible = true
                                okScale.Scale = 0
                                tw(okScale, 0.45, { Scale = 1 }, BACK, EOUT)
                                badIcon.Visible = false
                        else
                                grad.Enabled = false
                                st.Color = C.Red
                                badIcon.Visible = true
                                badScale.Scale = 0
                                tw(badScale, 0.45, { Scale = 1 }, BACK, EOUT)
                                okIcon.Visible = false
                                task.spawn(function()
                                        for _, x in ipairs({ 5, -5, 3, -3, 0 }) do
                                                f.Position = UDim2.new(0.5, x, 0.5, 0)
                                                task.wait(0.045)
                                        end
                                end)
                        end
                end
                function v.Tick()
                        if v.state == "loading" then
                                grad.Rotation = (os.clock() * 360) % 360
                        end
                end
                function v.Smooth()
                        return v.state == "loading"
                end
                return v
        end
        local function buildMedia()
                local v = makeView("Media", SPEC.Large.W, SPEC.Large.H)
                local f = makeBody(v, 366, 200, 0.85)
                local cover = frame({
                        BackgroundColor3 = C.Dim, Position = UDim2.fromOffset(20, 22), Size = UDim2.fromOffset(64, 64), Parent = f,
                })
                corner(cover, 10)
                local niMusicM = XC.icon("music", cover, 64)
                local cimg = new("ImageLabel", {
                        BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Visible = false, Parent = cover,
                })
                corner(cimg, 10)
                local title = label(f, {
                        Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(103, 31), Size = UDim2.fromOffset(200, 22),
                })
                local artist = label(f, {
                        Font = FONT, TextSize = 13, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(103, 56), Size = UDim2.fromOffset(200, 20),
                })
                local wave = {}
                for i = 1, 5 do
                        local b = frame({
                                BackgroundColor3 = Color3.fromRGB(255, 82, 112), AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(314 + (i - 1) * 5, 44),
                                Size = UDim2.fromOffset(2.5, 4), Parent = f,
                        })
                        corner(b)
                        wave[i] = b
                end
                local tl = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(20, 104), Size = UDim2.fromOffset(34, 16), Text = "0:00",
                })
                local tr = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        Position = UDim2.fromOffset(310, 104), Size = UDim2.fromOffset(36, 16), Text = "-0:00",
                })
                local track = frame({
                        BackgroundColor3 = C.Track, Position = UDim2.fromOffset(58, 109.5), Size = UDim2.fromOffset(246, 5), Parent = f,
                })
                corner(track)
                local fillbar = frame({
                        BackgroundColor3 = Color3.fromRGB(255, 82, 112), Size = UDim2.fromScale(0, 1), Parent = track,
                })
                corner(fillbar)
                local mStar = XC.comet(track, Color3.fromRGB(255, 82, 112))
                mStar.Visible = false
                local function ctrl(cx, kind, px)
                        local b = new("TextButton", {
                                BackgroundTransparency = 1, Text = "", AutoButtonColor = false, AnchorPoint = V2(0.5, 0.5),
                                Position = UDim2.fromOffset(cx, 157), Size = UDim2.fromOffset(40, 40), ZIndex = 6, Parent = f,
                        })
                        local s = new("UIScale", { Scale = 1, Parent = b })
                        glyph(b, kind, px, C.White, Creator)
                        pressFx(b, s, 0.86)
                        return b
                end
                v.Prev = ctrl(112, "prev", 20)
                v.Next = ctrl(251, "next", 20)
                v.Collapse = ctrl(319, "down", 18)
                recolor(v.Collapse, C.Sub)
                v.Collapse.Visible = false
                local playBtn = new("TextButton", {
                        BackgroundColor3 = Color3.fromRGB(40, 40, 42), Text = "", AutoButtonColor = false, AnchorPoint = V2(0.5, 0.5),
                        Position = UDim2.fromOffset(183, 157), Size = UDim2.fromOffset(42, 42), ZIndex = 6, Parent = f,
                })
                corner(playBtn)
                local pscale = new("UIScale", { Scale = 1, Parent = playBtn })
                local gPlay = glyph(playBtn, "play", 18, C.White, Creator)
                local gPause = glyph(playBtn, "pause", 18, C.White, Creator)
                v.Play = playBtn
                pressFx(playBtn, pscale, 0.88)
                v.data = nil
                function v.Set(d)
                        v.data = d
                        local custom = d.Cover and d.Cover ~= "rbxassetid://106345650859474"
                        local has = false
                        if custom then has = applyIcon(cimg, d.Cover, Creator) == true end
                        cimg.Visible = has
                        niMusicM.frame.Visible = not has
                        title.Text = tostring(d.Title or "Not Playing")
                        artist.Text = tostring(d.Artist or "")
                        gPlay.Visible = not d.Playing
                        gPause.Visible = d.Playing == true
                end
                function v.Tick()
                        local d = v.data
                        if not d then
                                return
                        end
                        local pos, len = d.Position, d.Length
                        if type(d.Progress) == "function" then
                                local ok, p, l = pcall(d.Progress)
                                if ok then
                                        pos, len = p, l
                                end
                        end
                        if pos and len and len > 0 then
                                local frac = math.clamp(pos / len, 0, 1)
                                fillbar.Size = UDim2.fromScale(frac, 1)
                                mStar.Position = U2(frac, 0, 0.5, 0)
                                mStar.Visible = frac > 0.01
                                tl.Text = fmt(pos)
                                tr.Text = "-" .. fmt(len - pos)
                        end
                        local now = os.clock()
                        for i = 1, 5 do
                                local amp = 0.6 + 0.4 * math.sin(now * 2.3 + i * 1.7)
                                local h = d.Playing and (4 + (0.5 + 0.5 * math.sin(now * 7.5 + i * 1.35)) * 11 * amp) or 3
                                wave[i].Size = UDim2.fromOffset(2.5, h)
                        end
                end
                function v.Smooth()
                        local dd = v.data
                        return dd ~= nil and dd.Playing == true
                end
                return v
        end
        local function buildLive()
                -- Boncuti-style compact Music pill: fixed cover, track title and animated
                -- audio bars only. Controls and progress remain outside this collapsed pill.
                local v = makeView("Live", SPEC.MusicPill.W, SPEC.PillH)
                local f = v.frame
                local cov = new("ImageLabel", {
                        BackgroundColor3 = C.Dim, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(10, SPEC.PillH / 2),
                        Size = UDim2.fromOffset(25, 25), ScaleType = Enum.ScaleType.Crop, Visible = false, Parent = f,
                })
                corner(cov, 7)
                local niMusic = XC.icon("music", f, 25)
                niMusic.frame.AnchorPoint = V2(0, 0.5)
                niMusic.frame.Position = UDim2.fromOffset(10, SPEC.PillH / 2)
                local name = label(f, {
                        Font = FONTB, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(44, SPEC.PillH / 2), Size = UDim2.new(1, -91, 0, 18),
                })
                local wave = {}
                for i = 1, 5 do
                        local b = frame({
                                BackgroundColor3 = Color3.fromRGB(255, 82, 112), AnchorPoint = V2(0.5, 0.5), Position = U2(1, -36 + (i - 1) * 5, 0.5, 0),
                                Size = UDim2.fromOffset(2.5, 4), Parent = f,
                        })
                        corner(b)
                        wave[i] = b
                end
                v.data = nil
                function v.Set(source)
                        local data
                        if type(source) == "table" and source.data then
                                data = source.data
                        elseif type(source) == "table" then
                                data = source
                        elseif v.data then
                                data = v.data
                        elseif live then
                                data = live.data
                        end
                        if not data then return end
                        v.data = data
                        local custom = data.Cover and data.Cover ~= "rbxassetid://106345650859474"
                        local has = false
                        if custom then has = applyIcon(cov, data.Cover, Creator) == true end
                        cov.Visible = has
                        niMusic.frame.Visible = not has
                        name.Text = tostring(data.Title or "")
                end
                function v.Tick()
                        local data = v.data
                        if not data then return end
                        local now = os.clock()
                        for i, b in ipairs(wave) do
                                local amp = 0.6 + 0.4 * math.sin(now * 2.3 + i * 1.7)
                                local h = data.Playing and (4 + (0.5 + 0.5 * math.sin(now * 7.5 + i * 1.35)) * 11 * amp) or 3
                                b.Size = UDim2.fromOffset(2.5, h)
                        end
                end
                function v.Smooth()
                        return v.data ~= nil and v.data.Playing == true
                end
                return v
        end
        local function buildPanel()
                local v = makeView("Panel", SPEC.Panel.W, SPEC.Panel.H)
                local f = makeBody(v, 366, 158, 0.85)
                local tile = frame({
                        BackgroundColor3 = C.Tile, Position = UDim2.fromOffset(18, 16), Size = UDim2.fromOffset(42, 42), Parent = f,
                })
                corner(tile, 12)
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(22, 22), Parent = tile,
                })
                local ok, kind = applyIcon(icon, window.Icon, Creator)
                if ok and kind == "lucide" then
                        icon.ImageColor3 = C.Blue
                end
                label(f, {
                        Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(72, 18), Size = UDim2.fromOffset(270, 20), Text = tostring(window.Title or "WindUI"),
                })
                label(f, {
                        Font = FONT, TextSize = 12, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(72, 38), Size = UDim2.fromOffset(270, 18),
                        Text = tostring(window.Author or ""),
                })
                local vals = {}
                for i, name in ipairs({ "FPS", "PING", "TIME" }) do
                        local x = 18 + (i - 1) * 110
                        label(f, {
                                Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                                Position = UDim2.fromOffset(x, 70), Size = UDim2.fromOffset(100, 14), Text = name,
                        })
                        vals[name] = label(f, {
                                Font = FONTB, TextSize = 18, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Left,
                                Position = UDim2.fromOffset(x, 84), Size = UDim2.fromOffset(100, 24), Text = "--",
                        })
                end
                local function pillBtn(x, w, text, bg)
                        local b = new("TextButton", {
                                BackgroundColor3 = bg, Text = "", AutoButtonColor = false, Position = UDim2.fromOffset(x, 120),
                                Size = UDim2.fromOffset(w, 28), ZIndex = 6, Parent = f,
                        })
                        corner(b)
                        local s = new("UIScale", { Scale = 1, Parent = b })
                        label(b, { Font = FONTB, TextSize = 12, Size = UDim2.fromScale(1, 1), Text = text, ZIndex = 7 })
                        pressFx(b, s, 0.93)
                        return b
                end
                v.Toggle = pillBtn(18, 160, "Toggle Menu", Color3.fromRGB(10, 100, 200))
                v.Done = pillBtn(190, 158, "Done", C.Dim)
                local acc = 0
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.25 then
                                return
                        end
                        acc = 0
                        vals.FPS.Text = tostring(math.floor(fpsVal + 0.5))
                        local ping = "--"
                        pcall(function()
                                ping = string.format("%dms", math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5))
                        end)
                        vals.PING.Text = ping
                        vals.TIME.Text = os.date("%H:%M")
                end
                navBar(v.frame, SPEC.Panel.W, SPEC.Panel.H, false)
                return v
        end
        local function buildTrack()
                local v = makeView("Track", SPEC.Idle.W, SPEC.PillH)
                local f = v.frame
                local niSword = XC.icon("sword", f, 19, C.Gold)
                local niClick = XC.icon("click", f, 19, C.Blue)
                for _, ni in ipairs({ niSword, niClick }) do
                        ni.frame.AnchorPoint = V2(0, 0.5)
                        ni.frame.Position = U2(0, 15, 0.5, 0)
                        ni.frame.Visible = false
                end
                local val = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.new(1, -46, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd, Text = "",
                })
                function v.Set()
                        local lv = live
                        if not lv or lv.kind == "media" then
                                return
                        end
                        local d = lv.data
                        local color = d.Color or (lv.kind == "farm" and C.Gold or C.Blue)
                        niSword:SetColor(color)
                        niClick:SetColor(color)
                        niSword.frame.Visible = lv.kind == "farm"
                        niClick.frame.Visible = lv.kind ~= "farm"
                        val.Text = tostring(d.Compact or d.Value or "")
                        val.TextColor3 = color
                end
                return v
        end
        local function buildTask()
                local v = makeView("Task", SPEC.Task.W, SPEC.Task.H)
                local f = v.frame
                local tile = frame({
                        BackgroundColor3 = C.GoldTile, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(28, 50),
                        Size = UDim2.fromOffset(50, 50), Parent = f,
                })
                corner(tile, 15)
                local niSwordT = XC.icon("sword", tile, 30, C.Gold)
                niSwordT.frame.AnchorPoint = V2(0.5, 0.5)
                niSwordT.frame.Position = UDim2.fromScale(0.5, 0.5)
                local title = label(f, {
                        Font = FONTB, TextSize = 15, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 40),
                        Size = UDim2.fromOffset(210, 20), Text = "",
                })
                local sub = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 62),
                        Size = UDim2.fromOffset(210, 16), Text = "",
                })
                local value = label(f, {
                        Font = FONTB, TextSize = 16, TextColor3 = C.Gold, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(400, 41), Size = UDim2.fromOffset(120, 20), Text = "",
                })
                local unit = label(f, {
                        Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(400, 62), Size = UDim2.fromOffset(120, 14), Text = "",
                })
                local track = frame({
                        BackgroundColor3 = C.Track, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(28, 104),
                        Size = UDim2.fromOffset(372, 4), Parent = f,
                })
                corner(track)
                local fill = frame({ BackgroundColor3 = C.Gold, Size = UDim2.fromScale(0, 1), Parent = track })
                corner(fill)
                local star = XC.comet(track, C.Gold)
                local capL = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(28, 126), Size = UDim2.fromOffset(180, 16), Text = "",
                })
                local capR = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(400, 126), Size = UDim2.fromOffset(180, 16), Text = "",
                })
                local shown = 0
                function v.Set(d)
                        v.data = d
                        local color = d.Color or C.Gold
                        niSwordT:SetColor(color)
                        -- progress is derived from a "12/34" style value when no Progress is supplied
                        v.autoP = nil
                        local ca, cb = string.match(tostring(d.Value or d.Compact or ""), "^%s*(%d+%.?%d*)%s*/%s*(%d+%.?%d*)")
                        if ca and cb and tonumber(cb) and tonumber(cb) > 0 then
                                v.autoP = math.clamp(tonumber(ca) / tonumber(cb), 0, 1)
                        end
                        tile.BackgroundColor3 = d.TileColor or C.GoldTile
                        title.Text = tostring(d.Title or "")
                        sub.Text = tostring(d.Content or "")
                        value.Text = tostring(d.Value or "")
                        value.TextColor3 = color
                        unit.Text = tostring(d.Unit or "")
                        fill.BackgroundColor3 = color
                        XC.cometColor(star, color)
                        capL.Text = tostring(d.Left or "")
                        capR.Text = tostring(d.Right or "")
                end
                function v.Tick(dt)
                        local d = v.data
                        if not d then
                                return
                        end
                        local p = d.Progress
                        if type(p) == "function" then
                                local ok, r = pcall(p)
                                p = ok and r or nil
                        end
                        if p == nil then p = v.autoP end
                        if type(p) == "number" then
                                local target = math.clamp(p, 0, 1)
                                if target >= shown then
                                        local fx = _G.FARMX
                                        local sec = tonumber(fx and fx.Cfg and fx.Cfg.IslandBarSec) or 18
                                        shown = math.min(target, shown + dt / math.max(4, sec))
                                else
                                        shown = shown + (target - shown) * math.min(1, dt * 10)
                                end
                                fill.Size = UDim2.fromScale(shown, 1)
                                star.Position = U2(shown, 0, 0.5, 0)
                                star.Visible = shown > 0.01
                        end
                end
                -- [PHASE143] Restart() runs every time the quest card is expanded (liveJob.start).
                -- It used to force shown = 0, so the bar replayed from the start and crawled back
                -- (dt / IslandBarSec) while the numbers already showed the real count. Now the bar is
                -- placed at the REAL progress at once and only animates when the target changes.
                local lastQuestKey
                function v.Restart()
                        local qd = v.data
                        local p = qd and qd.Progress
                        if type(p) == "function" then
                                local okP, rP = pcall(p)
                                p = okP and rP or nil
                        end
                        if p == nil then p = v.autoP end
                        local key = qd and tostring(qd.Title or "") or ""
                        if type(p) == "number" then
                                shown = math.clamp(p, 0, 1)
                        elseif key ~= lastQuestKey then
                                shown = 0
                        end
                        lastQuestKey = key
                        fill.Size = UDim2.fromScale(shown, 1)
                        star.Position = U2(shown, 0, 0.5, 0)
                        star.Visible = shown > 0.01
                end
                function v.Smooth()
                        local d = v.data
                        if not d then
                                return false
                        end
                        local p = d.Progress
                        if type(p) == "function" then
                                local ok, r = pcall(p)
                                p = ok and r or nil
                        end
                        if p == nil then p = v.autoP end
                        return type(p) == "number" and math.abs(math.clamp(p, 0, 1) - shown) > 0.002
                end
                navBar(v.frame, SPEC.Task.W, SPEC.Task.H, false)
                return v
        end
        local function buildResult()
                local v = makeView("Result", SPEC.Result.W, SPEC.Result.H)
                local f = v.frame
                local ring = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(74, 50),
                        Size = UDim2.fromOffset(52, 52), Parent = f,
                })
                corner(ring)
                local stroke = new("UIStroke", { Color = C.Green, Thickness = 3, Parent = ring })
                local ringScale = new("UIScale", { Scale = 1, Parent = ring })
                local good = glyph(f, "check", 26, C.Green, Creator)
                good.Position = UDim2.fromOffset(74, 50)
                local bad = glyph(f, "x", 22, C.Red, Creator)
                bad.Position = UDim2.fromOffset(74, 50)
                local goodS = new("UIScale", { Scale = 0, Parent = good })
                local badS = new("UIScale", { Scale = 0, Parent = bad })
                local title = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Green, TextXAlignment = Enum.TextXAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(74, 101),
                        Size = UDim2.fromOffset(132, 20), Text = "",
                })
                local sub = label(f, {
                        Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(74, 122),
                        Size = UDim2.fromOffset(132, 14), Text = "",
                })
                function v.Set(d)
                        local ok = d.Success ~= false
                        local color = d.Color or (ok and C.Green or C.Red)
                        stroke.Color = color
                        good.Visible = ok
                        bad.Visible = not ok
                        recolor(ok and good or bad, color)
                        title.Text = tostring(d.Title or "")
                        title.TextColor3 = color
                        sub.Text = tostring(d.Content or "")
                        ringScale.Scale = 0.6
                        tw(ringScale, 0.5, { Scale = 1 }, BACK, EOUT)
                        goodS.Scale, badS.Scale = 0, 0
                        tw(ok and goodS or badS, 0.5, { Scale = 1 }, BACK, EOUT)
                end
                return v
        end
        local queue = {}
        local lives = {}
        -- Primary live-pill order: Data Quest, route tracking, Music, then Timer/Stopwatch.
        local LIVE_ORDER = { "farm", "track", "media", "timer", "stopwatch" }
        local LIVE_RANK = {}
        for i, kind in ipairs(LIVE_ORDER) do LIVE_RANK[kind] = i end
        local runJob, dismissJob, goIdle, showLive
        local lastTouch = os.clock()
        local function touch()
                lastTouch = os.clock()
                XC.touched = lastTouch
        end
        local function pickLive()
                live = nil
                if Island._pin and not lives[Island._pin] then Island._pin = nil end
                if Island._pin then live = lives[Island._pin] return end
                for _, k in ipairs(LIVE_ORDER) do
                        if lives[k] then
                                live = lives[k]
                                break
                        end
                end
        end
        local function removeQueued(job)
                for i, j in ipairs(queue) do
                        if j == job then
                                table.remove(queue, i)
                                return
                        end
                end
        end
        local function buildActPill(kind)
                local isT = kind == "timer"
                local col = ACT_COL[kind]
                local v = makeView(isT and "TimerPill" or "WatchPill", SPEC.TimerPill.W, SPEC.PillH)
                local f = v.frame
                local bg = frame({ BackgroundColor3 = isT and Color3.fromRGB(53, 40, 20) or Color3.fromRGB(40, 28, 50), Size = UDim2.fromScale(1, 1), Parent = f })
                corner(bg, SPEC.Idle.R)
                new("UIStroke", { Thickness = 3, Color = col, Transparency = 0.15, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bg })
                local dot = frame({
                        BackgroundColor3 = col, AnchorPoint = V2(0.5, 0.5), Position = U2(0, 21, 0.5, 0),
                        Size = UDim2.fromOffset(10, 10), Parent = f,
                })
                corner(dot)
                local dscale = new("UIScale", { Scale = 1, Parent = dot })
                local niAct = XC.icon(isT and "alarm" or "stopwatch", f, 19, col)
                niAct.frame.AnchorPoint = V2(0, 0.5)
                niAct.frame.Position = U2(0, 13, 0.5, 0)
                local icoScale = niAct.scale
                local hasIco = true
                dot.Visible = false
                label(f, {
                        Font = FONT, TextSize = 13, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, hasIco and 38 or 34, 0.5, 0), Size = UDim2.fromOffset(84, 18), Text = isT and "Timer" or "Watch",
                })
                local val = label(f, {
                        Font = FONTB, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(56, 18), Text = "",
                })
                TweenService:Create(icoScale, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Scale = 1.12 }):Play()
                local acc, last = 1, nil
                function v.Set()
                        acc = 1
                end
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.25 then
                                return
                        end
                        acc = 0
                        local okA, acts = pcall(function() return DIM.Acts and DIM.Acts() or {} end)
                        if not okA or type(acts) ~= "table" then
                                return
                        end
                        for _, a in ipairs(acts) do
                                if a.kind == kind and a.text ~= last then
                                        last = a.text
                                        val.Text = a.text or ""
                                end
                        end
                end
                return v
        end
        local CARD_ORDER = { "home", "music", "cross", "timer", "watch" }
        local function buildCard()
                local v = makeView("Card", SPEC.Card.W, SPEC.Card.H)
                local f = v.frame
                v.page, v.pages, v.dots = nil, {}, {}
                local ORANGE, PURPLE, RED = ACT_COL.timer, ACT_COL.stopwatch, C.Red
                local WHITE, SUB = Color3.new(1, 1, 1), C.Sub
                local function pageH(name)
                        return SPEC.Card.H
                end
                local function idxOf(name)
                        for i, n in ipairs(CARD_ORDER) do
                                if n == name then
                                        return i
                                end
                        end
                        return 1
                end
                local function actOf(kind)
                        local ok, acts = pcall(function() return DIM.Acts and DIM.Acts() or {} end)
                        if ok and type(acts) == "table" then
                                for _, a in ipairs(acts) do
                                        if a.kind == kind then
                                                return a
                                        end
                                end
                        end
                        return nil
                end
                local function avail()
                        -- Overview, Music and Longxgen are permanent destinations.
                        -- Each live Timer / Stopwatch owns a separate icon slot on the Liquid Glass axis.
                        local out = { "home", "music", "cross" }
                        local active = { timer = actOf("timer") ~= nil, watch = actOf("stopwatch") ~= nil }
                        if active.timer then out[#out + 1] = "timer" end
                        if active.watch then out[#out + 1] = "watch" end
                        return out
                end
                local function newPage(name, c1, c2, c3)
                        local pg = new("CanvasGroup", {
                                Name = "Page_" .. name, BackgroundTransparency = 1, GroupTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(SPEC.Card.W, pageH(name)), Visible = false, Parent = f,
                        })
                        -- [ISL21] Boncuti body: Overview / Music / Timer / Stopwatch get the solid dark gradient
                        -- (30,30,35 -> 2,2,4) of Boncuti's island instead of the see-through glass. Longxgen ("cross") keeps glass.
                        local solid = name ~= "cross"
                        local bgf = frame({ BackgroundColor3 = WHITE, BackgroundTransparency = solid and 0 or 0.5, Size = UDim2.fromScale(1, 1), Parent = pg })
                        corner(bgf, SPEC.Card.R)
                        local dk = Color3.new(0, 0, 0)
                        if solid then
                                new("UIGradient", {
                                        Rotation = 90,
                                        Color = ColorSequence.new({
                                                ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 35):Lerp(c1, 0.16)),
                                                ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 2, 4):Lerp(c3, 0.1)),
                                        }),
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.02), NumberSequenceKeypoint.new(1, 0.02) }),
                                        Parent = bgf,
                                })
                        else
                        new("UIGradient", {
                                Rotation = 90,
                                Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, c1:Lerp(dk, 0.62)),
                                        ColorSequenceKeypoint.new(0.5, c2:Lerp(dk, 0.7)),
                                        ColorSequenceKeypoint.new(1, c3:Lerp(dk, 0.75)),
                                }),
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 0.55) }),
                                Parent = bgf,
                        })
                        end
                        local glassRim = new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.7, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bgf })
                        new("UIGradient", {
                                Rotation = 90,
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.85), NumberSequenceKeypoint.new(1, 0.5) }),
                                Parent = glassRim,
                        })
                        v.pages[name] = { frame = pg, bgf = bgf }
                        return pg
                end
                local function section(parent)
                        return new("CanvasGroup", { BackgroundTransparency = 1, GroupTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = parent })
                end
                local function grabber(parent)
                        corner(frame({
                                BackgroundColor3 = Color3.fromRGB(150, 150, 156), BackgroundTransparency = 0.45,
                                Position = UDim2.fromOffset(152, 6), Size = UDim2.fromOffset(36, 4), Parent = parent,
                        }))
                end
                local function mkBtn(parent, x, y, w, h, color, text, size)
                        local b = new("TextButton", {
                                BackgroundColor3 = color, Text = text, Font = FONTB, TextSize = size or 15, TextColor3 = WHITE,
                                AutoButtonColor = false, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Parent = parent,
                        })
                        corner(b, math.floor(h / 2))
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.94)
                        XC.glass(b)
                        if Creator and Creator.FGElastic then pcall(Creator.FGElastic, b) end
                        return b
                end
                local function addTabs(parent)
                        local NAV_LABELS = {
                                home = "Overview", music = "Music", cross = "Longxgen",
                                timer = "Timer", watch = "Stopwatch",
                        }
                        local NAV_ORDER = { "home", "music", "cross", "timer", "watch" }
                        local SLOT, TAB_W, TAB_H = 58, 56, 22
                        -- [ISL17-6] Liquid-glass axis (iOS-style lens): glass track + refractive lens that
                        -- stretches with velocity, swells when pressed and keeps inertia on release.
                        local seg = frame({
                                Name = "LiquidAxis", BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.9,
                                Position = UDim2.fromOffset(80, 151), Size = UDim2.fromOffset(180, 28), Parent = parent,
                        })
                        seg.ClipsDescendants = false
                        corner(seg, 14)
                        new("UIGradient", {
                                Rotation = 90,
                                Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 195, 220)),
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.84), NumberSequenceKeypoint.new(1, 0.93) }),
                                Parent = seg,
                        })
                        local segRim = new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.45, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = seg })
                        new("UIGradient", {
                                Rotation = 90,
                                Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.82), NumberSequenceKeypoint.new(1, 0.4),
                                }), Parent = segRim,
                        })
                        local segHi = frame({
                                Name = "TrackHighlight", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.7,
                                AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 1), Size = U2(1, -18, 0, 1), ZIndex = 2, Parent = seg,
                        })
                        segHi.Active = false
                        new("UIGradient", {
                                Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
                                }), Parent = segHi,
                        })
                        pcall(function() if XC and XC.glass then XC.glass(seg) end end)

                        -- lens glow (soft light thrown on the track)
                        local glow = frame({
                                Name = "LensGlow", BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.95,
                                AnchorPoint = V2(0.5, 0.5), Size = UDim2.fromOffset(TAB_W + 14, TAB_H + 10), ZIndex = 3, Parent = seg,
                        })
                        glow.Active = false
                        corner(glow, 999)
                        new("UIGradient", {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) }),
                                Rotation = 90, Parent = glow,
                        })
                        -- the lens itself
                        local sel = frame({
                                Name = "Lens", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.95,
                                AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(3 + TAB_W / 2, 14),
                                Size = UDim2.fromOffset(TAB_W, TAB_H), ZIndex = 4, Parent = seg,
                        })
                        sel.Active = false
                        sel.ClipsDescendants = true
                        corner(sel, 999)
                        new("UIGradient", {
                                Rotation = 90,
                                Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                                        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(214, 208, 246)),
                                        ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 180, 255)),
                                }),
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.82), NumberSequenceKeypoint.new(0.5, 0.97), NumberSequenceKeypoint.new(1, 0.86) }),
                                Parent = sel,
                        })
                        local rim = new("UIStroke", { Thickness = 1.3, Color = Color3.new(1, 1, 1), Transparency = 0.1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = sel })
                        local rimG = new("UIGradient", {
                                Rotation = 35,
                                Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.0), NumberSequenceKeypoint.new(0.32, 0.78),
                                        NumberSequenceKeypoint.new(0.68, 0.84), NumberSequenceKeypoint.new(1, 0.04),
                                }), Parent = rim,
                        })
                        -- specular band (top)
                        local sheen = frame({
                                BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.62,
                                AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 1), Size = U2(1, -14, 0, 6), ZIndex = 5, Parent = sel,
                        })
                        sheen.Active = false
                        corner(sheen, 999)
                        new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0, 1), Parent = sheen })
                        -- caustic (bottom)
                        local caustic = frame({
                                BackgroundColor3 = Color3.fromRGB(190, 215, 255), BackgroundTransparency = 0.78,
                                AnchorPoint = V2(0.5, 1), Position = U2(0.5, 0, 1, -1), Size = U2(1, -20, 0, 6), ZIndex = 5, Parent = sel,
                        })
                        caustic.Active = false
                        corner(caustic, 999)
                        new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0.1), Parent = caustic })
                        -- chromatic aberration at the lens edges
                        local abL = frame({
                                BackgroundColor3 = Color3.fromRGB(90, 225, 255), BackgroundTransparency = 0.88,
                                Position = UDim2.fromOffset(0, 0), Size = UDim2.new(0, 9, 1, 0), ZIndex = 5, Parent = sel,
                        })
                        abL.Active = false
                        new("UIGradient", { Transparency = NumberSequence.new(0, 1), Parent = abL })
                        local abR = frame({
                                BackgroundColor3 = Color3.fromRGB(255, 95, 205), BackgroundTransparency = 0.88,
                                AnchorPoint = V2(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 9, 1, 0), ZIndex = 5, Parent = sel,
                        })
                        abR.Active = false
                        new("UIGradient", { Transparency = NumberSequence.new(1, 0), Parent = abR })
                        local scl = new("UIScale", { Scale = 1, Parent = sel })
                        local fgk = nil

                        local buttons, activityIcons, slotPages = {}, {}, {}
                        for i, name in ipairs(NAV_ORDER) do
                                local b = new("TextButton", {
                                        BackgroundTransparency = 1, Text = NAV_LABELS[name], Font = FONTB,
                                        TextSize = 10, TextColor3 = SUB, TextTruncate = Enum.TextTruncate.AtEnd,
                                        AutoButtonColor = false, Position = UDim2.fromOffset(3 + SLOT * (i - 1), 3),
                                        Size = UDim2.fromOffset(TAB_W, TAB_H), Visible = false,
                                        ZIndex = 5, Parent = seg,
                                })
                                b.TextScaled = true
                                new("UITextSizeConstraint", { MaxTextSize = 11, MinTextSize = 7, Parent = b })
                                local ics = {}
                                for _, kn in ipairs({ "timer", "watch" }) do
                                        local ic = XC.icon(kn == "timer" and "alarm" or "stopwatch", b, 19, kn == "timer" and ACT_COL.timer or ACT_COL.stopwatch)
                                        ic.frame.AnchorPoint = V2(0.5, 0.5)
                                        ic.frame.Position = UDim2.fromScale(0.5, 0.5)
                                        ic.frame.ZIndex = 7
                                        ic.frame.Visible = false
                                        ic.frame.GroupTransparency = 1
                                        ic.scale.Scale = 0.6
                                        ics[kn] = ic
                                end
                                activityIcons[i] = { icons = ics, kind = nil, token = 0 }
                                buttons[i] = b
                        end

                        -- Own critically-tuned springs (shared across pages so the lens never "restarts").
                        local function mkSpr(x0, k, c)
                                local o = { x = x0, v = 0, t = x0, k = k, c = c }
                                function o:to(t) self.t = t end
                                function o:snap(x) self.x, self.v, self.t = x, 0, x end
                                function o:step(h)
                                        local n = math.max(1, math.ceil(h / 0.008))
                                        local dt = h / n
                                        for _ = 1, n do
                                                self.v = self.v + (self.k * (self.t - self.x) - self.c * self.v) * dt
                                                self.x = self.x + self.v * dt
                                        end
                                end
                                return o
                        end
                        v.navShared = v.navShared or { x = 3, v = 0 }
                        local shared = v.navShared
                        local navSpring = mkSpr(shared.x, 430, 27)   -- slight liquid overshoot
                        local warpSpring = mkSpr(0, 520, 20)         -- press swell (bouncy)
                        local tiltSpring = mkSpr(0, 300, 24)
                        local drag, enabled, layoutKey = nil, true, nil
                        -- [ISL19] two-edge liquid stretch (reference video, 60fps): the LEADING edge chases the
                        -- target fast, the TRAILING edge lags behind, so the lens elongates mid-travel,
                        -- squashes a touch in height and re-condenses when it lands.
                        local trail = { x = shared.x, v = 0 }
                        local slotCount = 3
                        local lastClock = os.clock()

                        local function pagesNow()
                                local a = avail()
                                if type(a) ~= "table" or #a == 0 then
                                        return { "home", "music", "cross" }
                                end
                                return a
                        end
                        local function indexOf(name, pages)
                                for i, item in ipairs(pages or pagesNow()) do
                                        if item == name then return i end
                                end
                                return nil
                        end
                        local function nearest(x, pages)
                                local count = #(pages or pagesNow())
                                return math.clamp(math.floor((x - 3) / SLOT + 0.5) + 1, 1, count)
                        end
                        local function selectedX(name, pages)
                                local idx = indexOf(name, pages) or 1
                                return 3 + SLOT * (idx - 1)
                        end
                        local function disconnectDrag(d)
                                for _, c in ipairs(d and d.conns or {}) do
                                        pcall(function() c:Disconnect() end)
                                end
                        end
                        local function snapToCurrent()
                                local pages = pagesNow()
                                navSpring:to(selectedX(v.page or "home", pages), { r = 0.28, d = 0.76 })
                                warpSpring:to(0)
                                tiltSpring:to(0)
                        end
                        local function setActivityIcon(i, b, name)
                                local state = activityIcons[i]
                                if not state then return end
                                local kind = (name == "timer" or name == "watch") and name or nil
                                if state.kind == kind then
                                        if kind then b.Text = "" end
                                        return
                                end
                                state.token = state.token + 1
                                local token = state.token
                                state.kind = kind
                                if kind then
                                        b.Text = ""
                                        b.Visible = true
                                end
                                for k, ic in pairs(state.icons) do
                                        local on = k == kind
                                        if on then
                                                ic.frame.Visible = true
                                                ic.scale.Scale = 0.6
                                                TweenService:Create(ic.frame, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { GroupTransparency = 0 }):Play()
                                                TweenService:Create(ic.scale, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
                                        else
                                                TweenService:Create(ic.frame, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { GroupTransparency = 1 }):Play()
                                                TweenService:Create(ic.scale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.6 }):Play()
                                        end
                                end
                                task.delay(0.2, function()
                                        if state.token ~= token then return end
                                        for k, ic in pairs(state.icons) do
                                                if k ~= state.kind then ic.frame.Visible = false end
                                        end
                                        if state.kind == nil and slotPages[i] == nil then
                                                b.Visible = false
                                        end
                                end)
                                if not kind then
                                        b.Visible = name ~= nil
                                end
                        end
                        local function layout()
                                local pages = pagesNow()
                                local key = table.concat(pages, "|")
                                local changed = key ~= layoutKey
                                slotCount = #pages
                                if changed then
                                        layoutKey = key
                                        local width = 6 + SLOT * slotCount
                                        seg.Size = UDim2.fromOffset(width, 28)
                                        seg.Position = UDim2.fromOffset(math.floor((SPEC.Card.W - width) / 2), 151)
                                        for i, b in ipairs(buttons) do
                                                local name = pages[i]
                                                slotPages[i] = name
                                                setActivityIcon(i, b, name)
                                                if name then
                                                        b.Visible = true
                                                        b.Position = UDim2.fromOffset(3 + SLOT * (i - 1), 3)
                                                        b.Size = UDim2.fromOffset(TAB_W, TAB_H)
                                                        if name ~= "timer" and name ~= "watch" then
                                                                b.Text = NAV_LABELS[name] or name
                                                        end
                                                elseif not activityIcons[i] or activityIcons[i].kind == nil then
                                                        b.Visible = false
                                                end
                                        end
                                        if drag then
                                                local d = drag
                                                drag = nil
                                                v.dragging = false
                                                disconnectDrag(d)
                                                navSpring:snap(selectedX(v.page or "home", pages))
                                                warpSpring:to(0)
                                                tiltSpring:to(0)
                                        else
                                                navSpring:snap(selectedX(v.page or "home", pages))
                                        end
                                end
                                for i, b in ipairs(buttons) do
                                        local name = pages[i]
                                        b.Active = enabled and name ~= nil
                                        b.TextColor3 = name == v.page and WHITE or Color3.fromRGB(205, 198, 226)
                                        local iconState = activityIcons[i]
                                        if iconState and iconState.kind and iconState.icons[iconState.kind] then
                                                iconState.icons[iconState.kind]:SetColor(name == v.page and WHITE or (iconState.kind == "timer" and ACT_COL.timer or ACT_COL.stopwatch))
                                        end
                                end
                        end
                        local function setPage(name)
                                layout()
                                local pages = pagesNow()
                                if indexOf(name, pages) ~= nil then
                                        navSpring:to(selectedX(name, pages), { r = 0.27, d = 0.74 })
                                end
                                for i, b in ipairs(buttons) do
                                        b.TextColor3 = pages[i] == name and WHITE or Color3.fromRGB(205, 198, 226)
                                end
                        end
                        local function setActive(on)
                                local was = enabled
                                enabled = on == true
                                if enabled and not was then
                                        navSpring.x, navSpring.v = shared.x, shared.v
                                end
                                for i, b in ipairs(buttons) do
                                        b.Active = enabled and b.Visible
                                end
                                if not enabled and drag then
                                        local d = drag
                                        drag = nil
                                        v.dragging = false
                                        disconnectDrag(d)
                                        snapToCurrent()
                                end
                        end
                        local function render()
                                local x, vx = navSpring.x, navSpring.v
                                if drag then vx = drag.velocity or 0 end
                                local press = math.clamp(warpSpring.x, -0.2, 1.4)
                                local gap = x - trail.x                       -- + : travelling right
                                local ag = math.abs(gap)
                                local lo = math.min(x, trail.x)
                                local hi = math.max(x, trail.x) + TAB_W
                                local w = (hi - lo) + press * 12
                                local h = TAB_H + press * 6 - math.min(ag * 0.11, 7)
                                local cx = (lo + hi) / 2
                                sel.Size = UDim2.fromOffset(w, h)
                                sel.Position = UDim2.fromOffset(cx, 14)
                                sel.Rotation = math.clamp(vx * 0.002, -2, 2)
                                glow.Size = UDim2.fromOffset(w + 14 + press * 6, h + 10 + press * 4)
                                glow.Position = UDim2.fromOffset(cx, 15)
                                local mv = math.clamp(ag / 22, 0, 1)         -- 0 rest .. 1 fully stretched
                                glow.BackgroundTransparency = 0.96 - math.clamp(press, 0, 1) * 0.1 - mv * 0.05
                                sel.BackgroundTransparency = 0.95 - math.clamp(press, 0, 1) * 0.05 - mv * 0.05
                                local k = math.clamp(math.abs(vx) / 700, 0, 1)
                                abL.BackgroundTransparency = 0.9 - k * 0.3 - math.clamp(press, 0, 1) * 0.1
                                abR.BackgroundTransparency = 0.9 - k * 0.3 - math.clamp(press, 0, 1) * 0.1
                                sheen.Position = U2(0.5, math.clamp(-gap * 0.25, -8, 8), 0, 1)
                                rimG.Rotation = 35 + math.clamp(gap * 1.2, -30, 30)
                                if enabled then shared.x, shared.v = x, navSpring.v end
                        end
                        local function advance(dt)
                                if not drag then
                                        navSpring:step(dt)
                                end
                                warpSpring:step(dt)
                                tiltSpring:step(dt)
                                -- trailing edge: softer spring chasing the leading one (stiffer when far = liquid snap-back)
                                do
                                        local n = math.max(1, math.ceil(dt / 0.008))
                                        local h2 = dt / n
                                        for _ = 1, n do
                                                trail.v = trail.v + (170 * (navSpring.x - trail.x) - 21 * trail.v) * h2
                                                trail.x = trail.x + trail.v * h2
                                        end
                                        if math.abs(navSpring.x - trail.x) < 0.02 and math.abs(trail.v) < 0.3 then
                                                trail.x, trail.v = navSpring.x, 0
                                        end
                                end
                                render()
                        end
                        local function finishDrag(d)
                                if drag ~= d then return end
                                drag = nil
                                v.dragging = false
                                touch()
                                disconnectDrag(d)
                                local pages = pagesNow()
                                -- project where inertia would carry the lens, then pick the nearest slot
                                if os.clock() - (d.lastT or 0) > 0.09 then d.velocity = 0 end
                                local predicted = navSpring.x + math.clamp(d.velocity or 0, -900, 900) * 0.11
                                local targetIndex = d.moved and nearest(predicted, pages) or math.clamp(d.idx, 1, #pages)
                                local name = pages[targetIndex]
                                navSpring.v = math.clamp(d.velocity or 0, -1400, 1400)   -- inertia from the finger
                                navSpring.t = 3 + SLOT * (targetIndex - 1)
                                warpSpring.t = 0
                                if enabled and name and name ~= v.page and currentView == v then
                                        v.Go(name)
                                elseif name then
                                        setPage(name)
                                else
                                        snapToCurrent()
                                end
                        end
                        local function begin(idx, inp)
                                local ut = inp.UserInputType
                                if not enabled or (ut ~= Enum.UserInputType.MouseButton1 and ut ~= Enum.UserInputType.Touch) or drag then
                                        return
                                end
                                local pages = pagesNow()
                                if not pages[idx] then return end
                                local d = {
                                        x0 = inp.Position.X, l0 = navSpring.x, lastTx = navSpring.x,
                                        lastT = os.clock(), velocity = 0, moved = false, idx = idx, conns = {},
                                }
                                drag = d
                                v.dragging = true
                                touch()
                                warpSpring.t = 1   -- lens swells under the finger
                                local minX, maxX = 3, 3 + SLOT * (#pages - 1)
                                local function update(i)
                                        if drag ~= d or not i or not i.Position then return end
                                        local dx = i.Position.X - d.x0
                                        if not d.moved and math.abs(dx) < 4 then return end
                                        d.moved = true
                                        local raw = d.l0 + dx
                                        local tx = raw
                                        -- iOS-style rubber band beyond the edges
                                        if raw < minX then tx = minX + (raw - minX) * 0.32
                                        elseif raw > maxX then tx = maxX + (raw - maxX) * 0.32 end
                                        local now = os.clock()
                                        local elapsed = math.max(now - d.lastT, 0.001)
                                        local inst = (tx - d.lastTx) / elapsed
                                        d.velocity = (d.velocity or 0) * 0.45 + inst * 0.55
                                        d.lastTx, d.lastT = tx, now
                                        navSpring.x, navSpring.v, navSpring.t = tx, 0, tx   -- instant: lens sits under the finger
                                        -- [ISL20] live page follow (reference video): the moment the lens crosses onto another tab
                                        -- the page crossfades in right away - no waiting for the finger to lift.
                                        do
                                                local nm = pages[nearest(tx, pages)]
                                                if nm and nm ~= v.page and enabled and currentView == v then
                                                        d.liveSwitched = true
                                                        pcall(v.Go, nm)
                                                end
                                        end
                                        render()
                                end
                                d.conns[1] = UserInputService.InputChanged:Connect(function(i)
                                        if i ~= inp and not (ut == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement) then
                                                return
                                        end
                                        update(i)
                                end)
                                d.conns[2] = UserInputService.InputEnded:Connect(function(i)
                                        if i == inp or (ut == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseButton1) then
                                                finishDrag(d)
                                        end
                                end)
                        end
                        for i, b in ipairs(buttons) do
                                b.InputBegan:Connect(function(inp) begin(i, inp) end)
                        end
                        layout()
                        render()
                        do
                                local hb
                                hb = RunService.Heartbeat:Connect(function()
                                        if not seg.Parent then
                                                hb:Disconnect()
                                                return
                                        end
                                        local now = os.clock()
                                        local h = math.clamp(now - lastClock, 0, 0.05)
                                        lastClock = now
                                        if h > 0 and (drag or enabled or math.abs(navSpring.v) > 0.5 or math.abs(navSpring.x - navSpring.t) > 0.05) then
                                                advance(h)
                                        end
                                end)
                        end
                        return {
                                seg = seg, sel = sel, buttons = buttons,
                                SetActive = setActive, Layout = layout, SetPage = setPage,
                                Step = function(dt)
                                        local now = os.clock()
                                        local h = math.clamp(now - lastClock, 0, 0.05)
                                        lastClock = now
                                        if h > 0 then advance(h) end
                                end,
                        }
                end
                local function tabLayout(tabs)
                        if tabs and tabs.Layout then tabs.Layout() end
                end
                local function tabSet(tabs, name)
                        if tabs and tabs.SetPage then tabs.SetPage(name) end
                end
                function v.UpdateDots()
                        local a = avail()
                        for _, ds in pairs(v.dots) do
                                local totalW = 0
                                for i = 1, #a do
                                        totalW = totalW + ((a[i] == v.page) and 16 or 6) + (i > 1 and 6 or 0)
                                end
                                local x = (SPEC.Card.W - totalW) / 2
                                for i = 1, 5 do
                                        local d = ds[i]
                                        if a[i] then
                                                local cur = a[i] == v.page
                                                local w = cur and 16 or 6
                                                d.Visible = true
                                                tw(d, 0.25, {
                                                        Position = UDim2.fromOffset(x, 160), Size = UDim2.fromOffset(w, 6),
                                                        BackgroundColor3 = cur and Color3.fromRGB(247, 245, 243) or Color3.fromRGB(143, 123, 93),
                                                })
                                                x = x + w + 6
                                        else
                                                d.Visible = false
                                        end
                                end
                        end
                end
                local function ctl()
                        return DIM.Ctl
                end
                local function fluxFor(name, pg, ribs, blobCol, bx, by)
                        -- [ISL17-8] flux backgrounds removed: pages are clear glass over the live blur.
                        if true then
                                return
                        end
                        local en = _G.FARMX and _G.FARMX.Enable
                        if en and en.IslandFlux == false then
                                return
                        end
                        local bgf = v.pages[name].bgf
                        bgf.ClipsDescendants = true
                        corner(pg, SPEC.Card.R)
                        v.fluxT = v.fluxT or {}
                        local list = {}
                        v.fluxT[name] = list
                        local fl = { ribs = {}, blob = nil }
                        v.fluxG = v.fluxG or {}
                        v.fluxG[name] = fl
                        local NSK = NumberSequenceKeypoint.new
                        for _, d in ipairs(ribs) do
                                local w, h, rot, cx, cy, ca, cb, tr, drift = d[1], d[2], d[3], d[4], d[5], d[6], d[7], d[8], d[9]
                                local rb = frame({
                                        Name = "WAFlux", BackgroundColor3 = Color3.new(1, 1, 1), AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(cx, cy),
                                        Size = UDim2.fromOffset(w, h), Rotation = rot, Parent = bgf,
                                })
                                rb.Active = false
                                corner(rb, math.floor(h / 2))
                                local rg = new("UIGradient", { Color = ColorSequence.new(ca, cb), Transparency = NumberSequence.new({ NSK(0, 1), NSK(0.5, tr), NSK(1, 1) }), Parent = rb })
                                fl.ribs[#fl.ribs + 1] = { g = rg }
                                if drift and not (en and en.IslandFluxDrift == false) then
                                        list[#list + 1] = TweenService:Create(rb, TweenInfo.new(6.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = UDim2.fromOffset(cx + drift[1], cy + drift[2]) })
                                end
                        end
                        local blob = frame({ Name = "WAFlux", BackgroundColor3 = blobCol, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(bx, by), Size = UDim2.fromOffset(150, 150), Parent = bgf })
                        blob.Active = false
                        corner(blob)
                        new("UIGradient", { Rotation = 45, Transparency = NumberSequence.new({ NSK(0, 0.55), NSK(1, 1) }), Parent = blob })
                        fl.blob = blob
                end
                local function glassText(l, tint)
                        new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), tint), Parent = l })
                        new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.55, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = l })
                end
                local home = newPage("home", Color3.fromRGB(128, 64, 216), Color3.fromRGB(80, 40, 172), Color3.fromRGB(28, 14, 96))
                grabber(home)
                fluxFor("home", home, {
                        { 470, 84, -24, 80, 40, Color3.fromRGB(255, 110, 214), Color3.fromRGB(150, 92, 255), 0.3, { 24, 12 } },
                        { 440, 96, 22, 270, 150, Color3.fromRGB(92, 160, 255), Color3.fromRGB(190, 110, 255), 0.34, { -22, -10 } },
                        { 300, 70, 35, 330, 40, Color3.fromRGB(255, 160, 96), Color3.fromRGB(255, 90, 170), 0.42, { -18, 14 } },
                        { 360, 60, -10, 200, 110, Color3.fromRGB(255, 170, 230), Color3.fromRGB(120, 100, 255), 0.46, nil },
                }, Color3.fromRGB(255, 140, 210), 300, 14)
                local hTop, hMid, hBot = section(home), section(home), section(home)
                local clock = label(hTop, {
                        Font = FONTB, TextSize = 40, TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(20, 14), Size = UDim2.fromOffset(160, 48), Text = "00:00",
                })
                new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(206, 190, 255)), Parent = clock })
                new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.55, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = clock })
                local dateL = label(hTop, {
                        Font = FONT, TextSize = 13, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(22, 64), Size = UDim2.fromOffset(160, 18), Text = "",
                })
                local function chip(y)
                        local c = frame({ BackgroundColor3 = WHITE, BackgroundTransparency = 0.8, Position = UDim2.fromOffset(216, y), Size = UDim2.fromOffset(108, 28), Parent = hTop })
                        corner(c)
                        XC.glass(c)
                        local d = frame({ BackgroundColor3 = C.Green, AnchorPoint = V2(0, 0.5), Position = U2(0, 12, 0.5, 0), Size = UDim2.fromOffset(8, 8), Parent = c })
                        corner(d)
                        local t = label(c, {
                                Font = FONTB, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
                                AnchorPoint = V2(0, 0.5), Position = U2(0, 28, 0.5, 0), Size = UDim2.fromOffset(76, 18), Text = "",
                        })
                        return d, t
                end
                local fpsDot, fpsT = chip(16)
                local pingDot, pingT = chip(48)
                local tiles = {}
                local function tile(i, title, color)
                        local b = new("TextButton", {
                                BackgroundColor3 = color or Color3.fromRGB(255, 255, 255), BackgroundTransparency = color and 0.16 or 0.8, Text = "", AutoButtonColor = false,
                                Position = UDim2.fromOffset(18 + (i - 1) * 78, 93), Size = UDim2.fromOffset(70, 50), Parent = hMid,
                        })
                        corner(b, 16)
                        XC.glass(b)
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.94)
                        label(b, { Font = FONTB, TextSize = 13, AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 8), Size = UDim2.fromOffset(68, 18), Text = title })
                        local sub = label(b, { Font = FONT, TextSize = 12, TextColor3 = Color3.fromRGB(226, 216, 252), AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 27), Size = UDim2.fromOffset(68, 16), Text = "" })
                        tiles[i] = { b = b, sub = sub }
                        return b
                end
                local tWin, tTim, tWat, tMus = tile(1, "Window", Color3.fromRGB(25, 135, 243)), tile(2, "Timer"), tile(3, "Stopwatch"), tile(4, "Music")
                tWin.Activated:Connect(function()
                        touch()
                        if destroyed or not window then return end
                        local isOpen = windowOpen or window.Closed == false
                        if isOpen then
                                pcall(function() window:Close() end)
                        else
                                window.__OverviewOpen = true
                                pcall(function() window:Open() end)
                                window.__OverviewOpen = nil
                        end
                end)
                tTim.Activated:Connect(function()
                        touch()
                        local c = ctl()
                        if c and c.Timer then
                                if c.Timer.state == "idle" then
                                        c.TimerStart(c.minutes)
                                end
                                -- [ISL22] same path as the Stopwatch tile: jump to the Timer page as soon as the activity
                                -- is registered, and if the card was not the current view re-open it so the island expands.
                                task.delay(0.08, function()
                                        if destroyed then return end
                                        if currentView == v then
                                                if actOf("timer") then v.Go("timer") end
                                        else
                                                pcall(function() return Island.OpenOverview("timer") end)
                                        end
                                end)
                        end
                end)
                tWat.Activated:Connect(function()
                        touch()
                        local c = ctl()
                        if c and c.WatchToggle then
                                c.WatchToggle()
                                -- The Stopwatch activity is registered synchronously by WatchToggle;
                                -- move the Liquid Glass selector onto its new icon after the page list refreshes.
                                task.delay(0.08, function()
                                        if not destroyed and currentView == v and actOf("stopwatch") then
                                                v.Go("watch")
                                        end
                                end)
                        end
                end)
                tMus.Activated:Connect(function() touch() if actOf("media") then v.Go("music") end end)
                local tabsH = addTabs(hBot)
                local music = newPage("music", Color3.fromRGB(56, 56, 61), Color3.fromRGB(53, 39, 21), Color3.fromRGB(84, 54, 7))
                fluxFor("music", music, {
                        { 470, 84, -24, 80, 36, Color3.fromRGB(255, 170, 60), Color3.fromRGB(255, 90, 120), 0.5, { 24, 12 } },
                        { 440, 96, 22, 270, 130, Color3.fromRGB(255, 120, 80), Color3.fromRGB(200, 80, 200), 0.56, { -22, -10 } },
                        { 360, 60, -10, 200, 100, Color3.fromRGB(255, 200, 120), Color3.fromRGB(255, 110, 150), 0.66, nil },
                }, Color3.fromRGB(255, 150, 80), 300, 10)
                grabber(music)
                local cover = frame({ BackgroundColor3 = WHITE, Position = UDim2.fromOffset(17, 14), Size = UDim2.fromOffset(54, 54), Parent = music })
                corner(cover, 10)
                new("UIGradient", { Rotation = 45, Color = ColorSequence.new(ORANGE, RED), Parent = cover })
                new("UIStroke", { Thickness = 1.2, Color = Color3.new(1, 1, 1), Transparency = 0.45, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = cover })
                local note = label(cover, { Font = FONTB, TextSize = 26, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = "" })
                XC.icon("music", cover, 54)
                local cimg = new("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Visible = false, Parent = cover })
                corner(cimg, 10)
                local mTitle = label(music, { Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(82, 18), Size = UDim2.fromOffset(200, 22), Text = "Not Playing" })
                local mArtist = label(music, { Font = FONT, TextSize = 13, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(82, 41), Size = UDim2.fromOffset(200, 18), Text = "" })
                local eq = {}
                for i = 1, 5 do
                        local b = frame({ BackgroundColor3 = ORANGE, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(302 + (i - 1) * 5.5, 40), Size = UDim2.fromOffset(3, 4), Parent = music })
                        corner(b)
                        eq[i] = b
                end
                local mTrack = frame({ BackgroundColor3 = Color3.fromRGB(93, 79, 59), Position = UDim2.fromOffset(17, 80), Size = UDim2.fromOffset(306, 5), Parent = music })
                corner(mTrack)
                local mFill = frame({ BackgroundColor3 = Color3.fromRGB(255, 176, 32), Size = UDim2.fromScale(0, 1), Parent = mTrack })
                corner(mFill)
                local knob = XC.comet(mTrack, Color3.fromRGB(255, 176, 32))
                local tl = label(music, { Font = FONT, TextSize = 11, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(17, 92), Size = UDim2.fromOffset(60, 14), Text = "0:00" })
                local tr = label(music, { Font = FONT, TextSize = 11, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Right, Position = UDim2.fromOffset(263, 92), Size = UDim2.fromOffset(60, 14), Text = "0:00" })
                local function circleBtn(cx, d, color, alpha)
                        local b = new("TextButton", {
                                BackgroundColor3 = color, BackgroundTransparency = alpha, Text = "", AutoButtonColor = false, AnchorPoint = V2(0.5, 0.5),
                                Position = UDim2.fromOffset(cx, 122), Size = UDim2.fromOffset(d, d), ZIndex = 6, Parent = music,
                        })
                        corner(b)
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.88)
                        XC.glass(b)
                        return b
                end
                local function sym(parent, text, size, col)
                        return label(parent, { Font = FONTB, TextSize = size, TextColor3 = col, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = text, ZIndex = 7 })
                end
                local prevB = circleBtn(108, 40, Color3.fromRGB(60, 48, 32), 0.15)
                local playB = circleBtn(170, 52, WHITE, 0)
                local nextB = circleBtn(231, 40, Color3.fromRGB(60, 48, 32), 0.15)
                sym(prevB, "|<", 14, WHITE)
                sym(nextB, ">|", 14, WHITE)
                local playSym = sym(playB, ">", 22, C.Black)
                local pauseSym = glyph(playB, "pause", 20, C.Black, Creator)
                pauseSym.ZIndex = 7
                local function md()
                        return lives.media and lives.media.data or nil
                end
                playB.Activated:Connect(function()
                        touch()
                        local dd = md()
                        if not dd then return end
                        dd.Playing = not dd.Playing
                        if dd.OnPlay then task.spawn(pcall, dd.OnPlay, dd.Playing) end
                end)
                prevB.Activated:Connect(function() touch() local dd = md() if dd and dd.OnPrev then task.spawn(pcall, dd.OnPrev) end end)
                nextB.Activated:Connect(function() touch() local dd = md() if dd and dd.OnNext then task.spawn(pcall, dd.OnNext) end end)
                local tabsM = addTabs(music)
                local timer = newPage("timer", Color3.fromRGB(56, 56, 61), Color3.fromRGB(53, 39, 21), Color3.fromRGB(84, 54, 7))
                fluxFor("timer", timer, {
                        { 440, 70, -22, 80, 30, Color3.fromRGB(255, 170, 60), Color3.fromRGB(255, 90, 120), 0.5, { 22, 10 } },
                        { 420, 80, 20, 270, 120, Color3.fromRGB(255, 120, 80), Color3.fromRGB(200, 80, 200), 0.56, { -20, -8 } },
                }, Color3.fromRGB(255, 150, 80), 300, 10)
                label(timer, { Font = FONTB, TextSize = 12, TextColor3 = ORANGE, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(22, 16), Size = UDim2.fromOffset(100, 16), Text = "Timer" })
                local tBig = label(timer, { Font = FONTB, TextSize = 48, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(300, 60), Text = "0:00" })
                glassText(tBig, Color3.fromRGB(255, 224, 190))
                local tTrack = frame({ BackgroundColor3 = Color3.fromRGB(93, 79, 59), Position = UDim2.fromOffset(18, 84), Size = UDim2.fromOffset(304, 8), Parent = timer })
                corner(tTrack)
                local tFill = frame({ BackgroundColor3 = ORANGE, Size = UDim2.fromScale(1, 1), Parent = tTrack })
                corner(tFill)
                local tStar = XC.comet(tTrack, ORANGE)
                -- [ISL28] rebuilt controls: Pause/Resume | +30s | Stop
                local pauseT = mkBtn(timer, 18, 100, 96, 36, Color3.fromRGB(98, 76, 44), "Pause", 14)
                local addB = mkBtn(timer, 122, 100, 96, 36, Color3.fromRGB(98, 76, 44), "+30s", 14)
                local stopB = mkBtn(timer, 226, 100, 96, 36, RED, "Stop", 14)
                pauseT.Activated:Connect(function() touch() local c = ctl() if c and c.TimerToggle then c.TimerToggle() end end)
                addB.Activated:Connect(function() touch() local c = ctl() if c and c.TimerAdd then c.TimerAdd(30) end end)
                stopB.Activated:Connect(function() touch() local c = ctl() if c and c.TimerStop then c.TimerStop() end end)
                local tabsT = addTabs(timer)
                local watch = newPage("watch", Color3.fromRGB(56, 56, 60), Color3.fromRGB(43, 28, 55), Color3.fromRGB(64, 31, 82))
                fluxFor("watch", watch, {
                        { 440, 70, -22, 80, 30, Color3.fromRGB(170, 90, 255), Color3.fromRGB(255, 100, 200), 0.5, { 22, 10 } },
                        { 420, 80, 20, 270, 120, Color3.fromRGB(110, 120, 255), Color3.fromRGB(220, 100, 255), 0.56, { -20, -8 } },
                }, Color3.fromRGB(200, 110, 255), 300, 10)
                label(watch, { Font = FONTB, TextSize = 12, TextColor3 = PURPLE, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(22, 16), Size = UDim2.fromOffset(120, 16), Text = "Stopwatch" })
                local wBig = label(watch, { Font = FONTB, TextSize = 44, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(310, 54), Text = "00:00.00" })
                glassText(wBig, Color3.fromRGB(226, 205, 255))
                local lapL = label(watch, { Font = FONT, TextSize = 12, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(22, 74), Size = UDim2.fromOffset(300, 16), Text = "" })
                local pauseB = mkBtn(watch, 18, 96, 96, 36, PURPLE, "Start", 15)
                local lapB = mkBtn(watch, 122, 96, 96, 36, Color3.fromRGB(80, 59, 91), "Lap", 15)
                local resetB = mkBtn(watch, 226, 96, 96, 36, Color3.fromRGB(80, 59, 91), "Reset", 15)
                pauseB.Activated:Connect(function() touch() local c = ctl() if c and c.WatchToggle then c.WatchToggle() end end)
                lapB.Activated:Connect(function() touch() local c = ctl() if c and c.WatchLap then c.WatchLap() end end)
                resetB.Activated:Connect(function() touch() local c = ctl() if c and c.WatchReset then c.WatchReset() end end)
                local tabsW = addTabs(watch)
                local crossPg = newPage("cross", Color3.fromRGB(60, 60, 64), Color3.fromRGB(60, 56, 54), Color3.fromRGB(10, 50, 100))
                grabber(crossPg)
                v.cross = XC.mountCard(crossPg, v.pages.cross.bgf:FindFirstChildOfClass("UIGradient")) or {}
                fluxFor("cross", crossPg, {
                        { 440, 70, -22, 90, 36, Color3.fromRGB(255, 110, 214), Color3.fromRGB(150, 92, 255), 0.5, { 22, 10 } },
                        { 420, 80, 20, 260, 128, Color3.fromRGB(92, 160, 255), Color3.fromRGB(190, 110, 255), 0.55, { -20, -8 } },
                        { 340, 56, -8, 190, 100, Color3.fromRGB(255, 170, 230), Color3.fromRGB(120, 100, 255), 0.66, nil },
                }, Color3.fromRGB(255, 140, 210), 300, 12)
                v.cross.flux = (function()
                        local gs = {}
                        for _, ch in ipairs(v.pages.cross.bgf:GetChildren()) do
                                if ch.Name == "WAFlux" then
                                        local g = ch:FindFirstChildOfClass("UIGradient")
                                        if g then
                                                gs[#gs + 1] = g
                                        end
                                end
                        end
                        local hv = Instance.new("NumberValue")
                        hv.Value = 0.78
                        local function col(h, dh, sat, val)
                                return Color3.fromHSV((h + dh) % 1, sat, val)
                        end
                        local function apply(h)
                                if gs[1] then gs[1].Color = ColorSequence.new(col(h, 0, 0.7, 1), col(h, 0.12, 0.65, 1)) end
                                if gs[2] then gs[2].Color = ColorSequence.new(col(h, 0.5, 0.6, 1), col(h, 0.62, 0.65, 1)) end
                                if gs[3] then gs[3].Color = ColorSequence.new(col(h, 0.08, 0.5, 1), col(h, -0.1, 0.6, 1)) end
                                if gs[4] then gs[4].Color = ColorSequence.new(col(h, -0.04, 0.7, 1)) end
                        end
                        hv.Changed:Connect(apply)
                        apply(hv.Value)
                        return function(c)
                                local th = c:ToHSV()
                                local cur = hv.Value % 1
                                local delta = ((th - cur + 0.5) % 1) - 0.5
                                TweenService:Create(hv, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Value = hv.Value + delta }):Play()
                        end
                end)()
                local tabsC = addTabs(crossPg)
                -- [QM-GL] P76 liquid glass boncuti (Sheen/Caustic/Rim) + flux cho music/timer/watch/cross | nguon: boncuti Glass.Skin | gan tai: truoc pageTransitionToken
                do
                        local fxg = _G.FARMX
                        if not (fxg and fxg.Enable and fxg.Enable.PageGlass == false) then
                                v.fluxT = v.fluxT or {}
                                local function glassFor(name, accent)
                                        local pg = v.pages[name]
                                        local host = pg and pg.bgf
                                        if not host or not (Creator and Creator.LGApply) then
                                                return
                                        end
                                        Creator.LGApply(host, { corner = UD(0, SPEC.Card.R), touch = false, always = true })
                                end
                                -- [ISL21] solid Boncuti page: no glass lens on music
                                -- [ISL21] solid Boncuti page: no glass lens on timer
                                -- [ISL21] solid Boncuti page: no glass lens on watch
                                pcall(glassFor, "cross", Color3.fromRGB(120, 180, 255))
                        end
                end
                local pageTransitionToken = 0
                local pageTabs = { home = tabsH, music = tabsM, cross = tabsC, timer = tabsT, watch = tabsW }
                local function activatePageTabs(name)
                        for pageName, tabs in pairs(pageTabs) do
                                tabs.SetActive(pageName == name)
                        end
                end
                function v.Go(name, instant)
                        local newp = v.pages[name]
                        if not newp then
                                return
                        end
                        if v.page == name then
                                local currentPage = v.pages[name]
                                if currentPage then
                                        currentPage.frame.Visible = true
                                        if currentPage.frame.GroupTransparency > 0.02 then
                                                tw(currentPage.frame, 0.14, { GroupTransparency = 0 }, QUAD, EOUT)
                                        end
                                        currentPage.frame.Position = UDim2.fromScale(0.5, 0.5)
                                end
                                activatePageTabs(name)
                                for _, tb in pairs(pageTabs) do
                                        tabLayout(tb)
                                        tabSet(tb, name)
                                end
                                return
                        end
                        pageTransitionToken = pageTransitionToken + 1
                        local thisTransition = pageTransitionToken
                        local oldName = v.page
                        local oldp = oldName and v.pages[oldName]
                        local way = oldName and ((idxOf(name) >= idxOf(oldName)) and 1 or -1) or 1
                        activatePageTabs(name)
                        v.page = name
                        if currentView == v then
                                setSize(SPEC.Card.W, pageH(name), SPEC.Card.R)
                        end
                        for pageName, pageData in pairs(v.pages) do
                                if pageName ~= name and pageName ~= oldName and pageData.frame.Visible then
                                        pageData.frame.Visible = false
                                        pageData.frame.GroupTransparency = 1
                                        pageData.frame.Position = UDim2.fromScale(0.5, 0.5)
                                end
                        end
                        if oldp then
                                tw(oldp.frame, 0.16, { GroupTransparency = 1, Position = UDim2.new(0.5, -way * 20, 0.5, 0) }, QUAD, EIN)
                                task.delay(0.18, function()
                                        if pageTransitionToken == thisTransition and v.page ~= oldName then
                                                oldp.frame.Visible = false
                                                oldp.frame.GroupTransparency = 1
                                                oldp.frame.Position = UDim2.fromScale(0.5, 0.5)
                                        end
                                end)
                        end
                        newp.frame.Visible = true
                        if instant or not oldp then
                                newp.frame.Position = UDim2.fromScale(0.5, 0.5)
                                newp.frame.GroupTransparency = 0
                        else
                                newp.frame.Position = UDim2.new(0.5, way * 28, 0.5, 0)
                                newp.frame.GroupTransparency = 1
                                tw(newp.frame, 0.34, { GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5) }, Enum.EasingStyle.Quint, EOUT)
                        end
                        if pageTabs[name] then
                                for _, tb in pairs(pageTabs) do
                                        tabLayout(tb)
                                        tabSet(tb, name)
                                end
                                activatePageTabs(name)
                        end
                        if v.fluxT then
                                for pn, list in pairs(v.fluxT) do
                                        for _, t in ipairs(list) do
                                                if pn == name then t:Play() else t:Pause() end
                                        end
                                end
                        end
                        if name == "cross" then
                                XC.cardShow(v.cross, function() return v.page == "cross" and not destroyed end)
                        else
                                XC.cardHide()
                        end
                        if name == "home" then
                                for i, sec in ipairs({ hTop, hMid, hBot }) do
                                        sec.GroupTransparency = 1
                                        task.delay(0.04 * (i - 1) + 0.05, function()
                                                if not destroyed and v.page == "home" then
                                                        tw(sec, 0.25, { GroupTransparency = 0 })
                                                end
                                        end)
                                end
                        else
                                for _, sec in ipairs({ hTop, hMid, hBot }) do
                                        sec.GroupTransparency = 0
                                end
                        end
                        v.UpdateDots()
                        -- [QM-FIX] P83e: sau khi chuyen trang, dua moi thu ve trang thai cuoi (tween bi huy khi keo qua lai nhanh)
                        task.delay(0.45, function()
                                if destroyed or pageTransitionToken ~= thisTransition or v.page ~= name then
                                        return
                                end
                                for pn, pd in pairs(v.pages) do
                                        if pn == name then
                                                pd.frame.Visible = true
                                                if pd.frame.GroupTransparency > 0.02 then
                                                        pd.frame.GroupTransparency = 0
                                                end
                                                pd.frame.Position = UDim2.fromScale(0.5, 0.5)
                                        elseif pd.frame.Visible then
                                                pd.frame.Visible = false
                                                pd.frame.GroupTransparency = 1
                                        end
                                end
                                if name == "home" then
                                        for _, sec in ipairs({ hTop, hMid, hBot }) do
                                                if sec.GroupTransparency > 0.02 then
                                                        sec.GroupTransparency = 0
                                                end
                                        end
                                end
                                if currentView == v then
                                        setSize(SPEC.Card.W, pageH(name), SPEC.Card.R)
                                end
                                for _, tb in pairs(pageTabs) do
                                        tabLayout(tb)
                                        tabSet(tb, name)
                                end
                        end)
                end
                function v.Open(page)
                        page = v.pages[page] and page or "home"
                        pageTransitionToken = pageTransitionToken + 1
                        for _, p in pairs(v.pages) do
                                p.frame.Visible = false
                                p.frame.GroupTransparency = 1
                                p.frame.Position = UDim2.fromScale(0.5, 0.5)
                        end
                        v.page = nil
                        v.Go(page, true)
                        present(v, SPEC.Card.W, pageH(page), SPEC.Card.R, {})
                end
                function v.activeKind()
                        local p = v.page
                        return p == "music" and "media" or (p == "timer" and "timer" or (p == "watch" and "stopwatch" or nil))
                end
                function v.Set() end
                function v.Smooth()
                        return v.page ~= nil
                end
                local accA, accF, accH, accW = 1, 1, 1, 1
                local accR, lastRB = 1, nil
                local function applyRainbow(c)
                        if lastRB and math.abs(lastRB.R - c.R) + math.abs(lastRB.G - c.G) + math.abs(lastRB.B - c.B) < 0.012 then
                                return
                        end
                        lastRB = c
                        local fg = v.fluxG and v.fluxG.music
                        local h, sat = c:ToHSV()
                        if fg then
                                for i, r in ipairs(fg.ribs) do
                                        r.g.Color = ColorSequence.new(Color3.fromHSV(h, math.clamp(sat * 0.8, 0, 1), 1), Color3.fromHSV((h + 0.05 * i) % 1, math.clamp(sat * 0.65, 0, 1), 1))
                                end
                                if fg.blob then fg.blob.BackgroundColor3 = c end
                        end
                        mFill.BackgroundColor3 = c
                        XC.cometColor(knob, c)
                        for i = 1, #eq do eq[i].BackgroundColor3 = c end
                end
                local fAcc, fN, fV, pingV = 0, 0, 60, 0
                local lastLaps, lastTxt = 0, {}
                local function setTxt(key, obj, text)
                        if lastTxt[key] ~= text then
                                lastTxt[key] = text
                                obj.Text = text
                        end
                end
                function v.Tick(dt)
                        for _, tb in pairs(pageTabs) do
                                if tb.Step then tb.Step(dt) end
                        end
                        fAcc, fN = fAcc + dt, fN + 1
                        if fAcc >= 0.5 then
                                fV, fAcc, fN = fN / fAcc, 0, 0
                        end
                        local pg = v.page
                        if not pg or destroyed then
                                return
                        end
                        local now = os.clock()
                        accA = accA + dt
                        if accA >= 0.25 then
                                accA = 0
                                for _, tb in pairs(pageTabs) do tabLayout(tb) end
                                if now - lastTouch > 20 and current and current.kind == "card" and not v.dragging then
                                        dismissJob(current)
                                        return
                                end
                                local ok = false
                                for _, n in ipairs(avail()) do
                                        if n == pg then
                                                ok = true
                                        end
                                end
                                if not ok then
                                        v.Go("home")
                                        return
                                end
                                v.UpdateDots()
                        end
                        if pg == "home" then
                                accH = accH + dt
                                if accH >= 0.5 then
                                        accH = 0
                                        setTxt("clock", clock, os.date("%H:%M"))
                                        setTxt("date", dateL, os.date("%d/%m/%Y"))
                                        local fv = math.floor(fV + 0.5)
                                        setTxt("fps", fpsT, fv .. " FPS")
                                        fpsDot.BackgroundColor3 = fv >= 55 and C.Green or (fv >= 30 and C.StYellow or C.Red)
                                        pcall(function()
                                                pingV = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
                                        end)
                                        setTxt("ping", pingT, pingV .. " ms")
                                        pingDot.BackgroundColor3 = pingV < 100 and C.Green or (pingV < 200 and C.StYellow or C.Red)
                                        tiles[1].sub.Text = windowOpen and "Open" or "Closed"
                                        tWin.BackgroundColor3 = windowOpen and Color3.fromRGB(25, 135, 243) or Color3.fromRGB(60, 67, 77)
                                        local c = ctl()
                                        local ta, wa, ma = actOf("timer"), actOf("stopwatch"), actOf("media")
                                        tiles[2].sub.Text = ta and ta.text or string.format("%d:00", c and c.minutes or 5)
                                        tiles[3].sub.Text = wa and wa.text or "0:00"
                                        tiles[4].sub.Text = ma and ((md() and md().Playing) and "Playing" or "Paused") or "Stopped"
                                end
                        elseif pg == "music" then
                                accR = accR + dt
                                if accR >= 0.1 then
                                        accR = 0
                                        local fxr = _G.FARMX
                                        if not (fxr and fxr.Enable and fxr.Enable.IslandMusicRainbow == false) then
                                                applyRainbow(rainbowAt(now, 10, 2))
                                        end
                                end
                                local d = md()
                                local playing = d and d.Playing == true
                                for i = 1, 5 do
                                        eq[i].Size = UDim2.fromOffset(3, playing and (4 + math.abs(math.sin(now * 6 + i * 0.9)) * 10) or 3)
                                end
                                playSym.Visible = not playing
                                pauseSym.Visible = playing
                                accF = accF + dt
                                if accF >= 0.1 and d then
                                        accF = 0
                                        setTxt("title", mTitle, tostring(d.Title or "Not Playing"))
                                        setTxt("artist", mArtist, tostring(d.Artist or ""))
                                        local has = false
                                        if d.Cover ~= lastTxt.coverKey then
                                                lastTxt.coverKey = d.Cover
                                                has = applyIcon(cimg, d.Cover, Creator) == true
                                                cimg.Visible, note.Visible = has, not has
                                        end
                                        local pos, len = d.Position, d.Length
                                        if type(d.Progress) == "function" then
                                                local okP, p1, l1 = pcall(d.Progress)
                                                if okP then
                                                        pos, len = p1, l1
                                                end
                                        end
                                        if pos and len and len > 0 then
                                                local r = math.clamp(pos / len, 0, 1)
                                                mFill.Size = UDim2.fromScale(r, 1)
                                                knob.Position = U2(r, 0, 0.5, 0)
                                                setTxt("tl", tl, fmt(pos))
                                                setTxt("tr", tr, "-" .. fmt(len - pos))
                                        end
                                end
                        elseif pg == "timer" then
                                local a = actOf("timer")
                                if a then
                                        setTxt("tbig", tBig, a.text or "0:00")
                                        setTxt("tpause", pauseT, a.paused and "Resume" or "Pause")
                                        tFill.Size = UDim2.fromScale(math.clamp(a.ring or 0, 0, 1), 1)
                                        tStar.Position = U2(math.clamp(a.ring or 0, 0, 1), 0, 0.5, 0)
                                elseif v.page == "timer" then
                                        -- [ISL28] timer finished / stopped while its page is open: fall back to Overview
                                        task.defer(function() if not destroyed and v.page == "timer" then v.Go("home") end end)
                                end
                        elseif pg == "watch" then
                                accW = accW + dt
                                if accW >= 0.05 then
                                        accW = 0
                                        local c = ctl()
                                        if c and c.WatchElapsed then
                                                local e = c.WatchElapsed()
                                                local cs = math.floor(e * 100) % 100
                                                setTxt("wbig", wBig, string.format("%02d:%02d.%02d", math.floor(e / 60), math.floor(e) % 60, cs))
                                                setTxt("pause", pauseB, (c.Watch.state == "run") and "Pause" or "Start")
                                                local laps = c.Watch.laps or {}
                                                if #laps ~= lastLaps then
                                                        lastLaps = #laps
                                                        lapL.Text = laps[1] and string.format("Lap %d  %s", #laps, fmt(laps[1])) or ""
                                                        lapL.Position, lapL.TextTransparency = UDim2.fromOffset(22, 76), 1
                                                        tw(lapL, 0.2, { Position = UDim2.fromOffset(22, 84), TextTransparency = 0 })
                                                end
                                        end
                                end
                        end
                end
                local PAGE_TINT = {
                        home = { Color3.fromRGB(60, 60, 64), 0.0 },
                        music = { Color3.fromRGB(255, 176, 32), 0.06 },
                        timer = { Color3.fromRGB(255, 159, 10), 0.06 },
                        watch = { Color3.fromRGB(191, 90, 242), 0.06 },
                }
                for name, pg in pairs(v.pages) do
                        local tint = frame({
                                Name = "Tint_" .. name, BackgroundColor3 = WHITE, BackgroundTransparency = 1,
                                Size = UDim2.fromScale(1, 1), ZIndex = 1, Parent = pg.frame,
                        })
                        corner(tint, SPEC.Card.R)
                        new("UIGradient", {
                                Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.4),
                                        NumberSequenceKeypoint.new(1, 1),
                                }), Rotation = 90, Parent = tint,
                        })
                        pg.tint = tint
                        navBar(pg.frame, SPEC.Card.W, pageH(name), true)
                end
                local function applyOverlay(name)
                        local f = _G.FARMX
                        if f and f.Enable and f.Enable.DimOverlay == false then return end
                        local pg = v.pages[name]
                        if not pg or not pg.tint then return end
                        local spec = PAGE_TINT[name]
                        if not spec then
                                tw(pg.tint, 0.35, { BackgroundTransparency = 1 })
                                return
                        end
                        pg.tint.BackgroundColor3 = spec[1]
                        tw(pg.tint, 0.35, { BackgroundTransparency = spec[2] })
                end
                v.ApplyOverlay = applyOverlay
                local swipeStartX, swipeStartY, swipeActive = nil, nil, false
                local function swipeBegin(i)
                        local f = _G.FARMX
                        if f and f.Enable and f.Enable.DimSwipe == false then return end
                        if currentView ~= v then return end
                        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                                swipeStartX, swipeStartY, swipeActive = i.Position.X, i.Position.Y, true
                        end
                end
                local function swipeEnd(i)
                        if not swipeActive then return end
                        swipeActive = false
                        if currentView ~= v then return end
                        local dx = i.Position.X - (swipeStartX or 0)
                        local dy = i.Position.Y - (swipeStartY or 0)
                        if dy <= -44 and math.abs(dy) > math.abs(dx) * 1.25 then
                                touch()
                                if XC.swipe then XC.swipe() end
                                return
                        end
                        if math.abs(dx) < 44 or math.abs(dx) < math.abs(dy) * 1.5 then return end
                        local a = avail()
                        local cur = v.page
                        local curIdx = idxOf(cur or "home")
                        local newIdx
                        if dx < 0 then
                                newIdx = math.min(curIdx + 1, #a)
                        else
                                newIdx = math.max(curIdx - 1, 1)
                        end
                        if newIdx ~= curIdx and a[newIdx] then
                                touch()
                                v.Go(a[newIdx])
                        end
                end
                hit.InputBegan:Connect(swipeBegin)
                hit.InputEnded:Connect(swipeEnd)
                hitPad.InputBegan:Connect(swipeBegin)
                hitPad.InputEnded:Connect(swipeEnd)
                local seekHit = new("TextButton", {
                        Name = "SeekHit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                        AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(153, 82.5), Size = UDim2.fromOffset(320, 28),
                        ZIndex = 8, Parent = music, Active = false, Visible = true,
                })
                local function seekGate()
                        local f = _G.FARMX
                        return not (f and f.Enable and f.Enable.DimSeek == false)
                end
                seekHit.Activated:Connect(function()
                        if not seekGate() then return end
                        local dd = md()
                        if not dd then return end
                        local len = dd.Length
                        if (not len or len <= 0) and type(dd.Progress) == "function" then
                                local ok, _, l = pcall(dd.Progress)
                                if ok then len = l end
                        end
                        if not len or len <= 0 then return end
                        local ap = seekHit.AbsolutePosition
                        local as = seekHit.AbsoluteSize
                        local mp = UserInputService:GetMouseLocation()
                        local alpha = math.clamp((mp.X - ap.X) / as.X, 0, 1)
                        if dd.OnSeek then
                                task.spawn(pcall, dd.OnSeek, alpha)
                        end
                        mFill.Size = UDim2.fromScale(alpha, 1)
                        knob.Position = U2(alpha, 0, 0.5, 0)
                        setTxt("tl", tl, fmt(alpha * len))
                        setTxt("tr", tr, "-" .. fmt(len - alpha * len))
                end)
                for name, pg in pairs(v.pages) do
                        local shine = frame({
                                Name = "Shine_" .. name, BackgroundColor3 = WHITE, BackgroundTransparency = 0.85,
                                Size = UDim2.fromScale(1, 1), ZIndex = 9, Visible = false, Parent = pg.frame,
                        })
                        corner(shine, SPEC.Card.R)
                        local shineGrad = new("UIGradient", {
                                Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(0.4, 1),
                                        NumberSequenceKeypoint.new(0.5, 0.5),
                                        NumberSequenceKeypoint.new(0.6, 1),
                                        NumberSequenceKeypoint.new(1, 1),
                                }),
                                Rotation = 20, Offset = V2(-1, 0), Parent = shine,
                        })
                        pg.shine = shine
                        pg.shineGrad = shineGrad
                end
                local shineOn = false
                local function startShine()
                        local f = _G.FARMX
                        if f and f.Enable and f.Enable.DimShine == false then return end
                        if shineOn then return end
                        shineOn = true
                        for _, pg in pairs(v.pages) do
                                if pg.shine then pg.shine.Visible = true end
                        end
                        task.spawn(function()
                                while shineOn and not destroyed do
                                        local phase = (os.clock() % 7) / 3.5
                                        local off = phase < 1 and (2 * phase - 1) or -1
                                        for _, pg in pairs(v.pages) do
                                                if pg.shineGrad then pg.shineGrad.Offset = V2(off, 0) end
                                        end
                                        task.wait(0.05)
                                end
                        end)
                end
                local function stopShine()
                        shineOn = false
                        for _, pg in pairs(v.pages) do
                                if pg.shine then pg.shine.Visible = false end
                        end
                end
                v.StartShine = startShine
                v.StopShine = stopShine
                local rawGo = v.Go
                v.Go = function(name, instant)
                        rawGo(name, instant)
                        applyOverlay(name)
                        if name == "music" then
                                startShine()
                        else
                                stopShine()
                        end
                end
                local rawOpen = v.Open
                v.Open = function(page)
                        rawOpen(page)
                        applyOverlay(page)
                        if page == "music" then startShine() else stopShine() end
                end
                return v
        end
        function goIdle()
                current = nil
                if destroyed then
                        return
                end
                if live then
                        showLive()
                        return
                end
                local v = getView("idle", buildIdle)
                present(v, SPEC.Idle.W, SPEC.Idle.H, SPEC.Idle.R, { compact = true })
        end
        function showLive()
                local v
                local W = SPEC.Idle.W
                if live.kind == "media" then
                        v, W = getView("live", buildLive), SPEC.MusicPill.W
                elseif live.kind == "timer" then
                        v, W = getView("timerpill", function() return buildActPill("timer") end), SPEC.TimerPill.W
                elseif live.kind == "stopwatch" then
                        v, W = getView("watchpill", function() return buildActPill("stopwatch") end), SPEC.TimerPill.W
                else
                        v = getView("track", buildTrack)
                end
                v.Set()
                present(v, W, SPEC.PillH, SPEC.Idle.R, { compact = true })
        end
        function runJob(job)
                if destroyed then
                        return
                end
                current = job
                job.token = (job.token or 0) + 1
                local tok = job.token
                job.start(job)
                touch()
                if job.kind == "result" or job.kind == "verify" then
                        -- [ISL17-14] a notification takes the main island: whatever was on it hops to the
                        -- toggle pill right now (no 0.1s tick lag, no MinShow hold), so nothing overlaps.
                        DIM.NoStick = true
                        pcall(DIM.Tick)
                        DIM.NoStick = false
                end
                if job.dur then
                        task.delay(job.dur, function()
                                if not destroyed and current == job and job.token == tok then
                                        dismissJob(job)
                                end
                        end)
                end
        end
        function dismissJob(job)
                if current ~= job then
                        removeQueued(job)
                        return
                end
                current = nil
                if job.onEnd then
                        pcall(job.onEnd)
                end
                if job.kind == "result" or job.kind == "verify" then
                        -- the island is free again: the activity returns to the main island, bubble hides
                        DIM.NoStick = true
                        pcall(DIM.Tick)
                        DIM.NoStick = false
                end
                if job.kind == "pill" and job.data and job.data.Dot ~= nil then
                        -- squeeze in a touch, then the island pops while it shrinks back
                        pcall(function()
                                if job.view and job.view.Squeeze then job.view.Squeeze() end
                                Island:Pop(0.06)
                        end)
                end
                local nxt = table.remove(queue, 1)
                if nxt then
                        task.delay(0.12, function()
                                if destroyed then
                                        return
                                end
                                if current then
                                        table.insert(queue, 1, nxt)
                                else
                                        runJob(nxt)
                                end
                        end)
                else
                        goIdle()
                end
        end
        local function promoteQueuedUrgent()
                if destroyed or Island._lxShellOpen == true or Island._lxShellTransition == true or not current then
                        return false
                end
                local nextJob = queue[1]
                if not nextJob or not nextJob.urgent then
                        return false
                end
                table.remove(queue, 1)
                -- Preserve Longxgen/card surfaces so they resume after the notification.
                if current.kind == "card" or current.kind == "cross" or current.kind == "verify" or current.kind == "panel" then
                        table.insert(queue, 1, current)
                end
                current = nil
                runJob(nextJob)
                return true
        end
        local function enqueue(job)
                if current then
                        local shellBusy = Island._lxShellOpen == true or Island._lxShellTransition == true
                        if (job.urgent or job.isDot) and not shellBusy
                                and current.kind == "cross" and XC.pause and XC.pause(job) then
                                runJob(job)
                                return job
                        end
                        if job.urgent and not shellBusy
                                and (current.isLive or current.kind == "pill" or current.kind == "wide") then
                                current = nil
                                runJob(job)
                        elseif job.urgent and not shellBusy
                                and (current.kind == "card" or current.kind == "cross" or current.kind == "verify" or current.kind == "panel") then
                                table.insert(queue, 1, current)
                                current = nil
                                runJob(job)
                        elseif current.sticky and not current.hold and not job.sticky and not shellBusy then
                                table.insert(queue, 1, current)
                                current = nil
                                runJob(job)
                        elseif job.urgent then
                                -- Shell is modal: defer urgent notification at the queue head.
                                table.insert(queue, 1, job)
                        else
                                table.insert(queue, job)
                        end
                        return job
                end
                runJob(job)
                return job
        end
        local function pillJob(data, dur)
                local job = { kind = "pill", data = data, dur = dur }
                job.start = function(j)
                        local v = getView("pill", buildPill)
                        local W = v.Set(j.data)
                        j.view = v
                        local Hh = v.H or SPEC.PillH
                        local isAlert = j.data and j.data.Dot ~= nil
                        if isAlert then
                                -- overshoot then settle: soft bounce when the notification opens
                                present(v, W * 1.06, Hh * 1.12, Hh / 2, { compact = false })
                                pcall(function() Island:Pop(0.05) end)
                                task.delay(0.16, function()
                                        if current == j and not destroyed then
                                                present(v, W, Hh, Hh / 2, { compact = false })
                                        end
                                end)
                        else
                                present(v, W, Hh, Hh > SPEC.PillH and Hh / 2 or SPEC.Idle.R, { compact = W <= 300 })
                        end
                        if j.data and j.data.Dot ~= nil and v.Play then
                                v.Badge(#queue)
                                v.Play(j.dur)
                        end
                end
                return job
        end
        local function wideJob(data, dur)
                local job = { kind = "wide", data = data, dur = dur }
                job.start = function(j)
                        local v = getView("wide", buildWide)
                        v.Set(j.data)
                        present(v, SPEC.Wide.W, SPEC.Wide.H, SPEC.Wide.R, {})
                end
                return job
        end
        local function liveJob(lv, intro, dur)
                local job = {
                        kind = "live", isLive = true, live = lv, data = lv.data,
                        dur = intro and (dur or cfg.LiveIntro) or nil,
                        hold = not intro, sticky = not intro, autoCollapse = not intro,
                }
                job.start = function(j)
                        if lv.kind == "media" then
                                local mv = getView("live", buildLive)
                                mv.Set(lv)
                                j.view = mv
                                -- Music stays in the compact long pill until the media
                                -- handle stops it; it must not auto-expand into the full card.
                                j.dur, j.hold, j.sticky, j.autoCollapse = nil, true, true, false
                                present(mv, SPEC.MusicPill.W, SPEC.PillH, SPEC.Idle.R, { compact = true })
                                return
                        end
                        if DIM.On and DIM.Cards and (lv.kind == "timer" or lv.kind == "stopwatch") then
                                local cv = getView("card", buildCard)
                                j.view = cv
                                cv.Open(lv.kind == "timer" and "timer" or "watch")
                                return
                        end
                        local v, spec
                        if lv.kind == "track" then
                                v, spec = getView("wide", buildWide), SPEC.Wide
                        elseif lv.kind == "farm" then
                                v, spec = getView("task", buildTask), SPEC.Task
                        else
                                v, spec = getView("media", buildMedia), SPEC.Large
                        end
                        v.Set(lv.data)
                        if v.Restart then v.Restart() end
                        j.view = v
                        present(v, spec.W, spec.H, spec.R, {})
                end
                return job
        end
        local function expandLive(sec)
                if not live or current then
                        return
                end
                local job = liveJob(live, true, sec)
                if not sec then
                        job.dur, job.hold, job.sticky, job.autoCollapse = nil, true, true, true
                end
                enqueue(job)
        end
        local function refreshLive(lv)
                pickLive()
                if current and current.live == lv then
                        if current.view and current.view.Set then
                                current.view.Set(lv.data)
                        end
                elseif not current and live == lv then
                        showLive()
                end
        end
        local function removeLive(lv)
                if lives[lv.kind] == lv then
                        lives[lv.kind] = nil
                end
                pickLive()
                if current and current.live == lv then
                        dismissJob(current)
                elseif not current then
                        goIdle()
                end
        end
        local function openPanel()
                if current and current.kind == "panel" then
                        return
                end
                local job = { kind = "panel", sticky = true, hold = true }
                job.start = function()
                        local v = getView("panel", buildPanel)
                        present(v, SPEC.Panel.W, SPEC.Panel.H, SPEC.Panel.R, {})
                end
                if current then
                        table.insert(queue, 1, current)
                        current = nil
                end
                runJob(job)
                return job
        end
        local function cardJob(page)
                local job = { kind = "card", page = page, sticky = true, hold = true }
                job.start = function(j)
                        local cv = getView("card", buildCard)
                        j.view = cv
                        cv.Open(page)
                end
                return job
        end
        local function openOverview(page)
                page = page or "home"
                if current and current.kind == "card" then
                        if current.view then
                                current.view.Go(page)
                        end
                        return
                end
                local job = cardJob(page)
                if current then
                        table.insert(queue, 1, current)
                        current = nil
                end
                runJob(job)
        end
        Island.OpenOverview = openOverview
        do
                local function hook()
                        return Island.CrossHook
                end
                local function enabled()
                        local h = hook()
                        if not (h and h.Enabled) then
                                return false
                        end
                        local ok, r = pcall(h.Enabled)
                        return ok and r == true
                end
                local function accent()
                        local h = hook()
                        local ok, c = pcall(function()
                                return h and h.Accent and h.Accent()
                        end)
                        if ok and typeof(c) == "Color3" then
                                return c
                        end
                        return C.Blue
                end
                local function prefix(source, count)
                        local n = utf8.len(source)
                        if not n then
                                return string.sub(source, 1, count)
                        end
                        if count >= n then
                                return source
                        end
                        if count <= 0 then
                                return ""
                        end
                        return string.sub(source, 1, utf8.offset(source, count + 1) - 1)
                end
                XC.st = "S0"
                XC.touched = 0
                XC.loops = {}
                XC.typeTok = {}
                XC.log = {}
                function XC.mark()
                        local l = XC.log
                        l[#l + 1] = { os.clock(), XC.st }
                        if #l > 40 then
                                table.remove(l, 1)
                        end
                end
                XC.on = enabled
                XC.accent = accent
                function XC.glass(b)
                        local cvg = tonumber(((_G.FARMX and _G.FARMX.Cfg) or {}).IslandGlass)
                        if cvg == 0 or b:GetAttribute("WAIsGlass") then
                                return
                        end
                        b:SetAttribute("WAIsGlass", true)
                        local cr = b:FindFirstChildOfClass("UICorner")
                        if Creator and Creator.LGApply then
                                pcall(Creator.LGApply, b, { rad = cr and cr.CornerRadius.Offset or 12, corner = cr and cr.CornerRadius or nil, always = true })
                        end
                end
                function XC.comet(track, color)
                        local clip = frame({
                                Name = "WAStarClip", BackgroundTransparency = 1, ClipsDescendants = true,
                                AnchorPoint = track.AnchorPoint, Position = UDim2.new(track.Position.X.Scale, track.Position.X.Offset, track.Position.Y.Scale, track.Position.Y.Offset - (track.AnchorPoint.Y == 0 and 6 or 0)),
                                Size = UDim2.new(track.Size.X.Scale, track.Size.X.Offset, track.Size.Y.Scale, track.Size.Y.Offset + 12), ZIndex = 3, Parent = track.Parent,
                        })
                        clip.Active = false
                        local th = math.max(3, track.Size.Y.Offset)
                        local col = color or Color3.fromRGB(255, 176, 32)
                        local tail = frame({
                                Name = "WAStar", BackgroundColor3 = Color3.new(1, 1, 1), AnchorPoint = V2(1, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
                                Size = UDim2.new(0, 34, 0, th), ZIndex = 4, Parent = clip,
                        })
                        corner(tail)
                        new("UIGradient", {
                                Name = "WAGlowG",
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.5), NumberSequenceKeypoint.new(1, 0) }),
                                Color = ColorSequence.new(col, col:Lerp(Color3.new(1, 1, 1), 0.78)), Parent = tail,
                        })
                        local bloom = frame({
                                Name = "Bloom", BackgroundColor3 = col, BackgroundTransparency = 0.6, AnchorPoint = V2(1, 0.5),
                                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(1, 8, 0, th + 8), ZIndex = 3, Parent = tail,
                        })
                        bloom.Active = false
                        corner(bloom)
                        new("UIGradient", {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.15) }), Parent = bloom,
                        })
                        pcall(function()
                                TweenService:Create(bloom, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.88 }):Play()
                        end)
                        -- [QM-GL] P77 dom sang nho nhap nhay o khuc dang sang (kieu Color OS 17)
                        pcall(function()
                                local fxs = _G.FARMX
                                if fxs and fxs.Enable and fxs.Enable.BarSparks == false then
                                        return
                                end
                                for i = 1, 5 do
                                        local sz = (i % 2 == 0) and 2 or 3
                                        local yy = ((i % 3) - 1) * (th * 0.35)
                                        local sp = frame({
                                                Name = "WASpark", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                                                Position = UDim2.new(0, 4 + (i - 1) * 7, 0.5, yy), Size = UDim2.fromOffset(sz, sz), ZIndex = 5, Parent = tail,
                                        })
                                        sp.Active = false
                                        corner(sp)
                                        TweenService:Create(sp, TweenInfo.new(0.55 + i * 0.13, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, i * 0.11), { BackgroundTransparency = 0.05, Position = UDim2.new(0, 7 + (i - 1) * 7, 0.5, yy - 2) }):Play()
                                end
                        end)
                        return tail
                end
                function XC.cometColor(tail, color)
                        if not tail or typeof(color) ~= "Color3" then
                                return
                        end
                        local g = tail:FindFirstChild("WAGlowG")
                        if g then
                                g.Color = ColorSequence.new(color, color:Lerp(Color3.new(1, 1, 1), 0.78))
                        end
                        local b = tail:FindFirstChild("Bloom")
                        if b then
                                b.BackgroundColor3 = color
                        end
                end
                -- [ISL17-8] Native vector icons (drawn with frames - never depend on remote icon images).
                function XC.icon(kind, parent, px, color)
                        local holder = new("CanvasGroup", {
                                Name = "NativeIcon_" .. tostring(kind), BackgroundTransparency = 1, GroupTransparency = 0,
                                Size = UDim2.fromOffset(px, px), Parent = parent,
                        })
                        holder.Active = false
                        local scale = new("UIScale", { Scale = 1, Parent = holder })
                        local col = color or Color3.new(1, 1, 1)
                        local parts = {}
                        local function box(cx, cy, w, h, rot, cr, fill, tr)
                                local f = new("Frame", {
                                        BackgroundColor3 = fill or col, BackgroundTransparency = tr or 0, BorderSizePixel = 0,
                                        AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(cx, cy), Size = UDim2.fromScale(w, h),
                                        Rotation = rot or 0, Parent = holder,
                                })
                                f.Active = false
                                if cr then new("UICorner", { CornerRadius = UDim.new(cr, 0), Parent = f }) end
                                if not fill then parts[#parts + 1] = { f = f, how = "bg" } end
                                return f
                        end
                        local function line(x1, y1, x2, y2, t)
                                local dx, dy = x2 - x1, y2 - y1
                                return box((x1 + x2) / 2, (y1 + y2) / 2, math.sqrt(dx * dx + dy * dy), t, math.deg(math.atan2(dy, dx)), 0.5)
                        end
                        local function outline(cx, cy, w, h, cr, thick)
                                local f = box(cx, cy, w, h, 0, cr, Color3.new(1, 1, 1), 1)
                                local st = new("UIStroke", { Thickness = math.max(1, px * thick), Color = col, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = f })
                                parts[#parts + 1] = { f = st, how = "stroke" }
                                return f
                        end
                        if kind == "sword" then
                                line(0.42, 0.58, 0.88, 0.12, 0.14)
                                line(0.31, 0.47, 0.53, 0.69, 0.09)
                                line(0.38, 0.62, 0.19, 0.81, 0.09)
                                box(0.15, 0.85, 0.15, 0.15, 0, 0.5)
                        elseif kind == "click" then
                                outline(0.52, 0.6, 0.46, 0.66, 0.5, 0.085)
                                line(0.52, 0.27, 0.52, 0.5, 0.05)
                                line(0.3, 0.5, 0.74, 0.5, 0.05)
                                box(0.41, 0.385, 0.2, 0.2, 0, 0.3, nil, 0.25)
                                line(0.2, 0.1, 0.28, 0.2, 0.06)
                                line(0.04, 0.28, 0.16, 0.32, 0.06)
                                line(0.34, 0.03, 0.37, 0.15, 0.06)
                        elseif kind == "music" then
                                local bg = box(0.5, 0.5, 1, 1, 0, 0.23, Color3.new(1, 1, 1))
                                new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(255, 94, 118), Color3.fromRGB(250, 30, 62)), Parent = bg })
                                local W = Color3.new(1, 1, 1)
                                box(0.37, 0.7, 0.17, 0.17, 0, 0.5, W)
                                box(0.67, 0.64, 0.17, 0.17, 0, 0.5, W)
                                box(0.435, 0.46, 0.05, 0.46, 0, 0.2, W)
                                box(0.735, 0.4, 0.05, 0.46, 0, 0.2, W)
                                local beam = line(0.435, 0.25, 0.735, 0.19, 0.11)
                                beam.BackgroundColor3 = W
                                for i = #parts, 1, -1 do if parts[i].f == beam then table.remove(parts, i) end end
                        elseif kind == "alarm" then
                                -- filled alarm clock (reference video): round face with L-shaped hands, two bells, two feet
                                local INK = Color3.fromRGB(18, 16, 30)
                                box(0.5, 0.57, 0.64, 0.64, 0, 0.5)
                                line(0.14, 0.2, 0.28, 0.1, 0.1)
                                line(0.86, 0.2, 0.72, 0.1, 0.1)
                                line(0.2, 0.92, 0.29, 0.8, 0.09)
                                line(0.8, 0.92, 0.71, 0.8, 0.09)
                                local h1 = line(0.5, 0.57, 0.5, 0.36, 0.085)
                                local h2 = line(0.5, 0.57, 0.65, 0.64, 0.085)
                                for _, h in ipairs({ h1, h2 }) do
                                        h.BackgroundColor3 = INK
                                        for i = #parts, 1, -1 do if parts[i].f == h then table.remove(parts, i) end end
                                end
                        elseif kind == "check" then
                                line(0.2, 0.54, 0.42, 0.76, 0.15)
                                line(0.42, 0.76, 0.82, 0.26, 0.15)
                        elseif kind == "alert" then
                                box(0.5, 0.38, 0.15, 0.46, 0, 0.5)
                                box(0.5, 0.79, 0.16, 0.16, 0, 0.5)
                        elseif kind == "help" then
                                local q = new("TextLabel", {
                                        BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "?", Font = Enum.Font.GothamBlack,
                                        TextSize = math.floor(px * 1.05), TextColor3 = col, Parent = holder,
                                })
                                parts[#parts + 1] = { f = q, how = "text" }
                        elseif kind == "stopwatch" then
                                -- same filled clock, but the head carries a "+" button instead of bells
                                local INK = Color3.fromRGB(18, 16, 30)
                                box(0.5, 0.62, 0.68, 0.68, 0, 0.5)
                                local pv = line(0.5, 0.0, 0.5, 0.2, 0.075)
                                local ph = line(0.38, 0.1, 0.62, 0.1, 0.075)
                                line(0.8, 0.24, 0.9, 0.14, 0.08)
                                local h1 = line(0.5, 0.62, 0.5, 0.42, 0.085)
                                local h2 = line(0.5, 0.62, 0.64, 0.69, 0.085)
                                for _, h in ipairs({ h1, h2 }) do
                                        h.BackgroundColor3 = INK
                                        for i = #parts, 1, -1 do if parts[i].f == h then table.remove(parts, i) end end
                                end
                        end
                        local api = { frame = holder, scale = scale, kind = kind }
                        function api:SetColor(c)
                                if typeof(c) ~= "Color3" then return end
                                col = c
                                for _, p in ipairs(parts) do
                                        if p.how == "bg" then p.f.BackgroundColor3 = c
                                        elseif p.how == "text" then p.f.TextColor3 = c
                                        else p.f.Color = c end
                                end
                        end
                        return api
                end
                function XC.glassBtn(b)
                        if not b or b:GetAttribute("WAGlassBtn") then
                                return
                        end
                        b:SetAttribute("WAGlassBtn", true)
                        pcall(XC.glass, b)
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.94)
                end
                -- [QM-LX] P84 Longxgen (Cross boncuti) gan vao island
                -- [LX] P84 giao dien Longxgen trong island: mat lanh/chan doi + khung chat + shell + pill shell (bo cuc tu Cross cua boncuti)
                local function LXO()
                    local h = Island.CrossHook
                    return h and h.Longxgen or nil
                end
                local LXCOL = { cmd = "#9fc4ff", ok = "#7ee2a0", err = "#ff7a7a", dim = "#7d8190", out = "#e6e8f0", warn = "#ffd37a" }
                local function lxEsc(s)
                    s = string.gsub(tostring(s), "&", "&amp;")
                    s = string.gsub(s, "<", "&lt;")
                    return (string.gsub(s, ">", "&gt;"))
                end
                local MOODP = {
                    deadpan = { lid = 0.44, bl = -6, br = 6, mw = 13, mr = 0, my = 39, pdx = 0.0, pdy = 0.15 },
                    cold = { lid = 0.36, bl = -11, br = 11, mw = 12, mr = 0, my = 39, pdx = 0.0, pdy = 0.0 },
                    bored = { lid = 0.58, bl = 5, br = -5, mw = 9, mr = -5, my = 40, pdx = 0.0, pdy = 0.4 },
                    listen = { lid = 0.12, bl = -2, br = 2, mw = 8, mr = 0, my = 39, pdx = 0.0, pdy = 0.25 },
                    think = { lid = 0.28, bl = -3, br = 6, mw = 7, mr = 4, my = 40, pdx = -0.55, pdy = -0.55 },
                    annoyed = { lid = 0.52, bl = -16, br = 16, mw = 14, mr = 0, my = 40, pdx = 0.25, pdy = 0.0 },
                    eyeroll = { lid = 0.30, bl = -4, br = 4, mw = 10, mr = -3, my = 40, pdx = 0.0, pdy = 0.0 },
                }
                local function lxBuildFace(parent, px, pos)
                    local k = px / 52
                    local bgc = Color3.fromRGB(16, 17, 24)
                    local f = frame({ Name = "LXFace", BackgroundColor3 = bgc, Position = pos, Size = UDim2.fromOffset(px, px), Parent = parent })
                    f.Active = false
                    corner(f, math.floor(px * 0.34))
                    local stroke = new("UIStroke", { Thickness = 1.3, Color = Color3.fromRGB(170, 200, 255), Transparency = 0.4, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = f })
                    local function eye(x)
                        local e = frame({
                            BackgroundColor3 = Color3.fromRGB(236, 240, 250), Position = UDim2.fromOffset(x * k, 16 * k),
                            Size = UDim2.fromOffset(11 * k, 14 * k), ClipsDescendants = true, Parent = f,
                        })
                        e.Active = false
                        corner(e, 5 * k)
                        local pu = frame({
                            BackgroundColor3 = Color3.fromRGB(14, 14, 20), AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0),
                            Size = UDim2.fromOffset(6 * k, 6 * k), Parent = e,
                        })
                        corner(pu)
                        local lid = frame({ BackgroundColor3 = bgc, Size = U2(1, 0, 0, 0), ZIndex = 3, Parent = e })
                        return { e = e, pu = pu, lid = lid, h = 14 * k }
                    end
                    local function brow(cx)
                        local b = frame({
                            BackgroundColor3 = Color3.fromRGB(210, 218, 236), AnchorPoint = V2(0.5, 0.5),
                            Position = UDim2.fromOffset(cx * k, 10.5 * k), Size = UDim2.fromOffset(13 * k, math.max(2, 2 * k)), Parent = f,
                        })
                        corner(b)
                        return b
                    end
                    local mouth = frame({
                        BackgroundColor3 = Color3.fromRGB(210, 218, 236), AnchorPoint = V2(0.5, 0.5),
                        Position = UDim2.fromOffset(26 * k, 39 * k), Size = UDim2.fromOffset(13 * k, math.max(2, 2 * k)), Parent = f,
                    })
                    corner(mouth)
                    local face = {
                        f = f, stroke = stroke, k = k, L = eye(12), R = eye(29), bL = brow(17.5), bR = brow(34.5), mouth = mouth,
                        cur = { lid = 0.44, bl = -6, br = 6, mw = 13, mr = 0, my = 39, pdx = 0, pdy = 0.15 },
                        nextBlink = os.clock() + 2.5, blinkT = -1, rollT = -1, nextRoll = os.clock() + 14,
                    }
                    return face
                end
                local function lxFaceUpdate(face, dt, moodName, speaking)
                    if not face or not face.f.Parent then
                        return
                    end
                    local now = os.clock()
                    local tg = MOODP[moodName] or MOODP.deadpan
                    local cur = face.cur
                    local a = math.min(1, dt * 9)
                    for key, val in pairs(tg) do
                        cur[key] = cur[key] + (val - cur[key]) * a
                    end
                    local lid = cur.lid
                    local pdx, pdy = cur.pdx, cur.pdy
                    -- chop cham (cham, lanh)
                    if face.blinkT < 0 and now >= face.nextBlink then
                        face.blinkT = now
                        face.nextBlink = now + 3.2 + math.random() * 3.4
                    end
                    if face.blinkT >= 0 then
                        local u = (now - face.blinkT) / 0.26
                        if u >= 1 then
                            face.blinkT = -1
                        else
                            lid = lid + (1 - lid) * math.sin(u * math.pi)
                        end
                    end
                    -- liec mat (thinh thoang, hoac khi mood eyeroll)
                    if face.rollT < 0 and (moodName == "eyeroll" or (moodName == "bored" and now >= face.nextRoll)) then
                        face.rollT = now
                        face.nextRoll = now + 12 + math.random() * 8
                    end
                    if face.rollT >= 0 then
                        local u = (now - face.rollT) / 1.0
                        if u >= 1 then
                            face.rollT = -1
                        else
                            local ang = u * math.pi * 2.2 + math.pi * 0.5
                            pdx = math.cos(ang) * 0.85
                            pdy = -math.sin(ang) * 0.9
                            lid = math.min(lid, 0.3)
                        end
                    end
                    local k = face.k
                    for _, e in ipairs({ face.L, face.R }) do
                        e.lid.Size = U2(1, 0, 0, math.floor(e.h * math.clamp(lid, 0, 1) * 2 + 0.5) / 2)
                        e.pu.Position = U2(0.5, pdx * 2.6 * k, 0.5, pdy * 3.4 * k)
                    end
                    face.bL.Rotation = cur.bl
                    face.bR.Rotation = cur.br
                    local mh = math.max(2, 2 * k)
                    local mw = cur.mw * k
                    if speaking then
                        mh = mh + (0.5 + 0.5 * math.sin(now * 17)) * 2.2 * k
                        mw = mw * (0.8 + 0.2 * math.sin(now * 11))
                    end
                    face.mouth.Size = UDim2.fromOffset(mw, mh)
                    face.mouth.Rotation = cur.mr
                    face.mouth.Position = UDim2.fromOffset(26 * k, cur.my * k)
                end
                local function lxMood(L)
                    if L.MoodUntil > 0 and os.clock() >= L.MoodUntil then
                        L.MoodUntil = 0
                        L.Mood = L.Face
                    end
                    return L.Mood or "deadpan"
                end
                -- bo ve shell: nhieu dong, dong moi nhat danh may (typing) + con tro
                local function lxShellRender(L, st, maxLines, dt)
                    local lines = L.Lines
                    local n = #lines
                    local last = lines[n]
                    if n ~= st.n or last ~= st.last then
                        st.n, st.last, st.typed = n, last, 0
                    end
                    if last and st.typed < #last.text then
                        st.typed = math.min(#last.text, st.typed + dt * 95)
                    end
                    local typed = math.floor(st.typed)
                    local cur = (os.clock() % 1) < 0.55
                    local sig = n * 1000 + typed + (cur and 0.5 or 0) + (L.Ver * 0.001)
                    if sig == st.sig then
                        return nil
                    end
                    st.sig = sig
                    local out = {}
                    for i = math.max(1, n - maxLines + 1), n do
                        local l = lines[i]
                        local t = l.text
                        if i == n and typed < #t then
                            t = string.sub(t, 1, typed)
                        end
                        local s = '<font color="' .. (LXCOL[l.kind] or "#e6e8f0") .. '">' .. lxEsc(t) .. "</font>"
                        if i == n and cur then
                            s = s .. '<font color="#9fc4ff">_</font>'
                        end
                        out[#out + 1] = s
                    end
                    if n == 0 then
                        out[1] = '<font color="#7d8190">longxgen ~ $ </font>' .. (cur and '<font color="#9fc4ff">_</font>' or "")
                    end
                    return table.concat(out, "\n")
                end
                local XCARDS = {}
                function XC.mountCard(page, grad)
                    local card = {
                        page = page, viewRoot = page.Parent, grad = grad, full = "", count = 0, chatVer = -1,
                        speakUntil = 0, st = {}, bubbleAcc = 0, panelOpen = false,
                        panelMode = nil, panelToken = 0, panelUntil = 0,
                        inputExpanded = false, thinking = false, starClock = 0,
                        panelBaseIslandTransparency = island.BackgroundTransparency,
                        panelBaseRimTransparency = rimStroke.Transparency,
                    }
                    local face = lxBuildFace(page, 48, UDim2.fromOffset(16, 16))
                    card.face = face

                    local chatFrame = frame({
                        Name = "LongxgenChatPill",
                        BackgroundColor3 = Color3.fromRGB(12, 15, 28),
                        BackgroundTransparency = 0.22,
                        Position = UDim2.fromOffset(74, 12),
                        Size = UDim2.fromOffset(252, 52),
                        ZIndex = 2,
                        Parent = page,
                    })
                    corner(chatFrame, 20)
                    local chatStroke = new("UIStroke", {
                        Thickness = 1.1, Color = Color3.fromRGB(133, 151, 224),
                        Transparency = 0.52, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Parent = chatFrame,
                    })
                    pcall(XC.glass, chatFrame)
                    card.chatFrame = chatFrame

                    local galaxy = frame({
                        Name = "ThinkingGalaxy",
                        BackgroundColor3 = Color3.fromRGB(8, 10, 30),
                        BackgroundTransparency = 0.03,
                        Size = UDim2.fromScale(1, 1),
                        Visible = false,
                        ZIndex = 2,
                        Parent = chatFrame,
                    })
                    corner(galaxy, 26)
                    local galaxyGradient = new("UIGradient", {
                        Rotation = 24,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 7, 20)),
                            ColorSequenceKeypoint.new(0.28, Color3.fromRGB(52, 16, 66)),
                            ColorSequenceKeypoint.new(0.58, Color3.fromRGB(16, 30, 86)),
                            ColorSequenceKeypoint.new(0.82, Color3.fromRGB(92, 16, 54)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 7, 18)),
                        }),
                        Parent = galaxy,
                    })
                    card.galaxyGradient = galaxyGradient

                    local nebula = {}
                    for i = 1, 3 do
                        local haze = frame({
                            Name = "Nebula" .. i,
                            BackgroundColor3 = ({ Color3.fromRGB(95, 74, 230), Color3.fromRGB(40, 128, 230), Color3.fromRGB(190, 70, 190) })[i],
                            BackgroundTransparency = 0.78,
                            AnchorPoint = V2(0.5, 0.5),
                            Position = UDim2.fromScale(({ 0.22, 0.62, 0.84 })[i], ({ 0.46, 0.30, 0.68 })[i]),
                            Size = UDim2.fromOffset(({ 82, 100, 68 })[i], ({ 26, 30, 22 })[i]),
                            ZIndex = 3,
                            Parent = galaxy,
                        })
                        corner(haze, 999)
                        new("UIGradient", {
                            Rotation = i * 57,
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0.18),
                                NumberSequenceKeypoint.new(0.5, 0.62),
                                NumberSequenceKeypoint.new(1, 0.18),
                            }),
                            Parent = haze,
                        })
                        nebula[i] = haze
                    end
                    card.nebula = nebula

                    local stars = {}
                    for i = 1, 13 do
                        local sz = (i % 4 == 0) and 3 or 2
                        local star = frame({
                            Name = "GalaxyStar" .. i,
                            BackgroundColor3 = Color3.fromRGB(230, 238, 255),
                            BackgroundTransparency = 0.15 + (i % 3) * 0.12,
                            Position = UDim2.fromScale(((i * 37) % 93 + 3) / 100, ((i * 19) % 78 + 8) / 100),
                            Size = UDim2.fromOffset(sz, sz),
                            ZIndex = 4,
                            Parent = galaxy,
                        })
                        corner(star, 999)
                        stars[i] = { Object = star, Phase = i * 0.83, Speed = 1.2 + (i % 5) * 0.28 }
                    end
                    card.stars = stars
                    do
                        -- [ISL17-4] living galaxy: flowing ribbons, comet, crimson rim pulse
                        local fx = { ribbons = {} }
                        for i = 1, 2 do
                            local r = frame({
                                Name = "NebulaRibbon" .. i,
                                BackgroundColor3 = i == 1 and Color3.fromRGB(255, 62, 96) or Color3.fromRGB(112, 92, 255),
                                BackgroundTransparency = 0.5,
                                AnchorPoint = V2(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, i == 1 and 0.34 or 0.70),
                                Size = UDim2.new(1.5, 0, 0, i == 1 and 13 or 10),
                                Rotation = i == 1 and -9 or 7,
                                ZIndex = 3,
                                Parent = galaxy,
                            })
                            corner(r, 999)
                            local g = new("UIGradient", {
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.5, 0.1),
                                    NumberSequenceKeypoint.new(1, 1),
                                }),
                                Offset = V2(-1, 0),
                                Parent = r,
                            })
                            fx.ribbons[i] = { frame = r, grad = g, speed = 0.30 + i * 0.17, phase = i * 1.9 }
                        end
                        fx.comet = frame({
                            Name = "GalaxyComet",
                            BackgroundColor3 = Color3.fromRGB(255, 244, 250),
                            BackgroundTransparency = 0.05,
                            AnchorPoint = V2(0.5, 0.5),
                            Size = UDim2.fromOffset(22, 2),
                            ZIndex = 5,
                            Parent = galaxy,
                        })
                        corner(fx.comet, 999)
                        new("UIGradient", {
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                NumberSequenceKeypoint.new(1, 0),
                            }),
                            Parent = fx.comet,
                        })
                        fx.rim = new("UIStroke", {
                            Thickness = 1.4, Color = Color3.fromRGB(255, 70, 104), Transparency = 0.3,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = galaxy,
                        })
                        card.fx = fx
                    end

                    local orbit = frame({
                        Name = "ThinkingOrbit",
                        BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(8, 8),
                        Size = UDim2.fromOffset(18, 18),
                        Visible = false,
                        ZIndex = 7,
                        Parent = chatFrame,
                    })
                    card.orbit = orbit
                    local orbitDots = {}
                    for i = 1, 4 do
                        local dot = frame({
                            Name = "OrbitDot" .. i,
                            BackgroundColor3 = (i == 1) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(167, 187, 255),
                            BackgroundTransparency = (i == 1) and 0.04 or 0.2 + i * 0.08,
                            AnchorPoint = V2(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromOffset(i == 1 and 5 or 4, i == 1 and 5 or 4),
                            ZIndex = 8,
                            Parent = orbit,
                        })
                        corner(dot, 999)
                        orbitDots[i] = dot
                    end
                    card.orbitDots = orbitDots

                    local thinkingText = label(chatFrame, {
                        Name = "ThinkingLabel",
                        Font = FONTB,
                        Text = "THINKING",
                        TextSize = 10,
                        TextColor3 = Color3.fromRGB(242, 245, 255),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        Position = UDim2.fromOffset(32, 0),
                        Size = UDim2.new(1, -38, 1, 0),
                        Visible = false,
                        ZIndex = 7,
                    })
                    card.thinkingText = thinkingText

                    local bubble = label(page, {
                        Name = "LongxgenReply",
                        Font = FONT,
                        TextSize = 12,
                        TextColor3 = Color3.fromRGB(226, 230, 244),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        TextWrapped = true,
                        Position = UDim2.fromOffset(84, 18),
                        Size = UDim2.fromOffset(232, 42),
                        Text = "",
                        ZIndex = 5,
                    })
                    card.bubble = bubble
                    card.replyHeight = 52
                    local shell = frame({
                        Name = "LongxgenShell",
                        BackgroundColor3 = Color3.fromRGB(8, 9, 14),
                        BackgroundTransparency = 0.12,
                        Position = UDim2.fromOffset(14, 68),
                        Size = UDim2.fromOffset(312, 54),
                        Parent = page,
                    })
                    shell.Active = false
                    corner(shell, 11)
                    new("UIStroke", {
                        Thickness = 1,
                        Color = Color3.fromRGB(170, 200, 255),
                        Transparency = 0.7,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Parent = shell,
                    })
                    pcall(XC.glass, shell)
                    card.shell = shell
                    card.shellText = label(shell, {
                        Font = Enum.Font.Code,
                        TextSize = 10,
                        RichText = true,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        Position = UDim2.fromOffset(8, 4),
                        Size = UDim2.fromOffset(296, 46),
                        Text = "",
                        TextWrapped = false,
                        ClipsDescendants = true,
                    })

                    local row = frame({
                        Name = "LongxgenInputPill",
                        BackgroundColor3 = Color3.fromRGB(20, 22, 32),
                        BackgroundTransparency = 0.16,
                        Position = UDim2.fromOffset(14, 126),
                        Size = UDim2.fromOffset(46, 24),
                        ClipsDescendants = true,
                        ZIndex = 6,
                        Parent = page,
                    })
                    corner(row, 13)
                    new("UIStroke", {
                        Thickness = 1,
                        Color = Color3.fromRGB(170, 200, 255),
                        Transparency = 0.68,
                        Parent = row,
                    })
                    pcall(XC.glass, row)
                    local input = new("TextBox", {
                        Name = "LongxgenInput",
                        BackgroundTransparency = 1,
                        ClearTextOnFocus = false,
                        Font = FONT,
                        TextSize = 11,
                        TextColor3 = C.White,
                        PlaceholderText = "Search",
                        PlaceholderColor3 = Color3.fromRGB(154, 163, 190),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(9, 0),
                        Size = UDim2.new(1, -16, 1, 0),
                        Text = "",
                        ZIndex = 7,
                        Parent = row,
                    })
                    card.input = input

                    local send = new("TextButton", {
                        Name = "LongxgenSend",
                        BackgroundColor3 = Color3.fromRGB(110, 150, 230),
                        BackgroundTransparency = 0.22,
                        Text = "Gửi",
                        Font = FONTB,
                        TextSize = 11,
                        TextColor3 = C.White,
                        AutoButtonColor = false,
                        Position = UDim2.fromOffset(276, 126),
                        Size = UDim2.fromOffset(50, 24),
                        Visible = false,
                        ZIndex = 7,
                        Parent = page,
                    })
                    corner(send, 12)
                    pcall(XC.glassBtn, send)
                    card.row, card.send = row, send

                    local function fitReply(text, animate, force)
                        text = tostring(text or "")
                        local targetH = 52
                        local targetW = card._typing and 96 or 252
                        if text ~= "" then
                            local ok, measured = pcall(function()
                                return TextService:GetTextSize(text, 12, FONT, V2(232, 120))
                            end)
                            if ok and measured then
                                targetH = math.clamp(math.ceil(measured.Y + 16), 52, 84)
                            end
                            -- [ISL17-4] frame width follows the revealed text (single-line width, capped)
                            local okW, one = pcall(function()
                                return TextService:GetTextSize(text, 12, FONT, V2(4000, 20))
                            end)
                            if okW and one then
                                targetW = math.clamp(math.ceil(one.X) + 34, 96, 252)
                            end
                        end
                        if not force and math.abs(targetH - (card.replyHeight or 52)) < 2 and math.abs(targetW - (card.replyWidth or 252)) < 3 then
                            return
                        end
                        card.replyHeight = targetH
                        card.replyWidth = targetW
                        local shellY = 12 + targetH + 6
                        local inputY = shellY + 58
                        local useTween = animate ~= false
                        local function apply(obj, duration, props)
                            if useTween then
                                tw(obj, duration, props, Enum.EasingStyle.Quint, EOUT)
                            else
                                for k, v in pairs(props) do obj[k] = v end
                            end
                        end
                        if not card.thinking then
                            apply(chatFrame, 0.14, { Size = UDim2.fromOffset(targetW, targetH) })
                            apply(bubble, 0.14, { Size = UDim2.fromOffset(math.max(60, targetW - 20), math.max(34, targetH - 10)) })
                        end
                        apply(shell, 0.18, { Position = UDim2.fromOffset(14, shellY) })
                        apply(row, 0.18, { Position = UDim2.fromOffset(14, inputY) })
                        apply(send, 0.18, { Position = UDim2.fromOffset(276, inputY) })
                    end
                    card.fitReply = fitReply

                    local panel = new("CanvasGroup", {
                        Name = "LongxgenCommandPanel",
                        BackgroundColor3 = Color3.fromRGB(8, 12, 25),
                        BackgroundTransparency = 0.16,
                        GroupTransparency = 1,
                        Visible = false,
                        ClipsDescendants = true,
                        ZIndex = 20,
                        Parent = island,
                    })
                    corner(panel, 22)
                    card.panelRimStroke = new("UIStroke", {
                        Thickness = 1.1,
                        Color = Color3.fromRGB(147, 171, 242),
                        Transparency = 0.55,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Parent = panel,
                    })
                    pcall(XC.glass, panel)
                    card.panel = panel
                    -- [ISL17-4] panelBridge (the stray nub between card and panel) removed.
                    card.panelBridge = nil
                    do
                        local rg = new("UIGradient", {
                            Rotation = 0,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 74, 110)),
                                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(122, 98, 255)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 74, 110)),
                            }),
                            Parent = card.panelRimStroke,
                        })
                        card.panelRimStroke.Transparency = 0.2
                        card.panelRimStroke.Thickness = 1.4
                        card.panelRimGrad = rg
                        new("UIGradient", {
                            Rotation = 90,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 10, 24)),
                                ColorSequenceKeypoint.new(0.45, Color3.fromRGB(10, 10, 22)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 8, 18)),
                            }),
                            Parent = panel,
                        })
                        local dot = frame({
                            Name = "CommandLiveDot", BackgroundColor3 = Color3.fromRGB(255, 74, 110),
                            Position = UDim2.fromOffset(11, 10), Size = UDim2.fromOffset(6, 6), ZIndex = 23, Parent = panel,
                        })
                        corner(dot, 999)
                        card.panelDot = dot
                        local chip = frame({
                            Name = "CommandChip", BackgroundColor3 = Color3.fromRGB(255, 74, 110), BackgroundTransparency = 0.78,
                            AnchorPoint = V2(1, 0), Position = UDim2.new(1, -10, 0, 6), Size = UDim2.fromOffset(34, 14), ZIndex = 23, Parent = panel,
                        })
                        corner(chip, 999)
                        label(chip, {
                            Font = FONTB, Text = "LIVE", TextSize = 8, TextColor3 = Color3.fromRGB(255, 190, 204),
                            Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 24,
                        })
                        local div = frame({
                            Name = "CommandDivider", BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                            BackgroundTransparency = 0.15, Position = UDim2.fromOffset(10, 37), Size = UDim2.new(1, -20, 0, 1), ZIndex = 23, Parent = panel,
                        })
                        new("UIGradient", {
                            Color = ColorSequence.new(Color3.fromRGB(255, 74, 110), Color3.fromRGB(122, 98, 255)),
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                NumberSequenceKeypoint.new(0.2, 0.35),
                                NumberSequenceKeypoint.new(0.8, 0.35),
                                NumberSequenceKeypoint.new(1, 1),
                            }),
                            Parent = div,
                        })
                    end
                    local panelScale = new("UIScale", { Scale = 0.94, Parent = panel })
                    card.panelScale = panelScale

                    local panelHeader = label(panel, {
                        Name = "CommandHeader",
                        Font = FONTB,
                        Text = "LONGXGEN  ·  COMMAND SHELL",
                        TextSize = 9,
                        TextColor3 = Color3.fromRGB(255, 205, 216),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(23, 7),
                        Size = UDim2.new(1, -22, 0, 16),
                        ZIndex = 22,
                    })
                    card.panelHeader = panelHeader
                    local panelQuery = label(panel, {
                        Name = "CommandQuery",
                        Font = Enum.Font.Code,
                        Text = "Gợi ý lệnh · chọn một nút để thực hiện",
                        TextSize = 8,
                        TextColor3 = Color3.fromRGB(135, 151, 187),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(11, 23),
                        Size = UDim2.new(1, -22, 0, 12),
                        ZIndex = 22,
                    })
                    card.panelQuery = panelQuery
                    local scroll = new("ScrollingFrame", {
                        Name = "CommandScroll",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2.fromOffset(7, 40),
                        Size = UDim2.new(1, -14, 1, -47),
                        CanvasSize = UDim2.new(0, 0, 0, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        ScrollBarThickness = 2,
                        ScrollBarImageColor3 = Color3.fromRGB(153, 177, 240),
                        ZIndex = 21,
                        Parent = panel,
                    })
                    card.scroll = scroll
                    new("UIPadding", {
                        PaddingTop = UDim.new(0, 2),
                        PaddingBottom = UDim.new(0, 5),
                        PaddingLeft = UDim.new(0, 1),
                        PaddingRight = UDim.new(0, 3),
                        Parent = scroll,
                    })
                    new("UIListLayout", {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 4),
                        Parent = scroll,
                    })
                    local rows = {}
                    for i = 1, 36 do
                        local btn = new("TextButton", {
                            Name = "CommandButton" .. i,
                            BackgroundColor3 = Color3.fromRGB(26, 20, 40),
                            BackgroundTransparency = 0.26,
                            Text = "",
                            AutoButtonColor = false,
                            Size = UDim2.new(1, -3, 0, 34),
                            LayoutOrder = i,
                            ZIndex = 22,
                            Parent = scroll,
                        })
                        corner(btn, 9)
                        do
                            local bar = frame({
                                Name = "AccentBar", BackgroundColor3 = Color3.fromRGB(255, 74, 110),
                                AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(2, 16), ZIndex = 25, Parent = btn,
                            })
                            corner(bar, 999)
                        end
                        new("UIStroke", {
                            Thickness = 0.7,
                            Color = Color3.fromRGB(255, 130, 160),
                            Transparency = 0.8,
                            Parent = btn,
                        })
                        pcall(XC.glassBtn, btn)
                        local title = label(btn, {
                            Name = "CommandTitle",
                            Font = FONTB,
                            Text = "",
                            TextSize = 9,
                            TextColor3 = Color3.fromRGB(237, 241, 255),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Position = UDim2.fromOffset(9, 3),
                            Size = UDim2.new(1, -65, 0, 14),
                            ZIndex = 24,
                        })
                        local detail = label(btn, {
                            Name = "CommandDetail",
                            Font = FONT,
                            Text = "",
                            TextSize = 8,
                            TextColor3 = Color3.fromRGB(152, 166, 205),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Position = UDim2.fromOffset(9, 17),
                            Size = UDim2.new(1, -18, 0, 12),
                            ZIndex = 24,
                        })
                        local kind = label(btn, {
                            Name = "CommandType",
                            Font = Enum.Font.Code,
                            Text = "",
                            TextSize = 7,
                            TextColor3 = Color3.fromRGB(167, 190, 255),
                            TextXAlignment = Enum.TextXAlignment.Right,
                            Position = UDim2.new(1, -55, 0, 3),
                            Size = UDim2.fromOffset(46, 12),
                            ZIndex = 24,
                        })
                        local entry = { Button = btn, Title = title, Detail = detail, Kind = kind, Item = nil }
                        rows[i] = entry
                        btn.Activated:Connect(function()
                            local item = entry.Item
                            local L = LXO()
                            if not (item and L and L.Handle) then return end
                            local command = item.Command
                            card.suggestQuery = command
                            clearInputFromAction()
                            card.renderSuggestions(command)
                            if input:IsFocused() then input:ReleaseFocus() end
                            touch()
                            L.Handle(command)
                            card.panelUntil = os.clock() + 8
                        end)
                    end
                    card.rows = rows
                    local empty = label(panel, {
                        Name = "CommandEmpty",
                        Font = FONT,
                        Text = "Không tìm thấy lệnh phù hợp.",
                        TextSize = 9,
                        TextColor3 = Color3.fromRGB(148, 158, 183),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        Position = UDim2.new(0, 8, 0, 70),
                        Size = UDim2.new(1, -16, 0, 28),
                        Visible = false,
                        ZIndex = 23,
                    })
                    card.empty = empty

                    function card.renderSuggestions(query)
                        local L = LXO()
                        if not (L and L.Suggestions) then return end
                        local items = L.Suggestions(query or "")
                        local count = math.min(#items, #rows)
                        panelQuery.Text = (query and query ~= "") and ("SEARCH  ·  " .. tostring(query)) or "Gợi ý lệnh · chọn một nút để thực hiện"
                        empty.Visible = count == 0
                        for i, entry in ipairs(rows) do
                            local item = items[i]
                            entry.Item = item
                            entry.Button.Visible = item ~= nil and i <= count
                            if item then
                                entry.Title.Text = item.Title or "Command"
                                entry.Detail.Text = item.Detail or item.Command or ""
                                entry.Kind.Text = item.Category or "ACTION"
                            else
                                entry.Title.Text = ""
                                entry.Detail.Text = ""
                                entry.Kind.Text = ""
                            end
                        end
                        if scroll then scroll.CanvasPosition = Vector2.new(0, 0) end
                    end

                    local function setInputExpanded(on)
                        on = on == true
                        if card.inputExpanded == on then return end
                        card.inputExpanded = on
                        if on then
                            input.PlaceholderText = "Nhắn Longxgen hoặc tìm lệnh..."
                            tw(row, 0.32, { Size = UDim2.fromOffset(256, 24) }, Enum.EasingStyle.Quint, EOUT)
                            tw(input, 0.25, { TextTransparency = 0 }, Enum.EasingStyle.Quint, EOUT)
                            send.Visible = true
                            send.BackgroundTransparency = 1
                            tw(send, 0.24, { BackgroundTransparency = 0.22 }, Enum.EasingStyle.Quint, EOUT)
                        else
                            input.PlaceholderText = "Search"
                            tw(row, 0.30, { Size = UDim2.fromOffset(46, 24) }, Enum.EasingStyle.Quint, EOUT)
                            tw(send, 0.16, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quint, EOUT)
                            task.delay(0.18, function()
                                if not card.inputExpanded then send.Visible = false end
                            end)
                        end
                    end
                    card.setInputExpanded = setInputExpanded

                    local function clearInputFromAction()
                        card._suppressEmptyInputCollapse = true
                        input.Text = ""
                        task.delay(0.20, function()
                            card._suppressEmptyInputCollapse = false
                        end)
                    end
                    local function submit()
                        local L = LXO()
                        local text = input.Text
                        if not L or text == "" then return end
                        card.suggestQuery = text
                        clearInputFromAction()
                        card.renderSuggestions(text)
                        touch()
                        card.panelUntil = os.clock() + 8
                        L.Handle(text)
                        if input:IsFocused() then input:ReleaseFocus() end
                    end
                    send.Activated:Connect(submit)
                    input.FocusLost:Connect(function(enter)
                        if enter then submit() end
                        local L = LXO()
                        if L then L.SetMood(L.Face) end
                        if input.Text == "" then setInputExpanded(false) end
                    end)
                    input.Focused:Connect(function()
                        touch()
                        setInputExpanded(true)
                        local L = LXO()
                        if L then L.SetMood("listen", 0) end
                        card.renderSuggestions(input.Text)
                    end)
                    input:GetPropertyChangedSignal("Text"):Connect(function()
                        if input.Text ~= "" then
                            card._lxHadQuery = true
                            card.suggestQuery = input.Text
                            setInputExpanded(true)
                            card.panelUntil = os.clock() + 8
                            if not card.searchTriggered then
                                card.searchTriggered = true
                                card.setPanel(true)
                            end
                            card.renderSuggestions(input.Text)
                        else
                            card.searchTriggered = false
                            if card._suppressEmptyInputCollapse then
                                return
                            end
                            if card._lxHadQuery then
                                card._lxHadQuery = false
                                card._lxEmptyInputToken = (card._lxEmptyInputToken or 0) + 1
                                local emptyToken = card._lxEmptyInputToken
                                task.delay(0.14, function()
                                    if emptyToken ~= card._lxEmptyInputToken or not input.Parent or input.Text ~= "" then return end
                                    -- Search-like collapse: shrink the command field and close only
                                    -- the suggestion panel; keep the Longxgen Shell session alive.
                                    setInputExpanded(false)
                                    if card.panelOpen then card.setPanel(false) end
                                    card.suggestQuery = ""
                                    card.renderSuggestions("")
                                end)
                            elseif not card.panelOpen then
                                card.renderSuggestions(card.suggestQuery or "")
                            end
                        end
                    end)

                    function card.setPanel(open)
                        open = open == true
                        if open == (card.panelOpen == true) then return end
                        card.panelToken = card.panelToken + 1
                        local token = card.panelToken

                        local CARD_W, CARD_H = SPEC.Card.W, SPEC.Card.H
                        local SHELL_GAP = 6

                        if not open then
                            if not card.panelOpen then return end
                            card.panelOpen = false
                            card.panelMode = nil
                            Island._lxShellOpen = false
                            Island._lxShellTransition = true
                            Island._lxShellScale = 1

                            local closeX = CARD_W + SHELL_GAP - 18
                            tw(panel, 0.24, {
                                Position = UDim2.fromOffset(closeX + 8, panel.Position.Y.Offset + math.floor(panel.Size.Y.Offset * 0.14)),
                                Size = UDim2.fromOffset(math.floor(panel.Size.X.Offset * 0.5), math.floor(panel.Size.Y.Offset * 0.72)),
                                GroupTransparency = 1,
                            }, Enum.EasingStyle.Quint, EIN)
                            if card.panelBridge then
                                tw(card.panelBridge, 0.16, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, EIN)
                            end
                            if card.panelScale then
                                tw(card.panelScale, 0.18, { Scale = 0.94 }, Enum.EasingStyle.Quad, EIN)
                            end
                            if card.viewRoot then
                                tw(card.viewRoot, 0.32, {
                                    Position = UDim2.fromOffset(CARD_W / 2, CARD_H / 2),
                                }, BACK, EOUT)
                            end
                            sp.Press:to(1, SPR.Press)
                            setSize(CARD_W, CARD_H, SPEC.Card.R)

                            task.delay(0.26, function()
                                if card.panelToken == token and not card.panelOpen then
                                    panel.Visible = false
                                    panel.Rotation = 0
                                    panel.Position = UDim2.fromOffset(CARD_W + SHELL_GAP, 8)
                                    panel.Size = UDim2.fromOffset(28, CARD_H - 16)
                                    if card.panelBridge then
                                        card.panelBridge.Visible = false
                                        card.panelBridge.BackgroundTransparency = 0.20
                                    end
                                    if card.viewRoot then
                                        card.viewRoot.Position = UDim2.fromOffset(CARD_W / 2, CARD_H / 2)
                                    end
                                    island.BackgroundTransparency = (currentView and currentView.name == "Card") and 1 or card.panelBaseIslandTransparency
                                    rimStroke.Transparency = card.panelBaseRimTransparency
                                    refreshBubble()
                                end
                            end)
                            -- Final reconciliation is independent of the animation token:
                            -- a stale/overlapping tween must not keep the menu pill hidden.
                            task.delay(0.32, function()
                                if destroyed or Island._lxShellOpen == true then return end
                                Island._lxShellTransition = false
                                -- Resume notifications queued during Shell before any lower-priority
                                -- Music/Card promotion is recomputed.
                                pcall(promoteQueuedUrgent)
                                pcall(DIM.Tick)
                                refreshBubble()
                            end)
                            return
                        end

                        local cam = workspace.CurrentCamera
                        local vp = cam and cam.ViewportSize or V2(800, 600)
                        local baseScale = math.max((Island._base74 or uiScale.Scale) * (Island._k74 or 1), 0.45)
                        local availableLogical = math.max(1, (vp.X - 28) / baseScale)
                        local panelW = math.floor(math.clamp(availableLogical - CARD_W - SHELL_GAP, 188, 282))
                        local totalW = CARD_W + SHELL_GAP + panelW
                        local fitScale = math.min(1, (vp.X - 24) / math.max(totalW * baseScale, 1))
                        local panelH = math.floor(math.clamp((vp.Y / math.max(baseScale, 0.45)) * 0.26, 174, CARD_H - 12))
                        local panelTop = math.floor((CARD_H - panelH) / 2)
                        local finalX = CARD_W + SHELL_GAP

                        card.panelOpen = true
                        card.panelMode = "right-attached"
                        Island._lxShellTransition = false
                        card.panelWidth = panelW
                        card.panelHeight = panelH
                        Island._lxShellOpen = true
                        Island._lxShellScale = math.clamp(fitScale, 0.58, 1)

                        page.Position = UDim2.fromScale(0.5, 0.5)
                        if card.viewRoot then
                            -- Pin the Longxgen card to the left edge of the expanded island group.
                            card.viewRoot.Position = UDim2.fromOffset(CARD_W / 2, CARD_H / 2)
                        end

                        -- The Island's own black backing/rim is hidden. The original card and
                        -- the command shell remain separate Flux-glass surfaces in one group.
                        island.BackgroundTransparency = 1
                        rimStroke.Transparency = 1

                        panel.AnchorPoint = V2(0, 0)
                        -- [ISL17-4] budding open: the shell grows out of the card edge (no rotation wobble)
                        panel.Position = UDim2.fromOffset(finalX - 6, panelTop + math.floor(panelH * 0.14))
                        panel.Size = UDim2.fromOffset(math.floor(panelW * 0.55), math.floor(panelH * 0.72))
                        panel.GroupTransparency = 1
                        panel.Rotation = 0
                        if card.panelScale then card.panelScale.Scale = 0.9 end
                        panel.Visible = true

                        setSize(totalW, CARD_H, 30)
                        refreshBubble()
                        sp.Press:to(1.012, SPR.Press)
                        tw(panel, 0.40, {
                            Position = UDim2.fromOffset(finalX, panelTop),
                            Size = UDim2.fromOffset(panelW, panelH),
                        }, BACK, EOUT)
                        tw(panel, 0.20, { GroupTransparency = 0 }, Enum.EasingStyle.Quad, EOUT)
                        if card.panelScale then
                            tw(card.panelScale, 0.42, { Scale = 1 }, BACK, EOUT)
                        end
                        task.delay(0.22, function()
                            if card.panelToken == token and card.panelOpen then
                                sp.Press:to(1, SPR.Press)
                            end
                        end)
                    end

                    local function setThinking(on)
                        on = on == true
                        if card.thinking == on then return end
                        card.thinking = on
                        if on then
                            galaxy.Visible = true
                            orbit.Visible = true
                            thinkingText.Visible = true
                            bubble.TextTransparency = 1
                            tw(chatFrame, 0.28, {
                                Position = UDim2.fromOffset(100, 20),
                                Size = UDim2.fromOffset(194, 36),
                                BackgroundTransparency = 0.05,
                            }, Enum.EasingStyle.Quint, EOUT)
                            tw(orbit, 0.24, { Position = UDim2.fromOffset(7, 9), Size = UDim2.fromOffset(18, 18) }, Enum.EasingStyle.Quint, EOUT)
                            tw(chatStroke, 0.28, { Transparency = 0.18 }, Enum.EasingStyle.Quint, EOUT)
                        else
                            galaxy.Visible = false
                            orbit.Visible = false
                            thinkingText.Visible = false
                            bubble.TextTransparency = 0
                            tw(chatFrame, 0.34, {
                                Position = UDim2.fromOffset(74, 12),
                                Size = UDim2.fromOffset(card.replyWidth or 252, card.replyHeight or 52),
                                BackgroundTransparency = 0.22,
                            }, Enum.EasingStyle.Quint, EOUT)
                            tw(orbit, 0.22, { Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(22, 22) }, Enum.EasingStyle.Quint, EOUT)
                            tw(chatStroke, 0.28, { Transparency = 0.52 }, Enum.EasingStyle.Quint, EOUT)
                            if card.fitReply then card.fitReply(card.full, true, true) end
                        end
                    end
                    card.setThinking = setThinking

                    function card.tick(dt)
                        local L = LXO()
                        if not L then return end
                        if input:IsFocused() then touch() end
                        local now = os.clock()

                        if L.ChatVer ~= card.chatVer then
                            card.chatVer = L.ChatVer
                            local m = L.Chat[#L.Chat]
                            if m and m.role == "ai" then
                                card.full, card.count, card.bubbleAcc = m.text, 0, 0
                                card._typing = true
                                bubble.Text = ""
                                if card.fitReply then card.fitReply("", true, true) end
                                card.speakUntil = now + (utf8.len(m.text) or #m.text) / 48 + 0.4
                                card.suppressNextChatPanel = false
                            elseif m then
                                card.full, card.count, card.bubbleAcc = "...", 1, 0
                            end
                            card.renderSuggestions(input.Text ~= "" and input.Text or (card.suggestQuery or ""))
                        end

                        setThinking(L.Thinking == true)
                        local total = utf8.len(card.full) or #card.full
                        if not L.Thinking then
                            if card.count < total then
                                card.bubbleAcc = card.bubbleAcc + dt * 48
                                local step = math.floor(card.bubbleAcc)
                                if step > 0 then
                                    card.bubbleAcc = card.bubbleAcc - step
                                    card.count = math.min(total, card.count + step)
                                    bubble.Text = prefix(card.full, card.count)
                                    if card.fitReply then card.fitReply(bubble.Text, true) end
                                end
                            elseif bubble.Text ~= card.full then
                                bubble.Text = card.full
                                if card.fitReply then card.fitReply(card.full, true) end
                            else
                                card._typing = false
                            end
                        end

                        if card.panelOpen and card.panelRimGrad then
                            card.panelRimGrad.Rotation = (now * 55) % 360
                            if card.panelDot then
                                card.panelDot.BackgroundTransparency = 0.5 - 0.5 * math.sin(now * 4.2)
                            end
                        end
                        local spin = now * 4.8
                        for i, dot in ipairs(orbitDots) do
                            local angle = spin + (i - 1) * (math.pi * 2 / #orbitDots)
                            dot.Position = UDim2.fromOffset(9 + math.cos(angle) * 5.8, 9 + math.sin(angle) * 5.8)
                            dot.BackgroundTransparency = 0.12 + (i - 1) * 0.14
                        end
                        if L.Thinking and card.fx then
                            local fx = card.fx
                            for _, rb in ipairs(fx.ribbons) do
                                rb.grad.Offset = V2(((now * rb.speed + rb.phase) % 2) - 1, 0)
                                rb.frame.Position = UDim2.fromScale(0.5, rb.frame.Name == "NebulaRibbon1" and (0.34 + 0.07 * math.sin(now * 1.7 + rb.phase)) or (0.70 + 0.07 * math.cos(now * 1.4 + rb.phase)))
                            end
                            local cp = (now * 0.85) % 1.5 - 0.25
                            fx.comet.Position = UDim2.fromScale(cp, 0.5 + 0.28 * math.sin(now * 3.1))
                            fx.comet.Rotation = math.deg(math.atan(0.28 * 3.1 * math.cos(now * 3.1) * 0.1))
                            local pulse = 0.5 + 0.5 * math.sin(now * 3.2)
                            fx.rim.Transparency = 0.12 + 0.4 * (1 - pulse)
                            fx.rim.Color = Color3.fromRGB(255, 60 + math.floor(40 * pulse), 100 + math.floor(80 * (1 - pulse)))
                            thinkingText.Text = "THINKING" .. string.rep(".", math.floor(now * 2.6) % 4)
                        end
                        if L.Thinking then
                            galaxyGradient.Rotation = (now * 8) % 360
                            for _, star in ipairs(stars) do
                                star.Object.BackgroundTransparency = 0.10 + (0.52 * (0.5 + 0.5 * math.sin(now * star.Speed + star.Phase)))
                            end
                            for i, haze in ipairs(nebula) do
                                haze.Position = UDim2.fromScale(
                                    ({ 0.22, 0.62, 0.84 })[i] + math.sin(now * (0.22 + i * 0.05) + i) * 0.035,
                                    ({ 0.46, 0.30, 0.68 })[i] + math.cos(now * (0.18 + i * 0.04) + i) * 0.045
                                )
                            end
                        end

                        -- [ISL17-5] panel follows the search input only (no auto-open on thinking/chat)
                        local wantsPanel = card.searchTriggered == true
                            or (now < card.panelUntil and input.Text ~= "")
                        if wantsPanel and not card.panelOpen then
                            card.setPanel(true)
                        elseif not wantsPanel and card.panelOpen then
                            card.setPanel(false)
                        end

                        local txt = lxShellRender(L, card.st, 4, dt)
                        if txt then card.shellText.Text = txt end
                        lxFaceUpdate(face, dt, lxMood(L), now < card.speakUntil)
                    end

                    card.renderSuggestions("")
                    XCARDS[#XCARDS + 1] = card
                    return card
                end
                function XC.cardShow(card, alive)
                    if not card or card.conn then
                        return
                    end
                    XC.shown = card
                    card.panelToken = (card.panelToken or 0) + 1
                    card.panelOpen = false
                    card.panelMode = nil
                    Island._lxShellOpen = false
                    Island._lxShellTransition = false
                    Island._lxShellScale = 1
                    refreshBubble()
                    card.panelUntil = 0
                    card.searchTriggered = false
                    card.inputExpanded = false
                    card.suggestQuery = ""
                    if card.panel then
                        card.panel.Visible = false
                        card.panel.GroupTransparency = 1
                        card.panel.Rotation = 0
                    end
                    if card.panelBridge then
                        card.panelBridge.Visible = false
                        card.panelBridge.BackgroundTransparency = 0.20
                    end
                    if card.panelScale then card.panelScale.Scale = 0.94 end
                    if card.input then card.input.Text = "" end
                    if card.setInputExpanded then
                        card.inputExpanded = true
                        card.setInputExpanded(false)
                    end
                    if card.renderSuggestions then card.renderSuggestions("") end
                    card.thinking = false
                    card.page.Position = UDim2.fromScale(0.5, 0.5)
                    if card.viewRoot then card.viewRoot.Position = UDim2.fromScale(0.5, 0.5) end
                    island.BackgroundTransparency = (currentView and currentView.name == "Card") and 1 or card.panelBaseIslandTransparency
                    rimStroke.Transparency = card.panelBaseRimTransparency
                    setSize(SPEC.Card.W, SPEC.Card.H, SPEC.Card.R)
                    local L = LXO()
                    if L and #L.Chat == 0 then
                        card.suppressNextChatPanel = true
                        local greet = { "Ừ. Có việc gì thì nói.", "Gì đó. Bật tắt gì cứ bảo.", "Tôi đây. Nói nhanh lên." }
                        L.Say(greet[math.random(1, #greet)], L.Face, 2)
                    end
                    card.conn = RunService.Heartbeat:Connect(function(dt)
                        if destroyed or (alive and not alive()) then
                            XC.cardHide()
                            return
                        end
                        local ok, err = pcall(card.tick, math.min(dt, 0.1))
                        if not ok then
                            card.conn:Disconnect()
                            card.conn = nil
                            warn("[Longxgen] " .. tostring(err))
                        end
                    end)
                end
                function XC.cardHide()
                    local card = XC.shown
                    XC.shown = nil
                    if card and card.conn then
                        card.conn:Disconnect()
                        card.conn = nil
                    end
                    if card then
                        card.panelToken = card.panelToken + 1
                        card.panelOpen = false
                        card.panelMode = nil
                        Island._lxShellOpen = false
                        Island._lxShellTransition = false
                        Island._lxShellScale = 1
                        refreshBubble()
                        task.defer(function()
                            if not destroyed and Island._lxShellOpen ~= true then
                                pcall(promoteQueuedUrgent)
                                pcall(DIM.Tick)
                                refreshBubble()
                            end
                        end)
                        card.panelUntil = 0
                        card.searchTriggered = false
                        card.inputExpanded = false
                        card.suggestQuery = ""
                        if card.panel then
                            card.panel.Visible = false
                            card.panel.GroupTransparency = 1
                            card.panel.Rotation = 0
                            card.panel.Position = UDim2.fromOffset(SPEC.Card.W + 7, 8)
                            card.panel.Size = UDim2.fromOffset(28, SPEC.Card.H - 16)
                        end
                        if card.panelBridge then
                            card.panelBridge.Visible = false
                            card.panelBridge.BackgroundTransparency = 0.20
                        end
                        if card.panelScale then card.panelScale.Scale = 0.94 end
                        if card.input and card.input:IsFocused() then
                            pcall(function() card.input:ReleaseFocus() end)
                        end
                        if card.input then card.input.Text = "" end
                        if card.setInputExpanded then
                            card.inputExpanded = true
                            card.setInputExpanded(false)
                        end
                        if card.thinking and card.setThinking then
                            card.setThinking(false)
                        end
                        card.thinking = false
                        card.page.Position = UDim2.fromScale(0.5, 0.5)
                        if card.viewRoot then card.viewRoot.Position = UDim2.fromScale(0.5, 0.5) end
                        island.BackgroundTransparency = (currentView and currentView.name == "Card") and 1 or card.panelBaseIslandTransparency
                        rimStroke.Transparency = card.panelBaseRimTransparency
                        setSize(SPEC.Card.W, SPEC.Card.H, SPEC.Card.R)
                    end
                end
                -- pill shell tren island: hien lenh dang chay (dong cuoi danh may) khi the Longxgen khong mo
                local function buildShellPill()
                    local v = makeView("XShell", 330, 76)
                    local f = v.frame
                    local bg = frame({ BackgroundColor3 = Color3.fromRGB(8, 9, 14), Size = UDim2.fromScale(1, 1), Parent = f })
                    corner(bg, 26)
                    new("UIStroke", { Thickness = 1.2, Color = Color3.fromRGB(170, 200, 255), Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bg })
                    local sheen = frame({
                        BackgroundColor3 = C.White, BackgroundTransparency = 0.92, AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 2),
                        Size = U2(1, -24, 0.4, 0), Parent = f,
                    })
                    sheen.Active = false
                    corner(sheen)
                    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0, 1), Parent = sheen })
                    local face = lxBuildFace(f, 40, UDim2.fromOffset(14, 18))
                    local txt = label(f, {
                        Font = Enum.Font.Code, TextSize = 11, RichText = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
                        Position = UDim2.fromOffset(64, 8), Size = UDim2.fromOffset(254, 60), Text = "", TextWrapped = false, ClipsDescendants = true,
                    })
                    local st = {}
                    local speakUntil = 0
                    v.face = face
                    function v.Refresh()
                        st.sig = nil
                        speakUntil = os.clock() + 1.2
                    end
                    function v.Tick(dt)
                        local L = LXO()
                        if not L then
                            return
                        end
                        local s = lxShellRender(L, st, 4, dt)
                        if s then
                            txt.Text = s
                        end
                        lxFaceUpdate(face, dt, lxMood(L), os.clock() < speakUntil)
                    end
                    return v
                end
                function XC.shellKick()
                    local L = LXO()
                    if not L or destroyed then
                        return
                    end
                    if XC.shown then
                        return
                    end
                    local job = XC.shellJob
                    if job and current == job then
                        job.token = (job.token or 0) + 1
                        local tok = job.token
                        if job.view and job.view.Refresh then
                            job.view.Refresh()
                        end
                        task.delay(3.4, function()
                            if not destroyed and current == job and job.token == tok then
                                dismissJob(job)
                            end
                        end)
                        return
                    end
                    if current and (current.kind == "card" or current.kind == "panel") then
                        return
                    end
                    job = { kind = "cross", dur = 3.4, urgent = true }
                    job.start = function(j)
                        local sv = getView("xshell", buildShellPill)
                        j.view = sv
                        sv.Refresh()
                        present(sv, 330, 76, 26, {})
                    end
                    XC.shellJob = job
                    enqueue(job)
                end
                function XC.openCard()
                    touch()
                    openOverview("cross")
                end
                function Island:BindLongxgen(L)
                    L.OnLine = function()
                        XC.shellKick()
                    end
                    L.OnOpen = function()
                        XC.openCard()
                    end
                end
                function XC.pause()
                    return false
                end
                function XC.swipe()
                    if destroyed then return false end
                    if XC._swipeBusy then return true end
                    XC._swipeBusy = true
                    task.delay(0.22, function() XC._swipeBusy = false end)
                    if XC.shown then pcall(XC.cardHide) end
                    local active = current
                    if active and active.kind == "card" and live
                            and (live.kind == "media" or live.kind == "timer" or live.kind == "stopwatch") then
                        -- A card was opened over a live activity. Remove its queued visual
                        -- replay, but keep the activity itself registered in `lives`.
                        -- Timer/Stopwatch must collapse to their compact long pills here.
                        current = nil
                        for i = #queue, 1, -1 do
                            if queue[i] and queue[i].isLive then
                                table.remove(queue, i)
                            end
                        end
                        pickLive()
                        if live then showLive() else goIdle() end
                    elseif active then
                        dismissJob(active)
                    else
                        pickLive()
                        if live then showLive() else goIdle() end
                    end
                    refreshBubble()
                    return true
                end
                function XC.destroy()
                    XC.cardHide()
                    local L = LXO()
                    if L then
                        L.OnLine, L.OnOpen = nil, nil
                    end
                    Island.CrossHook = nil
                end
        end
        local function setWindowOpen(open)
                if windowOpen == open then
                        return
                end
                windowOpen = open
                refreshBubble()
                if Creator and Creator.BCG then
                        Creator.BCG.Pause = not open
                end
                if open and cfg.OpenPill then
                        Island:Notify({ Title = tostring(window.Title or "Menu"), Icon = window.Icon, Duration = 1.4, Style = "Pill" })
                end
        end
        local function pointerInside()
                if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
                        return false
                end
                local ok, pos = pcall(function()
                        return UserInputService:GetMouseLocation()
                end)
                if not ok then
                        return false
                end
                local p, s = island.AbsolutePosition, island.AbsoluteSize
                return pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
        end
        local pressed, held = false, false
        local activePressInput = nil
        local mainHoldToken = 0
        local mainPressMoved = false
        local holdInputConnections = {}
        local function samePressInput(a, b)
                if a == b then return true end
                if not a or not b or a.UserInputType ~= b.UserInputType then return false end
                if a.UserInputType == Enum.UserInputType.Touch then
                        return false
                end
                return a.UserInputType == Enum.UserInputType.MouseButton1
        end
        local function resetPressState()
                mainHoldToken = mainHoldToken + 1
                if not pressed and not held and not activePressInput then return end
                pressed, held, activePressInput = false, false, nil
                mainPressMoved = false
                XC.sw = nil
                sp.Press:to(1, SPR.Press)
        end
        local function hitBegan(i)
                if not isPress(i) or pressed then
                        return
                end
                touch()
                activePressInput = i
                pressed, held = true, false
                mainPressMoved = false
                mainHoldToken = mainHoldToken + 1
                local holdToken = mainHoldToken
                XC.sw = { x = i.Position.X, y = i.Position.Y, t = os.clock() }
                task.delay(math.max(tonumber(cfg.HoldTime) or 0.38, 0.28), function()
                        if destroyed or not pressed or held or mainPressMoved or mainHoldToken ~= holdToken then
                                return
                        end
                        held = true
                        XC.sw = nil
                        touch()
                        sp.Press:to(1.025, SPR.Press)
                        task.delay(0.09, function()
                                if not destroyed and held and mainHoldToken == holdToken then
                                        sp.Press:to(1, SPR.Press)
                                end
                        end)
                        -- openOverview preserves a live job in the queue; DIM.Tick then
                        -- demotes that activity into the adjacent toggle bubble.
                        openOverview("home")
                end)
        end
        local function hitChanged(i)
                if not pressed or not i or not i.Position then return end
                local isActiveMove = samePressInput(i, activePressInput)
                        or (activePressInput and activePressInput.UserInputType == Enum.UserInputType.MouseButton1
                                and i.UserInputType == Enum.UserInputType.MouseMovement)
                if not isActiveMove then return end
                touch()
                local sw = XC.sw
                if sw and pressed and i and i.Position then
                        local dx, dy = i.Position.X - sw.x, i.Position.Y - sw.y
                        if (math.abs(dx) >= 10 or math.abs(dy) >= 10) and not mainPressMoved then
                                mainPressMoved = true
                                mainHoldToken = mainHoldToken + 1
                        end
                        local alertNow = current and current.kind == "pill" and current.data and current.data.Dot ~= nil
                        if dy <= (alertNow and -12 or -22) and math.abs(dy) > math.abs(dx) * 1.2 then
                                XC.sw = nil
                                if XC.swipe and XC.swipe() then
                                        mainHoldToken = mainHoldToken + 1
                                        pressed, held, activePressInput = false, true, nil
                                        sp.Press:to(1, SPR.Press)
                                end
                        end
                end
        end
        local function hitEnded(i)
                if not isPress(i) or not pressed or not samePressInput(i, activePressInput) then
                        return
                end
                mainHoldToken = mainHoldToken + 1
                touch()
                pressed, activePressInput = false, nil
                mainPressMoved = false
                sp.Press:to(1, SPR.Press)
                if held then
                        held = false
                        return
                end
                if current and current.kind == "card" then
                        -- A single tap on an expanded page keeps it expanded; hold returns to Overview.
                        return
                elseif current and current.isLive then
                        -- Chạm thường: nhạc mở Overview ở trang Music (không còn thẻ nhạc riêng của island), hẹn giờ / bấm giờ mở trang của chúng.
                        local kind = current.live and current.live.kind or (live and live.kind)
                        if kind == "media" then
                                openOverview("music")
                        elseif kind == "timer" then
                                openOverview("timer")
                        elseif kind == "stopwatch" then
                                openOverview("watch")
                        end
                elseif not current and live then
                        local kind = live.kind
                        if kind == "media" then
                                openOverview("music")
                        elseif kind == "timer" then
                                openOverview("timer")
                        elseif kind == "stopwatch" then
                                openOverview("watch")
                        else
                                expandLive()
                        end
                end
        end
        for _, hb in ipairs({ hit, hitPad }) do
                hb.InputBegan:Connect(hitBegan)
                hb.InputChanged:Connect(hitChanged)
                hb.InputEnded:Connect(hitEnded)
        end
        holdInputConnections[#holdInputConnections + 1] = UserInputService.InputEnded:Connect(hitEnded)
        if UserInputService.WindowFocusReleased then
                holdInputConnections[#holdInputConnections + 1] = UserInputService.WindowFocusReleased:Connect(resetPressState)
        end
        -- [QM-BUB] P83 nhan 1 cai (khong con nhan giu): UI dang mo + co hoat dong -> chip hoat dong; con lai bong bong (icon 106345650859474) la duong duy nhat mo UI
        local function bubbleTap()
                if destroyed then
                        return
                end
                local sk = DIM.On and DIM.skin or nil
                -- Q5/A: activity bubble always promotes its own activity, even when the main UI is closed.
                -- The menu bubble (sk == nil) remains the only path that opens the main window.
                if sk then
                        if sk.kind == "result" then
                                DIM.result = nil
                        elseif lives[sk.kind] then
                                DIM.PromoteLive(sk.kind)
                        elseif DIM.Promote then
                                pcall(DIM.Promote, sk)
                        end
                        return
                end
                if window.Open then
                        window.__BubbleOpen = true
                        pcall(window.Open, window)
                        window.__BubbleOpen = nil
                end
        end
        for _, bb in ipairs({ bubble, bubblePad }) do
                bb.InputBegan:Connect(function(i)
                        if isPress(i) then
                                sp.BPress:to(0.88, SPR.Press)
                                DIM.downAt = os.clock()
                        end
                end)
                bb.InputEnded:Connect(function(i)
                        if isPress(i) then
                                sp.BPress:to(1, SPR.Press)
                        end
                end)
                bb.Activated:Connect(bubbleTap)
        end
        local B = SPEC.Bubble
        local mism, wdAcc = 0, 0
        local driver
        local onFrame
        local function alwaysOn()
                local f = _G.FARMX
                return f ~= nil and f.Enable ~= nil and f.Enable.IslandTween == false
        end
        function Island.BCOn()
                local f = _G.FARMX
                return f ~= nil and f.Enable ~= nil and f.Enable.BCCore == true and f.Enable.BCIsland == true and Creator ~= nil and Creator.BCAddTask ~= nil
        end
        local function wake()
                if destroyed or driver then
                        return
                end
                if Island.BCOn() then
                        local rm
                        rm = Creator.BCAddTask(function(dt)
                                if destroyed or not Island.BCOn() then
                                        rm()
                                        if driver and driver.bc then
                                                driver = nil
                                                if not destroyed then
                                                        Island.Wake()
                                                end
                                        end
                                        return
                                end
                                onFrame(dt)
                        end)
                        driver = { bc = true, Disconnect = function() rm() end }
                        Creator.BCOffAdd(Island.BCOff)
                        return
                end
                driver = RunService.RenderStepped:Connect(function(dt)
                        onFrame(dt)
                end)
        end
        local function sleep()
                if driver then
                        driver:Disconnect()
                        driver = nil
                end
        end
        Island.Wake = wake
        function Island.BCOff()
                if driver and driver.bc then
                        driver.Disconnect()
                        driver = nil
                        if not destroyed then
                                wake()
                        end
                end
        end
        local function springsRest()
                for _, s in pairs(sp) do
                        local tol = 0.0005 * math.max(1, math.abs(s.t))
                        if math.abs(s.x - s.t) > tol or math.abs(s.v) > tol * 2 then
                                return false
                        end
                end
                return true
        end
        local function viewSmooth()
                local cv = currentView
                local f = cv and cv.Smooth
                if f then
                        local ok, r = pcall(f)
                        return ok and r == true
                end
                return false
        end
        local function serviceStep(dt, doTick)
                wdAcc = wdAcc + dt
                if wdAcc >= 0.1 then
                        local closed = window.Closed == true
                        if closed == windowOpen then
                                mism = mism + wdAcc
                                if mism > 0.4 then
                                        mism = 0
                                        setWindowOpen(not closed)
                                end
                        else
                                mism = 0
                        end
                        wdAcc = 0
                        pcall(DIM.Tick)
                end
                local cj = current
                if cj and cj.autoCollapse then
                        if pointerInside() then
                                touch()
                        end
                        if os.clock() - lastTouch >= cfg.CollapseAfter and not (cj.view and cj.view.dragging) then
                                dismissJob(cj)
                        end
                end
                if doTick and currentView then
                        local t = currentView.Tick
                        if t then
                                t(dt)
                        end
                end
        end
        onFrame = function(dt)
                if destroyed then
                        return
                end
                local legacy = alwaysOn()
                if legacy then
                        fpsAcc, fpsN = fpsAcc + dt, fpsN + 1
                        if fpsAcc >= 0.5 then
                                fpsVal = fpsN / fpsAcc
                                fpsAcc, fpsN = 0, 0
                        end
                end
                dt = math.min(dt, 1 / 20)
                if legacy then
                        serviceStep(dt, false)
                end
                for _, s in pairs(sp) do
                        s:step(dt)
                end
                local settle = false
                if not legacy and springsRest() and not viewSmooth() then
                        for _, s in pairs(sp) do
                                s.x, s.v = s.t, 0
                        end
                        settle = true
                end
                local W, H, R = math.max(sp.W.x, 1), math.max(sp.H.x, 1), math.max(sp.R.x, 0)
                -- [V7 DIM] The main long pill contracts slightly while a secondary activity pill is out.
                -- When no secondary toggle is present, the long pill keeps its full extra width.
                -- [QM-FARM] P132 CardCorner | Carve (22) chi thu hep VIEN THUOC dai; khi island mo rong (Overview/Music/Longxgen/Timer/Stopwatch...) no tat dan theo be ngang,
                -- neu khong khung island hep hon the 340 => hai ben bi cat thang, mat goc bo
                local cv = SPEC.Bubble.Carve * math.clamp(sp.Carve.x or 0, 0, 1)
                        * (1 - math.clamp((W - SPEC.MusicPill.W) / (SPEC.Large.W - SPEC.MusicPill.W), 0, 1))
                local Wv = math.max(W - cv, 1)
                do
                        -- [QM-ISL] P76 IslandIOS thu island mo rong ~0.84 (giong 18 Pro Max)
                        local en74 = _G.FARMX and _G.FARMX.Enable
                        local kx = 1
                        if not (en74 and en74.IslandIOS == false) then
                                kx = 1 - 0.16 * math.clamp((W - 200) / 140, 0, 1)
                        end
                        if Island._base74 and math.abs((Island._k74 or 1) - kx) > 0.002 then
                                Island._k74 = kx
                        end
                        if Island._base74 then
                                local shellScale = Island._lxShellOpen and (Island._lxShellScale or 1) or 1
                                local targetScale = Island._base74 * kx * shellScale
                                if math.abs(uiScale.Scale - targetScale) > 0.002 then
                                        uiScale.Scale = targetScale
                                        root.Position = U2(0.5, 0, 0, cfg.Top * targetScale)
                                end
                        end
                end
                -- [QM-BUB] P83 island dich sang trai nua (bong bong + khe), giu ca cum o giua nhu boncuti
                local ox = -(SPEC.Bubble.D + SPEC.Bubble.Gap) / 2 * math.clamp(sp.Bubble.x, 0, 1)
                local dropY = 7 * math.clamp((H - SPEC.Idle.H - 10) / 50, 0, 1)
                island.Size = UDim2.fromOffset(Wv, H)
                island.Position = UDim2.fromOffset(ox, dropY)
                local cvw = currentView
                if cvw and compactNow and cvw.W and cvw.frame then
                        local nw = math.max(cvw.W - cv, 20)
                        if math.abs(cvw.frame.Size.X.Offset - nw) > 0.05 then
                                cvw.frame.Size = UDim2.fromOffset(nw, cvw.H or SPEC.PillH)
                        end
                end
                islandCorner.CornerRadius = UD(0, R)
                islandScale.Scale = sp.Press.x
                if GLOW.on then
                        for gi = 1, #GLOW.pads do
                                local pd = GLOW.pads[gi]
                                GLOW.frames[gi].Size = UDim2.fromOffset(Wv + pd * 2, H + pd * 2)
                                GLOW.frames[gi].Position = UDim2.fromOffset(ox, dropY - pd)
                                GLOW.corners[gi].CornerRadius = UD(0, R + pd)
                        end
                end
                ringHolder.Size = UDim2.fromOffset(Wv, H)
                ringHolder.Position = UDim2.fromOffset(ox, dropY)
                ringScale.Scale = sp.Press.x
                if ring.visible then
                        if ring.source then
                                local rv = math.clamp(ring.source(), 0, 1)
                                if math.abs(rv - ring.progress) > 0.0002 then
                                        ring.progress = rv
                                        ring.dirty = true
                                end
                        end
                        if ring.dirty then
                                ringUpdate()
                        end
                end
                local p = sp.Bubble.x
                local xr = Wv / 2 + ox
                local cy = SPEC.Idle.H / 2 - dropY * 0.45
                local D = B.D
                local pop = math.max(p, 0)
                -- [QM-BUB] P83 bong bong lon dan tu mep island + vot nhe (spring 240/14), khong con co cat/co gian
                local c = xr + (B.Gap + D / 2) * math.min(pop, 1.1)
                local visible = pop > 0.012 or math.abs(sp.Bubble.v) > 0.01
                bubble.Visible = visible
                bubble.Size = UDim2.fromOffset(D, D)
                bubble.Position = UDim2.fromOffset(c, cy)
                bubbleScale.Scale = math.max(sp.BPress.x * pop, 0.01)
                local vis = math.clamp((p - 0.45) / 0.45, 0, 1)
                local actOn = DIM.On and DIM.skin ~= nil
                bubbleIcon.ImageTransparency = actOn and 1 or (1 - vis)
                if bubbleFallback then
                        bubbleFallback.Visible = (not actOn) and vis > 0.2
                end
                bubbleAct.ImageTransparency = (actOn and bubbleAct.Visible) and (1 - vis) or 1
                if DIM.NativeCur then DIM.NativeCur.frame.GroupTransparency = actOn and (1 - vis) or 1 end
                bubbleActText.TextTransparency = (actOn and bubbleActText.Visible) and (1 - vis) or 1
                bubbleRing.Transparency = actOn and (1 - vis) or 1
                DIM.PlaceExtras(c, cy, D, pop, actOn)
                neck.Visible = false
                hitPad.Size = UDim2.fromOffset(Wv + HITPAD * 2, H + HITPAD * 2)
                hitPad.Position = UDim2.fromOffset(ox, dropY - HITPAD)
                if currentView then
                        local t = currentView.Tick
                        if t then
                                t(dt)
                        end
                end
                if settle then
                        sleep()
                end
        end
        task.spawn(function()
                local last = os.clock()
                local fpsT = last
                while not destroyed do
                        task.wait(0.1)
                        if destroyed then
                                break
                        end
                        local now = os.clock()
                        local dt = now - last
                        last = now
                        if alwaysOn() then
                                wake()
                        else
                                serviceStep(dt, driver == nil)
                                if now - fpsT >= 0.5 then
                                        fpsT = now
                                        local d1 = RunService.RenderStepped:Wait()
                                        if d1 > 0 then
                                                fpsVal = fpsVal * 0.5 + (1 / d1) * 0.5
                                        end
                                end
                                if not driver and (not springsRest() or viewSmooth()) then
                                        wake()
                                end
                        end
                end
        end)
        wake()
        -- [PHASE134] ViewPrewarm | khung hinh khung lan dau mo moi view = do dung ca trang tren tay may yeu; dung san luc island ranh, tung view cach nhau (tat bang FARMX.Enable.IslandPrewarm=false)
        task.spawn(function()
                local plan = { { "card", buildCard, true }, { "task", buildTask }, { "track", buildTrack }, { "live", buildLive }, { "pill", buildPill } }
                task.wait(4)
                for _, it in ipairs(plan) do
                        local waited = 0
                        while not destroyed and waited < 60 and (current ~= nil or Island._lxShellOpen == true or Island._lxShellTransition == true or (it[3] and Island.CrossHook == nil) or (_G.MaruBoot and not _G.MaruBoot.Done)) do
                                task.wait(0.5)
                                waited = waited + 0.5
                        end
                        if destroyed then
                                return
                        end
                        local en = _G.FARMX and _G.FARMX.Enable
                        if en and en.IslandPrewarm == false then
                                return
                        end
                        if not views[it[1]] and current == nil and not (it[3] and Island.CrossHook == nil) then
                                local ok, err = pcall(getView, it[1], it[2])
                                if not ok then
                                        views[it[1]] = nil
                                        warn("[Island prewarm] " .. it[1] .. ": " .. tostring(err))
                                end
                        end
                        task.wait(0.8)
                end
        end)
        function Island:Notify(d)
                d = d or {}
                local title = tostring(d.Title or d.Text or d.Content or "")
                local desc = d.Description
                if desc == nil and d.Content ~= nil and tostring(d.Content) ~= title then
                        desc = tostring(d.Content)
                end
                local kind = tostring(d.Level or d.Type or d.Status or ""):lower()
                local messageText = title:lower() .. " " .. tostring(d.Subtitle or desc or ""):lower()
                local level = "yellow"
                if kind == "error" or kind == "red" or kind == "danger" or kind == "failed"
                        or messageText:find("error", 1, true) or messageText:find("failed", 1, true)
                        or messageText:find("lỗi", 1, true) or messageText:find("thất bại", 1, true) then
                        level = "red"
                elseif kind == "success" or kind == "green" or kind == "complete"
                        or messageText:find("success", 1, true) or messageText:find("completed", 1, true)
                        or messageText:find("thành công", 1, true) or messageText:find("hoàn tất", 1, true) then
                        level = "green"
                end
                -- Boncuti-style notification: use the Dynamic Island's native capsule,
                -- not a full-width screen toast. Long-press expands the same capsule card.
                return Island:StatusPill(level, {
                        Text = title,
                        Title = d.Title,
                        Description = d.Subtitle or d.SubTitle or d.Sub or desc,
                        Icon = d.Icon,
                        Duration = d.Duration or cfg.DefaultDuration,
                        Keep = d.Keep,
                })
        end
        function Island:Status(d)
                d = d or {}
                local job = pillJob({
                        Icon = d.Icon, Text = d.Text or d.Title or "", Right = d.Right, Color = d.Color,
                }, d.Duration or cfg.DefaultDuration)
                job.urgent = true
                return enqueue(job)
        end
        function Island:Progress(d)
                d = d or {}
                local data = { Text = d.Title or "Progress", Value = d.Value or 0, Right = d.Right, Color = d.Color, Icon = d.Icon }
                local job = pillJob(data, d.Duration)
                job.sticky = true
                job.urgent = true
                local function refresh()
                        if current == job and job.view then
                                local W = job.view.Set(job.data)
                                compactNow = W <= 300
                                setSize(W, SPEC.PillH, SPEC.Idle.R)
                                refreshBubble()
                        end
                end
                enqueue(job)
                local h = {}
                function h:Set(value, text, color)
                        if value ~= nil then
                                data.Value = value
                        end
                        if text then
                                data.Text = text
                        end
                        if color then
                                data.Color = color
                        end
                        refresh()
                end
                function h:Done(text)
                        data.Value = 1
                        data.Text = text or data.Text
                        data.Color = C.Green
                        refresh()
                        task.delay(1.2, function()
                                dismissJob(job)
                        end)
                end
                function h:Close()
                        dismissJob(job)
                end
                return h
        end
        local function liveHandle(kind)
                local h = {}
                function h:Set(t)
                        local lv = lives[kind]
                        if not lv then
                                return
                        end
                        for k, v in pairs(t or {}) do
                                lv.data[k] = v
                        end
                        refreshLive(lv)
                end
                function h:Expand(sec)
                        local lv = lives[kind]
                        if not lv then
                                return
                        end
                        if current and current.live == lv then
                                touch()
                                return
                        end
                        enqueue(liveJob(lv, true, sec))
                end
                function h:Stop()
                        local lv = lives[kind]
                        if lv then
                                removeLive(lv)
                        end
                end
                function h:Active()
                        return lives[kind] ~= nil
                end
                return h
        end
        local function openLive(kind, d, intro)
                d = d or {}
                local lv = lives[kind]
                local fresh = lv == nil
                local newTarget = (not fresh) and (tostring(lv.data.Title) ~= tostring(d.Title))
                if fresh then
                        lv = { kind = kind, data = {} }
                        lives[kind] = lv
                end
                for k, v in pairs(d) do
                        lv.data[k] = v
                end
                pickLive()
                if intro ~= false and (fresh or newTarget) then
                        local shouldPromote = true
                        if current and current.isLive and current.live ~= lv then
                                local currentKind = current.live and current.live.kind
                                -- Do not let a lower-ranked activity replace the active primary.
                                if (LIVE_RANK[currentKind] or 99) < (LIVE_RANK[kind] or 99) then
                                        shouldPromote = false
                                else
                                        current = nil
                                end
                        elseif current and (current.kind == "pill" or current.kind == "wide" or current.kind == "result"
                                or current.kind == "verify" or current.kind == "panel") then
                                -- Notifications/results stay above Farm and route activities.
                                shouldPromote = false
                        end
                        if current and current.live == lv then
                                refreshLive(lv)
                        elseif shouldPromote then
                                local job = liveJob(lv, true)
                                -- Farm/route can interrupt Longxgen cards, but never notifications
                                -- or an open Shell (enqueue defers urgent jobs while Shell is modal).
                                job.urgent = true
                                enqueue(job)
                        else
                                refreshLive(lv)
                        end
                else
                        refreshLive(lv)
                        if not current then
                                goIdle()
                        end
                end
                return liveHandle(kind)
        end
        function Island:Detect(d)
                return openLive("track", d, d and d.Intro)
        end
        function Island:Farm(d)
                return openLive("farm", d, d and d.Intro)
        end
        function Island:Finish(d)
                d = d or {}
                local job = { kind = "result", data = d, urgent = true, dur = d.Duration or 2.6 }
                job.start = function(j)
                        local v = getView("result", buildResult)
                        v.Set(j.data)
                        j.view = v
                        present(v, SPEC.Result.W, SPEC.Result.H, SPEC.Result.R, {})
                end
                return enqueue(job)
        end
        function Island:FormatNumber(n)
                n = tonumber(n) or 0
                local a = math.abs(n)
                if a >= 1e9 then
                        return string.format("%.1fB", n / 1e9)
                elseif a >= 1e6 then
                        return string.format("%.1fM", n / 1e6)
                elseif a >= 1e3 then
                        return string.format("%.1fK", n / 1e3)
                end
                return tostring(math.floor(n + 0.5))
        end
        function Island:Media(d)
                d = d or {}
                local data = {
                        Title = d.Title, Artist = d.Artist,
                        Cover = d.Cover or "rbxassetid://106345650859474",
                        Playing = d.Playing == true, Position = d.Position, Length = d.Length,
                        Progress = d.Progress, OnPlay = d.OnPlay, OnPrev = d.OnPrev, OnNext = d.OnNext,
                }
                local lv = { kind = "media", data = data }
                lives.media = lv
                pickLive()
                local mv = getView("media", buildMedia)
                if not mv.wired then
                        mv.wired = true
                        mv.Play.Activated:Connect(function()
                                touch()
                                local dd = mv.data
                                if not dd then return end
                                dd.Playing = not dd.Playing
                                mv.Set(dd)
                                if dd.OnPlay then task.spawn(pcall, dd.OnPlay, dd.Playing) end
                        end)
                        mv.Prev.Activated:Connect(function()
                                touch()
                                local dd = mv.data
                                if dd and dd.OnPrev then task.spawn(pcall, dd.OnPrev) end
                        end)
                        mv.Next.Activated:Connect(function()
                                touch()
                                local dd = mv.data
                                if dd and dd.OnNext then task.spawn(pcall, dd.OnNext) end
                        end)
                        mv.Collapse.Activated:Connect(function()
                                if current and current.live and current.live.kind == "media" then
                                        dismissJob(current)
                                end
                        end)
                end
                local protectedByHigherPriority = lives.farm ~= nil or lives.track ~= nil
                if Island._lxShellOpen == true or Island._lxShellTransition == true then
                        protectedByHigherPriority = true
                elseif current then
                        local currentKind = current.isLive and current.live and current.live.kind or nil
                        protectedByHigherPriority = protectedByHigherPriority
                                or current.kind == "result"
                                or current.kind == "pill" or current.kind == "wide" or current.kind == "verify"
                                or current.kind == "panel"
                                or currentKind == "farm" or currentKind == "track"
                end
                if not protectedByHigherPriority then
                        if current and current.isLive and current.live == lv then
                                refreshLive(lv)
                        else
                                -- Keep a lower-priority Longxgen/card surface so it can resume
                                -- after Music ends. Farm/route and notifications are never preempted.
                                if current and (current.kind == "card" or current.kind == "cross") then
                                        table.insert(queue, 1, current)
                                        current = nil
                                elseif current and current.isLive then
                                        -- Timer/Stopwatch remain registered in lives and resume
                                        -- automatically after Music is stopped.
                                        current = nil
                                end
                                local musicJob = liveJob(lv, false)
                                enqueue(musicJob)
                        end
                end
                local h = {}
                function h:Set(t)
                        for k, v in pairs(t or {}) do data[k] = v end
                        if mv.data == data then mv.Set(data) end
                        if currentView == views.live and current and current.live == lv then
                                views.live.Set(lv)
                        elseif currentView == views.live and live == lv then
                                views.live.Set(lv)
                        end
                end
                function h:Stop()
                        if lives.media == lv then removeLive(lv) end
                end
                return h
        end
        function Island:Verify(d)
                d = d or {}
                local job = { kind = "verify", data = d, sticky = true, urgent = true, dur = d.Duration }
                job.start = function()
                        local v = getView("verify", buildVerify)
                        v.Set("loading")
                        present(v, SPEC.Square.W, SPEC.Square.H, SPEC.Square.R, {})
                end
                enqueue(job)
                local h = {}
                local function finish(state)
                        local v = views.verify
                        if v and current == job then
                                v.Set(state)
                        end
                        task.delay(1.4, function()
                                dismissJob(job)
                        end)
                end
                function h:Success()
                        finish("success")
                end
                function h:Fail()
                        finish("error")
                end
                function h:Close()
                        dismissJob(job)
                end
                return h
        end
        function Island:Dismiss()
                if current then
                        dismissJob(current)
                end
        end
        function Island:SetScale(s)
                cfg.Scale = s
                fit()
        end
        function Island:Refit()
                fit()
        end
        -- [ISL17-2] Island:Pop nay + no nhe khi dong/mo UI (boncuti Isl.pop) | nguon: boncuti Isl.pop, spring Press cua island
        function Island:Pop(amount)
                pcall(function()
                        sp.Press:to(1 + (tonumber(amount) or 0.06), SPR.Press)
                        task.delay(0.1, function() sp.Press:to(1, SPR.Press) end)
                end)
        end
        function Island:GetBubbleCenter()
                local sc = uiScale.Scale
                local ap0 = root.AbsolutePosition
                local c = sp.W.t / 2 + SPEC.Bubble.Gap / 2
                return V2(ap0.X + c * sc, ap0.Y + (SPEC.Idle.H / 2) * sc)
        end
        function Island:SetTop(y)
                cfg.Top = y
                fit()
        end
        function Island:SetVisible(b)
                gui.Enabled = b ~= false
        end
        do
                local pv = getView("panel", buildPanel)
                pv.Toggle.Activated:Connect(function()
                        if window.Toggle then
                                window:Toggle()
                        end
                end)
                pv.Done.Activated:Connect(function()
                        if current and current.kind == "panel" then
                                dismissJob(current)
                        end
                end)
        end
        local STC = { red = C.StRed, yellow = C.StYellow, green = C.StGreen }
        local BC_TOAST_GRAD = {
                green = { Color3.fromRGB(139, 255, 204), Color3.fromRGB(18, 137, 91), "v" },
                red = { Color3.fromRGB(255, 133, 139), Color3.fromRGB(174, 25, 45), "!" },
                yellow = { Color3.fromRGB(255, 239, 145), Color3.fromRGB(203, 137, 22), "?" },
        }
        function Island.BCToastOn()
                local f = _G.FARMX
                local enabled = not (f ~= nil and f.Enable ~= nil and f.Enable.BCToast == false)
                return enabled and not destroyed and gui ~= nil and gui.Parent ~= nil
        end
        Island.BCToastQ = {}
        function Island.BCToastBuild()
                if Island.BCToastUI then
                        return Island.BCToastUI
                end
                local T = {}
                T.root = new("TextButton", {
                        Name = "WABCToast", AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.fromRGB(13, 14, 18),
                        AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, -70), Size = U2(1, -24, 0, 48), Visible = false, ZIndex = 999999, Parent = gui,
                })
                corner(T.root, 18)
                T.rootGrad = new("UIGradient", { Rotation = 90, Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 25, 30)),
                        ColorSequenceKeypoint.new(0.42, Color3.fromRGB(11, 12, 16)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 3, 5)),
                }), Parent = T.root })
                new("UIStroke", { Thickness = 1, Color = C.White, Transparency = 0.76, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = T.root })
                T.sheen = frame({ BackgroundColor3 = C.White, BackgroundTransparency = 0.92, Size = U2(1, 0, 0.42, 0), ZIndex = 30, Parent = T.root })
                corner(T.sheen, 18)
                new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.18),NumberSequenceKeypoint.new(1,1)}), Parent = T.sheen })
                T.disc = frame({ BackgroundColor3 = C.Green, AnchorPoint = V2(0, 0.5), Position = U2(0, 10, 0.5, 0), Size = UDim2.fromOffset(30, 30), ZIndex = 31, Parent = T.root })
                corner(T.disc, 999)
                T.discGrad = new("UIGradient", { Rotation = 45, Parent = T.disc })
                new("UIStroke", { Thickness = 1, Color = Color3.fromRGB(255,255,255), Transparency = 0.62, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = T.disc })
                T.ds = new("UIScale", { Scale = 1, Parent = T.disc })
                T.glyph = label(T.disc, { BackgroundTransparency = 1, AnchorPoint = V2(0.5,0.5), Position = U2(0.5,0,0.5,0), Size = U2(1,0,1,0),
                        Text = "v", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = Color3.fromRGB(10,12,14), TextXAlignment = Enum.TextXAlignment.Center,
                        ZIndex = 33 })
                T.title = label(T.root, {
                        Font = FONTB, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 48, 0.5, 0), Size = U2(1, -60, 0, 18), ZIndex = 31, Text = "",
                })
                T.desc = label(T.root, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 48, 0.5, 9), Size = U2(1, -60, 0, 14), ZIndex = 31, Text = "", Visible = false,
                })
                T.bar = frame({ BackgroundColor3 = C.White, BackgroundTransparency = 0.16, AnchorPoint = V2(0.5, 1), Position = U2(0.5, 0, 1, -2), Size = U2(1, -32, 0, 2), ZIndex = 31, Parent = T.root })
                corner(T.bar)
                T.barGrad = new("UIGradient", { Rotation = 0, Parent = T.bar })
                T.root.Activated:Connect(function()
                        Island.BCToastSkip = true
                end)
                Island.BCToastUI = T
                return T
        end
        local function toastScreenY()
                local y = 8
                pcall(function()
                        y = island.AbsolutePosition.Y + island.AbsoluteSize.Y + 10
                end)
                return math.max(8, y)
        end
        function Island.BCToastRun()
                if Island.BCToastBusy then
                        return
                end
                Island.BCToastBusy = true
                task.spawn(function()
                        local T = Island.BCToastBuild()
                        while #Island.BCToastQ > 0 and Island.BCToastOn() do
                                local it = table.remove(Island.BCToastQ, 1)
                                local level = it.level
                                if level == "success" or level == "green" then level = "green"
                                elseif level == "error" or level == "red" then level = "red"
                                else level = "yellow" end
                                local palette = BC_TOAST_GRAD[level] or BC_TOAST_GRAD.yellow
                                local c1,c2,glyph = palette[1],palette[2],palette[3]
                                T.disc.BackgroundColor3, T.bar.BackgroundColor3 = c1, c1
                                T.discGrad.Color = ColorSequence.new(c1,c2)
                                T.barGrad.Color = ColorSequence.new(c1,c2)
                                T.glyph.Text = glyph
                                T.glyph.TextColor3 = level == "yellow" and Color3.fromRGB(35,27,8) or Color3.fromRGB(7,13,14)
                                local two = it.desc ~= nil and tostring(it.desc) ~= "" and tostring(it.desc) ~= it.title
                                T.title.Text = it.title
                                T.desc.Text = two and tostring(it.desc) or ""
                                T.desc.Visible = two
                                T.title.Position = U2(0, 48, 0.5, two and -8 or 0)
                                local showY = toastScreenY()
                                T.root.Position = U2(0.5, 0, 0, showY - 62)
                                T.root.Visible = true
                                T.ds.Scale = 0.3
                                tw(T.root, 0.4, { Position = U2(0.5, 0, 0, showY) }, BACK, EOUT)
                                tw(T.ds, 0.5, { Scale = 1 }, BACK, EOUT)
                                local hold = math.clamp(tonumber(it.dur) or 2.6, 1.8, 4)
                                T.bar.Size = U2(1, -32, 0, 2)
                                tw(T.bar, hold, { Size = U2(0, 0, 0, 2) }, Enum.EasingStyle.Linear, EOUT)
                                Island.BCToastSkip = false
                                local t0 = os.clock()
                                while not destroyed and Island.BCToastOn() and not Island.BCToastSkip and os.clock() - t0 < hold do
                                        task.wait(0.05)
                                end
                                tw(T.root, 0.26, { Position = U2(0.5, 0, 0, toastScreenY() - 62) }, Enum.EasingStyle.Quint, EIN)
                                task.wait(0.28)
                                T.root.Visible = false
                        end
                        Island.BCToastBusy = false
                        if not destroyed and #Island.BCToastQ > 0 then
                                local rest = Island.BCToastQ
                                Island.BCToastQ = {}
                                for _, it in ipairs(rest) do
                                        pcall(function()
                                                if it.notify then
                                                        Island:Notify(it.d)
                                                else
                                                        Island:StatusPill(it.level, it.d)
                                                end
                                        end)
                                end
                        end
                end)
        end
        function Island.BCToastPush(level, d, isNotify)
                local q = Island.BCToastQ
                if #q >= 3 then
                        table.remove(q, 1)
                end
                q[#q + 1] = {
                        level = level, d = d, notify = isNotify, title = tostring(d.Text or d.Title or d.Content or ""),
                        desc = d.Description or ((isNotify and d.Title and d.Content) and d.Content or nil), dur = d.Duration,
                }
                Island.BCToastRun()
        end
        local SP = { tok = 0, shown = false, level = nil, text = nil, card = false, tweens = {}, title = nil, desc = nil, icon = nil, lastTouch = 0 }
        local stH = SPEC.PillH
        local stLm, stDot, stGap, stRm = stH * 0.4, stH * 0.31, stH * 0.33, stH * 0.5
        local stMinW = stH * 1.35
        local sPill = frame({
                Name = "StatusPill", BackgroundColor3 = C.Black, AnchorPoint = V2(0.5, 0), Position = UDim2.fromOffset(0, SPEC.Idle.H + 8),
                Size = UDim2.fromOffset(stMinW, stH), ClipsDescendants = true, Visible = false, ZIndex = 1, Parent = root,
        })
        local sCorner = corner(sPill, stH / 2)
        local sHalo = frame({
                Name = "Halo", BackgroundColor3 = C.StGreen, BackgroundTransparency = 0.65, AnchorPoint = V2(0.5, 0.5),
                Position = UDim2.fromOffset(stLm + stDot / 2, stH / 2), Size = UDim2.fromOffset(stH * 0.45, stH * 0.45), ZIndex = 1, Parent = sPill,
        })
        corner(sHalo)
        local sDot = frame({
                Name = "Dot", BackgroundColor3 = C.StGreen, AnchorPoint = V2(0.5, 0.5),
                Position = UDim2.fromOffset(stLm + stDot / 2, stH / 2), Size = UDim2.fromOffset(stDot, stDot), ZIndex = 2, Parent = sPill,
        })
        corner(sDot)
        local sDotGrad = new("UIGradient", { Rotation = 45, Color = ColorSequence.new(Color3.fromRGB(139, 255, 204), Color3.fromRGB(18, 137, 91)), Parent = sDot })
        local sGlyph = label(sDot, {
                Name = "StatusGlyph", BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                Position = U2(0.5, 0, 0.5, 0), Size = U2(1, 0, 1, 0),
                Text = "v", Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = C.White,
                TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 3,
        })
        local sText = label(sPill, {
                Name = "Text", Font = FONTB, TextSize = math.floor(stH * 0.40), TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(stLm + stDot + stGap, stH / 2), Size = UDim2.fromOffset(40, stH), Text = "", ZIndex = 2,
        })
        local sIcon = new("ImageLabel", {
                Name = "CardIcon", BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(stLm, stH * 1.7),
                Size = UDim2.fromOffset(stH * 1.2, stH * 1.2), ImageTransparency = 1, Visible = false, ZIndex = 2, Parent = sPill,
        })
        local sTitle = label(sPill, {
                Name = "CardTitle", Font = FONTB, TextSize = math.floor(stH * 0.45), TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(stLm + stH * 1.2 + stGap, stH * 0.35),
                Size = UDim2.fromOffset(200, stH * 0.6), Text = "", TextTransparency = 1, Visible = false, ZIndex = 2,
        })
        local sDesc = label(sPill, {
                Name = "CardDesc", Font = FONT, TextSize = math.floor(stH * 0.30), TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, TextTruncate = Enum.TextTruncate.AtEnd,
                Position = UDim2.fromOffset(stLm + stH * 1.2 + stGap, stH * 0.95), Size = UDim2.fromOffset(200, stH * 0.30 * 3 * 1.25),
                Text = "", TextTransparency = 1, Visible = false, ZIndex = 2,
        })
        local sHit = new("TextButton", {
                Name = "StatusHit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = sPill,
        })
        local function spCancel()
                SP.tok = SP.tok + 1
                for _, t in ipairs(SP.tweens) do
                        pcall(function()
                                t:Cancel()
                        end)
                end
                SP.tweens = {}
                return SP.tok
        end
        local function spTw(o, t, props, style, dir)
                local tween = tw(o, t, props, style, dir)
                SP.tweens[#SP.tweens + 1] = tween
                return tween
        end
        local function spMaxW()
                local cam = workspace.CurrentCamera
                local vpx = cam and cam.ViewportSize.X or 1920
                return math.max(stMinW, math.min(330, (vpx * 0.9) / math.max(uiScale.Scale, 0.1)))
        end
        local function spPillW(text)
                return math.clamp(stLm + stDot + stGap + textW(text, sText.TextSize, FONTB) + stRm, stMinW, spMaxW())
        end
        local function spTextW(text)
                return math.min(textW(text, sText.TextSize, FONTB) + 4, spMaxW() - (stLm + stDot + stGap + stRm))
        end
        local function spPillContent(t, dur)
                spTw(sDot, dur, { BackgroundTransparency = t }, QUAD, EOUT)
                spTw(sHalo, dur, { BackgroundTransparency = t == 0 and 0.65 or 1 }, QUAD, EOUT)
                spTw(sText, dur, { TextTransparency = t }, QUAD, EOUT)
        end
        local function spCardContent(show, dur)
                sIcon.Visible, sTitle.Visible, sDesc.Visible = true, true, true
                local t = show and 0 or 1
                spTw(sIcon, dur, { ImageTransparency = t }, QUAD, EOUT)
                spTw(sTitle, dur, { TextTransparency = t }, QUAD, EOUT)
                spTw(sDesc, dur, { TextTransparency = t }, QUAD, EOUT)
        end
        local function spHideCard()
                sIcon.Visible, sTitle.Visible, sDesc.Visible = false, false, false
                sIcon.ImageTransparency, sTitle.TextTransparency, sDesc.TextTransparency = 1, 1, 1
        end
        local function spCollapseCard(tok)
                if not SP.card then
                        return
                end
                SP.card = false
                spCardContent(false, 0.15)
                task.wait(0.15)
                if SP.tok ~= tok or destroyed then
                        return
                end
                spTw(sPill, 0.2, { Size = UDim2.fromOffset(spPillW(SP.text or ""), stH) }, Enum.EasingStyle.Quint, EOUT)
                spTw(sCorner, 0.2, { CornerRadius = UD(0, stH / 2) }, Enum.EasingStyle.Quint, EOUT)
                task.wait(0.2)
                if SP.tok ~= tok or destroyed then
                        return
                end
                spHideCard()
                spPillContent(0, 0.25)
        end
        local function spExpandCard()
                if SP.card or not SP.shown or not (SP.title or SP.desc) then
                        return
                end
                local tok = spCancel()
                SP.card = true
                SP.lastTouch = os.clock()
                task.spawn(function()
                        spPillContent(1, 0.1)
                        task.wait(0.1)
                        if SP.tok ~= tok or destroyed then
                                return
                        end
                        local W = math.min(stH * 10.8, spMaxW() + 80)
                        sTitle.Text, sDesc.Text = tostring(SP.title or SP.text or ""), tostring(SP.desc or "")
                        sTitle.Size = UDim2.fromOffset(W - (stLm + stH * 1.2 + stGap) - stLm, stH * 0.6)
                        sDesc.Size = UDim2.fromOffset(W - (stLm + stH * 1.2 + stGap) - stLm, stH * 0.30 * 3 * 1.25)
                        sIcon.Visible = false
                        local okI = false
                        if SP.icon then
                                okI = applyIcon(sIcon, SP.icon, Creator) and true or false
                        end
                        sIcon.Visible = okI
                        spTw(sPill, 0.28, { Size = UDim2.fromOffset(W, stH * 3.4) }, Enum.EasingStyle.Quint, EOUT)
                        spTw(sCorner, 0.28, { CornerRadius = UD(0, stH * 0.75) }, Enum.EasingStyle.Quint, EOUT)
                        task.wait(0.28)
                        if SP.tok ~= tok or destroyed then
                                return
                        end
                        spCardContent(true, 0.2)
                        task.spawn(function()
                                while SP.tok == tok and SP.card and not destroyed do
                                        task.wait(0.25)
                                        if os.clock() - SP.lastTouch >= cfg.CollapseAfter then
                                                if SP.tok == tok and SP.card then
                                                        local t2 = spCancel()
                                                        spCollapseCard(t2)
                                                end
                                                break
                                        end
                                end
                        end)
                end)
        end
        do
                -- swipe up on the status pill tucks it back into the island
                local sw0
                sHit.InputBegan:Connect(function(i)
                        if isPress(i) then sw0 = i.Position end
                end)
                sHit.InputChanged:Connect(function(i)
                        if sw0 and i.Position and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                                local dx, dy = i.Position.X - sw0.X, i.Position.Y - sw0.Y
                                if dy <= -12 and math.abs(dy) > math.abs(dx) * 1.2 and SP.shown then
                                        sw0 = nil
                                        pcall(function() Island:StatusStop() end)
                                end
                        end
                end)
                sHit.InputEnded:Connect(function() sw0 = nil end)
        end
        local sPressed, sHeld, sPressTok = false, false, 0
        sHit.InputBegan:Connect(function(i)
                if not isPress(i) then
                        return
                end
                SP.lastTouch = os.clock()
                sPressed, sHeld = true, false
                sPressTok = sPressTok + 1
                local pt = sPressTok
                task.delay(cfg.HoldTime, function()
                        if sPressed and sPressTok == pt and not destroyed then
                                sHeld = true
                                spExpandCard()
                        end
                end)
        end)
        sHit.InputEnded:Connect(function(i)
                if not isPress(i) then
                        return
                end
                sPressed = false
                if sHeld then
                        sHeld = false
                        return
                end
                if SP.card then
                        local t2 = spCancel()
                        task.spawn(spCollapseCard, t2)
                else
                        spExpandCard()
                end
        end)
        SP.drain = function(minRank)
                local q = SP.queue
                if not q or #q == 0 or destroyed then
                        return
                end
                local bi
                for i = 1, #q do
                        if q[i].rank >= (minRank or 0) and (not bi or q[i].rank > q[bi].rank) then
                                bi = i
                        end
                end
                if not bi then
                        return
                end
                local nxt = table.remove(q, bi)
                task.defer(function()
                        if not destroyed then
                                Island:StatusPill(nxt.level, nxt.d)
                        end
                end)
        end
        function Island:StatusPill(level, d)
                if destroyed then
                        return
                end
                d = d or {}
                local rank = ({ red = 3, yellow = 2, green = 1 })[level] or 1
                local fxd = _G.FARMX
                if fxd and fxd.Enable.DotArbiter and d.Duration and not d.Keep and d.Duration > fxd.Cfg.DotHold then
                        local d2 = {}
                        for k, v in pairs(d) do
                                d2[k] = v
                        end
                        d2.Duration = fxd.Cfg.DotHold
                        d = d2
                end
                if fxd and fxd.Enable.DotArbiter and SP.shown and SP.rank and os.clock() < (SP.expire or 0) then
                        local nowA = os.clock()
                        local lower = rank < SP.rank
                        local tooSoon = rank == SP.rank and nowA < (SP.minUntil or 0)
                        if lower or tooSoon then
                                local qtext = tostring(d.Text or d.Title or "")
                                SP.queue = SP.queue or {}
                                for i = #SP.queue, 1, -1 do
                                        if SP.queue[i].level == level and SP.queue[i].text == qtext then
                                                table.remove(SP.queue, i)
                                        end
                                end
                                SP.queue[#SP.queue + 1] = { level = level, d = d, rank = rank, text = qtext }
                                if #SP.queue > 5 then
                                        table.remove(SP.queue, 1)
                                end
                                if tooSoon then
                                        SP.qtk = (SP.qtk or 0) + 1
                                        local qtk = SP.qtk
                                        task.delay(math.max((SP.minUntil or 0) - nowA, 0) + 0.02, function()
                                                if SP.qtk == qtk and SP.shown and not destroyed then
                                                        SP.drain(SP.rank)
                                                end
                                        end)
                                end
                                return
                        end
                end
                if fxd and fxd.Enable.DotNative then
                        local nowN = os.clock()
                        local jobN = pillJob({ Dot = STC[level] or STC.green, Kind = level, Text = tostring(d.Text or d.Title or ""), Sub = d.Subtitle or d.Description }, d.Duration)
                        jobN.urgent = true
                        jobN.isDot = true
                        jobN.onEnd = function()
                                if SP.job == jobN then
                                        SP.job, SP.shown, SP.rank, SP.expire = nil, false, nil, 0
                                        if SP.drain then
                                                SP.drain(0)
                                        end
                                end
                        end
                        SP.job, SP.shown, SP.rank, SP.level = jobN, true, rank, level
                        SP.expire = d.Duration and (nowN + d.Duration) or math.huge
                        SP.minUntil = nowN + (fxd.Cfg.DotMinShow or 0.6)
                        enqueue(jobN)
                        return
                end
                local text = tostring(d.Text or d.Title or "")
                local col = STC[level] or STC.green
                local dotStops = {
                        green = { Color3.fromRGB(139, 255, 204), Color3.fromRGB(18, 137, 91), "v" },
                        red = { Color3.fromRGB(255, 133, 139), Color3.fromRGB(174, 25, 45), "!" },
                        yellow = { Color3.fromRGB(255, 239, 145), Color3.fromRGB(203, 137, 22), "?" },
                }
                local dotStyle = dotStops[level] or dotStops.green
                sDotGrad.Color = ColorSequence.new(dotStyle[1], dotStyle[2])
                sGlyph.Text = dotStyle[3]
                sGlyph.TextColor3 = level == "yellow" and Color3.fromRGB(35, 27, 8) or Color3.fromRGB(7, 13, 14)
                local first = not SP.shown
                local wasCard = SP.card
                local tok = spCancel()
                SP.rank = rank
                SP.expire = d.Duration and (os.clock() + d.Duration) or math.huge
                SP.minUntil = os.clock() + ((fxd and fxd.Cfg.DotMinShow) or 0.6)
                if SP.shown and SP.level and STC[SP.level] then
                        sDot.BackgroundColor3, sHalo.BackgroundColor3 = STC[SP.level], STC[SP.level]
                end
                local t0 = os.clock()
                SP.title, SP.desc, SP.icon = d.Title ~= d.Text and d.Title or nil, d.Description, d.Icon
                task.spawn(function()
                        local function alive()
                                return SP.tok == tok and not destroyed
                        end
                        local dii = _G.FARMX and _G.FARMX.Enable.DotInIsland
                        local restY = dii and 0 or (SPEC.Idle.H + 8)
                        sPill.ZIndex = dii and 6 or 1
                        -- [ISL17-4] Bloom: pill is born tucked behind the island, blooms out past
                        -- its rest spot (Back easing) and the island gives a small bounce.
                        local bloomIn = first and not dii
                        if bloomIn then
                                sPill.Position = UDim2.fromOffset(0, math.floor(SPEC.Idle.H * 0.30))
                                sPill.Size = UDim2.fromOffset(math.floor(stMinW * 0.62), math.floor(stH * 0.62))
                        else
                                sPill.Position = UDim2.fromOffset(0, restY)
                        end
                        sPill.Visible = true
                        if wasCard then
                                SP.card = false
                                spHideCard()
                                sCorner.CornerRadius = UD(0, stH / 2)
                                spPillContent(0, 0.01)
                        end
                        if first then
                                sDot.BackgroundColor3, sHalo.BackgroundColor3 = col, col
                                sText.Text = text
                                sText.Size = UDim2.fromOffset(spTextW(text), stH)
                                sPill.Size = UDim2.fromOffset(stMinW, stH)
                                SP.level, SP.text, SP.shown = level, text, true
                                spPillContent(0, 0.01)
                                if bloomIn then
                                        spTw(sPill, 0.52, {
                                                Size = UDim2.fromOffset(spPillW(text), stH),
                                                Position = UDim2.fromOffset(0, restY),
                                        }, BACK, EOUT)
                                        pcall(function() Island:Pop(0.045) end)
                                        task.wait(0.52)
                                else
                                        spTw(sPill, 0.4, { Size = UDim2.fromOffset(spPillW(text), stH) }, Enum.EasingStyle.Quint, EOUT)
                                        task.wait(0.4)
                                end
                        else
                                if SP.level ~= level then
                                        SP.level = level
                                        spTw(sDot, 0.22, { BackgroundColor3 = col }, QUAD, EOUT)
                                        spTw(sHalo, 0.22, { BackgroundColor3 = col }, QUAD, EOUT)
                                        task.wait(0.22)
                                        if not alive() then
                                                return
                                        end
                                end
                                if SP.text ~= text then
                                        spTw(sPill, 0.32, { Size = UDim2.fromOffset(stMinW, stH) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                                        task.wait(0.32)
                                        if not alive() then
                                                return
                                        end
                                        SP.text = text
                                        sText.Text = text
                                        sText.Size = UDim2.fromOffset(spTextW(text), stH)
                                        task.wait(0.08)
                                        if not alive() then
                                                return
                                        end
                                        spTw(sPill, 0.4, { Size = UDim2.fromOffset(spPillW(text), stH) }, Enum.EasingStyle.Quint, EOUT)
                                        task.wait(0.4)
                                else
                                        spTw(sPill, 0.2, { Size = UDim2.fromOffset(spPillW(text), stH) }, Enum.EasingStyle.Quint, EOUT)
                                end
                        end
                        if alive() and d.Duration then
                                task.delay(math.max(d.Duration - (os.clock() - t0), 0.05), function()
                                        if SP.tok == tok and not destroyed then
                                                Island:StatusStop()
                                        end
                                end)
                        end
                end)
        end
        function Island:StatusStop()
                if not SP.shown then
                        return
                end
                if SP.job then
                        local jb = SP.job
                        SP.job, SP.shown, SP.rank, SP.expire = nil, false, nil, 0
                        if current == jb then
                                dismissJob(jb)
                        else
                                removeQueued(jb)
                        end
                        if SP.drain then
                                SP.drain(0)
                        end
                        return
                end
                local tok = spCancel()
                SP.shown, SP.card, SP.level, SP.text = false, false, nil, nil
                SP.rank, SP.expire = nil, nil
                -- [ISL17-4] Exit: breathe out a touch, then tuck back into the island; island bounces.
                local curW = sPill.Size.X.Offset
                spTw(sPill, 0.10, {
                        Size = UDim2.fromOffset(math.floor(curW * 1.05), math.floor(stH * 1.08)),
                }, Enum.EasingStyle.Sine, EOUT)
                task.delay(0.10, function()
                        if SP.tok ~= tok or destroyed then return end
                        spPillContent(1, 0.16)
                        spTw(sPill, 0.34, {
                                Size = UDim2.fromOffset(math.floor(stMinW * 0.5), math.floor(stH * 0.5)),
                                Position = UDim2.fromOffset(0, math.floor(SPEC.Idle.H * 0.30)),
                        }, BACK, Enum.EasingDirection.In)
                end)
                task.delay(0.40, function()
                        if SP.tok == tok and not destroyed then
                                pcall(function() Island:Pop(0.075) end)
                        end
                end)
                task.delay(0.46, function()
                        if SP.tok == tok and not destroyed then
                                sPill.Visible = false
                                spHideCard()
                                sCorner.CornerRadius = UD(0, stH / 2)
                                sPill.Position = UDim2.fromOffset(0, SPEC.Idle.H + 8)
                                sPill.Size = UDim2.fromOffset(stMinW, stH)
                        end
                end)
                if SP.drain then
                        SP.drain(0)
                end
        end
        local oOpen, oClose, oDestroy = window.Open, window.Close, window.Destroy
        local oNotify = WindUI and WindUI.Notify
        window.IsOpenButtonEnabled = false
        pcall(function()
                if window.OpenButtonMain then
                        window.OpenButtonMain:Visible(false)
                end
        end)
        local bootT = os.clock()
        window.Open = function(self, ...)
                if not destroyed then
                        local fxo = _G.FARMX
                        local only = not (fxo and fxo.Enable and fxo.Enable.OnlyBubbleOpens == false)
                        local internalOpen = window.__BubbleOpen or window.__OverviewOpen or window.__LXCommandOpen
                        if only and window.Closed == true and not internalOpen and os.clock() - bootT > 4 then
                                return
                        end
                        setWindowOpen(true)
                end
                local r1 = oOpen(self, ...)
                if not destroyed and Creator and Creator.WAStackSide then
                        task.delay(0.12, function() pcall(Creator.WAStackSide, window) end)
                end
                return r1
        end
        window.Close = function(self, ...)
                if not destroyed then
                        setWindowOpen(false)
                end
                return oClose(self, ...)
        end
        window.Destroy = function(self, ...)
                Island:Destroy()
                return oDestroy(self, ...)
        end
        if WindUI and oNotify and cfg.ReplaceNotify then
                WindUI.Notify = function(self, nc)
                        nc = nc or {}
                        if destroyed or nc.Buttons or nc.Callback then
                                return oNotify(self, nc)
                        end
                        local ok = pcall(function()
                                Island:Notify({
                                        Title = nc.Title, Content = nc.Content, Icon = nc.Icon, Duration = nc.Duration,
                                        Value = nc.Value, Unit = nc.Unit,
                                })
                        end)
                        if not ok then
                                return oNotify(self, nc)
                        end
                        return { Close = function() end, Destroy = function() end }
                end
        end
        if WindUI then
                WindUI.NotifyRed = function(_, d)
                        if not destroyed then
                                Island:StatusPill("red", d)
                        end
                end
                WindUI.NotifyYellow = function(_, d)
                        if not destroyed then
                                Island:StatusPill("yellow", d)
                        end
                end
                WindUI.NotifyGreen = function(_, d)
                        if not destroyed then
                                Island:StatusPill("green", d)
                        end
                end
                WindUI.NotifyRedDot, WindUI.NotifyYellowDot, WindUI.NotifyGreenDot = WindUI.NotifyRed, WindUI.NotifyYellow, WindUI.NotifyGreen
                WindUI.NotifyDot = function(_, color, content, duration)
                        if destroyed then return end
                        local lvN = ({ g = "green", green = "green", y = "yellow", yellow = "yellow", r = "red", red = "red" })[string.lower(tostring(color))] or "green"
                        Island:StatusPill(lvN, { Text = tostring(content or ""), Duration = tonumber(duration) or cfg.DefaultDuration, Keep = true })
                end
        end
        local DIM_COL = ACT_COL
        local function dimTrace(code, a)
                local f = _G.FARMX
                if f and f.TraceAdd then
                        pcall(f.TraceAdd, code, tostring(a))
                end
        end
        local function dimMainColor()
                if SP.shown then
                        return DIM_COL[SP.level]
                end
                if current then
                        if current.kind == "result" then
                                return DIM_COL.result
                        end
                        if current.isLive and current.live then
                                return DIM_COL[current.live.kind]
                        end
                        return nil
                end
                if live then
                        return DIM_COL[live.kind]
                end
                return nil
        end
        function DIM.SetGlow(color)
                local want = DIM.On and DIM.Glow and color ~= nil
                if want then
                        if not GLOW.on then
                                GLOW.on = true
                                for gi = 1, #GLOW.pads do
                                        GLOW.frames[gi].Visible = true
                                end
                                rimStroke.Transparency = 0.65
                                if not GLOW.rimTween then
                                        GLOW.rimTween = TweenService:Create(rimGrad, TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), { Rotation = 360 })
                                end
                                GLOW.rimTween:Play()
                        end
                        if color ~= GLOW.color then
                                GLOW.color = color
                                for gi = 1, #GLOW.pads do
                                        TweenService:Create(GLOW.frames[gi], TweenInfo.new(color == ACT_COL.media and 0.7 or 0.35), { BackgroundColor3 = color, BackgroundTransparency = GLOW.trans[gi] }):Play()
                                end
                        end
                elseif GLOW.on then
                        GLOW.on, GLOW.color = false, nil
                        for gi = 1, #GLOW.pads do
                                GLOW.frames[gi].BackgroundTransparency = 1
                                GLOW.frames[gi].Visible = false
                        end
                        rimStroke.Transparency = 1
                        if GLOW.rimTween then
                                GLOW.rimTween:Cancel()
                        end
                end
        end
        do
                local base = ACT_COL.media
                task.spawn(function()
                        while not destroyed do
                                task.wait(0.5)
                                if destroyed then
                                        return
                                end
                                local en = _G.FARMX and _G.FARMX.Enable
                                local d = lives.media and lives.media.data
                                if d and d.Playing == true and not (en and en.IslandMusicRainbow == false) then
                                        ACT_COL.media = rainbowAt(os.clock(), 10, 2)
                                elseif ACT_COL.media ~= base then
                                        ACT_COL.media = base
                                end
                        end
                end)
        end
        function DIM.PromoteLive(kind)
                local lvT = lives[kind]
                if not lvT or destroyed then return end
                if current and current.live == lvT then
                        touch()
                        return
                end
                if current and current.kind == "card" and (kind == "timer" or kind == "stopwatch") and current.view then
                        current.view.Go(kind == "timer" and "timer" or "watch")
                        return
                end
                if current and (current.kind == "pill" or current.kind == "wide" or current.kind == "result"
                        or current.kind == "verify" or current.kind == "panel") then
                        -- A notification/result keeps its higher priority; the selected activity
                        -- remains registered and becomes primary when that surface ends.
                        return
                end
                if current and (current.kind == "card" or current.kind == "cross") then
                        if Island._lxShellOpen == true or Island._lxShellTransition == true then return end
                        table.insert(queue, 1, current)
                        current = nil
                elseif current and current.isLive then
                        current = nil
                end
                dimTrace("DIM_PROMOTE", kind)
                -- [ISL18] true swap: the tapped activity becomes the main island pill, the old main
                -- slides to the toggle pill (DIM.Tick sees mainKey == pinned kind). No card expansion.
                -- [ISL21] timer / stopwatch already sitting on the island: a second tap opens its page (expand)
                if live and live.kind == kind and (kind == "timer" or kind == "stopwatch") and not (current and current.kind == "card") then
                        pcall(openOverview, kind == "timer" and "timer" or "watch")
                        return
                end
                Island._pin = kind
                Island._promTok = (Island._promTok or 0) + 1
                local ptk = Island._promTok
                if current and current.isLive then current = nil end
                -- [ISL27] swap animation (visual only, measured from the GalaxyIsland frames, ~330ms):
                -- pill bulges + satellite sucked in -> pill pinched narrow, content swapped -> spring open,
                -- content un-fades, previous main squeezed out as the new satellite. Logic order below is the
                -- same as before (pin, live, showLive, Tick, all synchronous).
                local PH = { kick = { r = 0.15, d = 0.55 }, suck = { r = 0.13, d = 0.9 }, open = { r = 0.2, d = 0.66 }, out = { r = 0.26, d = 0.5 } }
                pcall(function() sp.BPress:to(0.18, PH.suck) end)
                pcall(function() Island:Pop(0.08) end)
                live = lvT
                if not current then
                        pcall(showLive)
                        pcall(function()
                                -- pinch the new pill and let the spring open it (the bulge is the springs overshooting)
                                local wf, hf = sp.W.t, sp.H.t
                                sp.W.x, sp.W.v = wf * 0.66, 0
                                sp.H.x, sp.H.v = hf * 0.92, 0
                                sp.W:to(wf, PH.open)
                                sp.H:to(hf, PH.open)
                        end)
                        pcall(function()
                                local v = currentView
                                if v then
                                        if v.frame:IsA("CanvasGroup") then
                                                v.frame.GroupTransparency = 1
                                                tw(v.frame, 0.17, { GroupTransparency = 0 })
                                        else
                                                for _, d in ipairs(v.frame:GetChildren()) do
                                                        if d:IsA("CanvasGroup") and d.Visible then
                                                                d.GroupTransparency = 1
                                                                tw(d, 0.17, { GroupTransparency = 0 })
                                                        end
                                                end
                                        end
                                end
                        end)
                end
                DIM.NoStick = true
                pcall(DIM.Tick)
                DIM.NoStick = false
                task.delay(0.14, function()
                        if destroyed or Island._promTok ~= ptk then return end
                        pcall(function() sp.BPress:to(1, PH.out) end)
                        pcall(function() Island:Pop(0.05) end)
                end)
        end
        function Island:Tasks()
                -- ranked list of everything running: [1] = main island, [2] = toggle pill, rest = satellites
                local out = { DIM.Owner or "-" }
                if DIM.skin then out[#out + 1] = DIM.skin.key end
                for _, e in ipairs(DIM.Extras or {}) do out[#out + 1] = e.key end
                return out
        end
        function DIM.Flash()
                if not GLOW.on then
                        return
                end
                task.spawn(function()
                        for _ = 1, 3 do
                                if destroyed then
                                        return
                                end
                                for gi = 1, #GLOW.pads do
                                        tw(GLOW.frames[gi], 0.125, { BackgroundTransparency = math.max(0.35, GLOW.trans[gi] - 0.25) })
                                end
                                task.wait(0.125)
                                for gi = 1, #GLOW.pads do
                                        tw(GLOW.frames[gi], 0.125, { BackgroundTransparency = GLOW.trans[gi] })
                                end
                                task.wait(0.125)
                        end
                end)
        end
        -- [ISL17-4] FUNCTION HANDLER (ported from Maru FH, game-agnostic):
        -- tiers (lower = higher priority), exclusive/passive classes, owner arbitration,
        -- and multitasking toggle pills (owner = main pill, the rest = satellite pills).
        do
                local FH = { Reg = {}, Order = {}, Owner = nil, seq = 0, Cfg = { MaxPills = 1 } }
                DIM.FH, Island.FH = FH, FH
                DIM.On = (cfg.TogglePills ~= false)
                local function resort()
                        table.sort(FH.Order, function(a, b)
                                local ra, rb = FH.Reg[a], FH.Reg[b]
                                if ra.tier ~= rb.tier then return ra.tier < rb.tier end
                                return ra.seq < rb.seq
                        end)
                end
                local function kick()
                        pcall(DIM.Tick)
                end
                function FH.Recompute()
                        local owner
                        for _, n in ipairs(FH.Order) do
                                local r = FH.Reg[n]
                                if r.active and r.cls == "exclusive" then owner = n break end
                        end
                        FH.Owner = owner
                        for _, n in ipairs(FH.Order) do
                                local r = FH.Reg[n]
                                local owns = r.active and (r.cls == "passive" or owner == n)
                                r.suspended = r.active and not owns
                                if r._owns ~= owns then
                                        r._owns = owns
                                        if r.onOwner then pcall(r.onOwner, owns, n) end
                                end
                        end
                end
                function FH.Register(name, o)
                        o = o or {}
                        name = tostring(name)
                        local r = FH.Reg[name]
                        if not r then
                                FH.seq = FH.seq + 1
                                r = { name = name, seq = FH.seq, active = false, since = 0 }
                                FH.Reg[name] = r
                                FH.Order[#FH.Order + 1] = name
                        end
                        r.tier = tonumber(o.Tier) or r.tier or 5
                        r.cls = (o.Class == "exclusive" or o.Class == "passive") and o.Class or r.cls or "passive"
                        r.icon = o.Icon or r.icon
                        r.text = o.Text or r.text
                        r.color = o.Color or r.color or Color3.fromRGB(255, 69, 58)
                        r.label = o.Label or r.label or name
                        r.kind = o.Kind or r.kind   -- [ISL26] optional: which activity this logic shows (farm/track/media/timer/stopwatch)
                        r.onOwner = o.OnOwner or r.onOwner
                        r.onActive = o.OnActive or r.onActive
                        resort()
                        FH.Recompute()
                        return r
                end
                function FH.Unregister(name)
                        local r = FH.Reg[name]
                        if not r then return end
                        FH.Reg[name] = nil
                        for i, n in ipairs(FH.Order) do if n == name then table.remove(FH.Order, i) break end end
                        FH.Recompute()
                        kick()
                end
                function FH.SetActive(name, on)
                        local r = FH.Reg[name]
                        if not r then return false end
                        on = on == true
                        if r.active == on then return true end
                        r.active = on
                        r.since = on and os.clock() or 0
                        if not on then r.pinUntil = nil end
                        if r.onActive then pcall(r.onActive, on, name) end
                        FH.Recompute()
                        pcall(function() Island:Pop(on and 0.05 or 0.035) end)
                        kick()
                        return true
                end
                function FH.Toggle(name)
                        local r = FH.Reg[name]
                        if r then return FH.SetActive(name, not r.active) end
                        return false
                end
                function FH.Promote(name, secs)
                        local r = FH.Reg[name]
                        if r and r.active then
                                r.pinUntil = os.clock() + (tonumber(secs) or 8)
                                kick()
                        end
                end
                function FH.SetText(name, text)
                        local r = FH.Reg[name]
                        if r then r.text = text kick() end
                end
                function FH.List()
                        local out = {}
                        for _, n in ipairs(FH.Order) do
                                local r = FH.Reg[n]
                                out[#out + 1] = { name = n, tier = r.tier, class = r.cls, active = r.active, owner = FH.Owner == n, suspended = r.suspended == true }
                        end
                        return out
                end
                function FH.Candidates()
                        local out, now = {}, os.clock()
                        for _, n in ipairs(FH.Order) do
                                local r = FH.Reg[n]
                                if r.active then
                                        local pinned = r.pinUntil and now < r.pinUntil
                                        local lbl = r.text
                                        if not r.icon and not lbl then lbl = string.upper(string.sub(r.label or n, 1, 2)) end
                                        if not (current and current.fhKey == n) then
                                        out[#out + 1] = {
                                                key = "fh:" .. n, kind = "fh", fh = n, lk = r.kind, icon = r.icon, text = lbl, color = r.color,
                                                tier = pinned and 0 or r.tier, since = r.since, suspended = r.suspended == true,
                                        }
                                        end
                                end
                        end
                        return out
                end
                function Island:RegisterFunction(name, o) return FH.Register(name, o) end
                function Island:SetFunctionActive(name, on) return FH.SetActive(name, on) end
                function Island:ToggleFunction(name) return FH.Toggle(name) end
                function Island:Functions() return FH.List() end

                -- Satellite pills (multitask): up to MaxPills-1 extra bubbles after the main bubble.
                local exFrames = {}
                local function mkEx(i)
                        local d = SPEC.Bubble.D * 0.8
                        local b = new("TextButton", {
                                Name = "ToggleSatellite" .. i, BackgroundColor3 = C.Black, AutoButtonColor = false, Text = "",
                                AnchorPoint = V2(0.5, 0.5), Size = UDim2.fromOffset(d, d), BorderSizePixel = 0, Visible = false, ZIndex = 1, Parent = root,
                        })
                        local bc = corner(b)
                        if Creator and Creator.LGApply then
                                pcall(Creator.LGApply, b, { corner = bc.CornerRadius, link = bc, sheen = false, touch = false, always = true })
                        end
                        local sc = new("UIScale", { Scale = 0.01, Parent = b })
                        local ring = new("UIStroke", { Thickness = 1.6, Color = Color3.fromRGB(255, 204, 0), Transparency = 0.1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = b })
                        local img = new("ImageLabel", { BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), Visible = false, Parent = b })
                        local txt = new("TextLabel", { BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(30, 16), Text = "", TextColor3 = C.White, TextSize = 11, Font = FONTB, Visible = false, Parent = b })
                        local ex = { btn = b, scale = sc, ring = ring, img = img, txt = txt, p = 0, d = d, key = nil }
                        b.Activated:Connect(function()
                                if ex.fh then FH.Promote(ex.fh, 8) end
                        end)
                        return ex
                end
                function DIM.RenderExtras(list)
                        DIM.Extras = list or {}
                        for i = 1, FH.Cfg.MaxPills - 1 do
                                local ex = exFrames[i]
                                local it = DIM.Extras[i]
                                if it and not ex then
                                        ex = mkEx(i)
                                        exFrames[i] = ex
                                end
                                if ex then
                                        if it and ex.key ~= it.key .. tostring(it.text) then
                                                ex.key = it.key .. tostring(it.text)
                                                ex.fh = it.fh
                                                ex.ring.Color = it.color or Color3.fromRGB(255, 204, 0)
                                                if it.text then
                                                        ex.img.Visible = false
                                                        ex.txt.Text = it.text
                                                        ex.txt.Visible = true
                                                else
                                                        local okI = false
                                                        pcall(function() okI = applyIcon(ex.img, it.icon, Creator) and true or false end)
                                                        ex.img.Visible = okI
                                                        ex.txt.Text = okI and "" or (MT_FALLBACK[it.kind] or "•")
                                                        ex.txt.Visible = not okI
                                                end
                                        end
                                        ex.want = it and 1 or 0
                                        ex.ring.Transparency = (it and it.suspended) and 0.65 or 0.1
                                end
                        end
                end
                local lastPl = os.clock()
                function DIM.PlaceExtras(c, cy, D, pop, actOn)
                        local nowc = os.clock()
                        local dt = math.min(nowc - lastPl, 0.1)
                        lastPl = nowc
                        for i, ex in pairs(exFrames) do
                                local want = (actOn and (ex.want or 0) or 0) * math.min(pop, 1)
                                local k = 1 - math.exp(-14 * dt)
                                ex.p = ex.p + (want - ex.p) * k
                                local d = ex.d
                                local x = c + (D / 2 + 7 + d / 2 + (i - 1) * (d + 6)) * math.min(pop, 1.1)
                                ex.btn.Visible = ex.p > 0.02
                                ex.btn.Position = UDim2.fromOffset(x, cy)
                                ex.scale.Scale = math.max(ex.p * (1 + 0.06 * math.sin(math.clamp(ex.p, 0, 1) * math.pi)), 0.01)
                                local vis = math.clamp((ex.p - 0.45) / 0.45, 0, 1)
                                ex.img.ImageTransparency = 1 - vis
                                ex.txt.TextTransparency = 1 - vis
                        end
                end
        end

        -- [ISL17-5] Built-in Timer/Stopwatch engine (Maru FX.DIM port): Overview pages need DIM.Ctl/DIM.Acts.
        do
                DIM.minutes = 5
                DIM.Timer = { state = "idle", total = 0, endAt = 0, left = 0 }
                DIM.Watch = { state = "idle", startAt = 0, accum = 0, laps = {} }
                DIM.Fmt = function(sec)
                        sec = math.max(0, math.floor((tonumber(sec) or 0) + 0.0001))
                        return string.format("%d:%02d", math.floor(sec / 60), sec % 60)
                end
                -- [ISL28] TIMER REBUILT from scratch (icons untouched). One tiny state machine:
                --   idle --Start--> run <--Pause/Resume--> pause ;  run --time up--> idle (Finish) ;  any --Stop--> idle
                -- Countdown text uses CEIL (5:00 shows for the first second, 0:01 for the last), supports hours.
                DIM.TimerFmt = function(sec)
                        sec = math.max(0, math.ceil((tonumber(sec) or 0) - 0.0001))
                        if sec >= 3600 then
                                return string.format("%d:%02d:%02d", math.floor(sec / 3600), math.floor(sec / 60) % 60, sec % 60)
                        end
                        return string.format("%d:%02d", math.floor(sec / 60), sec % 60)
                end
                DIM.TimerLeft = function()
                        local t = DIM.Timer
                        if t.state == "run" then return math.max(0, t.endAt - os.clock()) end
                        if t.state == "pause" then return t.left end
                        return 0
                end
                DIM.TimerStartSeconds = function(seconds)
                        local t = DIM.Timer
                        local total = math.clamp(math.floor((tonumber(seconds) or 300) + 0.5), 1, 86400)
                        t.total, t.left, t.endAt, t.state = total, total, os.clock() + total, "run"
                        pcall(DIM.Tick)
                end
                DIM.TimerStart = function(minutes)               -- minutes (kept for Longxgen / Overview callers)
                        DIM.TimerStartSeconds((tonumber(minutes) or 5) * 60)
                end
                DIM.TimerPause = function()
                        local t = DIM.Timer
                        if t.state == "run" then
                                t.left = math.max(0, t.endAt - os.clock())
                                t.state = "pause"
                                pcall(DIM.Tick)
                        end
                end
                DIM.TimerResume = function()
                        local t = DIM.Timer
                        if t.state == "pause" then
                                t.endAt = os.clock() + t.left
                                t.state = "run"
                                pcall(DIM.Tick)
                        end
                end
                DIM.TimerToggle = function()
                        if DIM.Timer.state == "run" then DIM.TimerPause() elseif DIM.Timer.state == "pause" then DIM.TimerResume() end
                end
                DIM.TimerAdd = function(sec)                      -- negative allowed, never drops below 1s left
                        local t = DIM.Timer
                        sec = tonumber(sec) or 0
                        if t.state == "run" then
                                local left = math.max(1, (t.endAt - os.clock()) + sec)
                                t.endAt = os.clock() + left
                                t.total = math.max(t.total + sec, left)
                        elseif t.state == "pause" then
                                t.left = math.max(1, t.left + sec)
                                t.total = math.max(t.total + sec, t.left)
                        end
                end
                DIM.TimerStop = function()
                        local t = DIM.Timer
                        t.state, t.left, t.endAt = "idle", 0, 0
                        pcall(DIM.Tick)
                end
                DIM.TimerFinish = function()
                        local t = DIM.Timer
                        t.state, t.left, t.endAt = "idle", 0, 0
                        pcall(function() if DIM.Flash then DIM.Flash() end end)
                        pcall(function() Island:StatusPill("yellow", { Text = "Hẹn giờ đã kết thúc", Duration = 3 }) end)
                        pcall(DIM.Tick)
                end
                DIM.WatchElapsed = function()
                        local w = DIM.Watch
                        return w.accum + ((w.state == "run") and (os.clock() - w.startAt) or 0)
                end
                DIM.WatchToggle = function()
                        local w = DIM.Watch
                        if w.state == "run" then
                                w.accum = w.accum + (os.clock() - w.startAt)
                                w.state = "pause"
                        else
                                w.startAt = os.clock()
                                w.state = "run"
                        end
                        pcall(DIM.Tick)
                end
                DIM.WatchLap = function()
                        local w = DIM.Watch
                        if w.state ~= "idle" then
                                table.insert(w.laps, 1, DIM.WatchElapsed())
                                if #w.laps > 3 then table.remove(w.laps) end
                                pcall(function() Island:StatusPill("green", { Text = "Lap " .. #w.laps .. "  " .. DIM.Fmt(w.laps[1]), Duration = 1.5 }) end)
                        end
                end
                DIM.WatchReset = function()
                        local w = DIM.Watch
                        w.state, w.accum, w.startAt, w.laps = "idle", 0, 0, {}
                        pcall(DIM.Tick)
                end
                DIM.Acts = function()
                        local out = {}
                        local t, w = DIM.Timer, DIM.Watch
                        if t.state ~= "idle" then
                                out[#out + 1] = { kind = "timer", icon = "hourglass", text = DIM.TimerFmt(DIM.TimerLeft()), ring = DIM.TimerLeft() / math.max(t.total, 1), paused = t.state == "pause" }
                        end
                        if w.state ~= "idle" then
                                out[#out + 1] = { kind = "stopwatch", icon = "timer", text = DIM.Fmt(DIM.WatchElapsed()), ring = (DIM.WatchElapsed() % 60) / 60 }
                        end
                        if lives.media then
                                out[#out + 1] = { kind = "media", icon = "music" }
                        end
                        return out
                end
                -- Tapping the single toggle pill swaps it into the main island (Maru DIM.Promote).
                DIM.Promote = function(sk)
                        if not sk or destroyed then return end
                        if sk.kind == "fh" then
                                local r = DIM.FH and DIM.FH.Reg[sk.fh]
                                if not r then return end
                                local job = pillJob({
                                        Icon = r.icon, Text = tostring(r.label or sk.fh) .. (r.suspended and "  ·  tạm dừng" or "  ·  đang chạy"),
                                        Right = r.text, Color = r.color,
                                }, 3.5)
                                job.urgent = true
                                job.fhKey = sk.fh
                                enqueue(job)
                        end
                end
                DIM.Cards, DIM.Overview, DIM.Ctl = true, true, DIM
                task.spawn(function()
                        while not destroyed do
                                task.wait(0.25)
                                local t = DIM.Timer
                                if t.state == "run" and os.clock() >= t.endAt then
                                        DIM.TimerFinish()
                                end
                        end
                end)
        end
        function DIM.Tick()
                if not DIM.On or destroyed then
                        DIM._activitySince = {}
                        DIM._activityWasActive = {}
                        for _, k in ipairs({ "timer", "stopwatch" }) do
                                if lives[k] then
                                        removeLive(lives[k])
                                end
                        end
                        if DIM.skin then
                                DIM.skin = nil
                                DIM.SetBubbleSkin(nil)
                                refreshBubble()
                        end
                        DIM.SetGlow(nil)
                        if DIM.RenderExtras then DIM.RenderExtras({}) end
                        return
                end
                local now = os.clock()
                local okA, acts = pcall(function() return DIM.Acts and DIM.Acts() or {} end)
                if not okA or type(acts) ~= "table" then
                        acts = {}
                end
                local byKind = {}
                local activeNow = {}
                DIM._activitySince = DIM._activitySince or {}
                DIM._activityWasActive = DIM._activityWasActive or {}
                for _, a in ipairs(acts) do
                        if type(a) == "table" and a.kind then
                                byKind[a.kind] = a
                                activeNow[a.kind] = true
                                if not DIM._activityWasActive[a.kind] then
                                        DIM._activitySince[a.kind] = now
                                end
                        end
                end
                for kind in pairs(DIM._activityWasActive) do
                        if not activeNow[kind] then
                                DIM._activitySince[kind] = nil
                        end
                end
                DIM._activityWasActive = activeNow
                for _, k in ipairs({ "timer", "stopwatch" }) do
                        if byKind[k] and not lives[k] then
                                lives[k] = { kind = k, data = {} }
                                refreshLive(lives[k])
                        elseif not byKind[k] and lives[k] then
                                removeLive(lives[k])
                        end
                end
                local mainKey
                if SP.shown then
                        mainKey = nil
                elseif current then
                        if current.kind == "card" then
                                mainKey = current.view and current.view.activeKind and current.view.activeKind() or nil
                                -- Card page ids are UI names; normalize them to activity ids.
                                if mainKey == "music" then mainKey = "media" end
                                if mainKey == "watch" then mainKey = "stopwatch" end
                        elseif current.isLive and current.live then
                                mainKey = current.live.kind
                        end
                else
                        mainKey = live and live.kind or nil
                end
                do
                        -- [ISL17-11] mainKey is also derived from the view that is actually on the island,
                        -- so the toggle pill never duplicates the function shown in the main island.
                        local vn = currentView and currentView.name
                        local VK = { Task = "farm", Wide = "track", Media = "media", Live = "media", TimerPill = "timer", WatchPill = "stopwatch" }
                        local vk = VK[vn]
                        if vn == "Track" and live then vk = live.kind end
                        if vk and (mainKey == nil or mainKey == "home") and not SP.shown and not (current and current.kind == "pill") then
                                mainKey = vk
                        end
                end
                local crossOrSecondaryCard = false
                if current and current.kind == "card" and current.view and current.view.activeKind then
                        local page = current.view.activeKind()
                        crossOrSecondaryCard = (page == "cross" or page == "timer" or page == "watch")
                elseif current and current.kind == "cross" then
                        crossOrSecondaryCard = true
                end
                if byKind.media and lives.media and mainKey ~= "media"
                        and not Island._lxShellOpen and not Island._lxShellTransition and not SP.shown and crossOrSecondaryCard then
                        -- Music outranks Longxgen chat and timer/stopwatch cards, but never
                        -- interrupts the attached Shell panel. Keep the prior card queued.
                        for i = #queue, 1, -1 do
                                local queued = queue[i]
                                if queued and queued.isLive and queued.live and queued.live.kind == "media" then
                                        table.remove(queue, i)
                                end
                        end
                        local previous = current
                        current = nil
                        table.insert(queue, 1, previous)
                        local musicJob = liveJob(lives.media, true, cfg.LiveIntro)
                        musicJob.urgent = true
                        runJob(musicJob)
                        mainKey = "media"
                end
                local resultC
                if DIM.result and now < DIM.result then
                        resultC = { key = "result", kind = "result", icon = "check", color = DIM_COL.result }
                end
                local cands = {}
                -- Priority policy: Data Quest > route tracking > Music > Timer/Stopwatch.
                -- Success results and notification jobs are handled by the main queue above these.
                local function addCandidate(kind, icon, data, color)
                        cands[#cands + 1] = {
                                key = kind, kind = kind, icon = icon,
                                text = data and data.text, ring = data and data.ring,
                                color = color or DIM_COL[kind],
                                since = tonumber(DIM._activitySince[kind]) or 0,
                        }
                end
                if byKind.media and mainKey ~= "media" and Island._musicPrimaryVisible ~= true then
                        addCandidate("media", "music", byKind.media, DIM_COL.media)
                end
                for _, k in ipairs({ "timer", "stopwatch" }) do
                        local a = byKind[k]
                        if a and mainKey ~= k then
                                -- Secondary Toggle Icon Pill shows the activity icon;
                                -- timer/stopwatch values remain in their expanded card.
                                addCandidate(k, a.icon, nil, DIM_COL[k])
                        end
                end
                for _, k in ipairs({ "farm", "track" }) do
                        if lives[k] and mainKey ~= k then
                                addCandidate(k, (k == "farm") and "target" or "map-pin", nil, DIM_COL[k])
                        end
                end
                local fixedRank = LIVE_RANK
                if DIM.FH then
                        for _, c in ipairs(DIM.FH.Candidates()) do cands[#cands + 1] = c end
                end
                local function tierOf(c)
                        if c.kind == "fh" then return c.tier end
                        local r = fixedRank[c.kind] or 99
                        return (r <= 3) and r or 4
                end
                table.sort(cands, function(a, b)
                        local ta, tb = tierOf(a), tierOf(b)
                        -- Unified tiers: Data Quest(1) > route(2) > Music(3) > Timer/Stopwatch(4);
                        -- Function Handler entries slot in by their own tier. Ties: newest first.
                        if ta ~= tb then return ta < tb end
                        if a.since ~= b.since and (ta >= 4 or a.kind == "fh") then return a.since > b.since end
                        local ra, rb = fixedRank[a.kind] or 99, fixedRank[b.kind] or 99
                        if ra ~= rb then return ra < rb end
                        return tostring(a.key) < tostring(b.key)
                end)
                -- [ISL26] TASK ARBITER (Maru Function Handler style): exactly ONE task owns the main island
                -- (the pill / its expanded card); every other running task is pushed to the toggle pill / satellites.
                -- The owner is removed from all toggle candidates, including Function Handler entries that
                -- describe the same logic (explicit Kind = "farm" in RegisterFunction, or a matching name).
                do
                        local owner = mainKey
                        if owner == "home" or owner == "cross" then owner = nil end
                        local function guess(n)
                                n = string.lower(tostring(n or ""))
                                if n:find("farm") or n:find("quest") then return "farm" end
                                if n:find("track") or n:find("route") or n:find("boss") or n:find("detect") then return "track" end
                                if n:find("music") or n:find("media") or n:find("song") then return "media" end
                                if n:find("stopwatch") then return "stopwatch" end
                                if n:find("timer") then return "timer" end
                        end
                        if owner then
                                for i = #cands, 1, -1 do
                                        local c = cands[i]
                                        if c.kind == owner then
                                                table.remove(cands, i)
                                        elseif c.kind == "fh" and ((c.lk and c.lk == owner) or (not c.lk and guess(c.fh) == owner and lives[owner])) then
                                                table.remove(cands, i)
                                        end
                                end
                        end
                        local seen = {}
                        for i = #cands, 1, -1 do
                                local k = cands[i].key
                                if seen[k] then table.remove(cands, i) else seen[k] = true end
                        end
                        DIM.Owner = owner
                end
                local pool = cands
                local pick
                if resultC then
                        pick = resultC
                        pool = { resultC }
                        for _, c in ipairs(cands) do
                                pool[#pool + 1] = c
                        end
                else
                        -- Data Quest and route tracking outrank Music; Music outranks
                        -- Timer/Stopwatch. Timer/Stopwatch use most-recent activation.
                        pick = cands[1]
                end
                if pick and mainKey and pick.kind == mainKey then
                        pick = nil
                        for _, c in ipairs(cands) do
                                if c.kind ~= mainKey then pick = c break end
                        end
                end
                if pick and DIM.skin and pick.key ~= DIM.skin.key and not DIM.NoStick and (now - DIM.changedAt) < (tonumber(DIM.MinShow) or 0.35) then
                        for _, c in ipairs(pool) do
                                if c.key == DIM.skin.key then
                                        pick = c
                                        break
                                end
                        end
                end
                local prevKey = DIM.skin and DIM.skin.key
                if (pick and pick.key) ~= prevKey then
                        DIM.changedAt = now
                        if pick then
                                dimTrace((pick.kind == "result" or pick.kind == "farm" or pick.kind == "track") and "DIM_DEMOTE" or "DIM_BUBBLE", pick.key)
                        else
                                dimTrace("DIM_BUBBLE", "none")
                        end
                end
                DIM.skin = pick
                DIM.SetBubbleSkin(pick)
                do
                        local others = {}
                        for _, c in ipairs(pool) do
                                if (not pick or c.key ~= pick.key) and not (mainKey and c.kind == mainKey) then others[#others + 1] = c end
                        end
                        local maxEx = (DIM.FH and DIM.FH.Cfg.MaxPills or 3) - 1
                        local shown = {}
                        for i = 1, math.min(#others, maxEx) do shown[i] = others[i] end
                        if #others > maxEx and maxEx >= 1 then
                                shown[maxEx] = { key = "more", kind = "more", text = "+" .. (#others - maxEx + 1), color = Color3.fromRGB(160, 165, 180) }
                        end
                        if DIM.RenderExtras then DIM.RenderExtras(shown) end
                end
                refreshBubble()
                DIM.SetGlow(dimMainColor())
        end
        local origStatusPill = Island.StatusPill
        function Island:StatusPill(level, d)
                if DIM.On and current and current.kind == "result" and not destroyed then
                        DIM.result = os.clock() + 4
                        pcall(dismissJob, current)
                end
                return origStatusPill(self, level, d)
        end
        function Island:Destroy()
                if destroyed then
                        return
                end
                destroyed = true
                pcall(function() if Island._blurFx then Island._blurFx:Destroy() Island._blurFx = nil end end)
                resetPressState()
                for _, connection in ipairs(holdInputConnections) do
                        pcall(function() connection:Disconnect() end)
                end
                table.clear(holdInputConnections)
                pcall(spCancel)
                pcall(function() XC.destroy() end)
                if WindUI then
                        WindUI.NotifyRed, WindUI.NotifyYellow, WindUI.NotifyGreen = nil, nil, nil
                        WindUI.NotifyRedDot, WindUI.NotifyYellowDot, WindUI.NotifyGreenDot = nil, nil, nil
                        WindUI.NotifyDot = nil
                end
                Island.Wake = nil
                pcall(function()
                        if driver then
                                driver:Disconnect()
                                driver = nil
                        end
                end)
                if camConn then
                        pcall(function()
                                camConn:Disconnect()
                        end)
                end
                window.Open, window.Close, window.Destroy = oOpen, oClose, oDestroy
                if WindUI and oNotify then
                        WindUI.Notify = oNotify
                end
                gui:Destroy()
        end
        goIdle()
        window.Island = Island
        if WindUI then
                WindUI.Island = Island
        end
        function Island:CountInstances()
            if not self.Gui then return 0 end
            local n = 0
            pcall(function() n = #self.Gui:GetDescendants() end)
            return n
        end
        DIM.CountInstances = function() return Island:CountInstances() end
        return Island
end
return IS
end)()

-- ---- gan island vao cua so Thanhduy
local Island
do
    local ok, res = xpcall(function()
        return IS.Attach(winShim, wuShim, { Top = 10, Bubble = true, ReplaceNotify = true })
    end, debug.traceback)
    if ok then Island = res else warn("[ISL17] island attach failed: " .. tostring(res)) end
end
ISL.Island = Island
Lib.Island = Island

if Island then
    -- Show/Hide/Toggle cua Thanhduy di qua shim de island biet cua so mo/dong (island boc winShim.Open/Close)
    uiWindow.Show = function(self, ...)
        winShim.__BubbleOpen = true
        local r = winShim.Open(winShim, ...)
        winShim.__BubbleOpen = nil
        pcall(function() Island:Pop(0.1) end)
        return r
    end
    uiWindow.Hide = function(self, ...)
        local r = winShim.Close(winShim, ...)
        pcall(function() Island:Pop(0.06) end)
        return r
    end
    uiWindow.Destroy = function(self, ...)
        pcall(function() LG.Destroy() end)
        return winShim.Destroy(winShim, ...)
    end

    -- [ISL17-2] animation dong/mo UI kieu boncuti: cua so nho ra tu island (scale 0.16 -> 1, lo xo 260/21) + truot tu island (190/20), island nay + no nhe | nguon: boncuti Fwd.setWindow/Win.aimIsland/Isl.pop
    do
        local riseDY, riseOn = 0, false
        local riseSpr = Spring.new(1, 190, 20, function(v)
            if riseOn then windowFrame.Position = UDim2.new(0.5, 0, 0.5, riseDY * (1 - v)) end
        end)
        local function aim()
            local okC, cx, cy = pcall(function() local p = Island:GetBubbleCenter(); return p.X, p.Y end)
            local cam = workspace.CurrentCamera
            local vy = (cam and cam.ViewportSize.Y) or 800
            local s = math.max(tonumber(responsiveScale) or 1, 0.1)
            local iy = (okC and type(cy) == "number") and cy or 28
            riseDY = (iy - vy / 2) / s
        end
        uiWindow.MorphIn = function()
            aim()
            riseOn = true
            windowMotion.Stiffness, windowMotion.Damping = 260, 21
            windowMotion:Snap(0.16)
            windowMotion:Set(1)
            riseSpr:Snap(0)
            riseSpr:Set(1)
            task.delay(0.8, function() windowMotion.Stiffness, windowMotion.Damping = 310, 28 end)
        end
        uiWindow.MorphOut = function()
            aim()
            riseOn = true
            windowMotion.Stiffness, windowMotion.Damping = 260, 21
            windowMotion:Set(0.16)
            riseSpr:Set(0)
            task.delay(0.8, function() windowMotion.Stiffness, windowMotion.Damping = 310, 28 end)
        end
    end
    -- nut tron "T" cu bi thay bang bubble (toggle dynamic island) ben phai island
    pcall(function()
        floatingToggle.Visible = false
        floatingToggle:GetPropertyChangedSignal("Visible"):Connect(function()
            if floatingToggle.Visible then floatingToggle.Visible = false end
        end)
    end)
end

-- ---- Longxgen AI (nguyen khoi Maru, doc Options cua Thanhduy)
if Island then
    local okLX, errLX = xpcall(function()
do
    local WindUI = Library.WindUI
    local Opts = Library.Options
    local UIS = game:GetService("UserInputService")
    local LX = {
        Enabled = true,
        Perm = { Control = true, Shell = true, Character = true, Interface = true, Trigger = true },
        Face = "deadpan",
        Mood = "deadpan",
        MoodUntil = 0,
        Thinking = false,
        Busy = 0,
        Queue = {},
        Chat = {},
        Lines = {},
        Ver = 0,
        ChatVer = 0,
        Pending = nil,
    }
    Library.Longxgen = LX

    ------------------------------------------------------------------ text helpers
    local MAPSRC = {
        a = "àáạảãâầấậẩẫăằắặẳẵÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴ",
        e = "èéẹẻẽêềếệểễÈÉẸẺẼÊỀẾỆỂỄ",
        i = "ìíịỉĩÌÍỊỈĨ",
        o = "òóọỏõôồốộổỗơờớợởỡÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠ",
        u = "ùúụủũưừứựửữÙÚỤỦŨƯỪỨỰỬỮ",
        y = "ỳýỵỷỹỲÝỴỶỸ",
        d = "đĐ",
    }
    local MAP = {}
    for plain, set in pairs(MAPSRC) do
        for _, cp in utf8.codes(set) do
            MAP[utf8.char(cp)] = plain
        end
    end
    local function asc(s)
        s = tostring(s == nil and "" or s)
        s = string.gsub(s, utf8.charpattern, function(ch)
            return MAP[ch]
        end)
        return s
    end
    local function norm(s)
        s = string.lower(asc(s))
        s = string.gsub(s, "=", " = ")
        s = string.gsub(s, "[^%w%.%-%s=]", " ")
        s = string.gsub(s, "%s+", " ")
        s = string.gsub(s, "^%s+", "")
        s = string.gsub(s, "%s+$", "")
        return s
    end
    local function words(s)
        local out = {}
        for w in string.gmatch(s, "%S+") do
            out[#out + 1] = w
        end
        return out
    end
    local function has(p, kw)
        return string.find(" " .. p .. " ", " " .. kw .. " ", 1, true) ~= nil
    end
    local function hasAny(p, list)
        for _, kw in ipairs(list) do
            if has(p, kw) then
                return kw
            end
        end
        return nil
    end
    local function pick(t)
        return t[math.random(1, #t)]
    end
    local function esc(w)
        return (string.gsub(w, "%p", "%%%0"))
    end
    local function camel(id)
        local s = tostring(id)
        s = string.gsub(s, "(%l)(%u)", "%1 %2")
        s = string.gsub(s, "_", " ")
        return s
    end

    ------------------------------------------------------------------ output (shell + chat)
    local COLOR_OF = { cmd = "cmd", ok = "ok", err = "err", dim = "dim", out = "out", warn = "warn" }
    function LX.Out(kind, text)
        local line = { kind = COLOR_OF[kind] or "out", text = asc(text), t = os.clock() }
        local L = LX.Lines
        L[#L + 1] = line
        if #L > 80 then
            table.remove(L, 1)
        end
        LX.Ver = LX.Ver + 1
        if LX.OnLine then
            pcall(LX.OnLine, line)
        end
        return line
    end
    function LX.SetMood(m, hold)
        LX.Mood = m or LX.Face
        LX.MoodUntil = (hold and hold > 0) and (os.clock() + hold) or 0
    end
    function LX.Say(text, mood, hold)
        text = tostring(text or "")
        local C = LX.Chat
        C[#C + 1] = { role = "ai", text = text, t = os.clock() }
        if #C > 60 then
            table.remove(C, 1)
        end
        LX.ChatVer = LX.ChatVer + 1
        LX.SetMood(mood or LX.Face, hold or 2.4)
        if LX.OnSay then
            pcall(LX.OnSay, text)
        end
    end
    function LX.User(text)
        local C = LX.Chat
        C[#C + 1] = { role = "user", text = tostring(text), t = os.clock() }
        if #C > 60 then
            table.remove(C, 1)
        end
        LX.ChatVer = LX.ChatVer + 1
    end

    ------------------------------------------------------------------ registry (tu dong tu UIX: Toggle/Slider/Dropdown/Input/Button)
    local reg, regN = {}, -1
    local STOP = { auto = true, the = true, toggle = true, ["and"] = true, of = true }
    local FILL = {}
    for w in string.gmatch("bat mo tat dung ngung dat chinh chon bam nhan click press set on off turn enable disable select switch cho toi minh di nhe giup hay la len xuong thanh sang cai chuc nang tinh nang gium lam voi dum tu vao ra nua xem ban oi e ay a nha nhanh", "%S+") do
        FILL[w] = true
    end
    local function buildReg()
        local n = 0
        for _ in pairs(Opts) do
            n = n + 1
        end
        if n == regN then
            return reg
        end
        regN = n
        reg = {}
        for id, rec in pairs(Opts) do
            local t = rec.Type
            if type(id) == "string" and string.sub(id, 1, 3) ~= "LX_" and (t == "Toggle" or t == "Slider" or t == "Dropdown" or t == "Input" or t == "Button") then
                local title = tostring(rec.Title or id)
                local nt = norm(title)
                local toks, itoks = {}, {}
                for _, w in ipairs(words(nt)) do
                    if not STOP[w] then
                        toks[#toks + 1] = w
                    end
                end
                if #toks == 0 then
                    toks = words(nt)
                end
                for _, w in ipairs(words(norm(camel(id)))) do
                    if not STOP[w] then
                        itoks[#itoks + 1] = w
                    end
                end
                reg[#reg + 1] = { id = id, rec = rec, type = t, title = title, nt = nt, toks = toks, itoks = itoks, tab = rec.TabTitle }
            end
        end
        table.sort(reg, function(a, b)
            return a.id < b.id
        end)
        return reg
    end
    LX.Registry = buildReg
    local function hasTok(P, w)
        if P[w] then
            return true
        end
        if #w >= 4 then
            for p in pairs(P) do
                if #p >= 4 and (string.find(p, w, 1, true) or string.find(w, p, 1, true)) then
                    return true
                end
            end
        end
        return false
    end
    local function cover(toks, P)
        local n = #toks
        if n == 0 then
            return 0, 0
        end
        local m = 0
        for _, w in ipairs(toks) do
            if hasTok(P, w) then
                m = m + 1
            end
        end
        local s = m / n
        if m == n then
            s = s + 0.25 + 0.12 * math.min(m, 4)
        elseif m > 0 then
            s = s - 0.05
        end
        return s, m
    end
    local function scoreItem(it, phrase, P)
        local s1 = cover(it.toks, P)
        local s2 = cover(it.itoks, P)
        local best = math.max(s1, s2 * 0.9)
        if #it.nt >= 3 and string.find(phrase, it.nt, 1, true) then
            best = best + 0.3
        end
        return best
    end
    local function resolve(phrase, want)
        local P = {}
        for _, w in ipairs(words(phrase)) do
            if not FILL[w] and not tonumber(w) then
                P[w] = true
            end
        end
        local list = {}
        for _, it in ipairs(buildReg()) do
            if not want or want[it.type] then
                local s = scoreItem(it, phrase, P)
                if s >= 0.6 then
                    list[#list + 1] = { it = it, s = s }
                end
            end
        end
        table.sort(list, function(a, b)
            if a.s ~= b.s then
                return a.s > b.s
            end
            return #a.it.nt > #b.it.nt
        end)
        if #list == 0 then
            return nil, list
        end
        local gap = list[2] and (list[1].s - list[2].s) or 1
        if gap >= 0.12 then
            return list[1].it, list
        end
        return nil, list
    end

    ------------------------------------------------------------------ actions (moi action in 1 dong shell len island)
    local function need(perm, name)
        if not LX.Perm[perm] then
            LX.Out("err", "permission denied: " .. (name or perm))
            return false
        end
        return true
    end
    local function short(it)
        return string.lower(asc(it.title))
    end
    local function toBool(v)
        return v == true
    end
    function LX.DoToggle(it, on)
        if not need("Control", "control") then
            return false, "perm"
        end
        LX.Out("cmd", "toggle '" .. short(it) .. "' " .. (on and "on" or "off"))
        if toBool(it.rec.Value) == on then
            LX.Out("dim", "already " .. (on and "on" or "off"))
            return true, "same"
        end
        local ok, err = pcall(it.rec.SetValue, it.rec, on)
        if ok then
            LX.Out("ok", "done")
        else
            LX.Out("err", tostring(err))
        end
        return ok, "set"
    end
    function LX.DoSlider(it, n)
        if not need("Control", "control") then
            return false, "perm"
        end
        local lo, hi = tonumber(it.rec.Min) or 0, tonumber(it.rec.Max) or 100
        local c = math.clamp(n, lo, hi)
        LX.Out("cmd", "set '" .. short(it) .. "' = " .. tostring(c) .. "  [" .. lo .. ".." .. hi .. "]")
        local ok, err = pcall(it.rec.SetValue, it.rec, c)
        if ok then
            LX.Out("ok", "done")
        else
            LX.Out("err", tostring(err))
        end
        return ok, c
    end
    local function valueText(v)
        if type(v) == "table" then
            return tostring(v.Title or v.Name or v.Value or "")
        end
        return tostring(v)
    end
    function LX.DoDropdown(it, text)
        if not need("Control", "control") then
            return false, "perm"
        end
        local want = norm(text)
        local bestV, bestS = nil, 0
        for _, v in ipairs(it.rec.Values or {}) do
            local nv = norm(valueText(v))
            local s = 0
            if nv == want then
                s = 2
            elseif nv ~= "" and (string.find(nv, want, 1, true) or string.find(want, nv, 1, true)) then
                s = 1 + #nv / math.max(#want, 1) * 0.1
            else
                local P = {}
                for _, w in ipairs(words(want)) do
                    P[w] = true
                end
                local tk = words(nv)
                local m = 0
                for _, w in ipairs(tk) do
                    if P[w] then
                        m = m + 1
                    end
                end
                if #tk > 0 then
                    s = m / #tk * 0.9
                end
            end
            if s > bestS then
                bestV, bestS = v, s
            end
        end
        if not bestV or bestS < 0.5 then
            LX.Out("err", "no option matches '" .. asc(text) .. "'")
            return false, "none"
        end
        LX.Out("cmd", "select '" .. short(it) .. "' -> " .. string.lower(asc(valueText(bestV))))
        local ok, err = pcall(it.rec.SetValue, it.rec, bestV)
        if ok then
            LX.Out("ok", "done")
        else
            LX.Out("err", tostring(err))
        end
        return ok, valueText(bestV)
    end
    function LX.DoInput(it, text)
        if not need("Control", "control") then
            return false, "perm"
        end
        LX.Out("cmd", "input '" .. short(it) .. "' <- " .. asc(text))
        local ok, err = pcall(it.rec.SetValue, it.rec, text)
        if ok then
            LX.Out("ok", "done")
        else
            LX.Out("err", tostring(err))
        end
        return ok
    end
    function LX.DoPress(it)
        if not need("Control", "control") then
            return false, "perm"
        end
        LX.Out("cmd", "press '" .. short(it) .. "'")
        local cb = it.rec._cb
        if not cb then
            local e = it.rec.Element
            cb = e and e.Callback
        end
        if type(cb) ~= "function" then
            LX.Out("err", "button has no callback")
            return false
        end
        task.spawn(pcall, cb)
        LX.Out("ok", "pressed")
        return true
    end
    function LX.DoAll(on)
        if not need("Control", "control") then
            return 0
        end
        LX.Out("cmd", "toggle * " .. (on and "on" or "off"))
        local n = 0
        for _, it in ipairs(buildReg()) do
            if it.type == "Toggle" and toBool(it.rec.Value) ~= on then
                if pcall(it.rec.SetValue, it.rec, on) then
                    n = n + 1
                end
            end
        end
        LX.Out("ok", n .. " toggles changed")
        return n
    end

    ------------------------------------------------------------------ cac lenh chung (timer / watch / theme / nhan vat)
    local function dim()
        local fx = _G.FARMX
        return fx and fx.DIM
    end
    function LX.DoTimer(minutes)
        local d = dim()
        if not d or not d.TimerStart then
            LX.Out("err", "timer unavailable")
            return false
        end
        LX.Out("cmd", "timer " .. tostring(minutes) .. "m")
        d.TimerStart(minutes)
        LX.Out("ok", "timer started")
        return true
    end
    function LX.DoWatch(act)
        local d = dim()
        if not d then
            LX.Out("err", "stopwatch unavailable")
            return false
        end
        LX.Out("cmd", "stopwatch " .. act)
        if act == "lap" and d.WatchLap then
            d.WatchLap()
        elseif act == "reset" and d.WatchReset then
            d.WatchReset()
        elseif act == "stoptimer" and d.TimerStop then
            d.TimerStop()
        elseif d.WatchToggle then
            d.WatchToggle()
        end
        LX.Out("ok", "done")
        return true
    end
    function LX.ThemeList()
        local out = {}
        pcall(function()
            for k in pairs(WindUI:GetThemes()) do
                out[#out + 1] = tostring(k)
            end
        end)
        table.sort(out)
        return out
    end
    function LX.DoTheme(name)
        if not need("Interface", "interface") then
            return false
        end
        local want = norm(name)
        if want == "toi" then
            want = "dark"
        elseif want == "sang" then
            want = "light"
        end
        for _, th in ipairs(LX.ThemeList()) do
            if norm(th) == want then
                LX.Out("cmd", "theme " .. string.lower(th))
                local ok = pcall(function()
                    WindUI:SetTheme(th)
                end)
                LX.Out(ok and "ok" or "err", ok and "done" or "theme failed")
                return ok, th
            end
        end
        LX.Out("err", "unknown theme '" .. asc(name) .. "'")
        return false
    end

    local TAB_ALIASES = {
        ["info"] = "info and status",
        ["status"] = "info and status",
        ["overview"] = "info and status",
        ["setting"] = "setting",
        ["settings"] = "setting",
        ["cai dat"] = "setting",
        ["farm"] = "farming",
        ["farm lv"] = "farming",
        ["farm level"] = "farming",
        ["main"] = "farming",
        ["fishing"] = "fishing",
        ["fish"] = "fishing",
        ["quest"] = "quest and item",
        ["quests"] = "quest and item",
        ["item"] = "quest and item",
        ["race"] = "mirage and race",
        ["mirage"] = "mirage and race",
        ["sea"] = "sea event",
        ["sea event"] = "sea event",
        ["prehistoric"] = "volcano event",
        ["volcano"] = "volcano event",
        ["halloween"] = "halloween event",
        ["esp"] = "stats and esp",
        ["stats"] = "stats and esp",
        ["raid"] = "dungeon / raiding",
        ["raids"] = "dungeon / raiding",
        ["dungeon"] = "dungeon / raiding",
        ["travel"] = "teleport",
        ["teleport"] = "teleport",
        ["shop"] = "shopping",
        ["shopping"] = "shopping",
        ["combat"] = "local player",
        ["player"] = "local player",
        ["misc"] = "miscellaneous",
        ["music"] = "music player",
        ["nhac"] = "music player",
        ["am nhac"] = "music player",
        ["volcano event"] = "volcano event",
        ["halloween event"] = "halloween event",
        ["stats and esp"] = "stats and esp",
        ["dungeon raiding"] = "dungeon / raiding",
        ["local player"] = "local player",
        ["miscellaneous"] = "miscellaneous",
    }

    function LX.EnsureWindowOpen()
        local win = (Library and Library.Window) or Window
        if not win or type(win.Open) ~= "function" then
            return false, "window-unavailable"
        end
        if win.Closed == true then
            win.__LXCommandOpen = true
            local ok, err = pcall(function() win:Open() end)
            win.__LXCommandOpen = nil
            if not ok then
                if LX.Out then LX.Out("err", tostring(err)) end
                return false, err
            end
        end
        return true
    end

    function LX.DoOpenTab(name)
        if not need("Interface", "interface") then
            return false, "perm"
        end
        local target = norm(name)
        target = TAB_ALIASES[target] or target
        LX.EnsureWindowOpen()
        local win = Library.Window or Window
        local module = win and win.TabModule
        local tabs = module and module.Tabs
        if not (win and type(tabs) == "table") then
            LX.Out("err", "tab navigation unavailable")
            return false, "unavailable"
        end
        local selected
        for key, tab in pairs(tabs) do
            local title = norm(tab and tab.Title or "")
            if title == target or norm(tostring(key)) == target or norm(tostring(tab and tab.Index or "")) == target then
                selected = tonumber(tab and tab.Index) or tonumber(key)
                break
            end
        end
        if not selected then
            LX.Out("err", "tab not found: " .. asc(name))
            return false, "notfound"
        end
        local ok, err = pcall(function()
            -- EnsureWindowOpen already performed the guarded open exactly once.
            win:SelectTab(selected)
        end)
        if not ok then
            LX.Out("err", tostring(err))
            return false, "failed"
        end
        LX.Out("cmd", "open tab '" .. target .. "'")
        LX.Out("ok", "tab selected")
        return true, selected
    end

    function LX.DoMusic(action, query)
        local mx = Library.MusicX
        if not (mx and mx.n and mx.track) then
            LX.Out("err", "music player unavailable")
            return false, "unavailable"
        end
        local count = tonumber(mx.n()) or 0
        if action == "open" then
            return LX.DoOpenTab("music")
        end
        if count <= 0 then
            LX.Out("err", "music playlist is empty")
            return false, "empty"
        end
        action = norm(action or "play")
        local current, playing
        if mx.cur then
            current, playing = mx.cur()
        end
        if action == "play" or action == "resume" then
            local resumed = false
            if mx.pause then
                local ok, result = pcall(mx.pause, false)
                resumed = ok and result == true
            end
            if not resumed then
                pcall(mx.play, current or 1)
            end
        elseif action == "pause" then
            if not (mx.pause and mx.pause(true)) then
                LX.Out("warn", "no active music to pause")
                return false, "notplaying"
            end
        elseif action == "stop" then
            pcall(mx.stop)
        elseif action == "next" then
            pcall(mx.next)
        elseif action == "prev" or action == "previous" then
            pcall(mx.prev)
        elseif action == "random" or action == "shuffle" then
            if mx.rand then pcall(mx.rand) else pcall(mx.next) end
        elseif action == "volume" then
            local amount = tonumber(query)
            if not (amount and mx.vol) then
                LX.Out("err", "music volume requires a number from 0 to 100")
                return false, "volume"
            end
            pcall(mx.vol, amount)
        elseif action == "find" or action == "search" or action == "select" then
            local q = norm(query or "")
            if q == "" then
                LX.Out("err", "song name required")
                return false, "query"
            end
            local best, bestScore = nil, 0
            for i = 1, count do
                local track = mx.track(i)
                local hay = norm(table.concat({
                    tostring(track and track.name or ""),
                    tostring(track and track.artist or ""),
                    tostring(track and track.label or "")
                }, " "))
                local score = 0
                if hay == q then score = 100
                elseif string.find(hay, q, 1, true) then score = 80
                else
                    for token in string.gmatch(q, "%S+") do
                        if string.find(hay, token, 1, true) then score = score + 10 end
                    end
                end
                if score > bestScore then best, bestScore = i, score end
            end
            if not best or bestScore <= 0 then
                LX.Out("err", "song not found: " .. asc(query))
                return false, "notfound"
            end
            pcall(mx.play, best)
            current = best
        else
            LX.Out("err", "unknown music action: " .. asc(action))
            return false, "action"
        end
        LX.Out("cmd", "music " .. action)
        if current and mx.track then
            local track = mx.track(current)
            if track then
                LX.Out("out", tostring(track.name or "Track") .. " — " .. tostring(track.artist or ""))
            end
        end
        LX.Out("ok", "music command sent")
        return true, current
    end
    local function hum()
        local ch = game:GetService("Players").LocalPlayer.Character
        return ch and ch:FindFirstChildOfClass("Humanoid"), ch and ch:FindFirstChild("HumanoidRootPart")
    end
    function LX.DoJump()
        if not need("Character", "character") then
            return false
        end
        local h = hum()
        if not h then
            LX.Out("err", "no character")
            return false
        end
        LX.Out("cmd", "character jump")
        h.Jump = true
        LX.Out("ok", "done")
        return true
    end
    function LX.DoSpin()
        if not need("Character", "character") then
            return false
        end
        local _, root = hum()
        if not root then
            LX.Out("err", "no character")
            return false
        end
        LX.Out("cmd", "character spin")
        task.spawn(function()
            local t0 = os.clock()
            local base = root.CFrame
            while os.clock() - t0 < 0.7 and root.Parent do
                local a = ((os.clock() - t0) / 0.7) * math.pi * 2
                root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, a, 0) * (base - base.Position)
                task.wait()
            end
        end)
        LX.Out("ok", "done")
        return true
    end

    ------------------------------------------------------------------ quyen
    local PERM_NAMES = {
        Control = { "dieu khien", "chuc nang", "control", "farm" },
        Shell = { "shell", "lenh", "terminal" },
        Character = { "nhan vat", "character", "nhay" },
        Interface = { "giao dien", "ui", "theme", "interface" },
        Trigger = { "goi", "trigger", "phim", "keyword" },
    }
    local PERM_LABEL = { Control = "điều khiển chức năng", Shell = "lệnh shell", Character = "nhân vật", Interface = "giao diện", Trigger = "gọi bằng phím" }
    function LX.SetPerm(k, on, silent)
        LX.Perm[k] = on == true
        if LX.OnPerm then
            pcall(LX.OnPerm, k, LX.Perm[k])
        end
        if not silent then
            LX.Out("ok", "perm " .. string.lower(k) .. " = " .. (on and "on" or "off"))
        end
    end
    function LX.PermText()
        local parts = {}
        for _, k in ipairs({ "Control", "Shell", "Character", "Interface", "Trigger" }) do
            parts[#parts + 1] = string.lower(k) .. "=" .. (LX.Perm[k] and "on" or "off")
        end
        return table.concat(parts, "  ")
    end
    local function permKey(p)
        for k, names in pairs(PERM_NAMES) do
            for _, n in ipairs(names) do
                if has(p, n) then
                    return k
                end
            end
        end
        return nil
    end

    ------------------------------------------------------------------ shell
    local SHELLW = {
        help = true, ls = true, ps = true, find = true, get = true, perm = true, clear = true, history = true,
        fps = true, ping = true, time = true, echo = true, theme = true, face = true, say = true, timer = true,
        watch = true, jump = true, spin = true, on = true, off = true, set = true, sel = true, press = true,
        open = true, tab = true, music = true, nhac = true,
        all = true, whoami = true, uname = true,
    }
    local function fmtVal(it)
        local v = it.rec.Value
        if it.type == "Toggle" then
            return v == true and "on" or "off"
        elseif it.type == "Dropdown" then
            if type(v) == "table" then
                local o = {}
                for _, x in ipairs(v) do
                    o[#o + 1] = valueText(x)
                end
                return table.concat(o, ",")
            end
            return tostring(v)
        elseif it.type == "Button" then
            return "-"
        end
        return tostring(v)
    end
    local function lookup(arg, want)
        local it, list = resolve(norm(arg), want)
        if it then
            return it
        end
        if #list == 0 then
            LX.Out("err", "not found: " .. asc(arg))
        else
            LX.Out("warn", "ambiguous, try one of:")
            for i = 1, math.min(#list, 4) do
                LX.Out("out", "  " .. short(list[i].it))
            end
        end
        return nil
    end
    local HELP = {
        "help               this list",
        "ls [tab]           list controls (auto registry)",
        "ps                 toggles that are on",
        "find <text>        search controls",
        "get <name>         show a value",
        "on|off <name>      toggle   (on|off all)",
        "set <name> <n>     slider / input",
        "sel <name> <val>   dropdown",
        "press <name>       button",
        "timer <min>  watch [lap|reset]",
        "theme [name]  face [name]  jump  spin",
        "open <tab>  tab <tab>  music [play|pause|next|prev|stop]",
        "perm [name on|off]  fps  ping  time  clear",
    }
    function LX.Exec(line)
        if not need("Shell", "shell") then
            LX.Say("Shell đang bị khóa. Bật lại trong Setting.", "annoyed")
            return
        end
        line = tostring(line or "")
        line = string.gsub(line, "^%s+", "")
        line = string.gsub(line, "%s+$", "")
        LX.Out("cmd", "$ " .. line)
        local w = words(line)
        local cmd = string.lower(asc(w[1] or ""))
        local rest = table.concat(w, " ", 2)
        if line ~= "" and cmd ~= "open" and cmd ~= "tab" then LX.EnsureWindowOpen() end
        if cmd == "help" or cmd == "" then
            for _, l in ipairs(HELP) do
                LX.Out("out", l)
            end
        elseif cmd == "open" or cmd == "tab" then
            LX.DoOpenTab(rest)
        elseif cmd == "music" or cmd == "nhac" then
            local args = words(rest)
            local act = norm(args[1] or "play")
            local query = table.concat(args, " ", 2)
            if act == "next" then act = "next"
            elseif act == "prev" or act == "previous" then act = "prev"
            elseif act == "pause" or act == "stop" or act == "resume" or act == "play" or act == "random" or act == "shuffle" or act == "find" or act == "search" or act == "select" then
            else
                query = rest
                act = "find"
            end
            LX.DoMusic(act, query)
        elseif cmd == "clear" then
            LX.Lines = {}
            LX.Ver = LX.Ver + 1
        elseif cmd == "ls" then
            local want = norm(rest)
            local n = 0
            for _, it in ipairs(buildReg()) do
                if want == "" or string.find(norm(it.tab or ""), want, 1, true) or string.find(it.nt, want, 1, true) then
                    n = n + 1
                    if n <= 14 then
                        LX.Out("out", string.format("%-9s %s = %s", string.sub(string.lower(it.type), 1, 8), string.sub(short(it), 1, 26), string.sub(fmtVal(it), 1, 14)))
                    end
                end
            end
            LX.Out("dim", n .. " controls" .. (n > 14 and " (showing 14, narrow with ls <tab>)" or ""))
        elseif cmd == "ps" then
            local n = 0
            for _, it in ipairs(buildReg()) do
                if it.type == "Toggle" and it.rec.Value == true then
                    n = n + 1
                    if n <= 14 then
                        LX.Out("out", "  on  " .. short(it))
                    end
                end
            end
            LX.Out("dim", n .. " running")
        elseif cmd == "find" then
            local _, list = resolve(norm(rest), nil)
            for i = 1, math.min(#list, 8) do
                LX.Out("out", string.format("%-9s %s", string.lower(list[i].it.type), short(list[i].it)))
            end
            LX.Out("dim", #list .. " match")
        elseif cmd == "get" then
            local it = lookup(rest, nil)
            if it then
                LX.Out("out", short(it) .. " = " .. fmtVal(it))
            end
        elseif cmd == "on" or cmd == "off" then
            local on = cmd == "on"
            if norm(rest) == "all" or norm(rest) == "het" then
                LX.DoAll(on)
            else
                local it = lookup(rest, { Toggle = true })
                if it then
                    LX.DoToggle(it, on)
                end
            end
        elseif cmd == "set" then
            local num = string.match(rest, "(%-?%d+%.?%d*)%s*$")
            local name = num and string.gsub(rest, "%-?%d+%.?%d*%s*$", "") or rest
            name = string.gsub(name, "=", " ")
            local it = lookup(name, { Slider = true, Input = true })
            if it then
                if it.type == "Slider" then
                    if num then
                        LX.DoSlider(it, tonumber(num))
                    else
                        LX.Out("err", "need a number")
                    end
                else
                    LX.DoInput(it, num or string.match(rest, "=%s*(.+)$") or "")
                end
            end
        elseif cmd == "sel" then
            local it, list = resolve(norm(rest), { Dropdown = true })
            if not it then
                lookup(rest, { Dropdown = true })
            else
                local val = rest
                for _, tk in ipairs(it.toks) do
                    val = string.gsub(val, "%f[%w]" .. esc(tk) .. "%f[%W]", "", 1)
                end
                val = norm(val)
                if val == "" then
                    LX.Out("out", short(it) .. " = " .. fmtVal(it))
                    local o = {}
                    for _, v in ipairs(it.rec.Values or {}) do
                        o[#o + 1] = string.lower(asc(valueText(v)))
                    end
                    LX.Out("dim", "options: " .. string.sub(table.concat(o, ", "), 1, 90))
                else
                    LX.DoDropdown(it, val)
                end
            end
        elseif cmd == "press" then
            local it = lookup(rest, { Button = true })
            if it then
                LX.DoPress(it)
            end
        elseif cmd == "timer" then
            local n = tonumber(string.match(rest, "%d+%.?%d*"))
            if n then
                LX.DoTimer(n)
            else
                LX.DoWatch("stoptimer")
            end
        elseif cmd == "watch" then
            LX.DoWatch(norm(rest) ~= "" and norm(rest) or "toggle")
        elseif cmd == "theme" then
            if rest == "" then
                LX.Out("out", string.lower(table.concat(LX.ThemeList(), ", ")))
            else
                LX.DoTheme(rest)
            end
        elseif cmd == "face" then
            local f = norm(rest)
            local map = { cold = "cold", lanh = "cold", bored = "bored", chan = "bored", deadpan = "deadpan" }
            if map[f] then
                LX.Face = map[f]
                LX.SetMood(LX.Face)
                LX.Out("ok", "face = " .. LX.Face)
            else
                LX.Out("out", "face = " .. LX.Face .. "   (cold | bored | deadpan)")
            end
        elseif cmd == "jump" then
            LX.DoJump()
        elseif cmd == "spin" then
            LX.DoSpin()
        elseif cmd == "perm" then
            local k = permKey(norm(rest))
            local on = has(norm(rest), "on")
            local off = has(norm(rest), "off")
            if k and (on or off) then
                LX.SetPerm(k, on)
            else
                LX.Out("out", LX.PermText())
            end
        elseif cmd == "fps" then
            local dt = game:GetService("RunService").RenderStepped:Wait()
            LX.Out("out", string.format("%d fps", math.floor(1 / math.max(dt, 0.001) + 0.5)))
        elseif cmd == "ping" then
            local p = 0
            pcall(function()
                p = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
            end)
            LX.Out("out", p .. " ms")
        elseif cmd == "time" then
            LX.Out("out", os.date("%H:%M:%S  %d/%m/%Y"))
        elseif cmd == "history" then
            local n = 0
            for i = math.max(1, #LX.Chat - 6), #LX.Chat do
                local m = LX.Chat[i]
                n = n + 1
                LX.Out("out", (m.role == "user" and "> " or "< ") .. string.sub(asc(m.text), 1, 40))
            end
            LX.Out("dim", n .. " lines")
        elseif cmd == "echo" or cmd == "say" then
            LX.Out("out", rest)
            if cmd == "say" then
                LX.Say(rest)
            end
        elseif cmd == "whoami" then
            LX.Out("out", "longxgen")
        elseif cmd == "uname" then
            LX.Out("out", "longxgen 1.0 deadpan #" .. #buildReg() .. " controls")
        else
            LX.Out("err", "command not found: " .. cmd .. "  (help)")
        end
    end

    ------------------------------------------------------------------ NLU (tieng Viet khong dau/co dau + tieng Anh co ban)
    local V_ON = { "bat", "mo", "kich hoat", "enable", "on", "turn on", "start" }
    local V_OFF = { "tat", "dung", "ngung", "disable", "off", "turn off", "stop", "huy" }
    local V_SET = { "dat", "chinh", "set", "=", "thanh", "len", "xuong" }
    local V_SEL = { "chon", "select", "switch", "pick", "doi sang", "chuyen sang", "chuyen" }
    local V_PRESS = { "bam", "nhan", "click", "press", "tap", "thuc hien", "kich" }
    local COLD = {
        ok = { "Rồi.", "Xong.", "Ừ, làm rồi.", "Đó.", "Xong rồi đấy." },
        same = { "Nó vậy sẵn rồi.", "Đang như thế từ nãy.", "Không có gì để đổi." },
        nf = { "Không thấy cái đó. Nói rõ hơn đi.", "Tên gì cơ? Tôi không tìm ra.", "Không có thứ nào như vậy." },
        perm = { "Quyền đó đang tắt. Vào Setting mà bật.", "Không được phép. Tự đi mà bật quyền." },
        idk = { "Nghe không hiểu. Gõ help đi.", "Hả. Nói lại.", "...Không hiểu. Thử 'bật <tên>' hoặc 'help'.", "Chán thật. Nói lệnh cho đàng hoàng." },
        hi = { "Ừ.", "Gì?", "Có chuyện gì.", "Nói đi." },
        thanks = { "Khỏi.", "Ừ.", "Không cần cảm ơn." },
        who = { "Longxgen. Bấm hộ mấy cái nút trong này. Hỏi ít thôi." },
        bored = { "Ừ... làm gì thì làm.", "Tôi chán rồi đấy.", "Có việc thì giao đi.", "Tôi đang đợi. Vô nghĩa thật." },
    }
    local function say(kind, mood)
        LX.Say(pick(COLD[kind]), mood)
    end
    local function lastNumber(p)
        local n
        for w in string.gmatch(p, "%S+") do
            if tonumber(w) then
                n = tonumber(w)
            end
        end
        return n
    end
    local function ambiguous(list)
        local o = {}
        for i = 1, math.min(#list, 3) do
            o[#o + 1] = list[i].it.title
        end
        return o
    end
    function LX.Ask(text)
        local p = norm(text)
        if p == "" then
            return
        end
        local mood = LX.Face

        -- quyen
        if has(p, "quyen") or has(p, "permission") then
            local k = permKey(p)
            local on, off = hasAny(p, { "bat", "mo", "cho phep", "on" }), hasAny(p, { "tat", "cam", "off" })
            if k and (on or off) then
                LX.Out("cmd", "perm " .. string.lower(k))
                LX.SetPerm(k, on and not off)
                local opened = (on and not off) and true or false
                LX.Say((opened and "Mở quyền " or "Khóa quyền ") .. (PERM_LABEL[k] or k) .. ".", "deadpan")
            else
                LX.Out("cmd", "perm")
                LX.Out("out", LX.PermText())
                LX.Say("Quyền hiện tại: " .. LX.PermText(), "deadpan", 3)
            end
            return
        end
        -- huong dan / danh sach
        if hasAny(p, { "help", "huong dan", "lam duoc gi", "co gi", "giup" }) and not resolve(p, nil) then
            LX.Out("cmd", "help")
            LX.Out("out", #buildReg() .. " controls registered")
            LX.Out("out", "bat|tat <ten>  dat <ten> = n  chon <ten> <gt>  bam <ten>")
            LX.Say("Tôi bật/tắt, đặt số, chọn dropdown, bấm nút mọi thứ trong UI (" .. #buildReg() .. " mục). Gõ 'help' để xem lệnh shell.", "deadpan", 3.5)
            return
        end
        if hasAny(p, { "dang bat", "dang chay", "trang thai chung", "ps" }) then
            LX.Exec("ps")
            LX.Say("Danh sách đang bật nằm ở shell đấy.", mood)
            return
        end
        -- tab navigation and music player
        local openVerb = hasAny(p, { "mo tab", "vao tab", "open tab", "chuyen tab", "goi tab" })
            or (hasAny(p, { "mo", "open", "vao" }) and hasAny(p, { "farm", "farm lv", "farming", "nhac", "am nhac", "music", "quest", "setting", "settings", "sea event", "teleport" }))
        if openVerb then
            local target
            if hasAny(p, { "nhac", "am nhac", "music" }) then target = "music"
            elseif hasAny(p, { "farm lv", "farm level", "farming", "farm" }) then target = "farming"
            elseif hasAny(p, { "quest", "item" }) then target = "quest"
            elseif hasAny(p, { "setting", "settings", "cai dat" }) then target = "setting"
            elseif hasAny(p, { "sea event", "sea" }) then target = "sea event"
            elseif hasAny(p, { "travel", "teleport" }) then target = "teleport"
            elseif hasAny(p, { "race", "mirage" }) then target = "race"
            elseif hasAny(p, { "raid", "dungeon" }) then target = "raid"
            elseif hasAny(p, { "shop", "shopping" }) then target = "shopping"
            elseif hasAny(p, { "prehistoric", "volcano" }) then target = "prehistoric"
            elseif hasAny(p, { "halloween" }) then target = "halloween"
            elseif hasAny(p, { "esp", "stats" }) then target = "esp"
            elseif hasAny(p, { "combat", "local player" }) then target = "combat"
            elseif hasAny(p, { "misc", "miscellaneous" }) then target = "misc"
            elseif hasAny(p, { "info", "status", "overview" }) then target = "info"
            end
            if target then
                local ok = LX.DoOpenTab(target)
                LX.Say(ok and ("Đã mở tab " .. target .. ".") or "Không mở được tab đó.", ok and mood or "annoyed")
            else
                LX.Out("out", "tabs: " .. "Farming, Music Player, Quest And Item, Setting, Sea Event, Teleport")
                LX.Say("Bạn muốn mở tab nào?", "listen", 3)
            end
            return
        end

        if hasAny(p, { "bat nhac", "phat nhac", "play music", "resume music", "tiep tuc nhac" }) then
            local act = hasAny(p, { "tiep tuc", "resume" }) and "resume" or "play"
            local ok = LX.DoMusic(act)
            LX.Say(ok and "Được. Nhạc chạy rồi." or "Không phát được nhạc.", ok and mood or "annoyed")
            return
        end
        if hasAny(p, { "phat bai", "tim bai", "play song", "play track" }) then
            local query = p
            for _, prefixText in ipairs({ "phat bai", "tim bai", "play song", "play track" }) do
                local at = string.find(query, prefixText, 1, true)
                if at then query = string.sub(query, at + #prefixText); break end
            end
            query = string.gsub(query, "^%s+", "")
            local ok = LX.DoMusic("find", query)
            LX.Say(ok and "Đã chọn bài phù hợp." or "Không tìm thấy bài đó.", ok and mood or "annoyed")
            return
        end
        if hasAny(p, { "am luong nhac", "music volume" }) then
            local n = lastNumber(p)
            local ok = n and LX.DoMusic("volume", tostring(n))
            LX.Say(ok and ("Âm lượng nhạc " .. tostring(math.clamp(n, 0, 100)) .. "%.") or "Cần một mức âm lượng từ 0 đến 100.", ok and mood or "annoyed")
            return
        end
        if hasAny(p, { "tam dung nhac", "pause music" }) then
            local ok = LX.DoMusic("pause")
            LX.Say(ok and "Đã tạm dừng nhạc." or "Không có nhạc đang chạy.", ok and mood or "annoyed")
            return
        end
        if hasAny(p, { "dung nhac", "stop music" }) then
            local ok = LX.DoMusic("stop")
            LX.Say(ok and "Đã dừng nhạc." or "Không dừng được nhạc.", ok and mood or "annoyed")
            return
        end
        if hasAny(p, { "bai tiep theo", "next song", "next track", "chuyen bai" }) then
            local ok = LX.DoMusic("next")
            LX.Say(ok and "Chuyển bài." or "Không chuyển được bài.", ok and mood or "annoyed")
            return
        end
        if hasAny(p, { "bai truoc", "previous song", "prev track" }) then
            local ok = LX.DoMusic("prev")
            LX.Say(ok and "Quay lại bài trước." or "Không chuyển được bài.", ok and mood or "annoyed")
            return
        end
        if has(p, "mo nhac") or has(p, "open music") then
            local ok = LX.DoOpenTab("music")
            LX.Say(ok and "Mở Music Player." or "Không mở được Music Player.", ok and mood or "annoyed")
            return
        end

        -- timer / stopwatch
        if has(p, "hen gio") or has(p, "timer") or (has(p, "dem nguoc")) then
            local n = lastNumber(p)
            if hasAny(p, { "tat", "dung", "huy", "stop" }) then
                LX.DoWatch("stoptimer")
                say("ok", mood)
            else
                local min = n or 5
                if has(p, "giay") or has(p, "s") then
                    min = min / 60
                end
                LX.DoTimer(min)
                say("ok", mood)
            end
            return
        end
        if has(p, "bam gio") or has(p, "stopwatch") then
            LX.DoWatch(has(p, "reset") and "reset" or (has(p, "lap") and "lap" or "toggle"))
            say("ok", mood)
            return
        end
        -- theme
        if has(p, "theme") or has(p, "giao dien") or has(p, "che do") then
            local list = LX.ThemeList()
            local hit
            for _, th in ipairs(list) do
                if has(p, norm(th)) then
                    hit = th
                end
            end
            if not hit and (has(p, "toi") or has(p, "dark")) then
                hit = "Dark"
            elseif not hit and (has(p, "sang") or has(p, "light")) then
                hit = "Light"
            end
            if hit then
                local ok = LX.DoTheme(hit)
                if ok then
                    say("ok", mood)
                else
                    say("perm", "annoyed")
                end
                return
            end
        end
        -- nhan vat
        if has(p, "nhay") or has(p, "jump") then
            if LX.DoJump() then
                say("ok", mood)
            else
                say("perm", "annoyed")
            end
            return
        end
        if has(p, "xoay") or has(p, "spin") then
            if LX.DoSpin() then
                say("ok", mood)
            else
                say("perm", "annoyed")
            end
            return
        end
        -- tat het / bat het
        if (has(p, "het") or has(p, "tat ca") or has(p, "all")) and hasAny(p, V_OFF) then
            local n = LX.DoAll(false)
            LX.Say("Tắt " .. n .. " cái. Yên tĩnh rồi.", "deadpan")
            return
        end
        -- pending (cau hoi lam ro)
        if LX.Pending then
            local pend = LX.Pending
            LX.Pending = nil
            if not (hasAny(p, V_PRESS) or hasAny(p, V_SEL) or hasAny(p, V_OFF) or hasAny(p, V_ON) or hasAny(p, V_SET)) then
                local it = resolve(p, nil)
                if it then
                    p = pend.verb .. " " .. it.nt
                end
            end
        end
        -- dieu khien element
        local verb, kinds
        if hasAny(p, V_PRESS) then
            verb, kinds = "press", { Button = true }
        elseif hasAny(p, V_SEL) then
            verb, kinds = "sel", { Dropdown = true }
        elseif hasAny(p, V_OFF) then
            verb, kinds = "off", { Toggle = true }
        elseif hasAny(p, V_ON) then
            verb, kinds = "on", { Toggle = true }
        elseif hasAny(p, V_SET) and lastNumber(p) then
            verb, kinds = "set", { Slider = true, Input = true }
        end
        if verb then
            local it, list = resolve(p, kinds)
            if not it and verb ~= "set" and verb ~= "sel" then
                it, list = resolve(p, nil)
            end
            if not it and #list > 1 then
                local names = ambiguous(list)
                LX.Out("cmd", verb .. " ?")
                LX.Out("warn", "ambiguous: " .. string.lower(asc(table.concat(names, " | "))))
                LX.Pending = { verb = verb }
                LX.Say("Cái nào? " .. table.concat(names, " / "), "annoyed", 3)
                return
            elseif not it then
                LX.Out("cmd", verb .. " ?")
                LX.Out("err", "no control matches")
                say("nf", "annoyed")
                return
            end
            if verb == "on" or verb == "off" then
                if it.type ~= "Toggle" then
                    LX.Say("'" .. it.title .. "' không phải công tắc.", "annoyed")
                    return
                end
                local ok, why = LX.DoToggle(it, verb == "on")
                if why == "perm" then
                    say("perm", "annoyed")
                elseif why == "same" then
                    say("same", "bored")
                else
                    LX.Say((verb == "on" and "Bật " or "Tắt ") .. it.title .. ". " .. pick({ "Xong.", "Rồi đấy.", "Ừ." }), mood)
                end
            elseif verb == "set" then
                local n = lastNumber(p)
                if it.type == "Slider" then
                    local ok, c = LX.DoSlider(it, n)
                    if ok then
                        LX.Say("Đặt " .. it.title .. " = " .. tostring(c) .. ".", mood)
                    else
                        say("perm", "annoyed")
                    end
                else
                    local ok = LX.DoInput(it, tostring(n))
                    LX.Say(ok and ("Điền " .. it.title .. " = " .. tostring(n) .. ".") or "Không điền được.", mood)
                end
            elseif verb == "sel" then
                local val = p
                for _, w in ipairs(it.toks) do
                    val = string.gsub(val, "%f[%w]" .. esc(w) .. "%f[%W]", " ")
                end
                for w in pairs(FILL) do
                    val = string.gsub(val, "%f[%w]" .. esc(w) .. "%f[%W]", " ")
                end
                val = norm(val)
                if val == "" then
                    LX.Say(it.title .. " đang là " .. asc(fmtVal(it)) .. ".", mood)
                else
                    local ok, name = LX.DoDropdown(it, val)
                    LX.Say(ok and ("Chọn " .. asc(tostring(name)) .. " cho " .. it.title .. ".") or "Không có lựa chọn đó.", ok and mood or "annoyed")
                end
            elseif verb == "press" then
                local ok = LX.DoPress(it)
                LX.Say(ok and ("Bấm " .. it.title .. ". " .. pick({ "Xong.", "Rồi." })) or "Bấm không được.", ok and mood or "annoyed")
            end
            return
        end
        -- xa giao
        if hasAny(p, { "xin chao", "chao", "hello", "hi", "alo", "hey", "yo" }) then
            say("hi", "listen")
            return
        end
        if hasAny(p, { "cam on", "thanks", "thank", "thx" }) then
            say("thanks", "deadpan")
            return
        end
        if has(p, "ban la ai") or has(p, "may la ai") or has(p, "who are you") or has(p, "longxgen la gi") then
            say("who", "deadpan")
            return
        end
        if hasAny(p, { "chan", "buon", "met", "bored" }) then
            say("bored", "bored")
            LX.SetMood("eyeroll", 1.4)
            return
        end
        -- ten khong co dong tu: neu khop 1 toggle thi hoi
        local it = resolve(p, nil)
        if it then
            LX.Pending = nil
            if it.type == "Toggle" then
                LX.Say(it.title .. " đang " .. (it.rec.Value == true and "bật" or "tắt") .. ". Bật hay tắt?", "listen", 3)
            else
                LX.Say(it.title .. " = " .. asc(fmtVal(it)) .. ".", "listen", 3)
            end
            return
        end
        say("idk", "bored")
    end

    local function processRequest(text, chatAtStart)
        local c = string.sub(text, 1, 1)
        local ok, err
        local w1 = string.lower(asc(words(text)[1] or ""))
        if c == "/" or c == "$" or c == ">" then
            ok, err = pcall(LX.Exec, string.sub(text, 2))
        elseif SHELLW[w1] and (#words(text) <= 3 or w1 == "help" or w1 == "ls") and not (w1 == "on" or w1 == "off" or w1 == "set") then
            ok, err = pcall(LX.Exec, text)
        elseif (w1 == "on" or w1 == "off" or w1 == "set" or w1 == "sel" or w1 == "press") and #words(text) >= 2 then
            ok, err = pcall(LX.Exec, text)
        else
            ok, err = pcall(LX.Ask, text)
        end
        if not ok then
            LX.Out("err", tostring(err))
            LX.Say("Có lỗi. Chán thật.", "annoyed")
        elseif LX.ChatVer == chatAtStart then
            LX.Say("Đã xử lý lệnh.", LX.Face)
        end
    end

    local function runQueue()
        while #LX.Queue > 0 and LX.Enabled do
            local text = table.remove(LX.Queue, 1)
            LX.Busy = #LX.Queue + 1
            LX.Thinking = true
            LX.SetMood("think", 0)
            if LX.OnThinking then pcall(LX.OnThinking, true) end
            task.wait(3)
            if not LX.Enabled then
                LX.Thinking = false
                break
            end
            LX.Thinking = false
            if LX.OnThinking then pcall(LX.OnThinking, false) end
            local chatAtStart = LX.ChatVer
            local ok, err = pcall(processRequest, text, chatAtStart)
            if not ok then
                LX.Out("err", tostring(err))
                LX.Say("Có lỗi khi xử lý. Thử lại sau.", "annoyed")
            end
            LX.Busy = #LX.Queue
        end
        LX.Thinking = false
        LX.Busy = 0
        if LX.OnThinking then pcall(LX.OnThinking, false) end
    end

    local queueRunning = false
    function LX.Handle(text)
        text = tostring(text or "")
        text = string.gsub(text, "^%s+", "")
        text = string.gsub(text, "%s+$", "")
        if text == "" or not LX.Enabled then
            return false
        end
        if #text > 240 then
            text = string.sub(text, 1, 240)
        end
        if #LX.Queue >= 5 then
            LX.Out("warn", "command queue full; wait for the current request")
            return false, "queue-full"
        end
        LX.EnsureWindowOpen()
        LX.User(text)
        table.insert(LX.Queue, text)
        LX.Busy = #LX.Queue + (queueRunning and 1 or 0)
        if not queueRunning then
            queueRunning = true
            task.spawn(function()
                runQueue()
                queueRunning = false
            end)
        end
        return true
    end

    function LX.Suggestions(query)
        local q = norm(query or "")
        local items = {}
        local function add(title, detail, command, category, base)
            local hay = norm(title .. " " .. detail .. " " .. command .. " " .. category)
            local score = base or 1
            if q ~= "" then
                if string.find(hay, q, 1, true) then
                    score = score + 100
                else
                    local matched, total = 0, 0
                    for token in string.gmatch(q, "%S+") do
                        total = total + 1
                        if string.find(hay, token, 1, true) then matched = matched + 1 end
                    end
                    if total == 0 or matched == 0 then return end
                    score = score + matched / total * 20
                end
            end
            items[#items + 1] = {
                Title = title, Detail = detail, Command = command,
                Category = category, Score = score,
            }
        end

        add("Mở tab Farming", "Mở bảng farm và các chức năng level", "mở tab farming", "TAB", 18)
        add("Mở Music Player", "Mở playlist và điều khiển âm nhạc", "mở tab music", "TAB", 17)
        add("Bật nhạc", "Phát hoặc tiếp tục bài hiện tại", "bật nhạc", "MUSIC", 16)
        add("Tạm dừng nhạc", "Pause track hiện tại", "tạm dừng nhạc", "MUSIC", 15)
        add("Bài tiếp theo", "Chuyển sang track kế tiếp", "bài tiếp theo", "MUSIC", 14)
        add("Bài trước", "Quay lại track trước", "bài trước", "MUSIC", 13)
        add("Dừng nhạc", "Dừng player Maru MusicX", "dừng nhạc", "MUSIC", 12)
        add("Phát ngẫu nhiên", "Chọn track ngẫu nhiên trong playlist", "/music shuffle", "MUSIC", 10)
        add("Mở tab Quest And Item", "Mở các nhiệm vụ và vật phẩm", "mở tab quest", "TAB", 11)
        add("Mở tab Settings", "Mở cài đặt Maru", "mở tab settings", "TAB", 8)
        add("Trạng thái farm", "Liệt kê các toggle đang bật", "ps", "SHELL", 10)
        add("Danh sách lệnh", "Hiển thị hướng dẫn Longxgen", "help", "SHELL", 9)

        local mx = Library.MusicX
        if mx and mx.n and mx.track then
            local okCount, trackCount = pcall(mx.n)
            if okCount then
                for i = 1, math.min(tonumber(trackCount) or 0, 120) do
                    local okTrack, track = pcall(mx.track, i)
                    if okTrack and type(track) == "table" and track.name then
                        add("Phát bài " .. tostring(track.name),
                            tostring(track.artist or "Unknown") .. " · Playlist Maru",
                            "phát bài " .. tostring(track.name), "MUSIC", 5)
                    end
                end
            end
        end

        local win = Library.Window or Window
        local tabModule = win and win.TabModule
        for _, tab in pairs(tabModule and tabModule.Tabs or {}) do
            local title = tostring(tab and tab.Title or "")
            if title ~= "" then
                add("Mở tab " .. title, "Đi tới tab " .. title, "mở tab " .. title, "TAB", 4)
            end
        end

        for _, it in ipairs(buildReg()) do
            if it.type == "Toggle" then
                local on = it.rec.Value == true
                add((on and "Tắt " or "Bật ") .. it.title,
                    tostring(it.tab or "Farm control") .. " · " .. (on and "Đang bật" or "Đang tắt"),
                    (on and "tắt " or "bật ") .. it.title, "TOGGLE", 2)
            elseif it.type == "Button" then
                add("Bấm " .. it.title, tostring(it.tab or "Action") .. " · Button",
                    "bấm " .. it.title, "BUTTON", 1)
            elseif it.type == "Dropdown" then
                local values = it.rec.Values or {}
                for valueIndex, value in ipairs(values) do
                    local valueName = valueText(value)
                    add("Chọn " .. it.title .. " · " .. valueName,
                        tostring(it.tab or "Option") .. " · Dropdown option",
                        "chọn " .. it.title .. " " .. valueName, "DROPDOWN", 1.5 - valueIndex * 0.001)
                end
            end
        end

        table.sort(items, function(a, b)
            if a.Score ~= b.Score then return a.Score > b.Score end
            return a.Title < b.Title
        end)
        local out = {}
        local seen = {}
        for _, item in ipairs(items) do
            local key = norm(item.Command)
            if not seen[key] then
                seen[key] = true
                out[#out + 1] = item
                if #out >= 36 then break end
            end
        end
        return out
    end

    ------------------------------------------------------------------ phim goi: go "longxgen" (khong can o chat)
    do
        local buf = ""
        UIS.InputBegan:Connect(function(i, gp)
            if gp or not LX.Enabled or not LX.Perm.Trigger or UIS:GetFocusedTextBox() then
                return
            end
            local nm = i.KeyCode and i.KeyCode.Name
            if type(nm) == "string" and #nm == 1 then
                buf = string.sub(buf .. string.lower(nm), -8)
                if buf == "longxgen" then
                    buf = ""
                    if LX.OnOpen then
                        pcall(LX.OnOpen)
                    end
                end
            end
        end)
    end

    LX.Out("dim", "longxgen ready - " .. "type help")
    local isl = WindUI.Island
    if isl then
        isl.CrossHook = {
            Enabled = function()
                return LX.Enabled
            end,
            Accent = function()
                return Color3.fromRGB(170, 200, 255)
            end,
            Longxgen = LX,
        }
        if isl.BindLongxgen then
            pcall(isl.BindLongxgen, isl, LX)
        end
    end
end

do
local MaruSoundService = game:GetService("SoundService")
math.randomseed(os.time())
local MaruPlaylist      = {}
local MaruTrackIdx      = 0
local MaruCurSound      = nil
local MaruEndConn       = nil
local MaruLoading       = false
local MaruAutoNext      = true
local MaruShuffle       = false
local MaruVol           = 1
local MaruSearchTerm    = ""
local MaruFiltered      = {}
local MaruMuted         = false
local MaruOrigVolumes   = {}
if _G.FARMX and not _G.FARMX.NetGet then
  _G.FARMX.NetLog = {}
  _G.FARMX.NetSeen = {}
  _G.FARMX.NetGet = function(url)
    local u = tostring(url)
    u = string.gsub(u, "[%'%(%),]", function(c) return string.format("%%%02X", string.byte(c)) end)
    local t0 = os.clock()
    local ok, data = pcall(function() return game:HttpGet(u) end)
    local log = _G.FARMX.NetLog
    log[#log + 1] = { u, ok and "ok" or tostring(data), math.floor((os.clock() - t0) * 1000) }
    if #log > 40 then table.remove(log, 1) end
    if not ok and not _G.FARMX.NetSeen[u] then
      _G.FARMX.NetSeen[u] = true
      pcall(function() Library:Notify({ Title = "Maru", Content = "Tải thất bại: " .. string.sub(u, 1, 60), Duration = 3 }) end)
    end
    return ok, data
  end
end
local MARU_PLAYLIST_URL = ""
Library.MusicRaw = [==[
[
  {
    "name": "Chơi Như Tụi Mỹ",
    "artist": "Andree Right Hand",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Andree%20Right%20Hand%20-%20Ch%C6%A1i%20Nh%C6%B0%20T%E1%BB%A5i%20M%E1%BB%B9%20-%20Official%20MV.mp3",
    "genre": "Hip-Hop / Rap",
    "release_year": 2022,
    "country": "Việt Nam"
  },
  {
    "name": "Bánh Mì Không",
    "artist": "ĐạtG x DuUyên",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/B%C3%A1nh%20M%C3%AC%20Kh%C3%B4ng%20-%20%C4%90%E1%BA%A1tG%20x%20DuUy%C3%AAn%20--%20OFFICIAL%20MV.mp3",
    "genre": "V-Pop / R&B",
    "release_year": 2019,
    "country": "Việt Nam"
  },
  {
    "name": "Make Me Move (feat. Karra)",
    "artist": "Culture Code",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Culture%20Code%20-%20Make%20Me%20Move%20(feat.%20Karra)%20%20Dance%20Pop%20%20NCS%20-%20Copyright%20Free%20Music.mp3",
    "genre": "Dance-Pop / Melodic Dubstep",
    "release_year": 2016,
    "country": "Anh"
  },
  {
    "name": "Energy",
    "artist": "Elektronomia",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Elektronomia%20-%20Energy%20%20Progressive%20House%20%20NCS%20-%20Copyright%20Free%20Music.mp3",
    "genre": "Progressive House / Electro House",
    "release_year": 2016,
    "country": "Phần Lan"
  },
  {
    "name": "Hai Thế Giới",
    "artist": "Wowy & Karik",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Hai%20Th%E1%BA%BF%20Gi%E1%BB%9Bi%20full%20-%20Wowy%20%26%20Karik%20(%20Official%20Video%20HD%20full%20).mp3",
    "genre": "Hip-Hop / Rap",
    "release_year": 2012,
    "country": "Việt Nam"
  },
  {
    "name": "Hành Lang Cũ (Hạ Nhớ)",
    "artist": "Long Nón Lá x Masew",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/H%C3%A0nh%20Lang%20C%C5%A9%20(H%E1%BA%A1%20Nh%E1%BB%9B)%20-%20Long%20N%C3%B3n%20L%C3%A1%20x%20Masew.mp3",
    "genre": "V-Pop / EDM Folk",
    "release_year": 2020,
    "country": "Việt Nam"
  },
  {
    "name": "Heroes Tonight (feat. Johnning)",
    "artist": "Janji",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Janji%20-%20Heroes%20Tonight%20(feat.%20Johnning)%20%20Progressive%20House%20%20NCS%20-%20Copyright%20Free%20Music.mp3",
    "genre": "Progressive House",
    "release_year": 2015,
    "country": "Phần Lan"
  },
  {
    "name": "Link",
    "artist": "Jim Yosef",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Jim%20Yosef%20-%20Link%20%20House%20%20NCS%20-%20Copyright%20Free%20Music.mp3",
    "genre": "House / Electro House",
    "release_year": 2017,
    "country": "Thụy Điển"
  },
  {
    "name": "Somewhere Only We Know",
    "artist": "Keane",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Keane_-_Somewhere_only_we_know_(mp3.pm).mp3",
    "genre": "Alternative Rock / Piano Rock",
    "release_year": 2004,
    "country": "Anh"
  },
  {
    "name": "Khu Tao Sống",
    "artist": "Wowy Karik",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Khu%20Tao%20Song%20-%20Wowy%20Karik%20(OFFICIAL%20VIDEO%20HD).mp3",
    "genre": "Hip-Hop / Rap",
    "release_year": 2010,
    "country": "Việt Nam"
  },
  {
    "name": "Nuts",
    "artist": "Lil Peep",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Lil%20Peep%20-%20nuts%20(1).mp3",
    "genre": "Emo Rap / Cloud Rap",
    "release_year": 2015,
    "country": "Mỹ"
  },
  {
    "name": "Đầu Đường Xó Chợ",
    "artist": "Obito ft. Lăng LD",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Obito%20-%20%C4%90%E1%BA%A7u%20%C4%90%C6%B0%E1%BB%9Dng%20X%C3%B3%20Ch%E1%BB%A3%20ft.%20L%C4%83ng%20LD.mp3",
    "genre": "Hip-Hop / Rap",
    "release_year": 2023,
    "country": "Việt Nam"
  },
  {
    "name": "Feel Good",
    "artist": "Syn Cole",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Syn%20Cole%20-%20Feel%20Good%20%20Future%20House%20%20NCS%20-%20Copyright%20Free%20Music.mp3",
    "genre": "Future House / EDM",
    "release_year": 2016,
    "country": "Estonia"
  },
  {
    "name": "Close To The Sun",
    "artist": "TheFatRat & Anjulie",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/TheFatRat%20%26%20Anjulie%20-%20Close%20To%20The%20Sun.mp3",
    "genre": "Dance / Electronic",
    "release_year": 2019,
    "country": "Đức"
  },
  {
    "name": "Fly Away (feat. Anjulie)",
    "artist": "TheFatRat",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/TheFatRat%20-%20Fly%20Away%20feat.%20Anjulie.mp3",
    "genre": "Electro Pop / Dance",
    "release_year": 2017,
    "country": "Đức"
  },
  {
    "name": "Monody (feat. Laura Brehm)",
    "artist": "TheFatRat",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/TheFatRat%20-%20Monody%20(feat.%20Laura%20Brehm).mp3",
    "genre": "Glitch Hop / EDM",
    "release_year": 2015,
    "country": "Đức"
  },
  {
    "name": "Unity",
    "artist": "TheFatRat",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/TheFatRat%20-%20Unity.mp3",
    "genre": "Glitch Hop / EDM",
    "release_year": 2014,
    "country": "Đức"
  },
  {
    "name": "Thủ Đô Cypher",
    "artist": "Beck'Stage X Biti's Hunter (RPT Orijinn, LOW G, RZMas, RPT MCK)",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Th%E1%BB%A7%20%C4%90%C3%B4%20Cypher%20-%20Beck'Stage%20X%20Biti's%20Hunter%20(%20RPT%20Orijinn%2C%20LOW%20G%2C%20RZMas%2C%20RPT%20MCK).mp3",
    "genre": "Hip-Hop / Rap",
    "release_year": 2020,
    "country": "Việt Nam"
  },
  {
    "name": "Yêu Làm Chi (#YLC)",
    "artist": "Fay x CM1X x Insolent",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/Y%C3%AAu%20L%C3%A0m%20Chi%20(%23YLC)%20-%20Fay%20x%20CM1X%20x%20Insolent.mp3",
    "genre": "V-Pop / House",
    "release_year": 2020,
    "country": "Việt Nam"
  },
  {
    "name": "Let You Never",
    "artist": "gabriawll",
    "download_url": "https://github.com/ugmoddev/music-1/raw/main/gabriawll%20-%20Let%20You%20Never%20%20House%20%20NCS%20-%20Copyright%20Free%20Music.mp3",
    "genre": "House / EDM",
    "release_year": 2023,
    "country": "Quốc tế"
  },
  {
    "name": "Lo-fi Chill A",
    "artist": "Boncuti",
    "download_url": "rbxassetid://9043887091",
    "genre": "Lo-fi / Chill"
  },
  {
    "name": "Relaxed Scene",
    "artist": "Boncuti",
    "download_url": "rbxassetid://1848354536",
    "genre": "Relaxing"
  },
  {
    "name": "Chill Jazz",
    "artist": "Boncuti",
    "download_url": "rbxassetid://1845341094",
    "genre": "Jazz / Lounge"
  },
  {
    "name": "Soft Music",
    "artist": "Boncuti",
    "download_url": "rbxassetid://1837429944",
    "genre": "Soft / Ambient"
  },
  {
    "name": "Piano Bar Jazz",
    "artist": "Boncuti",
    "download_url": "rbxassetid://1841979451",
    "genre": "Piano / Jazz"
  },
  {
    "name": "Smooth Vibes",
    "artist": "Boncuti",
    "download_url": "rbxassetid://9044565954",
    "genre": "Smooth Chill"
  },
  {
    "name": "Sunday In Bed",
    "artist": "Boncuti",
    "download_url": "rbxassetid://9047104336",
    "genre": "Lo-fi / Relax"
  },
  {
    "name": "Light Dreamer",
    "artist": "Boncuti",
    "download_url": "rbxassetid://9047107124",
    "genre": "Dreamy"
  },
  {
    "name": "Paradise Falls",
    "artist": "Boncuti",
    "download_url": "rbxassetid://1837879082",
    "genre": "Cinematic"
  },
  {
    "name": "Upbeat Electronica",
    "artist": "Boncuti",
    "download_url": "rbxassetid://1837849285",
    "genre": "Electronic"
  }
]
]==]
Library.MusicX = { Loop = "off", LoopCount = 0, Played = 0, Fav = {}, ready = false,
    LoopLabels = { off = "Tắt", one = "Lặp 1 bài", fav = "Lặp bài yêu thích" } }
local MARU_MUSIC_FOLDER = "MaruMusicPlayer"
local function MaruTrim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
local function MaruDecode(s)
    return (s:gsub('\\"', '"'):gsub('\\/', '/'):gsub('\\\\', '\\'))
end
local function MaruParsePlaylist(raw)
    local out = {}
    for obj in raw:gmatch("%b{}") do
        local name   = obj:match('"name"%s*:%s*"(.-)"')
        local artist = obj:match('"artist"%s*:%s*"(.-)"')
        local url    = obj:match('"download_url"%s*:%s*"(.-)"')
        if name and url then
            name   = MaruDecode(name)
            artist = MaruDecode(artist or "Unknown")
            url    = MaruDecode(url)
            local genre = MaruDecode(obj:match('"genre"%s*:%s*"(.-)"') or "?")
            table.insert(out, {
                name   = MaruTrim(name),
                artist = MaruTrim(artist),
                url    = url,
                genre  = MaruTrim(genre),
                asset  = url:match("^rbxassetid://(%d+)$"),
                label  = MaruTrim(name) .. " — " .. MaruTrim(artist) .. " [" .. MaruTrim(genre) .. "]"
            })
        end
    end
    return out
end
local function MaruIsMySound(s)
    return s == MaruCurSound or s.Name == "MaruMusicSound"
end
local function MaruSetGameMuted(on)
    MaruMuted = on
    for _, item in ipairs(game:GetDescendants()) do
        if item:IsA("Sound") and not MaruIsMySound(item) then
            if on then
                if MaruOrigVolumes[item] == nil then MaruOrigVolumes[item] = item.Volume end
                item.Volume = 0
            elseif MaruOrigVolumes[item] ~= nil then
                item.Volume = MaruOrigVolumes[item]
                MaruOrigVolumes[item] = nil
            end
        end
    end
end
local function MaruStopMusic()
    if Library.MusicIsland then
        local mh = Library.MusicIsland
        Library.MusicIsland = nil
        pcall(function() mh:Stop() end)
    end
    if MaruEndConn then MaruEndConn:Disconnect(); MaruEndConn = nil end
    if MaruCurSound then
        pcall(function() MaruCurSound:Stop(); MaruCurSound:Destroy() end)
        MaruCurSound = nil
    end
end
local function MaruRandIdx(exclude)
    if #MaruPlaylist == 0 then return nil end
    if #MaruPlaylist == 1 then return 1 end
    local idx
    repeat idx = math.random(1, #MaruPlaylist) until idx ~= exclude
    return idx
end
local MaruPlayTrack
MaruPlayTrack = function(idx, keepCount)
    if #MaruPlaylist == 0 then
        pcall(function() Library:Notify({Title = "Music", Content = "Playlist trống.", Duration = 4}) end)
        return
    end
    if idx < 1 or idx > #MaruPlaylist then idx = 1 end
    local track = MaruPlaylist[idx]
    MaruTrackIdx = idx
    if not keepCount then Library.MusicX.Played = 0 end
    if not writefile or not (getcustomasset or getsynasset) then
        pcall(function() Library:Notify({Title = "Music", Content = "Executor không hỗ trợ writefile.", Duration = 5}) end)
        return
    end
    MaruStopMusic()
    pcall(function()
        local fxm0 = _G.FARMX
        if fxm0 and fxm0.Enable and fxm0.Enable.StatusPill and Library.NotifyYellow then
            Library:NotifyYellow({Text = "Đang tải: " .. track.label, Duration = 4})
        else
            Library:Notify({Title = "Music", Content = "Đang tải: " .. track.label, Duration = 4})
        end
    end)
    task.spawn(function()
        local fname = MARU_MUSIC_FOLDER .. "/track_" .. idx .. ".mp3"
        if not track.asset and not (isfile and isfile(fname)) then
            local ok, data
            if _G.FARMX and _G.FARMX.NetGet then ok, data = _G.FARMX.NetGet(track.url) else ok, data = pcall(function() return game:HttpGet(track.url) end) end
            if not ok or not data or #data == 0 then
                pcall(function()
                    local fxm1 = _G.FARMX
                    if fxm1 and fxm1.Enable and fxm1.Enable.StatusPill and Library.NotifyRed then
                        Library:NotifyRed({Text = "Lỗi tải: " .. track.name, Duration = 6})
                    else
                        Library:Notify({Title = "Music", Content = "Lỗi tải: " .. track.name, Duration = 6})
                    end
                end)
                return
            end
            pcall(function() writefile(fname, data) end)
        end
        if MaruTrackIdx ~= idx then return end
        local getAsset = getcustomasset or getsynasset
        local ok, assetId = pcall(function() if track.asset then return "rbxassetid://" .. track.asset end return getAsset(fname) end)
        if not ok or not assetId then
            pcall(function() Library:Notify({Title = "Music", Content = "Lỗi asset.", Duration = 4}) end)
            return
        end
        if MaruTrackIdx ~= idx then return end
        local snd = Instance.new("Sound")
        snd.Name = "MaruMusicSound"
        snd.SoundId = assetId
        snd.Volume = MaruVol
        snd.Looped = (Library.MusicX.Loop == "one" and (Library.MusicX.LoopCount or 0) == 0)
        snd.Parent = MaruSoundService
        MaruCurSound = snd
        MaruEndConn = snd.Ended:Connect(function()
            if MaruCurSound ~= snd then return end
            MaruCurSound = nil
            if MaruEndConn then MaruEndConn:Disconnect(); MaruEndConn = nil end
            snd:Destroy()
            local MX = Library.MusicX
            if MX.Loop == "one" then
                MX.Played = (MX.Played or 0) + 1
                if (MX.LoopCount or 0) == 0 or MX.Played < MX.LoopCount then
                    task.wait(0.15)
                    MaruPlayTrack(idx, true)
                    return
                end
                MX.Played = 0
            elseif MX.Loop == "fav" then
                local nx = MX.nextFav(idx)
                if nx then
                    task.wait(0.25)
                    MaruPlayTrack(nx)
                    return
                end
            end
            if MaruAutoNext then
                task.wait(0.25)
                if MaruShuffle then MaruPlayTrack(MaruRandIdx(idx))
                else MaruPlayTrack((idx % #MaruPlaylist) + 1) end
            end
        end)
        snd:Play()
        local mediaOk = false
        pcall(function()
            local isl = Library.WindUI.Island
            if not isl then return end
            local h
            h = isl:Media({
                Title = track.name, Artist = track.artist or "Music Player", Playing = true,
                Cover = "rbxassetid://106345650859474",
                Position = 0, Length = snd.TimeLength,
                OnPlay = function(p)
                    if MaruCurSound == snd then
                        if p then snd:Resume() else snd:Pause() end
                    end
                end,
                OnPrev = function() if #MaruPlaylist > 0 then MaruPlayTrack(((idx - 2) % #MaruPlaylist) + 1) end end,
                OnNext = function() if #MaruPlaylist > 0 then MaruPlayTrack((idx % #MaruPlaylist) + 1) end end,
            })
            if not h then return end
            Library.MusicIsland = h
            mediaOk = true
            task.spawn(function()
                while MaruCurSound == snd and Library.MusicIsland == h do
                    pcall(function() h:Set({ Position = snd.TimePosition, Length = snd.TimeLength, Playing = snd.IsPlaying }) end)
                    task.wait(0.5)
                end
            end)
        end)
        local fxm = _G.FARMX
        if not mediaOk and MaruCurSound == snd and not (fxm and fxm.Enable and fxm.Enable.MusicPlayingNotice == false) then
            pcall(function()
                if fxm and fxm.Enable and fxm.Enable.StatusPill and Library.NotifyGreen then
                    Library:NotifyGreen({Text = "Đang phát: " .. track.label, Duration = 3})
                else
                    Library:Notify({Title = "Music", Content = "Đang phát: " .. track.label, Duration = 3})
                end
            end)
        end
    end)
end
Library.MusicX.n = function() return #MaruPlaylist end
Library.MusicX.track = function(i) return MaruPlaylist[i] end
Library.MusicX.cur = function() return MaruTrackIdx, (MaruCurSound ~= nil and MaruCurSound.IsPlaying == true) end
Library.MusicX.play = function(i) if i and MaruPlaylist[i] then MaruPlayTrack(i) end end
Library.MusicX.next = function() if #MaruPlaylist > 0 then MaruPlayTrack((MaruTrackIdx % #MaruPlaylist) + 1) end end
Library.MusicX.prev = function() if #MaruPlaylist > 0 then MaruPlayTrack(((MaruTrackIdx - 2) % #MaruPlaylist) + 1) end end
Library.MusicX.rand = function() local i = MaruRandIdx(MaruTrackIdx); if i then MaruPlayTrack(i) end end
Library.MusicX.stop = function() MaruStopMusic() end
Library.MusicX.pause = function(on)
    if not MaruCurSound then return false end
    pcall(function() if on then MaruCurSound:Pause() else MaruCurSound:Resume() end end)
    return true
end
Library.MusicX.vol = function(n)
    n = math.clamp(tonumber(n) or 100, 0, 100)
    MaruVol = n / 100
    if MaruCurSound then MaruCurSound.Volume = MaruVol end
    local o = Library.Options["Music_mLng"]
    if o then o:SetValue(n) end
    return n
end
Library.MusicX.setLoop = function(mode, count)
    local MX = Library.MusicX
    if mode ~= "one" and mode ~= "fav" then mode = "off" end
    MX.Loop = mode
    MX.LoopCount = math.max(0, math.floor(tonumber(count) or 0))
    MX.Played = 0
    if MaruCurSound then MaruCurSound.Looped = (mode == "one" and MX.LoopCount == 0) end
    local o1 = Library.Options["Music_LoopMode"]
    if o1 then o1:SetValue(MX.LoopLabels[mode]) end
    local o2 = Library.Options["Music_LoopCount"]
    if o2 then o2:SetValue(MX.LoopCount) end
end
Library.MusicX.loopText = function()
    local MX = Library.MusicX
    if MX.Loop == "one" then return (MX.LoopCount or 0) == 0 and "1 bài (vô hạn)" or ("1 bài x" .. MX.LoopCount) end
    if MX.Loop == "fav" then return "bài yêu thích" end
    return "tắt"
end
Library.MusicX.favList = function()
    local out = {}
    for i, t in ipairs(MaruPlaylist) do
        if Library.MusicX.Fav[t.name] then out[#out + 1] = i end
    end
    return out
end
Library.MusicX.isFav = function(i)
    local t = MaruPlaylist[i]
    return t ~= nil and Library.MusicX.Fav[t.name] == true
end
Library.MusicX.nextFav = function(idx)
    local fl = Library.MusicX.favList()
    if #fl == 0 then return nil end
    for _, i in ipairs(fl) do
        if i > idx then return i end
    end
    return fl[1]
end
Library.MusicX.labels = function(only)
    local out = {}
    for i, t in ipairs(MaruPlaylist) do
        if not only or only[i] then out[#out + 1] = string.format("%02d. %s - %s", i, t.name, t.artist) end
    end
    if #out == 0 then out[1] = "(chưa có)" end
    return out
end
Library.MusicX.favSave = function()
    if not writefile then return end
    pcall(function()
        if makefolder and isfolder and not isfolder(MARU_MUSIC_FOLDER) then makefolder(MARU_MUSIC_FOLDER) end
        local names = {}
        for n in pairs(Library.MusicX.Fav) do names[#names + 1] = n end
        table.sort(names)
        writefile(MARU_MUSIC_FOLDER .. "/favorites.txt", table.concat(names, "\n"))
    end)
end
Library.MusicX.favLoad = function()
    if not (readfile and isfile) then return end
    pcall(function()
        local f = MARU_MUSIC_FOLDER .. "/favorites.txt"
        if isfile(f) then
            for line in string.gmatch(readfile(f), "[^\r\n]+") do Library.MusicX.Fav[line] = true end
        end
    end)
end
Library.MusicX.favRefresh = function()
    local only = {}
    for _, i in ipairs(Library.MusicX.favList()) do only[i] = true end
    local o = Library.Options["Music_FavSelect"]
    if o then o:SetValues(Library.MusicX.labels(only)) end
end
Library.MusicX.fav = function(i)
    i = i or MaruTrackIdx
    local t = MaruPlaylist[i]
    if not t then return nil end
    local MX = Library.MusicX
    if MX.Fav[t.name] then MX.Fav[t.name] = nil else MX.Fav[t.name] = true end
    MX.favSave()
    pcall(MX.favRefresh)
    return MX.Fav[t.name] == true
end
Library.MusicX.boot = function()
    local parsed = MaruParsePlaylist(Library.MusicRaw)
    if #parsed > 0 then
        MaruPlaylist = parsed
        MaruFiltered = {}
        for i, t in ipairs(MaruPlaylist) do table.insert(MaruFiltered, {index = i, track = t}) end
    end
    Library.MusicX.favLoad()
    task.delay(1.5, function() Library.MusicX.ready = true end)
end
Library.MusicX.boot()

-- [ISL17-3] Them nhac: gop playlist ngoai vao MusicX (khu trung theo url + ten) | nguon: 1.txt (JSON name/artist/download_url), boncuti Music.Remote (Pastefy https://pastefy.app/0QU2aU7c/raw), 10 rbxassetid cua boncuti da co san | gan tai: sau Library.MusicX.boot()
do
    local MX = Library.MusicX
    local function rebuildFiltered()
        MaruFiltered = {}
        for i, t in ipairs(MaruPlaylist) do table.insert(MaruFiltered, { index = i, track = t }) end
    end
    local function mergeTracks(list)
        local seenU, seenN = {}, {}
        for _, t in ipairs(MaruPlaylist) do
            seenU[t.url] = true
            seenN[string.lower(t.name)] = true
        end
        local added = 0
        for _, t in ipairs(list) do
            local key = string.lower(t.name)
            if t.url and not seenU[t.url] and not seenN[key] then
                table.insert(MaruPlaylist, t)
                seenU[t.url] = true
                seenN[key] = true
                added = added + 1
            end
        end
        if added > 0 then rebuildFiltered() end
        return added
    end
    -- AddJson: dan nguyen JSON dang [{name, artist, download_url, genre}] (nhu 1.txt) -> tra ve so bai MOI them
    function MX.AddJson(raw)
        if type(raw) ~= "string" then return 0 end
        local okP, parsed = pcall(MaruParsePlaylist, raw)
        if not okP or type(parsed) ~= "table" then return 0 end
        return mergeTracks(parsed)
    end
    -- AddTrack: them 1 bai (url mp3 hoac asset id so)
    function MX.AddTrack(d)
        d = d or {}
        local url = d.url or d.download_url or (d.asset and ("rbxassetid://" .. tostring(d.asset))) or (d.Id and ("rbxassetid://" .. tostring(d.Id)))
        local name = d.name or d.Name
        if type(url) ~= "string" or type(name) ~= "string" then return 0 end
        local artist = tostring(d.artist or d.Artist or "Unknown")
        local genre = tostring(d.genre or d.Genre or "?")
        return mergeTracks({ {
            name = name, artist = artist, url = url, genre = genre,
            asset = url:match("^rbxassetid://(%d+)$"),
            label = name .. " — " .. artist .. " [" .. genre .. "]",
        } })
    end
    -- Pastefy cua boncuti (playlist online, cung dinh dang JSON)
    MX.Pastefy = { Url = "https://pastefy.app/0QU2aU7c/raw", State = "idle", Count = 0, Busy = false }
    function MX.LoadPastefy(force)
        local P = MX.Pastefy
        if P.Busy or (P.State == "ready" and not force) then return end
        P.Busy, P.State = true, "loading"
        task.spawn(function()
            local ok, raw
            if _G.FARMX and _G.FARMX.NetGet then
                ok, raw = _G.FARMX.NetGet(P.Url)
            else
                ok, raw = pcall(function() return game:HttpGet(P.Url) end)
            end
            local added = 0
            if ok and type(raw) == "string" and #raw > 2 then
                added = MX.AddJson(raw)
                P.State, P.Count = "ready", added
            else
                P.State = "failed"
            end
            P.Busy = false
            pcall(function()
                if P.State == "ready" then
                    if added > 0 then Library:NotifyGreen({ Text = "Pastefy: +" .. added .. " bài nhạc" }) end
                else
                    Library:NotifyYellow({ Text = "Pastefy: không tải được playlist" })
                end
            end)
        end)
    end
    HubUI.Music = {
        Add = MX.AddTrack, AddJson = MX.AddJson, LoadPastefy = MX.LoadPastefy,
        Count = function() return #MaruPlaylist end,
        List = function() local out = {} for i, t in ipairs(MaruPlaylist) do out[i] = { name = t.name, artist = t.artist, genre = t.genre, url = t.url } end return out end,
    }
    if uiWindow.MusicPastefy ~= false then task.delay(2.5, function() MX.LoadPastefy() end) end
end
end
    end, debug.traceback)
    if not okLX then warn("[ISL17] Longxgen load failed: " .. tostring(errLX)) end
end

-- ---- Notify API: HubUI.Notify.Finder/DataQuest/Green/Red/Yellow (chinh) + HubUI:Notify{Type=...} (alias)
local NotifyLib = {}
local function pack(...)
    local a = { ... }
    if a[1] == NotifyLib or a[1] == HubUI or a[1] == Lib then table.remove(a, 1) end
    return a[1], a[2], a[3]
end
local function norm(d, d2, d3)
    if type(d) == "table" then return d end
    local t = { Text = tostring(d == nil and "" or d), Title = tostring(d == nil and "" or d) }
    if d2 ~= nil then t.Description = tostring(d2); t.Content = tostring(d2) end
    if type(d3) == "number" then t.Duration = d3 end
    return t
end
local function pill(lv)
    return function(...)
        if not Island then return nil end
        local a, b, c = pack(...)
        return Island:StatusPill(lv, norm(a, b, c))
    end
end
NotifyLib.Green, NotifyLib.Red, NotifyLib.Yellow = pill("green"), pill("red"), pill("yellow")
NotifyLib.Finder = function(...)   -- island tim duong (route) cua Maru
    if not Island then return nil end
    return Island:Detect(norm(pack(...)))
end
NotifyLib.DataQuest = function(...) -- island check data quest cua Maru: thanh tien trinh + mau vang (Progress 0..1)
    if not Island then return nil end
    return Island:Farm(norm(pack(...)))
end
NotifyLib.Media = function(...) if Island then return Island:Media((pack(...))) end end
NotifyLib.Progress = function(...) if Island then return Island:Progress((pack(...))) end end
NotifyLib.Finish = function(...) if Island then return Island:Finish((pack(...))) end end
NotifyLib.Dismiss = function() if Island then return Island:Dismiss() end end
local TYPEMAP = {
    finder = "Finder", route = "Finder", track = "Finder", timduong = "Finder", pathfinder = "Finder",
    dataquest = "DataQuest", quest = "DataQuest", farm = "DataQuest", progress = "DataQuest",
    green = "Green", success = "Green", ok = "Green", done = "Green", complete = "Green",
    red = "Red", error = "Red", fail = "Red", failed = "Red", danger = "Red",
    yellow = "Yellow", warn = "Yellow", warning = "Yellow", info = "Yellow", question = "Yellow",
}
setmetatable(NotifyLib, {
    __call = function(self, ...)
        local a, b, c = pack(...)
        local t = norm(a, b, c)
        local key = (string.lower(tostring(t.Type or t.Kind or t.Level or "")):gsub("[%s_%-]", ""))
        local fn = TYPEMAP[key]
        if fn then return NotifyLib[fn](t) end
        if Island then return Island:Notify(t) end
        return nil
    end,
})
NotifyLib.Island = Island
HubUI.Notify = NotifyLib
HubUI.NotifyGreen, HubUI.NotifyRed, HubUI.NotifyYellow = NotifyLib.Green, NotifyLib.Red, NotifyLib.Yellow
HubUI.NotifyFinder, HubUI.NotifyDataQuest = NotifyLib.Finder, NotifyLib.DataQuest
HubUI.Island = Island
uiWindow.Island = Island
-- Library compat (khoi Music cua Maru goi Library:Notify / NotifyGreen / NotifyRed / NotifyYellow)
function Lib:Notify(d)
    d = d or {}
    if Island then return Island:Notify(d) end
end
function Lib:NotifyGreen(d) return NotifyLib.Green(d) end
function Lib:NotifyRed(d) return NotifyLib.Red(d) end
function Lib:NotifyYellow(d) return NotifyLib.Yellow(d) end
Lib.NotifyGreenDot, Lib.NotifyRedDot, Lib.NotifyYellowDot = Lib.NotifyGreen, Lib.NotifyRed, Lib.NotifyYellow
end)()
_G.THANHDUY_HUB_API = Thanhduy


return Thanhduy

