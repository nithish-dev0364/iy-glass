--[[
    ELITE SCRIPT — INFINITE YIELD (Midnight Cyan-Violet Edition)
    - Smooth Elite Script Intro Banner
    - Center Medium Panel + Top Drag Grip
    - Fixed Smooth Dragging for Floating "F" Button
    - Default Mobile Keyboard + 1-Tap Recent + Auto-Respawn Loop (🔁)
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
    BG_SUB       = Color3.fromRGB(26, 29, 44),
    BTN_BG       = Color3.fromRGB(36, 40, 60),
    CYAN         = Color3.fromRGB(0, 210, 255),
    VIOLET       = Color3.fromRGB(138, 92, 246),
    ROSE         = Color3.fromRGB(244, 63, 94),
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
    card.Size = UDim2.new(0, 320, 0, 104)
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
    title.Position = UDim2.new(0, 12, 0, 18)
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
    subtitle.Text = "Infinite Yield  •  Smart Edition"
    subtitle.TextColor3 = THEME.CYAN
    subtitle.TextTransparency = 1
    subtitle.Font = Enum.Font.GothamSemibold
    subtitle.TextSize = 12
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
--  PART 2: SMART GLASS OVERLAY (CENTER MEDIUM + DRAG GRIP)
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
--  FLOATING "F" BUTTON (FIXED SMOOTH GLOBAL DRAG + TAP)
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
--  MEDIUM CENTER PANEL (320 x 236)
-- ============================================================
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Parent = sg
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Size = UDim2.new(0, 320, 0, 236)
panel.Position = UDim2.new(0.5, 0, 0.5, 0)
panel.BackgroundColor3 = THEME.BG_DARK
panel.BackgroundTransparency = 0.14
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

-- Top Accent Line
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
headerDrag.Size = UDim2.new(1, 0, 0, 34)
headerDrag.Position = UDim2.new(0, 0, 0, 0)
headerDrag.BackgroundTransparency = 1
headerDrag.Active = true
headerDrag.ZIndex = 13

-- Center Drag Grip Pill (Touch & drag to move panel!)
local gripPill = Instance.new("Frame")
gripPill.Parent = headerDrag
gripPill.AnchorPoint = Vector2.new(0.5, 0.5)
gripPill.Size = UDim2.new(0, 44, 0, 4)
gripPill.Position = UDim2.new(0.5, 0, 0, 8)
gripPill.BackgroundColor3 = THEME.TEXT_DIM
gripPill.BackgroundTransparency = 0.35
gripPill.BorderSizePixel = 0
gripPill.ZIndex = 14
Instance.new("UICorner", gripPill).CornerRadius = UDim.new(1, 0)

local panelTitle = Instance.new("TextLabel")
panelTitle.Parent = headerDrag
panelTitle.Size = UDim2.new(1, -46, 0, 18)
panelTitle.Position = UDim2.new(0, 12, 0, 14)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "ELITE SCRIPT  •  SMART IY"
panelTitle.TextColor3 = THEME.TEXT
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 11
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.ZIndex = 14

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = headerDrag
closeBtn.Size = UDim2.new(0, 26, 0, 22)
closeBtn.Position = UDim2.new(1, -32, 0, 8)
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
cmdBox.Size = UDim2.new(1, -82, 0, 32)
cmdBox.Position = UDim2.new(0, 12, 0, 40)
cmdBox.BackgroundColor3 = THEME.BG_SUB
cmdBox.BackgroundTransparency = 0.15
cmdBox.BorderSizePixel = 0
cmdBox.PlaceholderText = "Type command (ex: hitbox nith 2000)"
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
runBtn.Size = UDim2.new(0, 58, 0, 32)
runBtn.Position = UDim2.new(1, -70, 0, 40)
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
--  QUICK ACTIONS: RE-RUN LAST & STOP LOOPS
-- ============================================================
local quickRow = Instance.new("Frame")
quickRow.Parent = panel
quickRow.Size = UDim2.new(1, -24, 0, 26)
quickRow.Position = UDim2.new(0, 12, 0, 78)
quickRow.BackgroundTransparency = 1
quickRow.ZIndex = 14

local rerunLastBtn = Instance.new("TextButton")
rerunLastBtn.Parent = quickRow
rerunLastBtn.Size = UDim2.new(0.5, -4, 1, 0)
rerunLastBtn.Position = UDim2.new(0, 0, 0, 0)
rerunLastBtn.BackgroundColor3 = THEME.BTN_BG
rerunLastBtn.BackgroundTransparency = 0.2
rerunLastBtn.BorderSizePixel = 0
rerunLastBtn.Text = "↻ Re-Run Last"
rerunLastBtn.TextColor3 = THEME.TEXT
rerunLastBtn.Font = Enum.Font.GothamSemibold
rerunLastBtn.TextSize = 11
rerunLastBtn.ZIndex = 15
Instance.new("UICorner", rerunLastBtn).CornerRadius = UDim.new(0, 7)

local stopLoopsBtn = Instance.new("TextButton")
stopLoopsBtn.Parent = quickRow
stopLoopsBtn.Size = UDim2.new(0.5, -4, 1, 0)
stopLoopsBtn.Position = UDim2.new(0.5, 4, 0, 0)
stopLoopsBtn.BackgroundColor3 = THEME.ROSE
stopLoopsBtn.BackgroundTransparency = 0.55
stopLoopsBtn.BorderSizePixel = 0
stopLoopsBtn.Text = "■ Stop Loops (0)"
stopLoopsBtn.TextColor3 = THEME.TEXT
stopLoopsBtn.Font = Enum.Font.GothamSemibold
stopLoopsBtn.TextSize = 11
stopLoopsBtn.ZIndex = 15
Instance.new("UICorner", stopLoopsBtn).CornerRadius = UDim.new(0, 7)

-- ============================================================
--  RECENT COMMANDS + AUTO-RESPAWN LOOP LIST
-- ============================================================
local recentLabel = Instance.new("TextLabel")
recentLabel.Parent = panel
recentLabel.Size = UDim2.new(1, -24, 0, 14)
recentLabel.Position = UDim2.new(0, 12, 0, 110)
recentLabel.BackgroundTransparency = 1
recentLabel.Text = "RECENT  (Tap = Run  |  🔁 = Auto-Reapply on Respawn)"
recentLabel.TextColor3 = THEME.TEXT_DIM
recentLabel.Font = Enum.Font.GothamSemibold
recentLabel.TextSize = 9
recentLabel.TextXAlignment = Enum.TextXAlignment.Left
recentLabel.ZIndex = 14

local recentContainer = Instance.new("Frame")
recentContainer.Parent = panel
recentContainer.Size = UDim2.new(1, -24, 0, 102)
recentContainer.Position = UDim2.new(0, 12, 0, 126)
recentContainer.BackgroundTransparency = 1
recentContainer.ZIndex = 14

local recentLayout = Instance.new("UIListLayout", recentContainer)
recentLayout.FillDirection = Enum.FillDirection.Vertical
recentLayout.Padding = UDim.new(0, 5)
recentLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- ============================================================
--  IY COMMAND EXECUTOR + AUTO-RESPAWN ENGINE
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

local function runIYCommand(str)
    str = tostring(str):gsub("^%s+", ""):gsub("%s+$", "")
    if str == "" then return end
    local fn = (getgenv and getgenv().execCmd) or execCmd
    if type(fn) == "function" then
        local ok = pcall(fn, str)
        if ok then return end
    end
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

local recentHistory = {}
local activeLoops   = {}

local function findTargetPlayerFromCmd(cmdStr)
    local words = {}
    for w in cmdStr:gmatch("%S+") do
        table.insert(words, w:lower())
    end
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

local function countActiveLoops()
    local c = 0
    for _ in pairs(activeLoops) do c = c + 1 end
    return c
end

local function updateStopBtn()
    local n = countActiveLoops()
    stopLoopsBtn.Text = "■ Stop Loops (" .. n .. ")"
    stopLoopsBtn.BackgroundTransparency = (n > 0) and 0.15 or 0.55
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
    updateStopBtn()
end

local function startLoop(cmdStr)
    if activeLoops[cmdStr] then return end
    local data = { active = true, connections = {} }
    activeLoops[cmdStr] = data

    runIYCommand(cmdStr)

    local targetPlr = findTargetPlayerFromCmd(cmdStr)
    if targetPlr then
        local conn = targetPlr.CharacterAdded:Connect(function()
            if not data.active then return end
            task.wait(0.8)
            if data.active then runIYCommand(cmdStr) end
        end)
        table.insert(data.connections, conn)
    else
        local function hookPlr(plr)
            local conn = plr.CharacterAdded:Connect(function()
                if not data.active then return end
                task.wait(0.8)
                if data.active then runIYCommand(cmdStr) end
            end)
            table.insert(data.connections, conn)
        end
        for _, p in ipairs(Players:GetPlayers()) do hookPlr(p) end
        table.insert(data.connections, Players.PlayerAdded:Connect(hookPlr))
    end

    updateStopBtn()
end

local function renderRecentList()
    for _, ch in ipairs(recentContainer:GetChildren()) do
        if ch:IsA("Frame") then ch:Destroy() end
    end

    for idx, cmdStr in ipairs(recentHistory) do
        local row = Instance.new("Frame")
        row.Parent = recentContainer
        row.Size = UDim2.new(1, 0, 0, 22)
        row.BackgroundTransparency = 1
        row.LayoutOrder = idx
        row.ZIndex = 15

        local cmdBtn = Instance.new("TextButton")
        cmdBtn.Parent = row
        cmdBtn.Size = UDim2.new(1, -32, 1, 0)
        cmdBtn.BackgroundColor3 = THEME.BG_SUB
        cmdBtn.BackgroundTransparency = 0.2
        cmdBtn.BorderSizePixel = 0
        cmdBtn.Text = "  " .. cmdStr
        cmdBtn.TextColor3 = THEME.TEXT
        cmdBtn.Font = Enum.Font.Gotham
        cmdBtn.TextSize = 11
        cmdBtn.TextXAlignment = Enum.TextXAlignment.Left
        cmdBtn.TextTruncate = Enum.TextTruncate.AtEnd
        cmdBtn.ZIndex = 16
        Instance.new("UICorner", cmdBtn).CornerRadius = UDim.new(0, 6)

        cmdBtn.Activated:Connect(function()
            runIYCommand(cmdStr)
        end)

        local isLooping = (activeLoops[cmdStr] ~= nil)
        local loopBtn = Instance.new("TextButton")
        loopBtn.Parent = row
        loopBtn.Size = UDim2.new(0, 26, 1, 0)
        loopBtn.Position = UDim2.new(1, -26, 0, 0)
        loopBtn.BackgroundColor3 = isLooping and THEME.CYAN or THEME.BTN_BG
        loopBtn.BackgroundTransparency = isLooping and 0.1 or 0.2
        loopBtn.BorderSizePixel = 0
        loopBtn.Text = "🔁"
        loopBtn.TextColor3 = THEME.TEXT
        loopBtn.Font = Enum.Font.GothamBold
        loopBtn.TextSize = 12
        loopBtn.ZIndex = 16
        Instance.new("UICorner", loopBtn).CornerRadius = UDim.new(0, 6)

        loopBtn.Activated:Connect(function()
            if activeLoops[cmdStr] then
                stopLoop(cmdStr)
            else
                startLoop(cmdStr)
            end
            renderRecentList()
        end)
    end
end

local function addToHistory(cmdStr)
    for i, v in ipairs(recentHistory) do
        if v == cmdStr then
            table.remove(recentHistory, i)
            break
        end
    end
    table.insert(recentHistory, 1, cmdStr)
    if #recentHistory > 4 then
        table.remove(recentHistory, 5)
    end
    renderRecentList()
end

local function submitCommand()
    local str = tostring(cmdBox.Text):gsub("^%s+", ""):gsub("%s+$", "")
    if str == "" then return end
    runIYCommand(str)
    addToHistory(str)
    cmdBox.Text = ""
end

runBtn.Activated:Connect(submitCommand)
cmdBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then submitCommand() end
end)

rerunLastBtn.Activated:Connect(function()
    if recentHistory[1] then runIYCommand(recentHistory[1]) end
end)

stopLoopsBtn.Activated:Connect(function()
    for cmdStr in pairs(activeLoops) do stopLoop(cmdStr) end
    renderRecentList()
end)

-- ============================================================
--  SMOOTH OPEN / MINIMIZE ANIMATION (SCALE + POP)
-- ============================================================
local isOpen, isAnimating = false, false

local function openPanel()
    if isOpen or isAnimating then return end
    isAnimating = true
    isOpen = true

    panel.Visible = true
    panelScale.Scale = 0.85
    touchBar.Visible = false

    local t = TweenService:Create(panelScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    })
    t:Play()
    t.Completed:Connect(function() isAnimating = false end)
end

local function minimizePanel()
    if not isOpen or isAnimating then return end
    isAnimating = true
    isOpen = false

    local t = TweenService:Create(panelScale, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
        Scale = 0.82
    })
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
        if not fMoved then
            tryOpenFromF()
        end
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

if notify then notify("Elite Script", "Ready! Drag top grip or F button.") end
