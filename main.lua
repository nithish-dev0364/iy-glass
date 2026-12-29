--[[
    ELITE SCRIPT — ELITE LABS EDITION
    Creators: NANI • NITHISH • SEYAL
    - Intro Banner Animation
    - Center Medium Glass Panel + Top Drag Grip
    - Fixed Smooth Global Drag for Floating "F" Button
    - 3 Tabs: ⚡ Powers (Guide) | 🟢 Active (Green Dot + Loop) | 👑 Credits & Rules
]]

-- ============================================================
--  CLEANUP OLD OVERLAY & BANNER
-- ============================================================
pcall(function()
    local parent = (gethui and gethui()) or game:GetService("CoreGui")
    for _, name in ipairs({"IY_GlassOverlay", "EliteScript_Banner"}) do
        local old = parent:FindFirstChild(name)
        if old then old:Destroy() end
        local oldCore = game:GetService("CoreGui"):FindFirstChild(name)
        if oldCore then oldCore:Destroy() end
    end
end)

-- ============================================================
--  THEME COLORS (Midnight Glass + Cyan / Violet Gradient)
-- ============================================================
local THEME = {
    BG_DARK      = Color3.fromRGB(14, 16, 26),
    BG_SUB       = Color3.fromRGB(24, 28, 44),
    BTN_BG       = Color3.fromRGB(36, 42, 64),
    CYAN         = Color3.fromRGB(0, 210, 255),
    VIOLET       = Color3.fromRGB(138, 92, 246),
    GREEN        = Color3.fromRGB(46, 229, 130),
    ROSE         = Color3.fromRGB(244, 63, 94),
    GOLD         = Color3.fromRGB(250, 204, 21),
    TEXT         = Color3.fromRGB(245, 247, 255),
    TEXT_DIM     = Color3.fromRGB(155, 165, 195),
    STROKE       = Color3.fromRGB(255, 255, 255),
}

local function addAccentGradient(parent, rotation)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, THEME.CYAN),
        ColorSequenceKeypoint.new(1, THEME.VIOLET),
    })
    g.Rotation = rotation or 45
    g.Parent = parent
    return g
end

