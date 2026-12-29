--[[
    INFINITE YIELD — GLASS MOBILE EDITION (Single Script)
    loadstring(game:HttpGet("https://raw.githubusercontent.com/nithish-dev0364/iy-glass/main/main.lua"))()
]]

-- ============================================================
--  CLEANUP OLD OVERLAY (if re-executing)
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
--  PART 2: GLASS OVERLAY
-- ============================================================
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TeleportService  = game:GetService("TeleportService")
local HttpService      = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local CoreGui          = game:GetService("CoreGui")

local LP = Players.LocalPlayer

-- ---------- Glass & Toggle Colors ----------
local GLASS_BG       = Color3.fromRGB(22, 22, 28)
local GLASS_BG_T     = 0.22
local GLASS_STROKE   = Color3.fromRGB(255, 255, 255)
local GLASS_STROKE_T = 0.78
local TEXT_COL       = Color3.fromRGB(245, 245, 250)
local SUB_BG         = Color3.fromRGB(40, 40, 48)
local SUB_BG_T       = 0.35

-- ON = transparent GREEN, OFF = transparent RED
local TOGGLE_ON_BG   = Color3.fromRGB(46, 204, 113)
local TOGGLE_OFF_BG  = Color3.fromRGB(231, 76, 60)
local TOGGLE_TRANS   = 0.35
local ACTION_BG      = Color3.fromRGB(52, 152, 219)
local ACTION_TRANS   = 0.40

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

local function makeBtn(parent, text, isToggle, defaultOn, onClick)
    local b = Instance.new("TextButton")
    b.Parent = parent
    b.BackgroundColor3 = isToggle and (defaultOn and TOGGLE_ON_BG or TOGGLE_OFF_BG) or ACTION_BG
    b.BackgroundTransparency = isToggle and TOGGLE_TRANS or ACTION_TRANS
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = TEXT_COL
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 12
    b.AutoButtonColor = true
    b.ZIndex = 15
    b.Active = true
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 10)
    c.Parent = b
    local s = Instance.new("UIStroke")
    s.Color = GLASS_STROKE
    s.Transparency = 0.85
    s.Thickness = 1
    s.Parent = b

    local last = 0
    local function fire()
        local now = tick()
        if now - last < 0.2 then return end
        last = now
        onClick(b)
    end

    b.Activated:Connect(fire)
    b.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            fire()
        end
    end)
    return b
end

local function setToggleColor(btn, on)
    btn.BackgroundColor3 = on and TOGGLE_ON_BG or TOGGLE_OFF_BG
    btn.BackgroundTransparency = TOGGLE_TRANS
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

-- Hide original IY bottom bar & floating "IY" button so no duplicate UI
task.spawn(function()
    task.wait(1.5)
    for _, v in ipairs(CoreGui:GetDescendants()) do
        if v:IsA("TextLabel") and typeof(v.Text) == "string" and v.Text:find("Infinite Yield FE") then
            if v.Parent then v.Parent.Visible = false end
        end
        if (v:IsA("TextButton") or v:IsA("TextLabel")) and v.Text == "IY" then
            if v.Parent and v.Parent.Name ~= "B_Floating" then
                v.Parent.Visible = false
            end
        end
    end
end)

-- ============================================================
--  FLOATING "B" BUTTON
-- ============================================================
local touchBar = makeGlass(sg, UDim2.new(0, 60, 0, 60), UDim2.new(1, -74, 0.5, -30), 30)
touchBar.Name = "B_Floating"
touchBar.Active = false
touchBar.ZIndex = 50

local tbc = touchBar:FindFirstChildOfClass("UICorner")
if tbc then tbc.CornerRadius = UDim.new(1, 0) end

local barIcon = Instance.new("TextLabel")
barIcon.Parent = touchBar
barIcon.Size = UDim2.fromScale(1, 1)
barIcon.BackgroundTransparency = 1
barIcon.Text = "B"
barIcon.TextColor3 = TEXT_COL
barIcon.Font = Enum.Font.GothamBold
barIcon.TextSize = 26
barIcon.ZIndex = 51
barIcon.Active = false

-- ============================================================
--  FULL GLASS PANEL — EXACT IY SIZE & POSITION (250 x 220)
-- ============================================================
local panel = makeGlass(sg, UDim2.new(0, 250, 0, 220), UDim2.new(1, -250, 1, -220), 12)
panel.Visible = false
panel.Active = false
panel.ZIndex = 10

