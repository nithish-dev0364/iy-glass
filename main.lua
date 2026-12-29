--[[
    INFINITE YIELD — GLASS MOBILE EDITION (Single Script)
    loadstring(game:HttpGet("https://raw.githubusercontent.com/nithish-dev0364/iy-glass/main/main.lua"))()
]]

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
--  PART 2: GLASS OVERLAY + TOUCH BAR + EXTRA BUTTONS
-- ============================================================
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TeleportService  = game:GetService("TeleportService")
local HttpService      = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local CoreGui          = game:GetService("CoreGui")

local LP = Players.LocalPlayer

-- ---------- Theme ----------
local GLASS_BG       = Color3.fromRGB(22, 22, 28)
local GLASS_BG_T     = 0.22
local GLASS_STROKE   = Color3.fromRGB(255, 255, 255)
local GLASS_STROKE_T = 0.78
local ACCENT_ON      = Color3.fromRGB(46, 204, 113)
local ACCENT_OFF     = Color3.fromRGB(110, 110, 122)
local TEXT_COL       = Color3.fromRGB(245, 245, 250)
local SUB_BG         = Color3.fromRGB(40, 40, 48)
local SUB_BG_T       = 0.35

-- ---------- Helpers ----------
local function makeGlass(parent, size, pos, radius)
    local f = Instance.new("Frame")
    f.Parent = parent
    f.Size = size
    f.Position = pos
    f.BackgroundColor3 = GLASS_BG
    f.BackgroundTransparency = GLASS_BG_T
    f.BorderSizePixel = 0
    f.ZIndex = 20
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 18)
    c.Parent = f
    local s = Instance.new("UIStroke")
    s.Color = GLASS_STROKE
    s.Transparency = GLASS_STROKE_T
    s.Thickness = 1
    s.Parent = f
    return f
end

local function makeBtn(parent, text, size, onClick)
    local b = Instance.new("TextButton")
    b.Parent = parent
    b.Size = size
    b.BackgroundColor3 = ACCENT_OFF
    b.BackgroundTransparency = 0.15
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = TEXT_COL
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 13
    b.AutoButtonColor = true
    b.ZIndex = 22
    b.Active = true
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 14)
    c.Parent = b
    local s = Instance.new("UIStroke")
    s.Color = GLASS_STROKE
    s.Transparency = 0.85
    s.Thickness = 1
    s.Parent = b
    b.MouseButton1Click:Connect(onClick)
    return b
end

local function setToggle(btn, state)
    btn.BackgroundColor3 = state and ACCENT_ON or ACCENT_OFF
end

-- ============================================================
--  ScreenGui
-- ============================================================
local sg = Instance.new("ScreenGui")
sg.Name = "IY_GlassOverlay"
sg.ResetOnSpawn = false
sg.DisplayOrder = 2147483647
sg.IgnoreGuiInset = true
pcall(function()
    if gethui then sg.Parent = gethui() else sg.Parent = CoreGui end
end)

-- ============================================================
--  1) FLOATING TOUCH BAR ("A") — TextButton (Best touch support!)
-- ============================================================
local touchBar = Instance.new("TextButton")
touchBar.Name = "GlassAButton"
touchBar.Parent = sg
touchBar.Size = UDim2.new(0, 64, 0, 64)
touchBar.Position = UDim2.new(1, -84, 0.35, -32)
touchBar.BackgroundColor3 = GLASS_BG
touchBar.BackgroundTransparency = GLASS_BG_T
touchBar.BorderSizePixel = 0
touchBar.Text = "A"
touchBar.TextColor3 = TEXT_COL
touchBar.Font = Enum.Font.GothamBold
touchBar.TextSize = 26
touchBar.AutoButtonColor = true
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

local openPanel
local barDragging = false
local barMoved = false
local barStart, barStartPos

touchBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        barDragging = true
        barMoved = false
        barStart = i.Position
        barStartPos = touchBar.Position
    end
end)

touchBar.InputChanged:Connect(function(i)
    if not barDragging then return end
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - barStart
        if math.abs(d.X) > 8 or math.abs(d.Y) > 8 then
            barMoved = true
        end
        if barMoved then
            touchBar.Position = UDim2.new(
                barStartPos.X.Scale, barStartPos.X.Offset + d.X,
                barStartPos.Y.Scale, barStartPos.Y.Offset + d.Y
            )
        end
    end
end)

touchBar.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        if barDragging and not barMoved then
            if openPanel then openPanel() end
        end
        barDragging = false
    end
end)

-- Backup: TextButton click also fires open
touchBar.MouseButton1Click:Connect(function()
    if openPanel then openPanel() end
end)

-- ============================================================
--  2) FULL GLASS PANEL
-- ============================================================
local panel = makeGlass(sg, UDim2.new(0, 330, 0, 560), UDim2.new(0.5, -165, 0.5, -280), 22)
panel.Visible = false
panel.Active = true
panel.ZIndex = 30