-- ============================================================
--  INTRO ANIMATION: ELITE SCRIPT BANNER
-- ============================================================
local function playEliteBanner()
    local TweenService = game:GetService("TweenService")
    local CoreGui      = game:GetService("CoreGui")
    local parentGui    = (gethui and gethui()) or CoreGui

    local bannerGui = Instance.new("ScreenGui")
    bannerGui.Name = "EliteScript_Banner"
    bannerGui.ResetOnSpawn = false
    bannerGui.DisplayOrder = 2147483647
    bannerGui.IgnoreGuiInset = true
    bannerGui.Parent = parentGui

    local backdrop = Instance.new("Frame")
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.BackgroundColor3 = Color3.fromRGB(6, 8, 16)
    backdrop.BackgroundTransparency = 1
    backdrop.BorderSizePixel = 0
    backdrop.Parent = bannerGui

    local card = Instance.new("Frame")
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.new(0.5, 0, 0.56, 0)
    card.Size = UDim2.new(0, 320, 0, 108)
    card.BackgroundColor3 = THEME.BG_DARK
    card.BackgroundTransparency = 1
    card.BorderSizePixel = 0
    card.ClipsDescendants = true
    card.Parent = bannerGui
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)

    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = THEME.STROKE
    cardStroke.Transparency = 1
    cardStroke.Thickness = 1.5
    addAccentGradient(cardStroke, 35)

    local cardScale = Instance.new("UIScale", card)
    cardScale.Scale = 0.85

    local topGlow = Instance.new("Frame")
    topGlow.Size = UDim2.new(1, 0, 0, 3)
    topGlow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    topGlow.BackgroundTransparency = 1
    topGlow.BorderSizePixel = 0
    topGlow.Parent = card
    addAccentGradient(topGlow, 0)

    local shimmer = Instance.new("Frame")
    shimmer.Size = UDim2.new(0.35, 0, 1.8, 0)
    shimmer.Position = UDim2.new(-0.5, 0, -0.4, 0)
    shimmer.Rotation = 20
    shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    shimmer.BackgroundTransparency = 0.86
    shimmer.BorderSizePixel = 0
    shimmer.Parent = card

    local shimmerGrad = Instance.new("UIGradient", shimmer)
    shimmerGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.25),
        NumberSequenceKeypoint.new(1, 1)
    })

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -24, 0, 34)
    title.Position = UDim2.new(0, 12, 0, 16)
    title.BackgroundTransparency = 1
    title.Text = "ELITE SCRIPT"
    title.TextColor3 = THEME.TEXT
    title.TextTransparency = 1
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 25
    title.Parent = card

    local subtitle = Instance.new("TextLabel")
    subtitle.Size = UDim2.new(1, -24, 0, 18)
    subtitle.Position = UDim2.new(0, 12, 0, 52)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "ELITE LABS  •  NANI • NITHISH • SEYAL"
    subtitle.TextColor3 = THEME.CYAN
    subtitle.TextTransparency = 1
    subtitle.Font = Enum.Font.GothamSemibold
    subtitle.TextSize = 11
    subtitle.Parent = card

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -36, 0, 4)
    barBg.Position = UDim2.new(0, 18, 1, -16)
    barBg.BackgroundColor3 = THEME.STROKE
    barBg.BackgroundTransparency = 1
    barBg.BorderSizePixel = 0
    barBg.Parent = card
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(0, 0, 1, 0)
    barFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    barFill.BackgroundTransparency = 1
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg
    Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)
    addAccentGradient(barFill, 0)

    local easeIn = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    TweenService:Create(backdrop, easeIn, { BackgroundTransparency = 0.65 }):Play()
    TweenService:Create(card, easeIn, { Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 0.14 }):Play()
    TweenService:Create(cardScale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
    TweenService:Create(cardStroke, easeIn, { Transparency = 0.45 }):Play()
    TweenService:Create(topGlow, easeIn, { BackgroundTransparency = 0.05 }):Play()
    TweenService:Create(title, easeIn, { TextTransparency = 0 }):Play()
    TweenService:Create(subtitle, easeIn, { TextTransparency = 0.1 }):Play()
    TweenService:Create(barBg, easeIn, { BackgroundTransparency = 0.88 }):Play()
    TweenService:Create(barFill, easeIn, { BackgroundTransparency = 0 }):Play()

    task.wait(0.22)

    TweenService:Create(shimmer, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        Position = UDim2.new(1.3, 0, -0.4, 0)
    }):Play()

    local loadTween = TweenService:Create(barFill, TweenInfo.new(1.05, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 1, 0)
    })
    loadTween:Play()
    loadTween.Completed:Wait()
    task.wait(0.15)

    local easeOut = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    TweenService:Create(backdrop, easeOut, { BackgroundTransparency = 1 }):Play()
    TweenService:Create(card, easeOut, { Position = UDim2.new(0.5, 0, 0.44, 0), BackgroundTransparency = 1 }):Play()
    TweenService:Create(cardScale, easeOut, { Scale = 0.9 }):Play()
    TweenService:Create(cardStroke, easeOut, { Transparency = 1 }):Play()
    TweenService:Create(topGlow, easeOut, { BackgroundTransparency = 1 }):Play()
    TweenService:Create(title, easeOut, { TextTransparency = 1 }):Play()
    TweenService:Create(subtitle, easeOut, { TextTransparency = 1 }):Play()
    TweenService:Create(barBg, easeOut, { BackgroundTransparency = 1 }):Play()
    local exitFill = TweenService:Create(barFill, easeOut, { BackgroundTransparency = 1 })
    exitFill:Play()
    exitFill.Completed:Wait()

    bannerGui:Destroy()
end

playEliteBanner()

-- ============================================================
--  PART 1: LOAD ORIGINAL INFINITE YIELD
-- ============================================================
if not IY_LOADED then
    local ok, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end)
    if not ok then
        warn("[Elite Script] Failed to load base IY: " .. tostring(err))
    end
    task.wait(1.2)
end

-- ============================================================
--  PART 2: ELITE LABS SMART PANEL (3 TABS + DRAG GRIP)
-- ============================================================
local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")

local sg = Instance.new("ScreenGui")
sg.Name = "IY_GlassOverlay"
sg.ResetOnSpawn = false
sg.DisplayOrder = 2147483647
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function()
    sg.Parent = (gethui and gethui()) or CoreGui
end)

-- Hide duplicate original IY UI
task.spawn(function()
    task.wait(1.5)
    for _, v in ipairs(CoreGui:GetDescendants()) do
        if v:IsA("TextLabel") and typeof(v.Text) == "string" and v.Text:find("Infinite Yield FE") then
            if v.Parent then v.Parent.Visible = false end
        end
        if (v:IsA("TextButton") or v:IsA("TextLabel")) and v.Text == "IY" then
            if v.Parent and v.Parent.Name ~= "F_Floating" then
                v.Parent.Visible = false
            end
        end
    end
end)

-- ============================================================
--  FLOATING "F" BUTTON (SMOOTH GLOBAL DRAG + TAP)
-- ============================================================
local touchBar = Instance.new("TextButton")
touchBar.Name = "F_Floating"
touchBar.Parent = sg
touchBar.AnchorPoint = Vector2.new(0, 0)
touchBar.Size = UDim2.new(0, 48, 0, 48)
touchBar.Position = UDim2.new(1, -64, 0.5, -24)
touchBar.BackgroundColor3 = THEME.BG_DARK
touchBar.BackgroundTransparency = 0.15
touchBar.BorderSizePixel = 0
touchBar.Text = "F"
touchBar.TextColor3 = THEME.TEXT
touchBar.Font = Enum.Font.GothamBlack
touchBar.TextSize = 22
touchBar.AutoButtonColor = false
touchBar.Active = true
touchBar.ZIndex = 50
Instance.new("UICorner", touchBar).CornerRadius = UDim.new(1, 0)