local panelTitle = Instance.new("TextLabel")
panelTitle.Parent = panel
panelTitle.Size = UDim2.new(1, -34, 0, 20)
panelTitle.Position = UDim2.new(0, 8, 0, 2)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "Infinite Yield • Glass"
panelTitle.TextColor3 = TEXT_COL
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 12
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.ZIndex = 12

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = panel
closeBtn.Size = UDim2.new(0, 24, 0, 20)
closeBtn.Position = UDim2.new(1, -26, 0, 2)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = TEXT_COL
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.ZIndex = 15
closeBtn.Active = true
closeBtn.Activated:Connect(function()
    panel.Visible = false
    touchBar.Visible = true
end)

-- ============================================================
--  COMMAND BAR + RUN BUTTON (FIXED FOR ALL IY COMMANDS)
-- ============================================================
local cmdBox = Instance.new("TextBox")
cmdBox.Parent = panel
cmdBox.Size = UDim2.new(1, -68, 0, 26)
cmdBox.Position = UDim2.new(0, 8, 0, 24)
cmdBox.BackgroundColor3 = SUB_BG
cmdBox.BackgroundTransparency = SUB_BG_T
cmdBox.BorderSizePixel = 0
cmdBox.PlaceholderText = "IY Command..."
cmdBox.PlaceholderColor3 = Color3.fromRGB(180, 180, 190)
cmdBox.Text = ""
cmdBox.TextColor3 = TEXT_COL
cmdBox.Font = Enum.Font.Gotham
cmdBox.TextSize = 12
cmdBox.ClearTextOnFocus = false
cmdBox.TextEditable = true
cmdBox.Active = true
cmdBox.Selectable = true
cmdBox.ZIndex = 15
local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 8); cc.Parent = cmdBox
local cs = Instance.new("UIStroke"); cs.Color = GLASS_STROKE; cs.Transparency = 0.85; cs.Parent = cmdBox

-- Force mobile keyboard open on tap
cmdBox.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        task.defer(function()
            pcall(function() cmdBox:CaptureFocus() end)
        end)
    end
end)
cmdBox.Activated:Connect(function()
    task.defer(function()
        pcall(function() cmdBox:CaptureFocus() end)
    end)
end)

-- Find original IY command box (fallback)
local function getOriginalIYCmdbar()
    local root = gethui and gethui() or CoreGui
    for _, v in ipairs(root:GetDescendants()) do
        if v:IsA("TextBox") and (v.Name == "Cmdbar" or v.PlaceholderText == "Command Bar") then
            return v
        end
    end
    for _, v in ipairs(CoreGui:GetDescendants()) do
        if v:IsA("TextBox") and (v.Name == "Cmdbar" or v.PlaceholderText == "Command Bar") then
            return v
        end
    end
    return nil
end

-- Master command runner
local function runIYCommand(str)
    str = tostring(str):gsub("^%s+", ""):gsub("%s+$", "")
    if str == "" then return end

    -- 1) Direct execCmd from getgenv / global
    local fn = (getgenv and getgenv().execCmd) or execCmd
    if type(fn) == "function" then
        local ok = pcall(fn, str)
        if ok then return end
    end

    -- 2) Fallback: trigger original IY Cmdbar via ReleaseFocus(true)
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

local lastRun = 0
local function tryRunCmdBox()
    local now = tick()
    if now - lastRun < 0.25 then return end
    lastRun = now
    local txt = cmdBox.Text
    if txt and txt ~= "" then
        runIYCommand(txt)
        cmdBox.Text = ""
    end
end

-- On keyboard Enter / focus lost -> run (even if enter flag is false on mobile!)
cmdBox.FocusLost:Connect(function(enter)
    tryRunCmdBox()
end)

-- RUN button next to command bar
local runBtn = Instance.new("TextButton")
runBtn.Parent = panel
runBtn.Size = UDim2.new(0, 52, 0, 26)
runBtn.Position = UDim2.new(1, -60, 0, 24)
runBtn.BackgroundColor3 = TOGGLE_ON_BG
runBtn.BackgroundTransparency = 0.25
runBtn.BorderSizePixel = 0
runBtn.Text = "RUN"
runBtn.TextColor3 = TEXT_COL
runBtn.Font = Enum.Font.GothamBold
runBtn.TextSize = 12
runBtn.ZIndex = 15
runBtn.Active = true
local rbc = Instance.new("UICorner"); rbc.CornerRadius = UDim.new(0, 8); rbc.Parent = runBtn
local rbs = Instance.new("UIStroke"); rbs.Color = GLASS_STROKE; rbs.Transparency = 0.85; rbs.Parent = runBtn

