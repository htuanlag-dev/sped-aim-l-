-- HNTuan - ALL IN ONE (ESP Box + Skeleton + Auto Kill + Kéo Địch)
print("HNTuan - Loading...")

-- ===== TẠO GUI =====
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HNTuan_Menu"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

local attached = false

pcall(function()
    screenGui.Parent = game:GetService("CoreGui")
    if screenGui.Parent then attached = true end
end)

if not attached then
    pcall(function()
        screenGui.Parent = game:GetService("Players").LocalPlayer.PlayerGui
        if screenGui.Parent then attached = true end
    end)
end

if not attached and gethui then
    pcall(function()
        screenGui.Parent = gethui()
        if screenGui.Parent then attached = true end
    end)
end

if not attached then
    print("Khong the tao GUI!")
    return
end

print("GUI da tao!")

-- ===== BIẾN =====
local speedEnabled = false
local walkSpeed = 50
local fovEnabled = false
local fovValue = 100
local fovCircleEnabled = false
local fovCircleSize = 200
local espEnabled = false
local espBoxEnabled = false
local espSkeletonEnabled = false
local healthEnabled = false
local aimEnabled = false
local aimCircleEnabled = false
local aimMode = "Magic"
local brutalEnabled = false
local brutalDamage = 50
local flyEnabled = false
local flySpeed = 50
local autoKillEnabled = false
local pullEnabled = false
local pullDistance = 30
local fovCircle = nil
local isMinimized = false
local bodyVelocity = nil
local flyConnection = nil
local killConnection = nil
local pullConnection = nil

-- ===== FRAME CHÍNH =====
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 200, 0, 480)
main.Position = UDim2.new(0.5, -100, 0.5, -240)
main.BackgroundColor3 = Color3.fromRGB(10, 5, 25)
main.BackgroundTransparency = 0.1
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.ZIndex = 999
main.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(120, 60, 220)
stroke.Thickness = 1.5
stroke.Transparency = 0.3
stroke.Parent = main

-- ===== HEADER =====
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 28)
header.BackgroundColor3 = Color3.fromRGB(25, 12, 55)
header.BorderSizePixel = 0
header.ZIndex = 1000
header.Parent = main

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 8)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.6, 0, 1, 0)
title.Position = UDim2.new(0, 6, 0, 0)
title.BackgroundTransparency = 1
title.Text = "HNTuan Hub"
title.TextColor3 = Color3.fromRGB(220, 180, 255)
title.TextSize = 11
title.Font = Enum.Font.FredokaOne
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 1001
title.Parent = header

local playerCount = Instance.new("TextLabel")
playerCount.Size = UDim2.new(0.3, 0, 1, 0)
playerCount.Position = UDim2.new(0.7, 0, 0, 0)
playerCount.BackgroundTransparency = 1
playerCount.Text = "👥0"
playerCount.TextColor3 = Color3.fromRGB(100, 255, 100)
playerCount.TextSize = 9
playerCount.Font = Enum.Font.GothamBold
playerCount.TextXAlignment = Enum.TextXAlignment.Center
playerCount.ZIndex = 1001
playerCount.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 18, 0, 18)
minBtn.Position = UDim2.new(1, -44, 0.5, -9)
minBtn.BackgroundTransparency = 1
minBtn.Text = "─"
minBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
minBtn.TextSize = 11
minBtn.Font = Enum.Font.GothamBold
minBtn.ZIndex = 1001
minBtn.Parent = header

minBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        main:TweenSize(UDim2.new(0, 200, 0, 28), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        minBtn.Text = "□"
    else
        main:TweenSize(UDim2.new(0, 200, 0, 480), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        minBtn.Text = "─"
    end
end)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 18, 0, 18)
closeBtn.Position = UDim2.new(1, -22, 0.5, -9)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
closeBtn.TextSize = 10
closeBtn.Font = Enum.Font.GothamBold
closeBtn.ZIndex = 1001
closeBtn.Parent = header

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- ===== CONTENT =====
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -4, 1, -34)
content.Position = UDim2.new(0, 2, 0, 32)
content.BackgroundTransparency = 1
content.ScrollBarThickness = 2
content.ScrollBarImageColor3 = Color3.fromRGB(120, 60, 220)
content.CanvasSize = UDim2.new(0, 0, 0, 620)
content.ZIndex = 999
content.Parent = main

