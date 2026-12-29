--[[
    ELITE SCRIPT — GLASS MOBILE KEYBOARD EDITION (Single Script)
    loadstring(game:HttpGet("https://raw.githubusercontent.com/nithish-dev0364/iy-glass/main/main.lua"))()
]]

-- ============================================================
--  CLEANUP OLD OVERLAY
-- ============================================================
pcall(function()
    local parent = gethui and gethui() or game:GetService("CoreGui")
    local old = parent:FindFirstChild("IY_GlassOverlay")
    if old then old:Destroy() end
    local oldCore = game:GetService("CoreGui"):FindFirstChild("IY_GlassOverlay")
    if oldCore then oldCore:Destroy() end
end)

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
    task.wait(1.5)
end

-- ============================================================
--  PART 2: GLASS OVERLAY + COMPACT KEYBOARD
-- ============================================================
local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local RunService       = game:GetService("RunService")
local CoreGui          = game:GetService("CoreGui")

local LP = Players.LocalPlayer

local GLASS_BG       = Color3.fromRGB(22, 22, 28)
local GLASS_BG_T     = 0.22
local GLASS_STROKE   = Color3.fromRGB(255, 255, 255)
local GLASS_STROKE_T = 0.78
local TEXT_COL       = Color3.fromRGB(245, 245, 250)
local SUB_BG         = Color3.fromRGB(40, 40, 48)
local SUB_BG_T       = 0.35
local KEY_BG         = Color3.fromRGB(58, 58, 68)
local KEY_BG_T       = 0.12
local KEY_SPECIAL    = Color3.fromRGB(88, 88, 102)
local ACCENT_ON      = Color3.fromRGB(46, 204, 113)
local ELITE_CYAN     = Color3.fromRGB(0, 220, 255)
local ELITE_PURPLE   = Color3.fromRGB(160, 90, 255)

local function makeGlass(parent, size, pos, radius)
    local f = Instance.new("Frame")
    f.Parent = parent
    f.Size = size
    f.Position = pos
    f.BackgroundColor3 = GLASS_BG
    f.BackgroundTransparency = GLASS_BG_T
    f.BorderSizePixel = 0
    f.ZIndex = 10
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = f
    local s = Instance.new("UIStroke")
    s.Color = GLASS_STROKE
    s.Transparency = GLASS_STROKE_T
    s.Thickness = 1
    s.Parent = f
    return f
end

local function makeKey(parent, text, bg, textSize, onClick)
    local b = Instance.new("TextButton")
    b.Parent = parent
    b.BackgroundColor3 = bg
    b.BackgroundTransparency = KEY_BG_T
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = TEXT_COL
    b.Font = Enum.Font.GothamMedium
    b.TextSize = textSize or 11
    b.AutoButtonColor = true
    b.ZIndex = 16
    b.Active = true
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 5)
    c.Parent = b
    local s = Instance.new("UIStroke")
    s.Color = GLASS_STROKE
    s.Transparency = 0.88
    s.Thickness = 1
    s.Parent = b

    local last = 0
    local function fire()
        local now = tick()
        if now - last < 0.08 then return end
        last = now
        onClick()
    end
    b.Activated:Connect(fire)
    b.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            fire()
        end
    end)
    return b
end

-- ---------- ScreenGui ----------
local sg = Instance.new("ScreenGui")
sg.Name = "IY_GlassOverlay"
sg.ResetOnSpawn = false
sg.DisplayOrder = 2147483647
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function()
    if gethui then sg.Parent = gethui() else sg.Parent = CoreGui end
end)

-- ============================================================
--  3-SECOND OPENING ANIMATION ("Elite Script")
-- ============================================================
local introGui = Instance.new("ScreenGui")
introGui.Name = "EliteIntro"
introGui.ResetOnSpawn = false
introGui.DisplayOrder = 2147483647
introGui.IgnoreGuiInset = true
pcall(function()
    if gethui then introGui.Parent = gethui() else introGui.Parent = CoreGui end
end)