local tbs = Instance.new("UIStroke", touchBar)
tbs.Color = THEME.STROKE
tbs.Transparency = 0.25
tbs.Thickness = 1.8
addAccentGradient(tbs, 45)

-- ============================================================
--  MEDIUM CENTER PANEL (340 x 285)
-- ============================================================
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Parent = sg
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Size = UDim2.new(0, 340, 0, 285)
panel.Position = UDim2.new(0.5, 0, 0.5, 0)
panel.BackgroundColor3 = THEME.BG_DARK
panel.BackgroundTransparency = 0.12
panel.BorderSizePixel = 0
panel.Visible = false
panel.Active = true
panel.ZIndex = 10
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 16)

local panelStroke = Instance.new("UIStroke", panel)
panelStroke.Color = THEME.STROKE
panelStroke.Transparency = 0.55
panelStroke.Thickness = 1.4
addAccentGradient(panelStroke, 35)

local panelScale = Instance.new("UIScale", panel)
panelScale.Scale = 0.88

local panelGlow = Instance.new("Frame")
panelGlow.Parent = panel
panelGlow.Size = UDim2.new(0.6, 0, 0, 2)
panelGlow.AnchorPoint = Vector2.new(0.5, 0)
panelGlow.Position = UDim2.new(0.5, 0, 0, 0)
panelGlow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
panelGlow.BorderSizePixel = 0
panelGlow.ZIndex = 12
addAccentGradient(panelGlow, 0)

-- ============================================================
--  TOP HEADER + CENTER DRAG GRIP + MINIMIZE "X"
-- ============================================================
local headerDrag = Instance.new("Frame")
headerDrag.Name = "HeaderDrag"
headerDrag.Parent = panel
headerDrag.Size = UDim2.new(1, 0, 0, 36)
headerDrag.BackgroundTransparency = 1
headerDrag.Active = true
headerDrag.ZIndex = 13

local gripPill = Instance.new("Frame")
gripPill.Parent = headerDrag
gripPill.AnchorPoint = Vector2.new(0.5, 0.5)
gripPill.Size = UDim2.new(0, 48, 0, 4)
gripPill.Position = UDim2.new(0.5, 0, 0, 8)
gripPill.BackgroundColor3 = THEME.TEXT_DIM
gripPill.BackgroundTransparency = 0.35
gripPill.BorderSizePixel = 0
gripPill.ZIndex = 14
Instance.new("UICorner", gripPill).CornerRadius = UDim.new(1, 0)

local panelTitle = Instance.new("TextLabel")
panelTitle.Parent = headerDrag
panelTitle.Size = UDim2.new(1, -48, 0, 18)
panelTitle.Position = UDim2.new(0, 12, 0, 15)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "ELITE LABS  •  SMART IY"
panelTitle.TextColor3 = THEME.TEXT
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 11
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.ZIndex = 14

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = headerDrag
closeBtn.Size = UDim2.new(0, 26, 0, 22)
closeBtn.Position = UDim2.new(1, -34, 0, 8)
closeBtn.BackgroundColor3 = THEME.BTN_BG
closeBtn.BackgroundTransparency = 0.35
closeBtn.BorderSizePixel = 0
closeBtn.Text = "✕"
closeBtn.TextColor3 = THEME.TEXT
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.ZIndex = 18
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)

-- ============================================================
--  COMMAND BAR (DEFAULT MOBILE KEYBOARD) + RUN BUTTON
-- ============================================================
local cmdBox = Instance.new("TextBox")
cmdBox.Parent = panel
cmdBox.Size = UDim2.new(1, -84, 0, 32)
cmdBox.Position = UDim2.new(0, 12, 0, 40)
cmdBox.BackgroundColor3 = THEME.BG_SUB
cmdBox.BackgroundTransparency = 0.15
cmdBox.BorderSizePixel = 0
cmdBox.PlaceholderText = "Type command (ex: fly, hitbox nith 2000)"
cmdBox.PlaceholderColor3 = THEME.TEXT_DIM
cmdBox.Text = ""
cmdBox.TextColor3 = THEME.TEXT
cmdBox.Font = Enum.Font.Gotham
cmdBox.TextSize = 12
cmdBox.TextXAlignment = Enum.TextXAlignment.Left
cmdBox.ClearTextOnFocus = false
cmdBox.TextEditable = true
cmdBox.Active = true
cmdBox.ZIndex = 15
Instance.new("UICorner", cmdBox).CornerRadius = UDim.new(0, 9)
local cs = Instance.new("UIStroke", cmdBox)
cs.Color = THEME.CYAN; cs.Transparency = 0.72; cs.Thickness = 1
local cp = Instance.new("UIPadding", cmdBox)
cp.PaddingLeft = UDim.new(0, 10); cp.PaddingRight = UDim.new(0, 8)