local function CreateToggle(text, y, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -4, 0, 22)
    btn.Position = UDim2.new(0, 2, 0, y)
    btn.BackgroundColor3 = color or Color3.fromRGB(40, 18, 85)
    btn.BackgroundTransparency = 0.2
    btn.Text = "▶ " .. text
    btn.TextColor3 = Color3.fromRGB(230, 210, 255)
    btn.TextSize = 9
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.ZIndex = 1002
    btn.Parent = content
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 3)
    btnCorner.Parent = btn
    
    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(0, 25, 1, 0)
    status.Position = UDim2.new(1, -30, 0, 0)
    status.BackgroundTransparency = 1
    status.Text = "OFF"
    status.TextColor3 = Color3.fromRGB(255, 100, 100)
    status.TextSize = 8
    status.Font = Enum.Font.GothamBold
    status.TextXAlignment = Enum.TextXAlignment.Right
    status.ZIndex = 1002
    status.Parent = btn
    
    local enabled = false
    
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            btn.Text = "■ " .. text
            btn.BackgroundColor3 = Color3.fromRGB(60, 30, 120)
            status.Text = "ON"
            status.TextColor3 = Color3.fromRGB(100, 255, 100)
        else
            btn.Text = "▶ " .. text
            btn.BackgroundColor3 = color or Color3.fromRGB(40, 18, 85)
            status.Text = "OFF"
            status.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
        callback(enabled)
    end)
    
    return btn, y + 26
end

local function CreateSlider(text, y, minVal, maxVal, defaultVal, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 24)
    frame.Position = UDim2.new(0, 0, 0, y)
    frame.BackgroundTransparency = 1
    frame.ZIndex = 1000
    frame.Parent = content
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.5, 0, 0, 12)
    label.Position = UDim2.new(0, 2, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. defaultVal
    label.TextColor3 = Color3.fromRGB(200, 180, 220)
    label.TextSize = 8
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 1001
    label.Parent = frame
    
    local valueDisplay = Instance.new("TextLabel")
    valueDisplay.Size = UDim2.new(0.3, 0, 0, 12)
    valueDisplay.Position = UDim2.new(0.7, 0, 0, 0)
    valueDisplay.BackgroundTransparency = 1
    valueDisplay.Text = tostring(defaultVal)
    valueDisplay.TextColor3 = Color3.fromRGB(150, 80, 255)
    valueDisplay.TextSize = 10
    valueDisplay.Font = Enum.Font.FredokaOne
    valueDisplay.TextXAlignment = Enum.TextXAlignment.Right
    valueDisplay.ZIndex = 1001
    valueDisplay.Parent = frame
    
    local minus = Instance.new("TextButton")
    minus.Size = UDim2.new(0, 18, 0, 16)
    minus.Position = UDim2.new(0, 2, 1, -18)
    minus.BackgroundColor3 = Color3.fromRGB(40, 18, 85)
    minus.BackgroundTransparency = 0.2
    minus.Text = "−"
    minus.TextColor3 = Color3.fromRGB(255, 255, 255)
    minus.TextSize = 11
    minus.Font = Enum.Font.GothamBold
    minus.BorderSizePixel = 0
    minus.ZIndex = 1002
    minus.Parent = frame
    
    local minusCorner = Instance.new("UICorner")
    minusCorner.CornerRadius = UDim.new(0, 3)
    minusCorner.Parent = minus
    
    local plus = Instance.new("TextButton")
    plus.Size = UDim2.new(0, 18, 0, 16)
    plus.Position = UDim2.new(1, -20, 1, -18)
    plus.BackgroundColor3 = Color3.fromRGB(40, 18, 85)
    plus.BackgroundTransparency = 0.2
    plus.Text = "+"
    plus.TextColor3 = Color3.fromRGB(255, 255, 255)
    plus.TextSize = 11
    plus.Font = Enum.Font.GothamBold
    plus.BorderSizePixel = 0
    plus.ZIndex = 1002
    plus.Parent = frame
    
    local plusCorner = Instance.new("UICorner")
    plusCorner.CornerRadius = UDim.new(0, 3)
    plusCorner.Parent = plus
    
    local currentVal = defaultVal
    
    local function UpdateSlider(value)
        currentVal = math.clamp(value, minVal, maxVal)
        label.Text = text .. ": " .. currentVal
        valueDisplay.Text = tostring(currentVal)
        callback(currentVal)
    end
    
    minus.MouseButton1Click:Connect(function() UpdateSlider(currentVal - 5) end)
    plus.MouseButton1Click:Connect(function() UpdateSlider(currentVal + 5) end)
    
    return frame, y + 28
end

local function CreateDropdown(text, y, options, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 24)
    frame.Position = UDim2.new(0, 0, 0, y)
    frame.BackgroundTransparency = 1
    frame.ZIndex = 1000
    frame.Parent = content
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.5, 0, 0, 12)
    label.Position = UDim2.new(0, 2, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. options[1]
    label.TextColor3 = Color3.fromRGB(200, 180, 220)
    label.TextSize = 8
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 1001
    label.Parent = frame
    
    local currentIndex = 1
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.4, 0, 0, 16)
    btn.Position = UDim2.new(0.6, 0, 0.5, -8)
    btn.BackgroundColor3 = Color3.fromRGB(40, 18, 85)
    btn.BackgroundTransparency = 0.2
    btn.Text = options[1]
    btn.TextColor3 = Color3.fromRGB(230, 210, 255)
    btn.TextSize = 9
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.ZIndex = 1002
    btn.Parent = frame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 3)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        currentIndex = currentIndex % #options + 1
        btn.Text = options[currentIndex]
        label.Text = text .. ": " .. options[currentIndex]
        callback(options[currentIndex])
    end)
    
    return frame, y + 28