local introDim = Instance.new("Frame")
introDim.Parent = introGui
introDim.Size = UDim2.fromScale(1, 1)
introDim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
introDim.BackgroundTransparency = 1
introDim.BorderSizePixel = 0
introDim.ZIndex = 1

local introGlow = Instance.new("Frame")
introGlow.Parent = introGui
introGlow.AnchorPoint = Vector2.new(0.5, 0.5)
introGlow.Position = UDim2.fromScale(0.5, 0.5)
introGlow.Size = UDim2.new(0, 0, 0, 0)
introGlow.BackgroundColor3 = ELITE_CYAN
introGlow.BackgroundTransparency = 0.85
introGlow.BorderSizePixel = 0
introGlow.ZIndex = 2
local igCorner = Instance.new("UICorner"); igCorner.CornerRadius = UDim.new(1, 0); igCorner.Parent = introGlow

local introCard = Instance.new("Frame")
introCard.Parent = introGui
introCard.AnchorPoint = Vector2.new(0.5, 0.5)
introCard.Position = UDim2.fromScale(0.5, 0.5)
introCard.Size = UDim2.new(0, 320, 0, 140)
introCard.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
introCard.BackgroundTransparency = 1
introCard.BorderSizePixel = 0
introCard.ZIndex = 3
local icCorner = Instance.new("UICorner"); icCorner.CornerRadius = UDim.new(0, 22); icCorner.Parent = introCard
local icStroke = Instance.new("UIStroke"); icStroke.Color = ELITE_CYAN; icStroke.Transparency = 1; icStroke.Thickness = 2; icStroke.Parent = introCard

local introTitle = Instance.new("TextLabel")
introTitle.Parent = introCard
introTitle.Size = UDim2.new(1, -40, 0, 64)
introTitle.Position = UDim2.new(0, 20, 0, 24)
introTitle.BackgroundTransparency = 1
introTitle.Text = "Elite Script"
introTitle.TextColor3 = Color3.fromRGB(245, 245, 250)
introTitle.TextTransparency = 1
introTitle.Font = Enum.Font.GothamBlack
introTitle.TextSize = 34
introTitle.ZIndex = 4

local introSub = Instance.new("TextLabel")
introSub.Parent = introCard
introSub.Size = UDim2.new(1, -40, 0, 24)
introSub.Position = UDim2.new(0, 20, 0, 88)
introSub.BackgroundTransparency = 1
introSub.Text = "Infinite Yield • Mobile Edition"
introSub.TextColor3 = ELITE_CYAN
introSub.TextTransparency = 1
introSub.Font = Enum.Font.GothamMedium
introSub.TextSize = 13
introSub.ZIndex = 4

local introLine = Instance.new("Frame")
introLine.Parent = introCard
introLine.Size = UDim2.new(0, 0, 0, 2)
introLine.Position = UDim2.new(0.5, 0, 0, 78)
introLine.AnchorPoint = Vector2.new(0.5, 0)
introLine.BackgroundColor3 = ELITE_CYAN
introLine.BackgroundTransparency = 1
introLine.BorderSizePixel = 0
introLine.ZIndex = 4