local runBtn = Instance.new("TextButton")
runBtn.Parent = panel
runBtn.Size = UDim2.new(0, 60, 0, 32)
runBtn.Position = UDim2.new(1, -72, 0, 40)
runBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
runBtn.BackgroundTransparency = 0.05
runBtn.BorderSizePixel = 0
runBtn.Text = "RUN"
runBtn.TextColor3 = THEME.TEXT
runBtn.Font = Enum.Font.GothamBlack
runBtn.TextSize = 12
runBtn.ZIndex = 16
Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 9)
addAccentGradient(runBtn, 30)

-- ============================================================
--  3 OPTION TABS BELOW COMMAND BAR
-- ============================================================
local tabBar = Instance.new("Frame")
tabBar.Parent = panel
tabBar.Size = UDim2.new(1, -24, 0, 28)
tabBar.Position = UDim2.new(0, 12, 0, 78)
tabBar.BackgroundColor3 = THEME.BG_SUB
tabBar.BackgroundTransparency = 0.25
tabBar.BorderSizePixel = 0
tabBar.ZIndex = 14
Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 8)

local tabLayout = Instance.new("UIListLayout", tabBar)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabLayout.Padding = UDim.new(0, 4)

local function makeTabBtn(text)
    local b = Instance.new("TextButton")
    b.Parent = tabBar
    b.Size = UDim2.new(0.333, -4, 1, -4)
    b.BackgroundColor3 = THEME.BTN_BG
    b.BackgroundTransparency = 1
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = THEME.TEXT_DIM
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.ZIndex = 15
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

local tabPowersBtn  = makeTabBtn("⚡ Powers")
local tabActiveBtn  = makeTabBtn("🟢 Active (0)")
local tabCreditsBtn = makeTabBtn("👑 Credits")

-- Content Area Container
local contentArea = Instance.new("Frame")
contentArea.Parent = panel
contentArea.Size = UDim2.new(1, -24, 1, -122)
contentArea.Position = UDim2.new(0, 12, 0, 112)
contentArea.BackgroundTransparency = 1
contentArea.ZIndex = 14

local function makeScrollPage(parent)
    local sf = Instance.new("ScrollingFrame")
    sf.Parent = parent
    sf.Size = UDim2.new(1, 0, 1, 0)
    sf.BackgroundTransparency = 1
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 3
    sf.ScrollBarImageColor3 = THEME.CYAN
    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.Visible = false
    sf.ZIndex = 15

    local l = Instance.new("UIListLayout", sf)
    l.FillDirection = Enum.FillDirection.Vertical
    l.Padding = UDim.new(0, 5)
    l.SortOrder = Enum.SortOrder.LayoutOrder

    local pad = Instance.new("UIPadding", sf)
    pad.PaddingRight = UDim.new(0, 4)
    pad.PaddingBottom = UDim.new(0, 4)
    return sf
end

local pagePowers  = makeScrollPage(contentArea)
local pageActive  = makeScrollPage(contentArea)
local pageCredits = makeScrollPage(contentArea)

local currentTab = "powers"
local function switchTab(tabName)
    currentTab = tabName
    pagePowers.Visible  = (tabName == "powers")
    pageActive.Visible  = (tabName == "active")
    pageCredits.Visible = (tabName == "credits")

    local map = {
        powers  = tabPowersBtn,
        active  = tabActiveBtn,
        credits = tabCreditsBtn
    }
    for name, btn in pairs(map) do
        if name == tabName then
            btn.BackgroundTransparency = 0.15
            btn.TextColor3 = THEME.TEXT
        else
            btn.BackgroundTransparency = 1
            btn.TextColor3 = THEME.TEXT_DIM
        end
    end
end

tabPowersBtn.Activated:Connect(function() switchTab("powers") end)
tabActiveBtn.Activated:Connect(function() switchTab("active") end)
tabCreditsBtn.Activated:Connect(function() switchTab("credits") end)

-- ============================================================
--  IY COMMAND EXECUTOR + ACTIVE POWERS & AUTO-RESPAWN ENGINE
-- ============================================================
local function getOriginalIYCmdbar()
    local roots = { (gethui and gethui()) or CoreGui, CoreGui }
    for _, root in ipairs(roots) do
        if root then
            for _, v in ipairs(root:GetDescendants()) do
                if v:IsA("TextBox") and (v.Name == "Cmdbar" or v.PlaceholderText == "Command Bar") then
                    return v
                end
            end
        end
    end
    return nil