end

-- ===== TẠO MENU =====
local y = 0

-- SPEED
local speedToggle, y = CreateToggle("⚡ Speed", y, Color3.fromRGB(40, 18, 85), function(val)
    speedEnabled = val
    if not val then
        local char = game:GetService("Players").LocalPlayer.Character
        if char then
            pcall(function()
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then humanoid.WalkSpeed = 16 end
            end)
        end
    end
end)

local speedSlider, y = CreateSlider("Spd", y, 1, 500, 50, function(val)
    walkSpeed = val
    if speedEnabled then
        local char = game:GetService("Players").LocalPlayer.Character
        if char then
            pcall(function()
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then humanoid.WalkSpeed = walkSpeed end
            end)
        end
    end
end)

-- FOV
local fovToggle, y = CreateToggle("👁 FOV", y, Color3.fromRGB(30, 50, 100), function(val)
    fovEnabled = val
    if val then
        pcall(function()
            local camera = workspace.CurrentCamera
            if camera then camera.FieldOfView = fovValue end
        end)
    else
        pcall(function()
            local camera = workspace.CurrentCamera
            if camera then camera.FieldOfView = 70 end
        end)
    end
end)

local fovSlider, y = CreateSlider("FOV", y, 10, 500, 100, function(val)
    fovValue = val
    if fovEnabled then
        pcall(function()
            local camera = workspace.CurrentCamera
            if camera then camera.FieldOfView = fovValue end
        end)
    end
    if fovCircle then
        local label = fovCircle:FindFirstChildOfClass("TextLabel")
        if label then label.Text = "FOV " .. fovValue .. "°" end
    end
end)

-- FOV CIRCLE
local circleToggle, y = CreateToggle("⭕ Circle", y, Color3.fromRGB(50, 30, 80), function(val)
    fovCircleEnabled = val
    if val then
        CreateFOVCircle()
    else
        if fovCircle then fovCircle:Destroy() fovCircle = nil end
    end
end)

local circleSlider, y = CreateSlider("Size", y, 80, 400, 200, function(val)
    fovCircleSize = val
    if fovCircleEnabled then
        CreateFOVCircle()
    end
end)

-- ESP
local espToggle, y = CreateToggle("👤 ESP", y, Color3.fromRGB(80, 30, 60), function(val)
    espEnabled = val
end)

local espBoxToggle, y = CreateToggle("📦 ESP Box", y, Color3.fromRGB(30, 60, 80), function(val)
    espBoxEnabled = val
end)

local espSkeletonToggle, y = CreateToggle("🦴 Skeleton", y, Color3.fromRGB(60, 40, 60), function(val)
    espSkeletonEnabled = val
end)

local healthToggle, y = CreateToggle("❤️ Máu", y, Color3.fromRGB(60, 40, 30), function(val)
    healthEnabled = val
end)

-- AIM
local aimToggle, y = CreateToggle("🎯 AIM", y, Color3.fromRGB(60, 40, 80), function(val)
    aimEnabled = val
end)

local aimDropdown, y = CreateDropdown("Mode", y, {"Normal", "Magic", "Silent"}, function(val)
    aimMode = val
end)

local aimCircleToggle, y = CreateToggle("🔄 Vòng", y, Color3.fromRGB(50, 40, 70), function(val)
    aimCircleEnabled = val
end)

-- FLY
local flyToggle, y = CreateToggle("🕊 Fly", y, Color3.fromRGB(30, 80, 120), function(val)
    flyEnabled = val
    if val then
        StartFly()
    else
        StopFly()
    end
end)

local flySlider, y = CreateSlider("Fly Spd", y, 10, 200, 50, function(val)
    flySpeed = val
    if flyEnabled then
        UpdateFlySpeed()
    end
end)

-- PULL
local pullToggle, y = CreateToggle("🔄 Kéo Địch", y, Color3.fromRGB(80, 50, 30), function(val)
    pullEnabled = val
    if val then
        StartPull()
    else
        StopPull()
    end
end)

local pullSlider, y = CreateSlider("Kéo", y, 10, 100, 30, function(val)
    pullDistance = val
end)

-- AUTO KILL
local autoKillToggle, y = CreateToggle("💀 Kill", y, Color3.fromRGB(120, 20, 30), function(val)
    autoKillEnabled = val
    if val then
        StartAutoKill()
    else
        StopAutoKill()
    end
end)

-- BRUTAL
local brutalToggle, y = CreateToggle("💀 Brutal", y, Color3.fromRGB(80, 20, 30), function(val)
    brutalEnabled = val
end)

local brutalSlider, y = CreateSlider("Dmg %", y, 10, 200, 50, function(val)
    brutalDamage = val
end)

