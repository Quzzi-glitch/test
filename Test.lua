-- Roblox Mobile Script: Teleport to Mob + Noclip + Speed + Jump
-- Вставьте это как LocalScript в StarterPlayer > StarterPlayerScripts

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- Настройки
local noclipEnabled = false
local currentSpeed = 16
local currentJump = 50
local connection = nil

-- Создаём GUI (удобно для мобильных)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MobileControlGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 420)
mainFrame.Position = UDim2.new(0, 20, 0.5, -210)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
title.Text = "Mobile Hack Menu"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Noclip
local noclipBtn = Instance.new("TextButton")
noclipBtn.Size = UDim2.new(0.9, 0, 0, 50)
noclipBtn.Position = UDim2.new(0.05, 0, 0, 60)
noclipBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
noclipBtn.Text = "Noclip: OFF"
noclipBtn.TextColor3 = Color3.new(1,1,1)
noclipBtn.TextScaled = true
noclipBtn.Font = Enum.Font.GothamSemibold
noclipBtn.Parent = mainFrame

-- Speed
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.9, 0, 0, 30)
speedLabel.Position = UDim2.new(0.05, 0, 0, 120)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Скорость: 16"
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.TextScaled = true
speedLabel.Parent = mainFrame

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0.9, 0, 0, 40)
speedBox.Position = UDim2.new(0.05, 0, 0, 150)
speedBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
speedBox.Text = "16"
speedBox.TextColor3 = Color3.new(1,1,1)
speedBox.TextScaled = true
speedBox.Parent = mainFrame

-- Jump
local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(0.9, 0, 0, 30)
jumpLabel.Position = UDim2.new(0.05, 0, 0, 200)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "Прыжок: 50"
jumpLabel.TextColor3 = Color3.new(1,1,1)
jumpLabel.TextScaled = true
jumpLabel.Parent = mainFrame

local jumpBox = Instance.new("TextBox")
jumpBox.Size = UDim2.new(0.9, 0, 0, 40)
jumpBox.Position = UDim2.new(0.05, 0, 0, 230)
jumpBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
jumpBox.Text = "50"
jumpBox.TextColor3 = Color3.new(1,1,1)
jumpBox.TextScaled = true
jumpBox.Parent = mainFrame

-- Teleport
local tpLabel = Instance.new("TextLabel")
tpLabel.Size = UDim2.new(0.9, 0, 0, 30)
tpLabel.Position = UDim2.new(0.05, 0, 0, 280)
tpLabel.BackgroundTransparency = 1
tpLabel.Text = "Имя моба/игрока:"
tpLabel.TextColor3 = Color3.new(1,1,1)
tpLabel.TextScaled = true
tpLabel.Parent = mainFrame

local tpBox = Instance.new("TextBox")
tpBox.Size = UDim2.new(0.9, 0, 0, 40)
tpBox.Position = UDim2.new(0.05, 0, 0, 310)
tpBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
tpBox.Text = ""
tpBox.PlaceholderText = "Введите имя..."
tpBox.TextColor3 = Color3.new(1,1,1)
tpBox.TextScaled = true
tpBox.Parent = mainFrame

local tpBtn = Instance.new("TextButton")
tpBtn.Size = UDim2.new(0.9, 0, 0, 50)
tpBtn.Position = UDim2.new(0.05, 0, 0, 360)
tpBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
tpBtn.Text = "Телепортироваться"
tpBtn.TextColor3 = Color3.new(1,1,1)
tpBtn.TextScaled = true
tpBtn.Font = Enum.Font.GothamBold
tpBtn.Parent = mainFrame

-- Функции
local function updateCharacter()
    if player.Character then
        character = player.Character
        humanoid = character:FindFirstChild("Humanoid")
        root = character:FindFirstChild("HumanoidRootPart")
    end
end

player.CharacterAdded:Connect(updateCharacter)

-- Noclip
local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    if noclipEnabled then
        noclipBtn.Text = "Noclip: ON"
        noclipBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        
        connection = RunService.Stepped:Connect(function()
            if not character or not character:FindFirstChild("HumanoidRootPart") then return end
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end)
    else
        noclipBtn.Text = "Noclip: OFF"
        noclipBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        if connection then
            connection:Disconnect()
            connection = nil
        end
        -- Восстанавливаем коллизию
        if character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") and part.Name \~= "HumanoidRootPart" then
                    part.CanCollide = true
                end
            end
        end
    end
end

noclipBtn.MouseButton1Click:Connect(toggleNoclip)

-- Применение скорости и прыжка
local function applySettings()
    if humanoid then
        humanoid.WalkSpeed = currentSpeed
        humanoid.JumpPower = currentJump
    end
end

speedBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local num = tonumber(speedBox.Text)
        if num then
            currentSpeed = num
            speedLabel.Text = "Скорость: " .. num
            applySettings()
        end
    end
end)

jumpBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local num = tonumber(jumpBox.Text)
        if num then
            currentJump = num
            jumpLabel.Text = "Прыжок: " .. num
            applySettings()
        end
    end
end)

-- Телепорт к мобу/игроку по имени
tpBtn.MouseButton1Click:Connect(function()
    local targetName = tpBox.Text:lower():gsub("%s+", "")
    if targetName == "" then return end
    
    updateCharacter()
    if not root then return end
    
    -- Ищем среди игроков
    for _, plr in pairs(Players:GetPlayers()) do
        if plr \~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            if plr.Name:lower():find(targetName) or (plr.Character:FindFirstChild("Head") and plr.Character.Head:FindFirstChild("Nametag") == nil) then
                root.CFrame = plr.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                return
            end
        end
    end
    
    -- Ищем мобов/NPC в Workspace
    local found = false
    for _, model in pairs(workspace:GetDescendants()) do
        if model:IsA("Model") and model:FindFirstChild("Humanoid") and model:FindFirstChild("HumanoidRootPart") then
            if model.Name:lower():find(targetName) then
                root.CFrame = model.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0)
                found = true
                break
            end
        end
    end
    
    if not found then
        -- Простое уведомление
        local notif = Instance.new("TextLabel")
        notif.Size = UDim2.new(0, 200, 0, 50)
        notif.Position = UDim2.new(0.5, -100, 0.8, 0)
        notif.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        notif.Text = "Цель не найдена!"
        notif.TextColor3 = Color3.new(1,1,1)
        notif.Parent = screenGui
        game.Debris:AddItem(notif, 2)
    end
end)

-- Авто-обновление настроек
RunService.Heartbeat:Connect(function()
    if humanoid then
        humanoid.WalkSpeed = currentSpeed
        humanoid.JumpPower = currentJump
    end
end)

-- Инициализация
wait(1)
applySettings()

print("Mobile Hack Menu загружен! Перетаскивайте окно.")
