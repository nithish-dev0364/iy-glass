--[[
    INFINITE YIELD — GLASS MOBILE KEYBOARD EDITION (Single Script)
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
        warn("[IY Glass] Failed to load base IY: " .. tostring(err))
    end
    task.wait(1.5)
end

-- ============================================================
--  PART 2: GLASS OVERLAY + ON-SCREEN KEYBOARD
-- ============================================================
local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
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
local KEY_BG_T       = 0.15
local KEY_SPECIAL    = Color3.fromRGB(90, 90, 105)
local ACCENT_ON      = Color3.fromRGB(46, 204, 113)
local ACCENT_BLUE    = Color3.fromRGB(52, 152, 219)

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
    c.CornerRadius = UDim.new(0, radius or 14)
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
    b.TextSize = textSize or 14
    b.AutoButtonColor = true
    b.ZIndex = 16
    b.Active = true
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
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

-- Hide duplicate original IY UI
task.spawn(function()
    task.wait(1.5)
    for _, v in ipairs(CoreGui:GetDescendants()) do
        if v:IsA("TextLabel") and typeof(v.Text) == "string" and v.Text:find("Infinite Yield FE") then
            if v.Parent then v.Parent.Visible = false end
        end
        if (v:IsA("TextButton") or v:IsA("TextLabel")) and v.Text == "IY" then
            if v.Parent and v.Parent.Name ~= "D_Floating" then
                v.Parent.Visible = false
            end
        end
    end
end)

-- ---------- Backdrop (tap anywhere outside to minimize) ----------
local backdrop = Instance.new("TextButton")
backdrop.Name = "GlassBackdrop"
backdrop.Parent = sg
backdrop.Size = UDim2.fromScale(1, 1)
backdrop.Position = UDim2.fromScale(0, 0)
backdrop.BackgroundTransparency = 1
backdrop.Text = ""
backdrop.AutoButtonColor = false
backdrop.Active = true
backdrop.ZIndex = 8
backdrop.Visible = false

-- ============================================================
--  FLOATING "D" BUTTON
-- ============================================================
local touchBar = Instance.new("TextButton")
touchBar.Name = "D_Floating"
touchBar.Parent = sg
touchBar.Size = UDim2.new(0, 60, 0, 60)
touchBar.Position = UDim2.new(1, -74, 0.5, -30)
touchBar.BackgroundColor3 = GLASS_BG
touchBar.BackgroundTransparency = GLASS_BG_T
touchBar.BorderSizePixel = 0
touchBar.Text = "D"
touchBar.TextColor3 = TEXT_COL
touchBar.Font = Enum.Font.GothamBold
touchBar.TextSize = 26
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
--  FULL GLASS PANEL (Keyboard size)
-- ============================================================
local panel = makeGlass(sg, UDim2.new(0, 340, 0, 420), UDim2.new(0.5, -170, 0.5, -210), 16)
panel.Visible = false
panel.Active = false
panel.ZIndex = 10

local panelTitle = Instance.new("TextLabel")
panelTitle.Parent = panel
panelTitle.Size = UDim2.new(1, -40, 0, 24)
panelTitle.Position = UDim2.new(0, 10, 0, 4)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "Infinite Yield • Keyboard"
panelTitle.TextColor3 = TEXT_COL
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 13
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.ZIndex = 12

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = panel
closeBtn.Size = UDim2.new(0, 26, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 4)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = TEXT_COL
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 15
closeBtn.ZIndex = 16
closeBtn.Active = true

-- ============================================================
--  COMMAND BAR (Display + RUN/CLEAR)
-- ============================================================
local cmdBox = Instance.new("TextBox")
cmdBox.Parent = panel
cmdBox.Size = UDim2.new(1, -80, 0, 32)
cmdBox.Position = UDim2.new(0, 10, 0, 32)
cmdBox.BackgroundColor3 = SUB_BG
cmdBox.BackgroundTransparency = SUB_BG_T
cmdBox.BorderSizePixel = 0
cmdBox.PlaceholderText = "Tap keyboard below..."
cmdBox.PlaceholderColor3 = Color3.fromRGB(180, 180, 190)
cmdBox.Text = ""
cmdBox.TextColor3 = TEXT_COL
cmdBox.Font = Enum.Font.Gotham
cmdBox.TextSize = 14
cmdBox.ClearTextOnFocus = false
cmdBox.TextEditable = false
cmdBox.Active = false
cmdBox.ZIndex = 15
local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 8); cc.Parent = cmdBox
local cs = Instance.new("UIStroke"); cs.Color = GLASS_STROKE; cs.Transparency = 0.85; cs.Parent = cmdBox

local runBtn = Instance.new("TextButton")
runBtn.Parent = panel
runBtn.Size = UDim2.new(0, 60, 0, 32)
runBtn.Position = UDim2.new(1, -70, 0, 32)
runBtn.BackgroundColor3 = ACCENT_ON
runBtn.BackgroundTransparency = 0.2
runBtn.BorderSizePixel = 0
runBtn.Text = "RUN"
runBtn.TextColor3 = TEXT_COL
runBtn.Font = Enum.Font.GothamBold
runBtn.TextSize = 13
runBtn.ZIndex = 16
runBtn.Active = true
local rbc = Instance.new("UICorner"); rbc.CornerRadius = UDim.new(0, 8); rbc.Parent = runBtn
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
        warn("[IY Glass] execCmd not found & original Cmdbar missing.")
    end
end

-- ============================================================
--  ON-SCREEN KEYBOARD (Google Gboard style)
-- ============================================================
local keyboardFrame = Instance.new("Frame")
keyboardFrame.Parent = panel
keyboardFrame.Position = UDim2.new(0, 8, 0, 72)
keyboardFrame.Size = UDim2.new(1, -16, 1, -80)
keyboardFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
keyboardFrame.BackgroundTransparency = 0.25
keyboardFrame.BorderSizePixel = 0
keyboardFrame.ZIndex = 14
local kfc = Instance.new("UICorner"); kfc.CornerRadius = UDim.new(0, 12); kfc.Parent = keyboardFrame
local kfs = Instance.new("UIStroke"); kfs.Color = GLASS_STROKE; kfs.Transparency = 0.88; kfs.Parent = keyboardFrame

local currentText = ""
local caps = false
local numsMode = false

local rows = {}
local function createRow(y, height)
    local r = Instance.new("Frame")
    r.Parent = keyboardFrame
    r.Position = UDim2.new(0, 6, 0, y)
    r.Size = UDim2.new(1, -12, 0, height)
    r.BackgroundTransparency = 1
    r.ZIndex = 15
    local l = Instance.new("UIListLayout")
    l.Parent = r
    l.FillDirection = Enum.FillDirection.Horizontal
    l.HorizontalAlignment = Enum.HorizontalAlignment.Center
    l.VerticalAlignment = Enum.VerticalAlignment.Center
    l.Padding = UDim.new(0, 4)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    return r
end

local row1 = createRow(8, 54)
local row2 = createRow(70, 54)
local row3 = createRow(132, 54)
local row4 = createRow(194, 54)

local function addCharKey(row, char, isUpper)
    local b = makeKey(row, isUpper and char:upper() or char, KEY_BG, 16, function()
        currentText = currentText .. (isUpper and char:upper() or char)
        cmdBox.Text = currentText
    end)
    b.Size = UDim2.new(0, 28, 0, 46)
    return b
end

local function rebuildKeyboard()
    for _, r in ipairs({row1, row2, row3, row4}) do
        for _, ch in ipairs(r:GetChildren()) do
            if ch:IsA("TextButton") then ch:Destroy() end
        end
    end

    if numsMode then
        local r1Chars = {"1","2","3","4","5","6","7","8","9","0"}
        local r2Chars = {"-","/",":",";","(",")","$","&","@","\""}
        local r3Chars = {".",",","?","!","'","#","%","*","+","="}
        for _, c in ipairs(r1Chars) do addCharKey(row1, c, false) end
        for _, c in ipairs(r2Chars) do addCharKey(row2, c, false) end
        for _, c in ipairs(r3Chars) do addCharKey(row3, c, false) end

        local abcBtn = makeKey(row4, "ABC", KEY_SPECIAL, 14, function()
            numsMode = false
            rebuildKeyboard()
        end)
        abcBtn.Size = UDim2.new(0, 50, 0, 46)

        local commaBtn = makeKey(row4, ",", KEY_BG, 18, function()
            currentText = currentText .. ","
            cmdBox.Text = currentText
        end)
        commaBtn.Size = UDim2.new(0, 28, 0, 46)

        local spaceBtn = makeKey(row4, "space", KEY_BG, 14, function()
            currentText = currentText .. " "
            cmdBox.Text = currentText
        end)
        spaceBtn.Size = UDim2.new(0, 120, 0, 46)

        local dotBtn = makeKey(row4, ".", KEY_BG, 18, function()
            currentText = currentText .. "."
            cmdBox.Text = currentText
        end)
        dotBtn.Size = UDim2.new(0, 28, 0, 46)

        local enterBtn = makeKey(row4, "ENTER", ACCENT_ON, 13, function()
            if currentText ~= "" then
                runIYCommand(currentText)
                currentText = ""
                cmdBox.Text = ""
            end
        end)
        enterBtn.Size = UDim2.new(0, 60, 0, 46)

        local bsBtn = makeKey(row3, "⌫", KEY_SPECIAL, 18, function()
            currentText = currentText:sub(1, -2)
            cmdBox.Text = currentText
        end)
        bsBtn.Size = UDim2.new(0, 50, 0, 46)
    else
        local r1Chars = {"q","w","e","r","t","y","u","i","o","p"}
        local r2Chars = {"a","s","d","f","g","h","j","k","l"}
        local r3Chars = {"z","x","c","v","b","n","m"}

        for _, c in ipairs(r1Chars) do addCharKey(row1, c, caps) end
        for _, c in ipairs(r2Chars) do addCharKey(row2, c, caps) end
        for _, c in ipairs(r3Chars) do addCharKey(row3, c, caps) end

        local shiftBtn = makeKey(row3, "⇧", KEY_SPECIAL, 18, function()
            caps = not caps
            rebuildKeyboard()
        end)
        shiftBtn.Size = UDim2.new(0, 50, 0, 46)
        shiftBtn.LayoutOrder = -1

        local bsBtn = makeKey(row3, "⌫", KEY_SPECIAL, 18, function()
            currentText = currentText:sub(1, -2)
            cmdBox.Text = currentText
        end)
        bsBtn.Size = UDim2.new(0, 50, 0, 46)
        bsBtn.LayoutOrder = 99

        local numBtn = makeKey(row4, "?123", KEY_SPECIAL, 14, function()
            numsMode = true
            rebuildKeyboard()
        end)
        numBtn.Size = UDim2.new(0, 50, 0, 46)

        local commaBtn = makeKey(row4, ",", KEY_BG, 18, function()
            currentText = currentText .. ","
            cmdBox.Text = currentText
        end)
        commaBtn.Size = UDim2.new(0, 28, 0, 46)

        local spaceBtn = makeKey(row4, "space", KEY_BG, 14, function()
            currentText = currentText .. " "
            cmdBox.Text = currentText
        end)
        spaceBtn.Size = UDim2.new(0, 120, 0, 46)

        local dotBtn = makeKey(row4, ".", KEY_BG, 18, function()
            currentText = currentText .. "."
            cmdBox.Text = currentText
        end)
        dotBtn.Size = UDim2.new(0, 28, 0, 46)

        local enterBtn = makeKey(row4, "ENTER", ACCENT_ON, 13, function()
            if currentText ~= "" then
                runIYCommand(currentText)
                currentText = ""
                cmdBox.Text = ""
            end
        end)
        enterBtn.Size = UDim2.new(0, 60, 0, 46)
    end
end

rebuildKeyboard()

-- Clear button
local clearBtn = Instance.new("TextButton")
clearBtn.Parent = panel
clearBtn.Size = UDim2.new(0, 44, 0, 20)
clearBtn.Position = UDim2.new(1, -104, 0, 38)
clearBtn.BackgroundColor3 = ACCENT_BLUE
clearBtn.BackgroundTransparency = 0.3
clearBtn.BorderSizePixel = 0
clearBtn.Text = "CLR"
clearBtn.TextColor3 = TEXT_COL
clearBtn.Font = Enum.Font.GothamBold
clearBtn.TextSize = 10
clearBtn.ZIndex = 16
clearBtn.Active = true
local cbc = Instance.new("UICorner"); cbc.CornerRadius = UDim.new(0, 6); cbc.Parent = clearBtn

clearBtn.Activated:Connect(function()
    currentText = ""
    cmdBox.Text = ""
end)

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
--  OPEN / MINIMIZE
-- ============================================================
local function openPanel()
    panel.Visible = true
    backdrop.Visible = true
    touchBar.Visible = false
    cmdBox.Text = currentText
end

local function minimizePanel()
    panel.Visible = false
    backdrop.Visible = false
    touchBar.Visible = true
end

local function bindMinimize(b)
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

bindMinimize(closeBtn)
bindMinimize(backdrop)

-- ============================================================
--  "D" BUTTON: TOUCH TO OPEN + DRAG
-- ============================================================
local cDragging, cMoved, cStartPos, cStartTouch = false, false, nil, nil
local lastCOpen = 0

local function tryOpenFromD()
    local now = tick()
    if now - lastCOpen < 0.4 then return end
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
        if math.abs(delta.X) > 10 or math.abs(delta.Y) > 10 then
            cMoved = true
            local viewport = workspace.CurrentCamera.ViewportSize
            local target = Vector2.new(
                math.clamp(cStartPos.X + delta.X, 0, math.max(0, viewport.X - 60)),
                math.clamp(cStartPos.Y + delta.Y, 0, math.max(0, viewport.Y - 60))
            )
            touchBar.Position = UDim2.new(0, target.X, 0, target.Y)
            touchBar.AnchorPoint = Vector2.new(0, 0)
        end
    end
end)

touchBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if cDragging and not cMoved then
            tryOpenFromD()
        end
        cDragging = false
    end
end)

touchBar.Activated:Connect(function()
    if not cMoved then
        tryOpenFromD()
    end
end)

-- ============================================================
--  AUTO OPEN FIRST TIME
-- ============================================================
touchBar.Visible = true
task.spawn(function()
    task.wait(0.5)
    openPanel()
end)

if notify then notify("IY Glass", "Keyboard ready! Tap D to open.") end