content.CanvasSize = UDim2.new(0, 0, 0, y + 10)

-- ===== FOV CIRCLE =====
local function CreateFOVCircle()
    if fovCircle then fovCircle:Destroy() end
    if not fovCircleEnabled then return end
    
    fovCircle = Instance.new("Frame")
    fovCircle.Name = "HNTuan_FOVCircle"
    fovCircle.Size = UDim2.new(0, fovCircleSize, 0, fovCircleSize)
    fovCircle.Position = UDim2.new(0.5, -fovCircleSize/2, 0.5, -fovCircleSize/2)
    fovCircle.BackgroundTransparency = 1
    fovCircle.ZIndex = 99999
    fovCircle.Parent = screenGui
    
    local border = Instance.new("ImageLabel")
    border.Size = UDim2.new(1, 0, 1, 0)
    border.BackgroundTransparency = 1
    border.Image = "rbxassetid://10360809009"
    border.ImageColor3 = Color3.fromRGB(255, 0, 0)
    border.ImageTransparency = 0.3
    border.ZIndex = 99999
    border.Parent = fovCircle
    
    local circle = Instance.new("ImageLabel")
    circle.Size = UDim2.new(0.9, 0, 0.9, 0)
    circle.Position = UDim2.new(0.05, 0, 0.05, 0)
    circle.BackgroundTransparency = 1
    circle.Image = "rbxassetid://10360809009"
    circle.ImageColor3 = Color3.fromRGB(255, 50, 50)
    circle.ImageTransparency = 0.7
    circle.ZIndex = 99999
    circle.Parent = fovCircle
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 16)
    label.Position = UDim2.new(0, 0, 0.5, -8)
    label.BackgroundTransparency = 1
    label.Text = "FOV " .. fovValue .. "°"
    label.TextColor3 = Color3.fromRGB(255, 50, 50)
    label.TextSize = 10
    label.Font = Enum.Font.GothamBold
    label.TextStrokeTransparency = 0.3
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.ZIndex = 99999
    label.Parent = fovCircle
end

-- ===== FLY =====
local function StartFly()
    local char = game:GetService("Players").LocalPlayer.Character
    if not char then return end
    
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Name = "HNTuan_Fly"
    bodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.Parent = root
    
    flyConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not flyEnabled then return end
        if not bodyVelocity then return end
        if not bodyVelocity.Parent then return end
        
        local char = game:GetService("Players").LocalPlayer.Character
        if not char then return end
        
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        local moveDirection = Vector3.new(0, 0, 0)
        local input = game:GetService("UserInputService")
        
        if input:IsKeyDown(Enum.KeyCode.W) then
            moveDirection = moveDirection + root.CFrame.LookVector * flySpeed
        end
        if input:IsKeyDown(Enum.KeyCode.S) then
            moveDirection = moveDirection - root.CFrame.LookVector * flySpeed
        end
        if input:IsKeyDown(Enum.KeyCode.A) then
            moveDirection = moveDirection - root.CFrame.RightVector * flySpeed
        end
        if input:IsKeyDown(Enum.KeyCode.D) then
            moveDirection = moveDirection + root.CFrame.RightVector * flySpeed
        end
        if input:IsKeyDown(Enum.KeyCode.Space) then
            moveDirection = moveDirection + Vector3.new(0, flySpeed, 0)
        end
        if input:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveDirection = moveDirection - Vector3.new(0, flySpeed, 0)
        end
        
        bodyVelocity.Velocity = moveDirection
    end)
    
    local humanoid = char:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.PlatformStand = true
    end
    
    print("[HNTuan] Fly ON")
end

local function UpdateFlySpeed() end

local function StopFly()
    if bodyVelocity then
        bodyVelocity:Destroy()
        bodyVelocity = nil
    end
    
    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end
    
    local char = game:GetService("Players").LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.PlatformStand = false
        end
    end
    
    print("[HNTuan] Fly OFF")
end

-- ===== PULL =====
local function StartPull()
    print("[HNTuan] Kéo Địch ON")
    
    pullConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not pullEnabled then return end
        
        local localPlayer = game:GetService("Players").LocalPlayer
        local char = localPlayer.Character
        if not char then return end
        
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        local nearest = nil
        local nearestDist = math.huge
        
        for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
            if player ~= localPlayer and player.Character then
                local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
                if targetRoot then
                    local dist = (targetRoot.Position - root.Position).Magnitude
                    if dist < nearestDist and dist < pullDistance then
                        nearest = player
                        nearestDist = dist
                    end
                end
            end
        end
        
        if nearest and nearest.Character then
            local targetRoot = nearest.Character:FindFirstChild("HumanoidRootPart")
            if targetRoot then
                local pullPos = root.Position + (root.CFrame.LookVector * 5)
                targetRoot.CFrame = CFrame.new(pullPos)
            end
        end
    end)
end

