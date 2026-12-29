-- ============================================================
--  LOCATE SYSTEM (ANIMATED RED ARROW + LIVE HEALTH BAR)
-- ============================================================
local locatedConns = {}

local function clearAllLocate()
    for _, conn in ipairs(locatedConns) do
        pcall(function() conn:Disconnect() end)
    end
    locatedConns = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        pcall(function()
            if plr.Character then
                local old = plr.Character:FindFirstChild("Elite_Locate")
                if old then old:Destroy() end
            end
        end)
    end
end

local function attachLocateUI(plr)
    pcall(function()
        local char = plr.Character
        if not char then return end
        local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
        local hum  = char:FindFirstChildOfClass("Humanoid")
        if not head or not hum then return end

        local old = char:FindFirstChild("Elite_Locate")
        if old then old:Destroy() end

        local bb = Instance.new("BillboardGui")
        bb.Name = "Elite_Locate"
        bb.Adornee = head
        bb.Size = UDim2.new(0, 120, 0, 66)
        bb.StudsOffset = Vector3.new(0, 4.2, 0)
        bb.AlwaysOnTop = true -- Visible anywhere through walls!
        bb.Parent = char

        -- Player Name
        local nameLbl = Instance.new("TextLabel")
        nameLbl.Parent = bb
        nameLbl.Size = UDim2.new(1, 0, 0, 16)
        nameLbl.Position = UDim2.new(0, 0, 0, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = plr.DisplayName
        nameLbl.TextColor3 = Color3.fromRGB(255, 60, 75)
        nameLbl.TextStrokeTransparency = 0.2
        nameLbl.Font = Enum.Font.GothamBlack
        nameLbl.TextSize = 12

        -- Health Bar Background
        local hpBg = Instance.new("Frame")
        hpBg.Parent = bb
        hpBg.Size = UDim2.new(0.88, 0, 0, 12)
        hpBg.Position = UDim2.new(0.06, 0, 0, 18)
        hpBg.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
        hpBg.BackgroundTransparency = 0.2
        hpBg.BorderSizePixel = 0
        Instance.new("UICorner", hpBg).CornerRadius = UDim.new(1, 0)
        local hpStroke = Instance.new("UIStroke", hpBg)
        hpStroke.Color = Color3.fromRGB(255, 50, 65)
        hpStroke.Thickness = 1

        -- Health Bar Fill
        local hpFill = Instance.new("Frame")
        hpFill.Parent = hpBg
        hpFill.Size = UDim2.new(1, 0, 1, 0)
        hpFill.BackgroundColor3 = Color3.fromRGB(46, 229, 130)
        hpFill.BorderSizePixel = 0
        Instance.new("UICorner", hpFill).CornerRadius = UDim.new(1, 0)

        -- HP Text (ex: 100 / 100)
        local hpTxt = Instance.new("TextLabel")
        hpTxt.Parent = hpBg
        hpTxt.Size = UDim2.new(1, 0, 1, 0)
        hpTxt.BackgroundTransparency = 1
        hpTxt.TextColor3 = Color3.fromRGB(255, 255, 255)
        hpTxt.TextStrokeTransparency = 0.35
        hpTxt.Font = Enum.Font.GothamBold
        hpTxt.TextSize = 9
        hpTxt.ZIndex = 3

        local function updateHP()
            local hp = math.max(0, math.floor(hum.Health + 0.5))
            local maxHp = math.max(1, math.floor(hum.MaxHealth + 0.5))
            local pct = math.clamp(hp / maxHp, 0, 1)
            hpFill.Size = UDim2.new(pct, 0, 1, 0)
            hpTxt.Text = hp .. " / " .. maxHp
            if pct > 0.5 then
                hpFill.BackgroundColor3 = Color3.fromRGB(46, 229, 130) -- Green
            elseif pct > 0.25 then
                hpFill.BackgroundColor3 = Color3.fromRGB(250, 204, 21) -- Yellow
            else
                hpFill.BackgroundColor3 = Color3.fromRGB(255, 45, 65)  -- Red
            end
        end
        updateHP()
        table.insert(locatedConns, hum.HealthChanged:Connect(updateHP))

        -- Cute Bouncing Red Arrow (▼)
        local arrow = Instance.new("TextLabel")
        arrow.Parent = bb
        arrow.Size = UDim2.new(1, 0, 0, 24)
        arrow.Position = UDim2.new(0, 0, 0, 32)
        arrow.BackgroundTransparency = 1
        arrow.Text = "▼"
        arrow.TextColor3 = Color3.fromRGB(255, 40, 55)
        arrow.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
        arrow.TextStrokeTransparency = 0.5
        arrow.Font = Enum.Font.GothamBlack
        arrow.TextSize = 22

        -- Smooth Cute Up-Down Bounce Animation
        local bounceTween = TweenService:Create(
            arrow,
            TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            { Position = UDim2.new(0, 0, 0, 42) }
        )
        bounceTween:Play()
    end)
end

local function applyLocate(targetQuery)
    targetQuery = tostring(targetQuery or "all"):lower()
    local targets = {}
    if targetQuery == "all" or targetQuery == "others" then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then table.insert(targets, p) end
        end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and (p.Name:lower():sub(1, #targetQuery) == targetQuery or p.DisplayName:lower():sub(1, #targetQuery) == targetQuery) then
                table.insert(targets, p)
            end
        end
    end

    for _, plr in ipairs(targets) do
        attachLocateUI(plr)
        -- Re-attach automatically if they respawn
        local c = plr.CharacterAdded:Connect(function()
            task.wait(0.6)
            attachLocateUI(plr)
        end)
        table.insert(locatedConns, c)
    end
end