task.spawn(function()
    task.wait(0.3)

    -- Fade in backdrop dim
    TweenService:Create(introDim, TweenInfo.new(0.5, Enum.EasingStyle.Quad), { BackgroundTransparency = 0.45 }):Play()

    -- Glow circle grow
    TweenService:Create(introGlow, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 480, 0, 480),
        BackgroundTransparency = 0.92
    }):Play()

    -- Card pop-in
    introCard.Size = UDim2.new(0, 0, 0, 0)
    TweenService:Create(introCard, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 320, 0, 140),
        BackgroundTransparency = 0.15
    }):Play()
    TweenService:Create(icStroke, TweenInfo.new(0.6, Enum.EasingStyle.Quad), { Transparency = 0.3 }):Play()

    task.wait(0.35)

    -- Title fade in
    TweenService:Create(introTitle, TweenInfo.new(0.6, Enum.EasingStyle.Quad), { TextTransparency = 0 }):Play()

    task.wait(0.25)
    -- Sub fade in
    TweenService:Create(introSub, TweenInfo.new(0.6, Enum.EasingStyle.Quad), { TextTransparency = 0 }):Play()

    -- Line grow
    TweenService:Create(introLine, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0.7, 0, 0, 2),
        BackgroundTransparency = 0
    }):Play()

    -- Hold total ~3s from start
    task.wait(1.4)

    -- Fade out everything
    TweenService:Create(introCard, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.5, 0.42)
    }):Play()
    TweenService:Create(icStroke, TweenInfo.new(0.5), { Transparency = 1 }):Play()
    TweenService:Create(introTitle, TweenInfo.new(0.5), { TextTransparency = 1 }):Play()
    TweenService:Create(introSub, TweenInfo.new(0.5), { TextTransparency = 1 }):Play()
    TweenService:Create(introLine, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
    TweenService:Create(introGlow, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
    TweenService:Create(introDim, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()

    task.wait(0.55)
    introGui:Destroy()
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
--  FLOATING "F" BUTTON (Small 46x46, smooth drag)
-- ============================================================
local touchBar = Instance.new("TextButton")
touchBar.Name = "F_Floating"
touchBar.Parent = sg
touchBar.Size = UDim2.new(0, 46, 0, 46)
touchBar.Position = UDim2.new(1, -60, 0.5, -23)
touchBar.BackgroundColor3 = GLASS_BG
touchBar.BackgroundTransparency = GLASS_BG_T
touchBar.BorderSizePixel = 0
touchBar.Text = "F"
touchBar.TextColor3 = TEXT_COL
touchBar.Font = Enum.Font.GothamBold
touchBar.TextSize = 22
touchBar.AutoButtonColor = false
touchBar.Active = true
touchBar.ZIndex = 50

local tbc = Instance.new("UICorner")
tbc.CornerRadius = UDim.new(1, 0)
tbc.Parent = touchBar

local tbs = Instance.new("UIStroke")
tbs.Color = GLASS_STROKE
tbs.Transparency = GLASS_STROKE_T
tbs.Thickness = 1.5
tbs.Parent = touchBar

-- ============================================================
--  FULL PANEL — EXACT IY PLACE & SIZE (250 x 220)
-- ============================================================
local PANEL_HIDDEN_POS  = UDim2.new(1, -250, 1, 40)     -- below screen
local PANEL_VISIBLE_POS = UDim2.new(1, -250, 1, -220)   -- original IY spot

local panel = makeGlass(sg, UDim2.new(0, 250, 0, 220), PANEL_HIDDEN_POS, 12)
panel.Visible = false
panel.Active = false
panel.ZIndex = 10

local panelTitle = Instance.new("TextLabel")
panelTitle.Parent = panel
panelTitle.Size = UDim2.new(1, -34, 0, 18)
panelTitle.Position = UDim2.new(0, 8, 0, 2)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "Elite Script"
panelTitle.TextColor3 = TEXT_COL
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 11
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.ZIndex = 12

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = panel
closeBtn.Size = UDim2.new(0, 22, 0, 18)
closeBtn.Position = UDim2.new(1, -24, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = TEXT_COL
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.ZIndex = 16
closeBtn.Active = true

-- Command bar
local cmdBox = Instance.new("TextBox")
cmdBox.Parent = panel
cmdBox.Size = UDim2.new(1, -70, 0, 24)
cmdBox.Position = UDim2.new(0, 8, 0, 22)
cmdBox.BackgroundColor3 = SUB_BG
cmdBox.BackgroundTransparency = SUB_BG_T
cmdBox.BorderSizePixel = 0
cmdBox.PlaceholderText = "Command Bar..."
cmdBox.PlaceholderColor3 = Color3.fromRGB(180, 180, 190)
cmdBox.Text = ""
cmdBox.TextColor3 = TEXT_COL
cmdBox.Font = Enum.Font.Gotham
cmdBox.TextSize = 11
cmdBox.ClearTextOnFocus = false
cmdBox.TextEditable = false
cmdBox.Active = false
cmdBox.ZIndex = 15
local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 7); cc.Parent = cmdBox
local cs = Instance.new("UIStroke"); cs.Color = GLASS_STROKE; cs.Transparency = 0.85; cs.Parent = cmdBox

-- RUN button
local runBtn = Instance.new("TextButton")
runBtn.Parent = panel
runBtn.Size = UDim2.new(0, 54, 0, 24)
runBtn.Position = UDim2.new(1, -62, 0, 22)
runBtn.BackgroundColor3 = ACCENT_ON
runBtn.BackgroundTransparency = 0.2
runBtn.BorderSizePixel = 0
runBtn.Text = "RUN"
runBtn.TextColor3 = TEXT_COL
runBtn.Font = Enum.Font.GothamBold
runBtn.TextSize = 11
runBtn.ZIndex = 16
runBtn.Active = true
local rbc = Instance.new("UICorner"); rbc.CornerRadius = UDim.new(0, 7); rbc.Parent = runBtn
local rbs = Instance.new("UIStroke"); rbs.Color = GLASS_STROKE; rbs.Transparency = 0.85; rbs.Parent = runBtn

-- ============================================================
--  IY COMMAND EXECUTOR
-- ============================================================
local function getOriginalIYCmdbar()
    local roots = { gethui and gethui() or CoreGui, CoreGui }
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
    else
        warn("[Elite Script] execCmd not found.")
    end
end

-- ============================================================
--  COMPACT KEYBOARD
-- ============================================================
local keyboardFrame = Instance.new("Frame")
keyboardFrame.Parent = panel
keyboardFrame.Position = UDim2.new(0, 6, 0, 50)
keyboardFrame.Size = UDim2.new(1, -12, 0, 164)
keyboardFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
keyboardFrame.BackgroundTransparency = 0.25
keyboardFrame.BorderSizePixel = 0
keyboardFrame.ZIndex = 14
local kfc = Instance.new("UICorner"); kfc.CornerRadius = UDim.new(0, 10); kfc.Parent = keyboardFrame
local kfs = Instance.new("UIStroke"); kfs.Color = GLASS_STROKE; kfs.Transparency = 0.88; kfs.Parent = keyboardFrame

local currentText = ""
local caps = false
local numsMode = false

local function createRow(y, height)
    local r = Instance.new("Frame")
    r.Parent = keyboardFrame
    r.Position = UDim2.new(0, 4, 0, y)
    r.Size = UDim2.new(1, -8, 0, height)
    r.BackgroundTransparency = 1
    r.ZIndex = 15
    local l = Instance.new("UIListLayout")
    l.Parent = r
    l.FillDirection = Enum.FillDirection.Horizontal
    l.HorizontalAlignment = Enum.HorizontalAlignment.Center
    l.VerticalAlignment = Enum.VerticalAlignment.Center
    l.Padding = UDim.new(0, 3)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    return r
end

local row1 = createRow(6, 42)
local row2 = createRow(52, 42)
local row3 = createRow(98, 42)
local row4 = createRow(142, 40)

local function keyW(nKeys, padding)
    local avail = 226 - (nKeys - 1) * padding
    return math.floor(avail / nKeys)
end

local function addCharKey(row, char, isUpper, width)
    local b = makeKey(row, isUpper and char:upper() or char, KEY_BG, 12, function()
        currentText = currentText .. (isUpper and char:upper() or char)
        cmdBox.Text = currentText
    end)
    b.Size = UDim2.new(0, width, 0, 38)
    return b
end

local function rebuildKeyboard()
    for _, r in ipairs({row1, row2, row3, row4}) do
        for _, ch in ipairs(r:GetChildren()) do
            if ch:IsA("TextButton") then ch:Destroy() end
        end
    end

    if numsMode then
        local r1 = {"1","2","3","4","5","6","7","8","9","0"}
        local r2 = {"-","/",":",";","(",")","$","&","@","\""}
        local r3 = {"+","=","%","*","?","!","#","_"}
        local w1 = keyW(#r1, 3)
        local w2 = keyW(#r2, 3)
        local w3 = keyW(#r3 + 2, 3)
        for _, c in ipairs(r1) do addCharKey(row1, c, false, w1) end
        for _, c in ipairs(r2) do addCharKey(row2, c, false, w2) end

        local abcBtn = makeKey(row3, "ABC", KEY_SPECIAL, 10, function()
            numsMode = false; rebuildKeyboard()
        end)
        abcBtn.Size = UDim2.new(0, 30, 0, 38)
        abcBtn.LayoutOrder = 0
        for i, c in ipairs(r3) do addCharKey(row3, c, false, w3) end

        local spaceBtn = makeKey(row4, "space", KEY_BG, 11, function()
            currentText = currentText .. " "
            cmdBox.Text = currentText
        end)
        spaceBtn.Size = UDim2.new(0, 150, 0, 36)

        local enterBtn = makeKey(row4, "ENTER", ACCENT_ON, 11, function()
            if currentText ~= "" then
                runIYCommand(currentText)
                currentText = ""; cmdBox.Text = ""
            end
        end)
        enterBtn.Size = UDim2.new(0, 70, 0, 36)
    else
        local r1 = {"q","w","e","r","t","y","u","i","o","p"}
        local r2 = {"a","s","d","f","g","h","j","k","l"}
        local r3 = {"z","x","c","v","b","n","m"}

        local w1 = keyW(#r1, 3)
        local w2 = keyW(#r2, 3)
        local w3 = keyW(#r3 + 2, 3)

        for _, c in ipairs(r1) do addCharKey(row1, c, caps, w1) end
        for _, c in ipairs(r2) do addCharKey(row2, c, caps, w2) end

        local shiftBtn = makeKey(row3, "⇧", KEY_SPECIAL, 13, function()
            caps = not caps; rebuildKeyboard()
        end)
        shiftBtn.Size = UDim2.new(0, 30, 0, 38)
        shiftBtn.LayoutOrder = -1

        for _, c in ipairs(r3) do addCharKey(row3, c, caps, w3) end

        local bsBtn = makeKey(row3, "⌫", KEY_SPECIAL, 13, function()
            currentText = currentText:sub(1, -2)
            cmdBox.Text = currentText
        end)
        bsBtn.Size = UDim2.new(0, 30, 0, 38)
        bsBtn.LayoutOrder = 99

        local numBtn = makeKey(row4, "?123", KEY_SPECIAL, 11, function()
            numsMode = true; rebuildKeyboard()
        end)
        numBtn.Size = UDim2.new(0, 38, 0, 36)

        local commaBtn = makeKey(row4, ",", KEY_BG, 13, function()
            currentText = currentText .. ","
            cmdBox.Text = currentText
        end)
        commaBtn.Size = UDim2.new(0, 26, 0, 36)

        local spaceBtn = makeKey(row4, "space", KEY_BG, 11, function()
            currentText = currentText .. " "
            cmdBox.Text = currentText
        end)
        spaceBtn.Size = UDim2.new(0, 92, 0, 36)

        local dotBtn = makeKey(row4, ".", KEY_BG, 13, function()
            currentText = currentText .. "."
            cmdBox.Text = currentText
        end)
        dotBtn.Size = UDim2.new(0, 26, 0, 36)

        local enterBtn = makeKey(row4, "ENTER", ACCENT_ON, 11, function()
            if currentText ~= "" then
                runIYCommand(currentText)
                currentText = ""; cmdBox.Text = ""
            end
        end)
        enterBtn.Size = UDim2.new(0, 48, 0, 36)
    end
end

rebuildKeyboard()

-- RUN button
local function runNow()
    if currentText ~= "" then
        runIYCommand(currentText)
        currentText = ""
        cmdBox.Text = ""
    end
end
runBtn.Activated:Connect(runNow)
runBtn.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        runNow()
    end
end)

-- ============================================================
--  OPEN / MINIMIZE WITH SMOOTH SLIDE ANIMATION
-- ============================================================
local TWEEN_INFO = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local isOpen = false
local isAnimating = false

local function openPanel()
    if isOpen or isAnimating then return end
    isAnimating = true
    isOpen = true

    panel.Visible = true
    panel.Position = PANEL_HIDDEN_POS
    cmdBox.Text = currentText

    local t = TweenService:Create(panel, TWEEN_INFO, { Position = PANEL_VISIBLE_POS })
    t:Play()
    t.Completed:Connect(function()
        isAnimating = false
    end)

    touchBar.Visible = false
end

local function minimizePanel()
    if not isOpen or isAnimating then return end
    isAnimating = true
    isOpen = false

    local t = TweenService:Create(panel, TWEEN_INFO, { Position = PANEL_HIDDEN_POS })
    t:Play()
    t.Completed:Connect(function()
        panel.Visible = false
        isAnimating = false
        touchBar.Visible = true
    end)
end

-- Close via X
local function bindClose(b)
    local last = 0
    local function fire()
        local now = tick()
        if now - last < 0.2 then return end
        last = now
        minimizePanel()
    end
    b.Activated:Connect(fire)
    b.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            fire()
        end
    end)
end
bindClose(closeBtn)

-- ============================================================
--  DOUBLE-TAP ANYWHERE ON SCREEN -> MINIMIZE
-- ============================================================
local lastTapTime = 0
local lastTapPos = Vector2.new(0, 0)
local DOUBLE_TAP_WINDOW = 0.35
local DOUBLE_TAP_DIST = 60

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if not isOpen then return end
        local now = tick()
        local pos = Vector2.new(input.Position.X, input.Position.Y)

        -- check if tap is on F button (ignore)
        local fAbs = touchBar.AbsolutePosition
        local fSize = touchBar.AbsoluteSize
        if touchBar.Visible and pos.X >= fAbs.X and pos.X <= fAbs.X + fSize.X
            and pos.Y >= fAbs.Y and pos.Y <= fAbs.Y + fSize.Y then
            return
        end

        -- double tap detection
        if now - lastTapTime <= DOUBLE_TAP_WINDOW then
            local d = (pos - lastTapPos).Magnitude
            if d <= DOUBLE_TAP_DIST then
                lastTapTime = 0
                minimizePanel()
                return
            end
        end
        lastTapTime = now
        lastTapPos = pos
    end
end)

-- ============================================================
--  "F" BUTTON: SMOOTH DRAG + TAP TO OPEN
-- ============================================================
local cDragging, cMoved = false, false
local cStartPos, cStartTouch = nil, nil
local lastCOpen = 0
local DRAG_THRESHOLD = 6

local function tryOpenFromF()
    local now = tick()
    if now - lastCOpen < 0.35 then return end
    lastCOpen = now
    openPanel()
end

touchBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        cDragging = true
        cMoved = false
        cStartTouch = input.Position
        local abs = touchBar.AbsolutePosition
        cStartPos = Vector2.new(abs.X, abs.Y)
    end
end)

touchBar.InputChanged:Connect(function(input)
    if not cDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = Vector2.new(input.Position.X - cStartTouch.X, input.Position.Y - cStartTouch.Y)
        if not cMoved and (math.abs(delta.X) > DRAG_THRESHOLD or math.abs(delta.Y) > DRAG_THRESHOLD) then
            cMoved = true
        end
        if cMoved then
            local viewport = workspace.CurrentCamera.ViewportSize
            local target = Vector2.new(
                math.clamp(cStartPos.X + delta.X, 0, math.max(0, viewport.X - 46)),
                math.clamp(cStartPos.Y + delta.Y, 0, math.max(0, viewport.Y - 46))
            )
            touchBar.Position = UDim2.new(0, target.X, 0, target.Y)
            touchBar.AnchorPoint = Vector2.new(0, 0)
        end
    end
end)

touchBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if cDragging and not cMoved then
            tryOpenFromF()
        end
        cDragging = false
    end
end)

touchBar.MouseButton1Click:Connect(function()
    if not cMoved then
        tryOpenFromF()
    end
end)

-- ============================================================
--  AUTO OPEN FIRST TIME
-- ============================================================
touchBar.Visible = true
task.spawn(function()
    task.wait(3.2)
    openPanel()
end)

if notify then notify("Elite Script", "Ready! Tap F to open keyboard.") end