end

-- Map of ON commands -> OFF commands
local POWER_PAIRS = {
    fly        = "unfly",
    vfly       = "unvfly",
    noclip     = "clip",
    esp        = "unesp",
    chams      = "unchams",
    god        = "ungod",
    invis      = "vis",
    invisible  = "visible",
    infjump    = "uninfjump",
    fullbright = "unfullbright",
    fb         = "unfb",
    spin       = "unspin",
    float      = "unfloat",
    swim       = "unswim",
    xray       = "unxray",
    hitbox     = "hitbox", -- tracked as active until removed
    speed      = "ws 16",
    ws         = "ws 16",
    jp         = "jp 50",
    jumppower  = "jp 50",
}

-- Reverse lookup for OFF commands
local OFF_TO_ON = {}
for onCmd, offCmd in pairs(POWER_PAIRS) do
    local offBase = offCmd:match("^(%S+)")
    if offBase and offBase ~= onCmd then
        OFF_TO_ON[offBase] = onCmd
    end
end

local activePowers = {} -- [key] = { fullCmd = str, offCmd = str, base = str }
local activeLoops  = {} -- [fullCmd] = { active = true, connections = {} }

local renderActivePage -- forward declaration

local function runIYCommand(str, skipTrack)
    str = tostring(str):gsub("^%s+", ""):gsub("%s+$", "")
    if str == "" then return end

    local fn = (getgenv and getgenv().execCmd) or execCmd
    local executed = false
    if type(fn) == "function" then
        executed = pcall(fn, str)
    end
    if not executed then
        local orig = getOriginalIYCmdbar()
        if orig then
            orig.Text = str
            pcall(function() orig:CaptureFocus() end)
            task.wait(0.05)
            pcall(function() orig:ReleaseFocus(true) end)
            task.wait(0.05)
            if orig.Text == str then orig.Text = "" end
        end
    end

    if not skipTrack then
        local base = str:match("^(%S+)")
        if base then
            base = base:lower()
            if OFF_TO_ON[base] then
                -- User turned off a power
                local onKey = OFF_TO_ON[base]
                activePowers[onKey] = nil
                -- Also clear aliases
                if onKey == "ws" then activePowers["speed"] = nil end
                if onKey == "speed" then activePowers["ws"] = nil end
                if onKey == "invis" then activePowers["invisible"] = nil end
                if onKey == "invisible" then activePowers["invis"] = nil end
            elseif POWER_PAIRS[base] then
                local key = (base == "hitbox") and str:lower() or base
                activePowers[key] = {
                    fullCmd = str,
                    offCmd  = POWER_PAIRS[base],
                    base    = base
                }
            end
            if renderActivePage then renderActivePage() end
        end
    end
end

-- Find player from command for Auto-Respawn Loop
local function findTargetPlayerFromCmd(cmdStr)
    local words = {}
    for w in cmdStr:gmatch("%S+") do table.insert(words, w:lower()) end
    for i = 2, #words do
        local query = words[i]
        if #query >= 2 then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr.Name:lower():sub(1, #query) == query or plr.DisplayName:lower():sub(1, #query) == query then
                    return plr
                end
            end
        end
    end
    return nil
end

local function stopLoop(cmdStr)
    local data = activeLoops[cmdStr]
    if data then
        data.active = false
        for _, conn in ipairs(data.connections) do
            pcall(function() conn:Disconnect() end)
        end
        activeLoops[cmdStr] = nil
    end
end

local function startLoop(cmdStr)
    if activeLoops[cmdStr] then return end
    local data = { active = true, connections = {} }
    activeLoops[cmdStr] = data

    local targetPlr = findTargetPlayerFromCmd(cmdStr)
    if targetPlr then
        local conn = targetPlr.CharacterAdded:Connect(function()
            if not data.active then return end
            task.wait(0.8)
            if data.active then runIYCommand(cmdStr, true) end
        end)
        table.insert(data.connections, conn)
    else
        local function hookPlr(plr)
            local conn = plr.CharacterAdded:Connect(function()
                if not data.active then return end
                task.wait(0.8)
                if data.active then runIYCommand(cmdStr, true) end
            end)
            table.insert(data.connections, conn)
        end
        for _, p in ipairs(Players:GetPlayers()) do hookPlr(p) end
        table.insert(data.connections, Players.PlayerAdded:Connect(hookPlr))
    end
end