runBtn.Activated:Connect(tryRunCmdBox)
runBtn.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        tryRunCmdBox()
    end
end)

-- Scrolling area
local scroller = Instance.new("ScrollingFrame")
scroller.Parent = panel
scroller.Position = UDim2.new(0, 6, 0, 54)
scroller.Size = UDim2.new(1, -12, 1, -60)
scroller.BackgroundTransparency = 1
scroller.BorderSizePixel = 0
scroller.ScrollBarThickness = 4
scroller.ScrollBarImageColor3 = Color3.fromRGB(120, 120, 130)
scroller.CanvasSize = UDim2.new(0, 0, 0, 330)
scroller.ZIndex = 12
scroller.Active = true
scroller.ScrollingEnabled = true

-- ============================================================
--  MAIN FEATURES GRID
-- ============================================================
local grid = Instance.new("Frame")
grid.Parent = scroller
grid.Position = UDim2.new(0, 0, 0, 0)
grid.Size = UDim2.new(1, 0, 0, 100)
grid.BackgroundTransparency = 1
grid.ZIndex = 14

local gridLayout = Instance.new("UIGridLayout")
gridLayout.Parent = grid
gridLayout.CellSize = UDim2.new(0.48, 0, 0, 28)
gridLayout.CellPadding = UDim2.new(0.04, 0, 0, 4)
gridLayout.SortOrder = Enum.SortOrder.LayoutOrder

local state = { fly = false, noclip = false, hitboxOn = false, hitboxSize = 1000 }
local flyBV, flyBG, flyConn, noclipConn

-- ---------- FLY ----------
local flyBtn = makeBtn(grid, "Fly: OFF", true, false, function(btn)
    state.fly = not state.fly
    setToggleColor(btn, state.fly)
    btn.Text = "Fly: " .. (state.fly and "ON" or "OFF")

    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if state.fly then
        if hrp and hum then
            hum.PlatformStand = true
            flyBV = Instance.new("BodyVelocity")
            flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
            flyBV.Velocity = Vector3.zero
            flyBV.Parent = hrp
            flyBG = Instance.new("BodyGyro")
            flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
            flyBG.P = 1e4
            flyBG.Parent = hrp
        end
        flyConn = RunService.RenderStepped:Connect(function()
            local c = LP.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            local h = c and c:FindFirstChildOfClass("Humanoid")
            local cam = workspace.CurrentCamera
            if not r or not h then return end
            if not flyBV or flyBV.Parent ~= r then
                if flyBV then flyBV:Destroy() end
                flyBV = Instance.new("BodyVelocity")
                flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                flyBV.Parent = r
            end
            local move = h.MoveDirection * 60
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 45, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move -= Vector3.new(0, 45, 0) end
            flyBV.Velocity = move
            if flyBG and flyBG.Parent ~= r then
                flyBG:Destroy()
                flyBG = Instance.new("BodyGyro")
                flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
                flyBG.P = 1e4
                flyBG.Parent = r
            end
            if flyBG and cam then
                flyBG.CFrame = CFrame.new(r.Position, r.Position + cam.CFrame.LookVector)
            end
        end)
    else
        if flyConn then flyConn:Disconnect(); flyConn = nil end
        if flyBV then flyBV:Destroy(); flyBV = nil end
        if flyBG then flyBG:Destroy(); flyBG = nil end
        if hum then hum.PlatformStand = false end
    end
end)

-- ---------- NOCLIP ----------
local noclipBtn = makeBtn(grid, "Noclip: OFF", true, false, function(btn)
    state.noclip = not state.noclip
    setToggleColor(btn, state.noclip)
    btn.Text = "Noclip: " .. (state.noclip and "ON" or "OFF")

    if state.noclip then
        if not noclipConn then
            noclipConn = RunService.Stepped:Connect(function()
                local c = LP.Character
                if c then
                    for _, p in ipairs(c:GetDescendants()) do
                        if p:IsA("BasePart") and p.CanCollide then
                            p.CanCollide = false
                        end
                    end
                end
            end)
        end
    else
        if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
        local c = LP.Character
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    p.CanCollide = true
                end
            end
        end
    end
end)