local function StopPull()
    if pullConnection then
        pullConnection:Disconnect()
        pullConnection = nil
    end
    print("[HNTuan] Kéo Địch OFF")
end

-- ===== AUTO KILL =====
local function KillPlayer(player)
    if not player then return end
    if not player.Character then return end
    
    local humanoid = player.Character:FindFirstChild("Humanoid")
    if not humanoid then return end
    
    pcall(function()
        humanoid.Health = 0
        print("[HNTuan] Killed: " .. player.Name)
    end)
end

local function StartAutoKill()
    print("[HNTuan] Auto Kill ON")
    
    killConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not autoKillEnabled then return end
        
        local localPlayer = game:GetService("Players").LocalPlayer
        local char = localPlayer.Character
        if not char then return end
        
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        local nearest = nil
        local nearestDist = math.huge
        
        for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
            if player ~= localPlayer and player.Character then
                local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
                if targetRoot then
                    local dist = (targetRoot.Position - root.Position).Magnitude
                    if dist < nearestDist and dist < 100 then
                        nearest = player
                        nearestDist = dist
                    end
                end
            end
        end
        
        if nearest then
            KillPlayer(nearest)
        end
    end)
end

local function StopAutoKill()
    if killConnection then
        killConnection:Disconnect()
        killConnection = nil
    end
    print("[HNTuan] Auto Kill OFF")
end

-- ===== ESP =====
local function CreateESPBox(player)
    if not player or player == game:GetService("Players").LocalPlayer then return end
    if not player.Character then return end
    if not espEnabled then return end
    if not espBoxEnabled then return end
    
    local char = player.Character
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    local oldBox = root:FindFirstChild("HNTuan_ESP_Box")
    if oldBox then oldBox:Destroy() end
    
    -- Tạo box
    local box = Instance.new("SelectionBox")
    box.Name = "HNTuan_ESP_Box"
    box.Adornee = root
    box.Color3 = Color3.fromRGB(255, 255, 255)
    box.LineThickness = 0.05
    box.Transparency = 0.3
    box.ZIndex = 999
    box.Parent = root
    
    -- Màu theo team hoặc random
    pcall(function()
        if char:FindFirstChild("Humanoid") then
            local humanoid = char.Humanoid
            if humanoid.Health > 50 then
                box.Color3 = Color3.fromRGB(0, 255, 0)
            else
                box.Color3 = Color3.fromRGB(255, 0, 0)
            end
        end
    end)
end

local function CreateESPSkeleton(player)
    if not player or player == game:GetService("Players").LocalPlayer then return end
    if not player.Character then return end
    if not espEnabled then return end
    if not espSkeletonEnabled then return end
    
    local char = player.Character
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    local oldSkeleton = root:FindFirstChild("HNTuan_ESP_Skeleton")
    if oldSkeleton then oldSkeleton:Destroy() end
    
    -- Tạo skeleton (dùng Highlight để hiển thị khung xương)
    local skeleton = Instance.new("Highlight")
    skeleton.Name = "HNTuan_ESP_Skeleton"
    skeleton.Adornee = char
    skeleton.FillColor3 = Color3.fromRGB(255, 255, 255)
    skeleton.FillTransparency = 0.8
    skeleton.OutlineColor3 = Color3.fromRGB(255, 200, 100)
    skeleton.OutlineTransparency = 0.2
    skeleton.ZIndex = 999
    skeleton.Parent = char
    
    -- Tạo các điểm joints (sử dụng SphereHandleAdornment)
    local joints = {
        "Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg",
        "HumanoidRootPart"
    }
    
    for _, jointName in ipairs(joints) do
        local joint = char:FindFirstChild(jointName)
        if joint then
            local sphere = Instance.new("SphereHandleAdornment")
            sphere.Name = "HNTuan_Joint_" .. jointName
            sphere.Adornee = joint
            sphere.Color3 = Color3.fromRGB(255, 200, 100)
            sphere.Transparency = 0.3
            sphere.Radius = 0.5
            sphere.ZIndex = 999
            sphere.Parent = joint
        end
    end
end