-- ============================================================
--  TAB 1: ⚡ POWERS (USER GUIDE)
-- ============================================================
local POWERS_GUIDE = {
    { cmd = "fly",             desc = "Fly around the map (use unfly to stop)",           instant = true  },
    { cmd = "noclip",          desc = "Walk through walls & objects (clip to stop)",      instant = true  },
    { cmd = "hitbox ",         desc = "Ex: hitbox nith 2000 (Tap to fill in bar)",        instant = false },
    { cmd = "ws 50",           desc = "WalkSpeed boost (default is 16)",                  instant = true  },
    { cmd = "jp 100",          desc = "JumpPower boost (default is 50)",                  instant = true  },
    { cmd = "esp",             desc = "See all players through walls (unesp to stop)",    instant = true  },
    { cmd = "infjump",         desc = "Infinite jump in mid-air (uninfjump to stop)",     instant = true  },
    { cmd = "fullbright",      desc = "Remove darkness / full map visibility",            instant = true  },
    { cmd = "invis",           desc = "Make character invisible (vis to undo)",           instant = true  },
    { cmd = "to ",             desc = "Teleport to player. Ex: to nith (Tap to fill)",    instant = false },
    { cmd = "god",             desc = "God mode / semi-invincible (ungod to undo)",       instant = true  },
    { cmd = "rejoin",          desc = "Quickly rejoin the current server",                instant = true  },
}

for idx, item in ipairs(POWERS_GUIDE) do
    local card = Instance.new("Frame")
    card.Parent = pagePowers
    card.Size = UDim2.new(1, 0, 0, 36)
    card.BackgroundColor3 = THEME.BG_SUB
    card.BackgroundTransparency = 0.2
    card.BorderSizePixel = 0
    card.LayoutOrder = idx
    card.ZIndex = 16
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Parent = card
    nameLbl.Size = UDim2.new(1, -68, 0, 16)
    nameLbl.Position = UDim2.new(0, 10, 0, 3)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = item.cmd
    nameLbl.TextColor3 = THEME.CYAN
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 11
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 17

    local descLbl = Instance.new("TextLabel")
    descLbl.Parent = card
    descLbl.Size = UDim2.new(1, -68, 0, 14)
    descLbl.Position = UDim2.new(0, 10, 0, 19)
    descLbl.BackgroundTransparency = 1
    descLbl.Text = item.desc
    descLbl.TextColor3 = THEME.TEXT_DIM
    descLbl.Font = Enum.Font.Gotham
    descLbl.TextSize = 9
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.TextTruncate = Enum.TextTruncate.AtEnd
    descLbl.ZIndex = 17

    local actBtn = Instance.new("TextButton")
    actBtn.Parent = card
    actBtn.Size = UDim2.new(0, 50, 0, 24)
    actBtn.Position = UDim2.new(1, -56, 0.5, -12)
    actBtn.BackgroundColor3 = item.instant and THEME.BTN_BG or THEME.VIOLET
    actBtn.BackgroundTransparency = 0.2
    actBtn.BorderSizePixel = 0
    actBtn.Text = item.instant and "USE" or "FILL"
    actBtn.TextColor3 = THEME.TEXT
    actBtn.Font = Enum.Font.GothamBold
    actBtn.TextSize = 10
    actBtn.ZIndex = 17
    Instance.new("UICorner", actBtn).CornerRadius = UDim.new(0, 6)

    actBtn.Activated:Connect(function()
        if item.instant then
            runIYCommand(item.cmd)
        else
            cmdBox.Text = item.cmd
            pcall(function() cmdBox:CaptureFocus() end)
        end
    end)
end