-- ---------- RESET ----------
makeBtn(grid, "Reset", false, false, function()
    local c = LP.Character
    if c then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then h.Health = 0 end
    end
end)

-- ---------- SERVER HOP ----------
makeBtn(grid, "Server Hop", false, false, function()
    local ok, servers = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(
            ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
        ))
    end)
    if ok and servers and servers.data then
        for _, s in ipairs(servers.data) do
            if s.playing < s.maxPlayers and s.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LP)
                return
            end
        end
    end
    TeleportService:Teleport(game.PlaceId)
end)

-- ---------- TP TOOL ----------
makeBtn(grid, "TP Tool", false, false, function()
    runIYCommand("tptool")
end)

-- ============================================================
--  HITBOX SECTION
-- ============================================================
local HB_PREFIX = "IY_HB_"
local hitboxList = {}

local function removeHitbox(plrName)
    local data = hitboxList[plrName]
    if data then
        if data.part then pcall(function() data.part:Destroy() end) end
        if data.conn then pcall(function() data.conn:Disconnect() end) end
        hitboxList[plrName] = nil
    end
end

local function applyHitbox(plr)
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    removeHitbox(plr.Name)

    local part = Instance.new("Part")
    part.Name = HB_PREFIX .. plr.Name
    part.Size = Vector3.new(1, 1, 1) * state.hitboxSize
    part.Transparency = 0.5
    part.Color = Color3.fromRGB(255, 80, 80)
    part.Material = Enum.Material.Neon
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = true
    part.CanTouch = true
    part.Massless = true
    part.Parent = workspace
    part.CFrame = hrp.CFrame

    local conn = RunService.RenderStepped:Connect(function()
        if not part or not part.Parent then return end
        local c = plr.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if r then part.CFrame = r.CFrame end
    end)

    hitboxList[plr.Name] = { part = part, conn = conn }
end

-- Label
local hbLabel = Instance.new("TextLabel")
hbLabel.Parent = scroller
hbLabel.Position = UDim2.new(0, 2, 0, 104)
hbLabel.Size = UDim2.new(1, -4, 0, 16)
hbLabel.BackgroundTransparency = 1
hbLabel.Text = "Hitbox — Select Player:"
hbLabel.TextColor3 = TEXT_COL
hbLabel.Font = Enum.Font.GothamMedium
hbLabel.TextSize = 11
hbLabel.TextXAlignment = Enum.TextXAlignment.Left
hbLabel.ZIndex = 15

-- Player list
local playerListFrame = Instance.new("ScrollingFrame")
playerListFrame.Parent = scroller
playerListFrame.Position = UDim2.new(0, 0, 0, 122)
playerListFrame.Size = UDim2.new(1, 0, 0, 76)
playerListFrame.BackgroundColor3 = SUB_BG
playerListFrame.BackgroundTransparency = SUB_BG_T
playerListFrame.BorderSizePixel = 0
playerListFrame.ScrollBarThickness = 3
playerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
playerListFrame.ZIndex = 14
local plc = Instance.new("UICorner"); plc.CornerRadius = UDim.new(0, 8); plc.Parent = playerListFrame
local plLayout = Instance.new("UIListLayout"); plLayout.Parent = playerListFrame
plLayout.SortOrder = Enum.SortOrder.Name
plLayout.Padding = UDim.new(0, 3)

local selectedPlayer = nil