local function CreateESP(player)
    if not player or player == game:GetService("Players").LocalPlayer then return end
    if not player.Character then return end
    if not espEnabled then return end
    
    local char = player.Character
    local head = char:FindFirstChild("Head")
    if not head then return end
    
    local oldESP = head:FindFirstChild("HNTuan_ESP_Pro")
    if oldESP then oldESP:Destroy() end
    
    local esp = Instance.new("BillboardGui")
    esp.Name = "HNTuan_ESP_Pro"
    esp.Size = UDim2.new(0, 130, 0, 55)
    esp.Adornee = head
    esp.AlwaysOnTop = true
    esp.ZIndex = 999
    esp.Parent = head
    
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0.4
    bg.BorderSizePixel = 0
    bg.ZIndex = 1000
    bg.Parent = esp
    
    local bgCorner = Instance.new("UICorner")
    bgCorner.CornerRadius = UDim.new(0, 3)
    bgCorner.Parent = bg
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 11)
    nameLabel.Position = UDim2.new(0, 0, 0, 2)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 8
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextStrokeTransparency = 0.3
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.TextXAlignment = Enum.TextXAlignment.Center
    nameLabel.ZIndex = 1001
    nameLabel.Parent = esp
    
    local healthBg = Instance.new("Frame")
    healthBg.Size = UDim2.new(1, -14, 0, 5)
    healthBg.Position = UDim2.new(0, 7, 0, 15)
    healthBg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    healthBg.BackgroundTransparency = 0.5
    healthBg.BorderSizePixel = 0
    healthBg.ZIndex = 1000
    healthBg.Parent = esp
    
    local healthBgCorner = Instance.new("UICorner")
    healthBgCorner.CornerRadius = UDim.new(0, 2)
    healthBgCorner.Parent = healthBg
    
    local healthFill = Instance.new("Frame")
    healthFill.Size = UDim2.new(1, 0, 1, 0)
    healthFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    healthFill.BorderSizePixel = 0
    healthFill.ZIndex = 1001
    healthFill.Parent = healthBg
    
    local healthFillCorner = Instance.new("UICorner")
    healthFillCorner.CornerRadius = UDim.new(0, 2)
    healthFillCorner.Parent = healthFill
    
    local healthText = Instance.new("TextLabel")
    healthText.Size = UDim2.new(1, 0, 0, 10)
    healthText.Position = UDim2.new(0, 0, 0, 22)
    healthText.BackgroundTransparency = 1
    healthText.Text = "100%"
    healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
    healthText.TextSize = 7
    healthText.Font = Enum.Font.Gotham
    healthText.TextStrokeTransparency = 0.3
    healthText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    healthText.TextXAlignment = Enum.TextXAlignment.Center
    healthText.ZIndex = 1001
    healthText.Parent = esp
    
    local distLabel = Instance.new("TextLabel")
    distLabel.Size = UDim2.new(1, 0, 0, 10)
    distLabel.Position = UDim2.new(0, 0, 0, 34)
    distLabel.BackgroundTransparency = 1
    distLabel.Text = "📏 0.0m"
    distLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    distLabel.TextSize = 7
    distLabel.Font = Enum.Font.Gotham
    distLabel.TextStrokeTransparency = 0.3
    distLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    distLabel.TextXAlignment = Enum.TextXAlignment.Center
    distLabel.ZIndex = 1001
    distLabel.Parent = esp
    
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1, 0, 0, 10)
    statusLabel.Position = UDim2.new(0, 0, 0, 45)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = "● Sống"
    statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    statusLabel.TextSize = 7
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.TextStrokeTransparency = 0.3
    statusLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    statusLabel.TextXAlignment = Enum.TextXAlignment.Center
    statusLabel.ZIndex = 1001
    statusLabel.Parent = esp
    
    if brutalEnabled then
        local brutalIcon = Instance.new("TextLabel")
        brutalIcon.Size = UDim2.new(0, 12, 0, 12)
        brutalIcon.Position = UDim2.new(1, -14, 0, 0)
        brutalIcon.BackgroundTransparency = 1
        brutalIcon.Text = "💀"
        brutalIcon.TextColor3 = Color3.fromRGB(255, 0, 0)
        brutalIcon.TextSize = 10
        brutalIcon.Font = Enum.Font.GothamBold
        brutalIcon.ZIndex = 1001
        brutalIcon.Parent = esp
    end
    
    esp:SetAttribute("HealthFill", healthFill)
    esp:SetAttribute("HealthText", healthText)
    esp:SetAttribute("DistLabel", distLabel)
    esp:SetAttribute("StatusLabel", statusLabel)
    esp:SetAttribute("HealthBg", healthBg)
end