local panelTitle = Instance.new("TextLabel")
panelTitle.Parent = panel
panelTitle.Size = UDim2.new(1, -50, 0, 34)
panelTitle.Position = UDim2.new(0, 12, 0, 6)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "Infinite Yield • Glass"
panelTitle.TextColor3 = TEXT_COL
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 16
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.ZIndex = 32

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = panel
closeBtn.Size = UDim2.new(0, 34, 0, 30)
closeBtn.Position = UDim2.new(1, -42, 0, 6)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = TEXT_COL
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.ZIndex = 35
closeBtn.Active = true
closeBtn.MouseButton1Click:Connect(function()
    panel.Visible = false
    touchBar.Visible = true
end)

-- Command bar
local cmdBox = Instance.new("TextBox")
cmdBox.Parent = panel
cmdBox.Size = UDim2.new(1, -24, 0, 38)
cmdBox.Position = UDim2.new(0, 12, 0, 44)
cmdBox.BackgroundColor3 = SUB_BG
cmdBox.BackgroundTransparency = SUB_BG_T
cmdBox.BorderSizePixel = 0
cmdBox.PlaceholderText = "Command Bar (tap to type...)"
cmdBox.PlaceholderColor3 = Color3.fromRGB(180, 180, 190)
cmdBox.Text = ""
cmdBox.TextColor3 = TEXT_COL
cmdBox.Font = Enum.Font.Gotham
cmdBox.TextSize = 14
cmdBox.ClearTextOnFocus = false
cmdBox.ZIndex = 32
cmdBox.Active = true
local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 12); cc.Parent = cmdBox
local cs = Instance.new("UIStroke"); cs.Color = GLASS_STROKE; cs.Transparency = 0.85; cs.Parent = cmdBox

cmdBox.FocusLost:Connect(function(enter)
    if enter and cmdBox.Text ~= "" then
        if execCmd then pcall(execCmd, cmdBox.Text) end
        cmdBox.Text = ""
    end
end)

-- Feature buttons grid
local grid = Instance.new("Frame")
grid.Parent = panel
grid.Position = UDim2.new(0, 12, 0, 92)
grid.Size = UDim2.new(1, -24, 0, 300)
grid.BackgroundTransparency = 1
grid.ZIndex = 31

local gridLayout = Instance.new("UIGridLayout")
gridLayout.Parent = grid
gridLayout.CellSize = UDim2.new(0, 96, 0, 44)
gridLayout.CellPadding = UDim2.new(0, 8, 0, 8)
gridLayout.SortOrder = Enum.SortOrder.LayoutOrder

local state = { fly = false, noclip = false, hitboxOn = false, hitboxSize = 1000 }
local flyBV, flyBG, flyConn, noclipConn

-- FLY
local flyBtn = makeBtn(grid, "Fly: OFF", UDim2.new(0, 96, 0, 44), function()
    state.fly = not state.fly
    setToggle(flyBtn, state.fly)
    flyBtn.Text = "Fly: " .. (state.fly and "ON" or "OFF")
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if state.fly then
        if hrp then
            flyBV = Instance.new("BodyVelocity")
            flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            flyBV.Velocity = Vector3.zero
            flyBV.Parent = hrp
            flyBG = Instance.new("BodyGyro")
            flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
            flyBG.P = 1e4
            flyBG.Parent = hrp
        end
        flyConn = RunService.RenderStepped:Connect(function()
            local c = LP.Character; local r = c and c:FindFirstChild("HumanoidRootPart")
            if not r or not flyBV then return end
            local move = Vector3.zero
            local humanoid = c:FindFirstChildOfClass("Humanoid")
            if humanoid then move = humanoid.MoveDirection * 60 end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 50, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 50, 0) end
            flyBV.Velocity = move
        end)
    else
        if flyConn then flyConn:Disconnect(); flyConn = nil end
        if flyBV then flyBV:Destroy(); flyBV = nil end
        if flyBG then flyBG:Destroy(); flyBG = nil end
    end
end)