-- ============================================================
--  TAB 2: 🟢 ACTIVE POWERS (GREEN DOT + AUTO-RESPAWN LOOP + OFF)
-- ============================================================
renderActivePage = function()
    for _, ch in ipairs(pageActive:GetChildren()) do
        if ch:IsA("Frame") or ch:IsA("TextLabel") then ch:Destroy() end
    end

    local count = 0
    for key, info in pairs(activePowers) do
        count = count + 1
        local row = Instance.new("Frame")
        row.Parent = pageActive
        row.Size = UDim2.new(1, 0, 0, 32)
        row.BackgroundColor3 = THEME.BG_SUB
        row.BackgroundTransparency = 0.18
        row.BorderSizePixel = 0
        row.LayoutOrder = count
        row.ZIndex = 16
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

        -- Glowing Green Active Dot
        local dot = Instance.new("Frame")
        dot.Parent = row
        dot.Size = UDim2.new(0, 9, 0, 9)
        dot.Position = UDim2.new(0, 10, 0.5, -4.5)
        dot.BackgroundColor3 = THEME.GREEN
        dot.BorderSizePixel = 0
        dot.ZIndex = 17
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

        local cmdLbl = Instance.new("TextLabel")
        cmdLbl.Parent = row
        cmdLbl.Size = UDim2.new(1, -104, 1, 0)
        cmdLbl.Position = UDim2.new(0, 26, 0, 0)
        cmdLbl.BackgroundTransparency = 1
        cmdLbl.Text = info.fullCmd .. "  •  ACTIVE"
        cmdLbl.TextColor3 = THEME.TEXT
        cmdLbl.Font = Enum.Font.GothamSemibold
        cmdLbl.TextSize = 11
        cmdLbl.TextXAlignment = Enum.TextXAlignment.Left
        cmdLbl.TextTruncate = Enum.TextTruncate.AtEnd
        cmdLbl.ZIndex = 17

        -- Auto-Respawn Loop Toggle (🔁)
        local isLooping = (activeLoops[info.fullCmd] ~= nil)
        local loopBtn = Instance.new("TextButton")
        loopBtn.Parent = row
        loopBtn.Size = UDim2.new(0, 28, 0, 22)
        loopBtn.Position = UDim2.new(1, -72, 0.5, -11)
        loopBtn.BackgroundColor3 = isLooping and THEME.CYAN or THEME.BTN_BG
        loopBtn.BackgroundTransparency = isLooping and 0.1 or 0.25
        loopBtn.BorderSizePixel = 0
        loopBtn.Text = "🔁"
        loopBtn.TextColor3 = THEME.TEXT
        loopBtn.Font = Enum.Font.GothamBold
        loopBtn.TextSize = 11
        loopBtn.ZIndex = 17
        Instance.new("UICorner", loopBtn).CornerRadius = UDim.new(0, 6)

        loopBtn.Activated:Connect(function()
            if activeLoops[info.fullCmd] then
                stopLoop(info.fullCmd)
            else
                startLoop(info.fullCmd)
            end
            renderActivePage()
        end)

        -- OFF Button
        local offBtn = Instance.new("TextButton")
        offBtn.Parent = row
        offBtn.Size = UDim2.new(0, 36, 0, 22)
        offBtn.Position = UDim2.new(1, -40, 0.5, -11)
        offBtn.BackgroundColor3 = THEME.ROSE
        offBtn.BackgroundTransparency = 0.2
        offBtn.BorderSizePixel = 0
        offBtn.Text = "OFF"
        offBtn.TextColor3 = THEME.TEXT
        offBtn.Font = Enum.Font.GothamBold
        offBtn.TextSize = 10
        offBtn.ZIndex = 17
        Instance.new("UICorner", offBtn).CornerRadius = UDim.new(0, 6)

        offBtn.Activated:Connect(function()
            stopLoop(info.fullCmd)
            activePowers[key] = nil
            if info.offCmd and info.offCmd ~= info.base then
                runIYCommand(info.offCmd, true)
            end
            renderActivePage()
        end)
    end

    tabActiveBtn.Text = "🟢 Active (" .. count .. ")"

    if count == 0 then
        local emptyLbl = Instance.new("TextLabel")
        emptyLbl.Parent = pageActive
        emptyLbl.Size = UDim2.new(1, 0, 0, 60)
        emptyLbl.BackgroundTransparency = 1
        emptyLbl.Text = "No active powers right now.\nRun 'fly', 'noclip', or 'hitbox' to see them here!"
        emptyLbl.TextColor3 = THEME.TEXT_DIM
        emptyLbl.Font = Enum.Font.Gotham
        emptyLbl.TextSize = 11
        emptyLbl.TextWrapped = true
        emptyLbl.ZIndex = 16
    end
end

renderActivePage()

-- ============================================================
--  TAB 3: 👑 CREDITS & RULES (ELITE LABS)
-- ============================================================
local function makeCreditCard(order, height, titleText, titleColor, bodyText)
    local c = Instance.new("Frame")
    c.Parent = pageCredits
    c.Size = UDim2.new(1, 0, 0, height)
    c.BackgroundColor3 = THEME.BG_SUB
    c.BackgroundTransparency = 0.2
    c.BorderSizePixel = 0
    c.LayoutOrder = order
    c.ZIndex = 16
    Instance.new("UICorner", c).CornerRadius = UDim.new(0, 8)

    local t = Instance.new("TextLabel")
    t.Parent = c
    t.Size = UDim2.new(1, -16, 0, 18)
    t.Position = UDim2.new(0, 10, 0, 5)
    t.BackgroundTransparency = 1
    t.Text = titleText
    t.TextColor3 = titleColor
    t.Font = Enum.Font.GothamBlack
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.ZIndex = 17

    local b = Instance.new("TextLabel")
    b.Parent = c
    b.Size = UDim2.new(1, -16, 1, -26)
    b.Position = UDim2.new(0, 10, 0, 23)
    b.BackgroundTransparency = 1
    b.Text = bodyText
    b.TextColor3 = THEME.TEXT
    b.Font = Enum.Font.Gotham
    b.TextSize = 10
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextYAlignment = Enum.TextYAlignment.Top
    b.TextWrapped = true
    b.ZIndex = 17
end

makeCreditCard(
    1, 50,
    "👑 ELITE LABS — CREATORS",
    THEME.GOLD,
    "Built & Designed by:  NANI  •  NITHISH  •  SEYAL\nPowered by Infinite Yield Smart Glass Engine"
)