local function UpdateESP()
    if not espEnabled then
        for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
            if player.Character then
                local head = player.Character:FindFirstChild("Head")
                if head then
                    local esp = head:FindFirstChild("HNTuan_ESP_Pro")
                    if esp then esp:Destroy() end
                end
                local root = player.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local box = root:FindFirstChild("HNTuan_ESP_Box")
                    if box then box:Destroy() end
                    local skeleton = root:FindFirstChild("HNTuan_ESP_Skeleton")
                    if skeleton then skeleton:Destroy() end
                end
            end
        end
        return
    end
    
    local localPlayer = game:GetService("Players").LocalPlayer
    local localChar = localPlayer.Character
    local rootPos = nil
    if localChar and localChar:FindFirstChild("HumanoidRootPart") then
        rootPos = localChar.HumanoidRootPart.Position
    end
    
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= localPlayer then
            CreateESP(player)
            CreateESPBox(player)
            CreateESPSkeleton(player)
        end
    end
    
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local head = player.Character:FindFirstChild("Head")
            if head then
                local esp = head:FindFirstChild("HNTuan_ESP_Pro")
                if esp then
                    local healthBg = esp:GetAttribute("HealthBg")
                    if healthBg then
                        healthBg.Visible = healthEnabled
                    end
                    local healthText = esp:GetAttribute("HealthText")
                    if healthText then
                        healthText.Visible = healthEnabled
                    end
                    
                    local humanoid = player.Character:FindFirstChild("Humanoid")
                    if humanoid then
                        local healthPercent = (humanoid.Health / humanoid.MaxHealth)
                        local healthValue = math.floor(healthPercent * 100)
                        
                        local healthFill = esp:GetAttribute("HealthFill")
                        if healthFill and healthEnabled then
                            healthFill.Size = UDim2.new(math.clamp(healthPercent, 0, 1), 0, 1, 0)
                            if healthPercent > 0.7 then
                                healthFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                            elseif healthPercent > 0.4 then
                                healthFill.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
                            else
                                healthFill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                            end
                        end
                        
                        if healthText and healthEnabled then
                            healthText.Text = healthValue .. "%"
                        end
                        
                        local statusLabel = esp:GetAttribute("StatusLabel")
                        if statusLabel then
                            if humanoid.Health > 0 then
                                statusLabel.Text = "● Sống"
                                statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                            else
                                statusLabel.Text = "● Chết"
                                statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                            end
                        end
                    end
                    
                    if rootPos then
                        local root = player.Character:FindFirstChild("HumanoidRootPart")
                        if root then
                            local dist = (root.Position - rootPos).Magnitude
                            local distLabel = esp:GetAttribute("DistLabel")
                            if distLabel then
                                if dist < 1000 then
                                    distLabel.Text = "📏 " .. string.format("%.1f", dist) .. "m"
                                else
                                    distLabel.Text = "📏 " .. string.format("%.0f", dist/1000) .. "km"
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

task.spawn(function()
    while true do
        UpdateESP()
        task.wait(0.3)
    end
end)

-- ===== AIM =====
local function GetTargetNearCenter()
    local localPlayer = game:GetService("Players").LocalPlayer
    local camera = workspace.CurrentCamera
    if not camera then return nil end
    
    local centerScreen = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    local closest = nil
    local closestDist = math.huge
    
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local screenPos, onScreen = camera:WorldToScreenPoint(root.Position)
                if onScreen then
                    local distFromCenter = (Vector2.new(screenPos.X, screenPos.Y) - centerScreen).Magnitude
                    if distFromCenter < 500 then
                        local dist = (root.Position - camera.CFrame.Position).Magnitude
                        if distFromCenter < closestDist and dist < 500 then
                            closest = player
                            closestDist = distFromCenter
                        end
                    end
                end
            end
        end
    end
    
    return closest
end

local function GetClosestPlayerNormal()
    local localPlayer = game:GetService("Players").LocalPlayer
    local camera = workspace.CurrentCamera
    if not camera then return nil end
    
    local closest = nil
    local closestDist = math.huge
    local mousePos = UserInputService:GetMouseLocation()
    local centerScreen = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local screenPos, onScreen = camera:WorldToScreenPoint(root.Position)
                if onScreen then
                    local distFromCenter = (Vector2.new(screenPos.X, screenPos.Y) - centerScreen).Magnitude
                    if distFromCenter < 500 then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                        if dist < closestDist and dist < 500 then
                            closest = player
                            closestDist = dist
                        end
                    end
                end
            end
        end
    end    
    return closest
end

local function GetClosestPlayerMagic()
    local localPlayer = game:GetService("Players").LocalPlayer
    local camera = workspace.CurrentCamera
    if not camera then return nil end
    
    local closest = nil
    local closestDist = math.huge
    local camPos = camera.CFrame.Position
    local camLook = camera.CFrame.LookVector
    local centerScreen = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local screenPos, onScreen = camera:WorldToScreenPoint(root.Position)
                if onScreen then
                    local distFromCenter = (Vector2.new(screenPos.X, screenPos.Y) - centerScreen).Magnitude
                    if distFromCenter < 500 then
                        local dir = (root.Position - camPos).Unit
                        local angle = math.acos(camLook:Dot(dir))
                        local dist = (root.Position - camPos).Magnitude
                        if angle < 0.5 and dist < 500 and dist < closestDist then
                            closest = player
                            closestDist = dist
                        end
                    end
                end
            end
        end
    end
    
    return closest
end

local function GetClosestPlayerSilent()
    local localPlayer = game:GetService("Players").LocalPlayer
    local camera = workspace.CurrentCamera
    if not camera then return nil end
    
    local closest = nil
    local closestDist = math.huge
    local mousePos = UserInputService:GetMouseLocation()
    local centerScreen = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local screenPos, onScreen = camera:WorldToScreenPoint(root.Position)
                if onScreen then
                    local distFromCenter = (Vector2.new(screenPos.X, screenPos.Y) - centerScreen).Magnitude
                    if distFromCenter < 500 then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                        if dist < closestDist and dist < 800 then
                            closest = player
                            closestDist = dist
                        end
                    end
                end
            end
        end
    end
    
    return closest