-- NOCLIP
local noclipBtn = makeBtn(grid, "Noclip: OFF", UDim2.new(0, 96, 0, 44), function()
    state.noclip = not state.noclip
    setToggle(noclipBtn, state.noclip)
    noclipBtn.Text = "Noclip: " .. (state.noclip and "ON" or "OFF")
    if state.noclip then
        noclipConn = RunService.Stepped:Connect(function()
            local c = LP.Character
            if c then
                for _, p in ipairs(c:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
    end
end)

-- RESET
makeBtn(grid, "Reset", UDim2.new(0, 96, 0, 44), function()
    local c = LP.Character
    if c then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then h.Health = 0 end
    end
end)

-- SERVER HOP
makeBtn(grid, "Server Hop", UDim2.new(0, 96, 0, 44), function()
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

-- TP TOOL
makeBtn(grid, "TP Tool", UDim2.new(0, 96, 0, 44), function()
    if execCmd then pcall(execCmd, "tptool") end
end)

-- ============================================================
--  HITBOX SYSTEM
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

-- Player list (alphabetical)
local playerListFrame = Instance.new("ScrollingFrame")
playerListFrame.Parent = panel
playerListFrame.Position = UDim2.new(0, 12, 0, 400)
playerListFrame.Size = UDim2.new(1, -24, 0, 100)
playerListFrame.BackgroundColor3 = SUB_BG
playerListFrame.BackgroundTransparency = SUB_BG_T
playerListFrame.BorderSizePixel = 0
playerListFrame.ScrollBarThickness = 6
playerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
playerListFrame.ZIndex = 31
local plc = Instance.new("UICorner"); plc.CornerRadius = UDim.new(0, 12); plc.Parent = playerListFrame
local plLayout = Instance.new("UIListLayout"); plLayout.Parent = playerListFrame
plLayout.SortOrder = Enum.SortOrder.Name
plLayout.Padding = UDim.new(0, 4)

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
        b.Size = UDim2.new(1, -8, 0, 26)
        b.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
        b.BackgroundTransparency = 0.25
        b.BorderSizePixel = 0
        b.Text = p.Name
        b.TextColor3 = TEXT_COL
        b.Font = Enum.Font.Gotham
        b.TextSize = 13
        b.ZIndex = 32
        b.Active = true
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = b

        b.MouseButton1Click:Connect(function()
            selectedPlayer = p
            for _, ch in ipairs(playerListFrame:GetChildren()) do
                if ch:IsA("TextButton") then
                    ch.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
                end
            end
            b.BackgroundColor3 = Color3.fromRGB(80, 120, 200)
        end)
    end
    playerListFrame.CanvasSize = UDim2.new(0, 0, 0, #names * 30 + 8)
end

refreshPlayerList()
Players.PlayerAdded:Connect(refreshPlayerList)
Players.PlayerRemoving:Connect(function(p)
    removeHitbox(p.Name)
    task.wait(0.2)
    refreshPlayerList()
end)

-- Hitbox controls
local sizeRow = Instance.new("Frame")
sizeRow.Parent = panel
sizeRow.Position = UDim2.new(0, 12, 0, 508)
sizeRow.Size = UDim2.new(1, -24, 0, 40)
sizeRow.BackgroundTransparency = 1
sizeRow.ZIndex = 31
local sizeLayout = Instance.new("UIListLayout")
sizeLayout.Parent = sizeRow
sizeLayout.FillDirection = Enum.FillDirection.Horizontal
sizeLayout.Padding = UDim.new(0, 6)
sizeLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function makeSmallBtn(text, cb)
    local b = Instance.new("TextButton")
    b.Parent = sizeRow
    b.Size = UDim2.new(0, 70, 0, 36)
    b.BackgroundColor3 = ACCENT_OFF
    b.BackgroundTransparency = 0.15
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = TEXT_COL
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 12
    b.ZIndex = 32
    b.Active = true
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 10); c.Parent = b
    b.MouseButton1Click:Connect(cb)
    return b
end

local size1000Btn = makeSmallBtn("Size 1000", function()
    state.hitboxSize = 1000
    size1000Btn.BackgroundColor3 = ACCENT_ON
    size2000Btn.BackgroundColor3 = ACCENT_OFF
end)
size1000Btn.BackgroundColor3 = ACCENT_ON

local size2000Btn = makeSmallBtn("Size 2000", function()
    state.hitboxSize = 2000
    size2000Btn.BackgroundColor3 = ACCENT_ON
    size1000Btn.BackgroundColor3 = ACCENT_OFF
end)

local applyBtn = makeSmallBtn("Apply", function()
    if not selectedPlayer then return end
    state.hitboxOn = true
    applyBtn.BackgroundColor3 = ACCENT_ON
    applyHitbox(selectedPlayer)
end)

local cancelBtn = makeSmallBtn("Cancel", function()
    state.hitboxOn = false
    applyBtn.BackgroundColor3 = ACCENT_OFF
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
--  OPEN PANEL FUNCTION
-- ============================================================
openPanel = function()
    panel.Visible = true
    panel.ZIndex = 30
    touchBar.Visible = false
    refreshPlayerList()
end

-- ============================================================
--  MINIMIZE (tap empty panel background)
-- ============================================================
panel.InputBegan:Connect(function(i)
    if (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1)
        and i.Target == panel then
        panel.Visible = false
        touchBar.Visible = true
    end
end)

-- ============================================================
--  AUTO OPEN FIRST TIME + SHOW "A" BAR AFTER CLOSE
-- ============================================================
touchBar.Visible = false
task.spawn(function()
    task.wait(0.5)
    openPanel()  -- First time auto open!
end)

if notify then notify("IY Glass", "Opened! Close & tap 'A' to reopen.") end