makeCreditCard(
    2, 92,
    "⚠ RULES & REGULATIONS (USE AT YOUR OWN RISK)",
    THEME.ROSE,
    "1. Use this script strictly at your own risk.\n2. Elite Labs is not responsible for any game bans or kicks.\n3. Do not abuse or ruin others' gameplay unnecessarily.\n4. Tap 🔁 in Active tab to auto-reapply hitbox on respawn."
)

-- Default active tab
switchTab("powers")

-- ============================================================
--  COMMAND SUBMISSION
-- ============================================================
local function submitCommand()
    local str = tostring(cmdBox.Text):gsub("^%s+", ""):gsub("%s+$", "")
    if str == "" then return end
    runIYCommand(str)
    cmdBox.Text = ""
end

runBtn.Activated:Connect(submitCommand)
cmdBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then submitCommand() end
end)

-- ============================================================
--  SMOOTH OPEN / MINIMIZE ANIMATION
-- ============================================================
local isOpen, isAnimating = false, false

local function openPanel()
    if isOpen or isAnimating then return end
    isAnimating = true
    isOpen = true
    panel.Visible = true
    panelScale.Scale = 0.85
    touchBar.Visible = false
    local t = TweenService:Create(panelScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 })
    t:Play()
    t.Completed:Connect(function() isAnimating = false end)
end

local function minimizePanel()
    if not isOpen or isAnimating then return end
    isAnimating = true
    isOpen = false
    local t = TweenService:Create(panelScale, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.82 })
    t:Play()
    t.Completed:Connect(function()
        panel.Visible = false
        isAnimating = false
        touchBar.Visible = true
    end)
end

closeBtn.Activated:Connect(minimizePanel)

-- ============================================================
--  SMOOTH GLOBAL DRAG FOR PANEL (TOP GRIP HEADER)
-- ============================================================
local pDragging = false
local pDragInput, pStartTouch, pStartPos

headerDrag.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pDragging = true
        pDragInput = input
        pStartTouch = input.Position
        local abs = panel.AbsolutePosition
        local sz = panel.AbsoluteSize
        pStartPos = Vector2.new(abs.X + sz.X * 0.5, abs.Y + sz.Y * 0.5)
        gripPill.BackgroundColor3 = THEME.CYAN
        gripPill.BackgroundTransparency = 0
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if pDragging and (input == pDragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - pStartTouch
        local vp = workspace.CurrentCamera.ViewportSize
        local halfW = panel.AbsoluteSize.X * 0.5
        local halfH = panel.AbsoluteSize.Y * 0.5
        local newX = math.clamp(pStartPos.X + delta.X, halfW + 6, math.max(halfW + 6, vp.X - halfW - 6))
        local newY = math.clamp(pStartPos.Y + delta.Y, halfH + 6, math.max(halfH + 6, vp.Y - halfH - 6))
        panel.Position = UDim2.new(0, newX, 0, newY)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if pDragging and (input == pDragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        pDragging = false
        pDragInput = nil
        gripPill.BackgroundColor3 = THEME.TEXT_DIM
        gripPill.BackgroundTransparency = 0.35
    end
end)

-- ============================================================
--  FIXED SMOOTH GLOBAL DRAG + TAP FOR FLOATING "F" BUTTON
-- ============================================================
local fDragging, fMoved = false, false
local fDragInput, fStartTouch, fStartPos
local lastFOpen = 0
local DRAG_THRESHOLD = 8

local function tryOpenFromF()
    local now = tick()
    if now - lastFOpen < 0.35 then return end
    lastFOpen = now
    openPanel()
end

touchBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        fDragging = true
        fMoved = false
        fDragInput = input
        fStartTouch = input.Position
        local abs = touchBar.AbsolutePosition
        fStartPos = Vector2.new(abs.X, abs.Y)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if fDragging and (input == fDragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - fStartTouch
        if not fMoved and (math.abs(delta.X) > DRAG_THRESHOLD or math.abs(delta.Y) > DRAG_THRESHOLD) then
            fMoved = true
        end
        if fMoved then
            local vp = workspace.CurrentCamera.ViewportSize
            local newX = math.clamp(fStartPos.X + delta.X, 4, math.max(4, vp.X - 52))
            local newY = math.clamp(fStartPos.Y + delta.Y, 4, math.max(4, vp.Y - 52))
            touchBar.Position = UDim2.new(0, newX, 0, newY)
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if fDragging and (input == fDragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        if not fMoved then tryOpenFromF() end
        fDragging = false
        fDragInput = nil
    end
end)

-- Auto open first time
touchBar.Visible = true
task.spawn(function()
    task.wait(0.35)
    openPanel()
end)

if notify then notify("Elite Labs", "Ready! Created by NANI • NITHISH • SEYAL") end