end

local function AimLock()
    if not aimEnabled then return end
    
    local target = nil
    
    if aimMode == "Normal" then
        target = GetClosestPlayerNormal()
    elseif aimMode == "Magic" then
        target = GetClosestPlayerMagic()
    elseif aimMode == "Silent" then
        target = GetClosestPlayerSilent()
    end
    
    if not target then
        target = GetTargetNearCenter()
    end
    
    if target and target.Character then
        local root = target.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local camera = workspace.CurrentCamera
            
            if aimMode == "Normal" or aimMode == "Silent" then
                local screenPos, onScreen = camera:WorldToScreenPoint(root.Position)
                if onScreen then
                    local mouse = game:GetService("Players").LocalPlayer:GetMouse()
                    if mouse then
                        mouse.Move(screenPos.X, screenPos.Y)
                    end
                end
            elseif aimMode == "Magic" then
                if camera then
                    camera.CFrame = CFrame.lookAt(camera.CFrame.Position, root.Position)
                end
            end
            
            if aimCircleEnabled then
                local indicator = root:FindFirstChild("HNTuan_AimIndicator")
                if not indicator then
                    indicator = Instance.new("BillboardGui")
                    indicator.Name = "HNTuan_AimIndicator"
                    indicator.Size = UDim2.new(0, 30, 0, 30)
                    indicator.Adornee = root
                    indicator.AlwaysOnTop = true
                    indicator.ZIndex = 999
                    indicator.Parent = root
                    
                    local frame = Instance.new("Frame")
                    frame.Size = UDim2.new(1, 0, 1, 0)
                    frame.BackgroundTransparency = 1
                    frame.ZIndex = 1000
                    frame.Parent = indicator
                    
                    local circle = Instance.new("ImageLabel")
                    circle.Size = UDim2.new(1, 0, 1, 0)
                    circle.BackgroundTransparency = 1
                    circle.Image = "rbxassetid://10360809009"
                    circle.ImageColor3 = Color3.fromRGB(255, 0, 0)
                    circle.ImageTransparency = 0.3
                    circle.ZIndex = 1000
                    circle.Parent = frame
                end
            end
        end
    end
    
    for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
        if player ~= game:GetService("Players").LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local indicator = root:FindFirstChild("HNTuan_AimIndicator")
                if indicator and player ~= target then
                    indicator:Destroy()
                end
            end
        end
    end
end

task.spawn(function()
    while true do
        if aimEnabled then
            AimLock()
        end
        task.wait(0.05)
    end
end)

-- ===== UPDATE PLAYER COUNT =====
task.spawn(function()
    while true do
        local count = #game:GetService("Players"):GetPlayers()
        playerCount.Text = "👥" .. count
        task.wait(1)
    end
end)

-- ===== BRUTAL =====
local function ApplyBrutal()
    if not brutalEnabled then return end
    
    pcall(function()
        local player = game:GetService("Players").LocalPlayer
        local char = player.Character
        if not char then return end
        
        for _, tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") then
                for _, child in ipairs(tool:GetDescendants()) do
                    if child:IsA("NumberValue") and string.lower(child.Name):find("damage") then
                        child.Value = child.Value * (1 + brutalDamage / 100)
                    end
                end
            end
        end
    end)
end

task.spawn(function()
    while true do
        if brutalEnabled then
            ApplyBrutal()
        end
        task.wait(0.5)
    end
end)

-- ===== RESPAWN =====
game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if speedEnabled then
        pcall(function()
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then humanoid.WalkSpeed = walkSpeed end
        end)
    end
    if flyEnabled then
        StartFly()
    end
end)

-- ===== KÉO THẢ =====
local dragging = false
local dragStart = nil
local startPos = nil
local UserInputService = game:GetService("UserInputService")

header.MouseButton1Down:Connect(function(x, y)
    if isMinimized then return end
    dragging = true
    dragStart = Vector2.new(x, y)
    startPos = main.Position
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("══════════════════════════════════════════════════════════════")
print("  HNTuan - ALL IN ONE (ESP Box + Skeleton)")
print("  - ⚡ Speed (+/-)")
print("  - 👁 FOV 500 (+/-)")
print("  - ⭕ FOV Circle")
print("  - 👤 ESP + Máu")
print("  - 📦 ESP Box: Khung bao quanh người chơi")
print("  - 🦴 Skeleton: Khung xương người chơi")
print("  - 🎯 Auto AIM vào mục tiêu gần tâm nhất")
print("  - 🕊 Fly Free: WASD + Space(Lên) + Shift(Xuống)")
print("  - 🔄 Kéo Địch: Kéo địch lại gần")
print("  - 💀 Auto Kill: Tự động kill người gần nhất")
print("  - 💀 Brutal + Dmg %")
print("  - GUI nhỏ gọn")
print("══════════════════════════════════════════════════════════════")