local function refreshPlayerList()
    for _, ch in ipairs(playerListFrame:GetChildren()) do
        if ch:IsA("TextButton") then ch:Destroy() end
    end
    selectedPlayer = nil

    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then table.insert(names, p) end
    end
    table.sort(names, function(a, b) return a.Name:lower() < b.Name:lower() end)

    for _, p in ipairs(names) do
        local b = Instance.new("TextButton")
        b.Parent = playerListFrame
        b.Size = UDim2.new(1, -6, 0, 22)
        b.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
        b.BackgroundTransparency = 0.25
        b.BorderSizePixel = 0
        b.Text = p.Name
        b.TextColor3 = TEXT_COL
        b.Font = Enum.Font.Gotham
        b.TextSize = 11
        b.ZIndex = 15
        b.Active = true
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = b

        b.Activated:Connect(function()
            selectedPlayer = p
            for _, ch in ipairs(playerListFrame:GetChildren()) do
                if ch:IsA("TextButton") then
                    ch.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
                end
            end
            b.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
        end)
    end
    playerListFrame.CanvasSize = UDim2.new(0, 0, 0, #names * 25 + 6)
end

refreshPlayerList()
Players.PlayerAdded:Connect(refreshPlayerList)
Players.PlayerRemoving:Connect(function(p)
    removeHitbox(p.Name)
    task.wait(0.2)
    refreshPlayerList()
end)

-- Hitbox controls
local sizeLabel = Instance.new("TextLabel")
sizeLabel.Parent = scroller
sizeLabel.Position = UDim2.new(0, 2, 0, 202)
sizeLabel.Size = UDim2.new(1, -4, 0, 16)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "Hitbox Size & Action:"
sizeLabel.TextColor3 = TEXT_COL
sizeLabel.Font = Enum.Font.GothamMedium
sizeLabel.TextSize = 11
sizeLabel.TextXAlignment = Enum.TextXAlignment.Left
sizeLabel.ZIndex = 15

local sizeRow = Instance.new("Frame")
sizeRow.Parent = scroller
sizeRow.Position = UDim2.new(0, 0, 0, 220)
sizeRow.Size = UDim2.new(1, 0, 0, 64)
sizeRow.BackgroundTransparency = 1
sizeRow.ZIndex = 14

local sizeGrid = Instance.new("UIGridLayout")
sizeGrid.Parent = sizeRow
sizeGrid.CellSize = UDim2.new(0.48, 0, 0, 28)
sizeGrid.CellPadding = UDim2.new(0.04, 0, 0, 4)
sizeGrid.SortOrder = Enum.SortOrder.LayoutOrder

local size1000Btn, size2000Btn, applyBtn

size1000Btn = makeBtn(sizeRow, "Size 1000", true, true, function()
    state.hitboxSize = 1000
    setToggleColor(size1000Btn, true)
    setToggleColor(size2000Btn, false)
end)

size2000Btn = makeBtn(sizeRow, "Size 2000", true, false, function()
    state.hitboxSize = 2000
    setToggleColor(size2000Btn, true)
    setToggleColor(size1000Btn, false)
end)

applyBtn = makeBtn(sizeRow, "Apply Hitbox", true, false, function(btn)
    if not selectedPlayer then return end
    state.hitboxOn = true
    setToggleColor(btn, true)
    applyHitbox(selectedPlayer)
end)

makeBtn(sizeRow, "Cancel", false, false, function()
    state.hitboxOn = false
    if applyBtn then setToggleColor(applyBtn, false) end
    for name, _ in pairs(hitboxList) do
        removeHitbox(name)
    end
end)

-- auto reapply on respawn
local function hookRespawn(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(1)
        if state.hitboxOn then
            if hitboxList[plr.Name] or selectedPlayer == plr then
                applyHitbox(plr)
            end
        end
    end)
end
for _, p in ipairs(Players:GetPlayers()) do hookRespawn(p) end
Players.PlayerAdded:Connect(hookRespawn)

-- ============================================================
--  OPEN / MINIMIZE LOGIC
-- ============================================================
local function openPanel()
    panel.Visible = true
    panel.ZIndex = 10
    touchBar.Visible = false
    refreshPlayerList()
end

-- ============================================================
--  UNIVERSAL TOUCH DETECT FOR "B" BUTTON
-- ============================================================
local function isPointInsideB(pos)
    if not touchBar.Visible then return false end
    local abs = touchBar.AbsolutePosition
    local size = touchBar.AbsoluteSize
    return pos.X >= abs.X - 10 and pos.X <= abs.X + size.X + 10
       and pos.Y >= abs.Y - 10 and pos.Y <= abs.Y + size.Y + 10
end

local lastTouch = 0
UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if isPointInsideB(input.Position) then
            local now = tick()
            if now - lastTouch > 0.4 then
                lastTouch = now
                openPanel()
            end
        end
    end
end)

-- Drag support for B
local dragging, dragStart, startPos
touchBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = i.Position
        startPos = touchBar.Position
    end
end)
touchBar.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = i.Position - dragStart
        if math.abs(d.X) > 8 or math.abs(d.Y) > 8 then
            touchBar.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end
end)
touchBar.InputEnded:Connect(function()
    dragging = false
end)

-- ============================================================
--  AUTO OPEN FIRST TIME
-- ============================================================
touchBar.Visible = false
task.spawn(function()
    task.wait(0.5)
    openPanel()
end)

if notify then notify("IY Glass", "Ready! Type IY commands & tap RUN.") end
