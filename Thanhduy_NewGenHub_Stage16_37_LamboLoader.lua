--!nonstrict
-- STAGE 16.37 | Lamborghini "Y" headlight loader (video timing) | 16.36 Home car-reveal loader | 16.35 | workspace dropdown removed | Home batch fix + live Page dropdown sync + Home-first startup | based on 16.33 | dynamic hub identity + CreateWindow highlight + synchronized workspace dropdown | macOS traffic lights + Maru-style drag/resize + live liquid-glass frost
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
    local iconKind = config.IconKind or tostring(config.Icon or "✦")
    if not drawVectorIcon(iconBox, iconKind, config.IconSize or 29, PALETTE.IconText) then
        makeLabel(iconBox, tostring(config.Icon or "✦"), 15, {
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
        Icon = config.Icon or "◉",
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
        Icon = config.Icon or "↔",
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
        Text = tostring(config.Text or (string.upper(tostring(config.Name or "OPTIONS")) .. "  ▾")),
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
        Icon = config.Icon or "◉",
        IconKind = config.IconKind,
        Height = config.Height or 54,
        PressEffect = config.PressEffect ~= false,
        SuppressDefault = true,
        BackgroundTransparency = config.BackgroundTransparency,
    }, config.Height or 54)
    card.Description.Size = UDim2.new(1, -88, 0, math.max(14, (config.Height or 54) - 31))
    local chevron = makeLabel(card.Button, "▾", 16, {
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
    quickActions[slot] = {Name = "TAB", Description = "", Icon = "✦", IconKind = "sliders", Id = ""}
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
    Text = "COPY DISCORD INVITE  →",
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
    windowMotion:Snap(0.94)
    windowMotion:Set(1)
    tween(windowFrame, 0.34, {Position = UDim2.fromScale(0.5, 0.5)}, Enum.EasingStyle.Quint)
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
        windowMotion:Set(0.965)
        tween(windowFrame, 0.2, {Position = UDim2.new(0.5, 0, 0.5, 9)}, Enum.EasingStyle.Quint)
        task.delay(0.22, function()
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
    if ended then yellowGesture = nil end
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
-- Startup reveal rebuilt from the reference video (30 fps analysis, 6.7 s):
--   A 0.00-0.80  a dark sliver widens into a block            (thin rect -> body)
--   B 0.80-1.50  block widens into a car-front silhouette; white headlight dots stretch into the stem of the
--                Lamborghini "Y" daytime light, then its two arms open up
--   C hold       silhouette waits until the real 3D car is built (min 0.6 s)
--   D 0.70       the real car fades in from a FRONT view, silhouette dissolves
--   E 0.40       hold on the front view
--   F 0.95       car yaws from the front to its showcase angle (ease in-out)
--   G 0.55       black cover lifts: nav, hero title (slides up) and destination cards (slide up) appear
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

    -- silhouette rig (340 x 170, local space)
    local rig = new("Frame", {
        Name = "Rig",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.47, 0),
        Size = UDim2.fromOffset(360, 170),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 92,
    }, layer)
    local BODY = Color3.fromRGB(12, 12, 13)
    local function piece(name, color, z)
        local p = new("Frame", {
            Name = name,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = color,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = z or 92,
        }, rig)
        local c = new("UICorner", {CornerRadius = UDim.new(0, 2)}, p)
        return p, c
    end
    local lower, lowerCorner = piece("Lower", BODY)
    local cab, cabCorner = piece("Cab", BODY)
    -- Lamborghini headlight: the "Y" daytime-running signature. Per side: a stem that runs from the inner
    -- point up and outwards, splitting into a long upper arm and a short lower arm (a "Y" lying on its side).
    local lights = {}
    for _, side in ipairs({-1, 1}) do
        local stem, stemCorner = piece("LightStem", Color3.fromRGB(246, 246, 250), 94)
        stemCorner.CornerRadius = UDim.new(0, 2)
        local armUp, armUpCorner = piece("LightArmUp", Color3.fromRGB(246, 246, 250), 94)
        armUpCorner.CornerRadius = UDim.new(0, 2)
        local armDown, armDownCorner = piece("LightArmDown", Color3.fromRGB(246, 246, 250), 94)
        armDownCorner.CornerRadius = UDim.new(0, 2)
        for _, p in ipairs({stem, armUp, armDown}) do
            new("UIStroke", {Color = Color3.fromRGB(255, 255, 255), Transparency = 0.72, Thickness = 2.2}, p)
        end
        lights[#lights + 1] = {Side = side, Stem = stem, ArmUp = armUp, ArmDown = armDown}
    end
    -- Place a bar that starts at (x, y), runs `length` px at `phi` degrees above horizontal, pointing outwards
    -- for the given side; returns the far end so the next bar can continue from it.
    local function placeBar(bar, x, y, length, phi, side, thickness)
        local rad = math.rad(phi)
        local dx, dy = side * math.cos(rad), -math.sin(rad)
        bar.Size = UDim2.fromOffset(math.max(1, length), thickness)
        bar.Position = UDim2.fromOffset(x + dx * length * 0.5, y + dy * length * 0.5)
        bar.Rotation = -side * phi
        return x + dx * length, y + dy * length
    end

    local function smooth(x) x = math.clamp(x, 0, 1) return x * x * (3 - 2 * x) end
    local function outCubic(x) x = math.clamp(x, 0, 1) return 1 - (1 - x) ^ 3 end
    local function inOutQuart(x)
        x = math.clamp(x, 0, 1)
        if x < 0.5 then return 8 * x ^ 4 end
        return 1 - ((-2 * x + 2) ^ 4) / 2
    end

    local startYaw, startPitch, startZoom = carYaw, carPitch, carZoom
    local FRONT_YAW, FRONT_PITCH = 0, math.rad(7)
    local state = {T = 0, TD = nil, Finished = false, UiRevealed = false, HasCar = false}
    local HOLD_MIN, HOLD_MAX = 2.1, 5.0

    local function drawRig(t, fadeOut)
        local a = math.clamp(t / 0.8, 0, 1)
        local b = math.clamp((t - 0.8) / 0.7, 0, 1)
        local width = 3 + 134 * outCubic(a) + 190 * outCubic(b)
        local cabRatio = 1 - 0.30 * smooth(b)
        local totalH = 168
        local lowerH, cabH = 62, 150
        local top = -totalH * 0.5
        lower.Size = UDim2.fromOffset(width, lowerH)
        lower.Position = UDim2.fromOffset(180, 85 + totalH * 0.5 - lowerH * 0.5)
        lowerCorner.CornerRadius = UDim.new(0, math.max(2, 14 * smooth(b)))
        cab.Size = UDim2.fromOffset(math.max(3, width * cabRatio), cabH)
        cab.Position = UDim2.fromOffset(180, 85 + top + cabH * 0.5)
        cabCorner.CornerRadius = UDim.new(0, math.max(2, 80 * smooth(b)))
        local barY = 85 - totalH * 0.5 + 132
        local stemGrow = smooth((t - 0.82) / 0.62)   -- dots stretch into the stem
        local armGrow = smooth((t - 1.28) / 0.34)    -- then the two arms of the Y open up
        for _, light in ipairs(lights) do
            local side = light.Side
            local startX = 180 + side * (width * 0.5 - width * 0.40)
            light.Stem.Visible = t >= 0.8
            local endX, endY = placeBar(light.Stem, startX, barY, 4 + width * 0.15 * stemGrow, 8 * stemGrow, side, 4)
            light.ArmUp.Visible = armGrow > 0.01
            placeBar(light.ArmUp, endX, endY, 1 + 26 * armGrow, 42, side, 4)
            light.ArmDown.Visible = armGrow > 0.01
            placeBar(light.ArmDown, endX, endY, 1 + 17 * armGrow, -22, side, 3.5)
        end
        local transparency = fadeOut
        lower.BackgroundTransparency = transparency
        cab.BackgroundTransparency = transparency
        for _, light in ipairs(lights) do
            light.Stem.BackgroundTransparency = transparency
            light.ArmUp.BackgroundTransparency = transparency
            light.ArmDown.BackgroundTransparency = transparency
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
        carYaw, carPitch, carZoom = startYaw, startPitch, startZoom
        if state.HasCar then carYaw = startYaw end
        vf.Parent = content
        vf.Position = UDim2.fromOffset(0, 0)
        vf.Size = UDim2.fromScale(1, 1)
        vf.ZIndex = 5
        vf.Active = true
        vf.ImageTransparency = 0
        if layer.Parent then layer:Destroy() end
        uiWindow.Loader = nil
    end

    local function step(dt)
        if Destroyed or state.Finished then return end
        dt = math.min(dt, 0.05)
        state.T += dt
        local t = state.T
        -- C: wait for the real car (or give up) once the silhouette has finished forming
        if not state.TD and t >= HOLD_MIN then
            if carModel then
                state.TD = t
                state.HasCar = true
            elseif t >= HOLD_MAX then
                state.TD = t
                state.HasCar = false
            end
        end
        local td = state.TD
        local fade = 0
        if td then
            fade = smooth((t - td - 0.1) / 0.5)
        end
        drawRig(math.min(t, td or t), fade)
        if not td then return end
        local dp = t - td
        local gStart
        if state.HasCar then
            -- D: real car fades in from the front view
            local d = math.clamp(dp / 0.7, 0, 1)
            vf.ImageTransparency = 1 - smooth(d)
            carZoom = startZoom * (1 + 0.14 * (1 - outCubic(d)))
            -- F: yaw from the front to the showcase angle
            local f = math.clamp((dp - 1.1) / 0.95, 0, 1)
            local e = inOutQuart(f)
            carYaw = FRONT_YAW + (startYaw - FRONT_YAW) * e
            carPitch = FRONT_PITCH + (startPitch - FRONT_PITCH) * e
            gStart = 1.1 + 0.45
        else
            gStart = 0.55
        end
        -- G: lift the cover
        local g = dp - gStart
        if g >= 0 and not state.UiRevealed then revealUi() end
        if g >= 0 then
            layer.BackgroundTransparency = smooth(g / 0.5)
        end
        if g >= 0.55 then finish() end
    end

    connection = RunService.RenderStepped:Connect(function(dt) step(dt) end)
    table.insert(Connections, connection)
    uiWindow.Loader = {Step = step, State = state, Skip = finish}
    step(0)
end)()

-- Expose the Stage 11 shared Window/Tab/Section interaction API. The four high-tier workspaces remain UI-only.
-- No gameplay automation or Dynamic Island is included in this stage.
_G.THANHDUY_HUB = uiWindow
_G.NIGHT_HUB_STAGE1 = uiWindow -- compatibility alias for existing integration scripts

screenGui.Destroying:Connect(function()
    if not Destroyed then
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
        home = "⌂", house = "⌂", settings = "⚙", gear = "⚙", sliders = "☷",
        user = "●", users = "●", info = "ⓘ", star = "✦", crown = "♛",
        sword = "⚔", shield = "◇", globe = "◎", search = "⌕", bookmark = "◆",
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
            local kind = entry.IconKind or tostring(entry.Icon or "✦")
            if not drawVectorIcon(box, kind, 29, PALETTE.IconText) then
                makeLabel(box, tostring(entry.Icon or "✦"), 15, {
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
            Icon = glyph or "✦",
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
    local checkLabel = makeLabel(confirmButton, "✓", 18, {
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
        Icon = config.Icon or "⌨",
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
        Icon = "✓",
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
        Icon = "↻",
        Callback = function()
            local name = configList.Value
            local ok, err = self:Load(name)
            if not ok then warn("[Thanhduy SaveManager] Failed to load config: " .. tostring(err)) end
        end,
    })

    local overwriteButton = section:AddButton({
        Title = "Overwrite config",
        Description = "Replace the selected configuration with current values.",
        Icon = "▣",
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
        Icon = "⟳",
        Callback = function()
            configList:SetValues(self:RefreshConfigList())
            configList:SetValue(nil, true)
        end,
    })

    local autoloadButton
    autoloadButton = section:AddButton({
        Title = "Set as autoload",
        Description = "Current autoload config: none",
        Icon = "◆",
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
function Thanhduy:GetVersion() return self.Version end

_G.THANHDUY_HUB_API = Thanhduy


return Thanhduy

