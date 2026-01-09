local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local vim = game:GetService("VirtualInputManager")

-- ==========================================
-- 1. INTERFAZ DE KEY (INSERT KEY)
-- ==========================================
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "KeySystem"
keyGui.Parent = playerGui
keyGui.ResetOnSpawn = false

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 300, 0, 180)
keyFrame.Position = UDim2.new(0.5, -150, 0.5, -90)
keyFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
keyFrame.BorderSizePixel = 0
keyFrame.Active = true
keyFrame.Draggable = true
keyFrame.Parent = keyGui

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, 0, 0, 40)
keyTitle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
keyTitle.Text = "Insert Key"
keyTitle.TextColor3 = Color3.new(1, 1, 1)
keyTitle.Font = Enum.Font.SourceSansBold
keyTitle.TextSize = 20
keyTitle.Parent = keyFrame

local keyInput = Instance.new("TextBox")
keyInput.Size = UDim2.new(0, 240, 0, 40)
keyInput.Position = UDim2.new(0.5, -120, 0.45, -20)
keyInput.PlaceholderText = "insert..."
keyInput.Text = ""
keyInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
keyInput.TextColor3 = Color3.new(1, 1, 1)
keyInput.Parent = keyFrame

local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(0, 120, 0, 40)
verifyBtn.Position = UDim2.new(0.5, -60, 0.8, -20)
verifyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
verifyBtn.Text = "Verify"
verifyBtn.TextColor3 = Color3.new(1, 1, 1)
verifyBtn.Font = Enum.Font.SourceSansBold
verifyBtn.Parent = keyFrame

-- ==========================================
-- 2. FUNCIÓN PRINCIPAL DEL AUTOFARM
-- ==========================================
local function IniciarScriptPrincipal()
    local character = player.Character or player.CharacterAdded:Wait()
    local rootPart = character:WaitForChild("HumanoidRootPart")
    local running = false
    -- Posición fija -70, 5, 120 + 40 studs de altura = 45 en el eje Y
    local POSICION_FIJA = Vector3.new(-70, 45, 120)

    local farmGui = Instance.new("ScreenGui")
    farmGui.Name = "AutoFarmGui"
    farmGui.Parent = playerGui
    farmGui.ResetOnSpawn = false

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 250, 0, 150)
    mainFrame.Position = UDim2.new(0.5, -125, 0.5, -75)
    mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = farmGui

    local titleBar = Instance.new("TextLabel")
    titleBar.Size = UDim2.new(1, 0, 0, 30)
    titleBar.Text = "Baby Pursuers - AutoFarm"
    titleBar.TextColor3 = Color3.new(1, 1, 1)
    titleBar.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    titleBar.Parent = mainFrame

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 30, 0, 30)
    closeBtn.Position = UDim2.new(1, -30, 0, 0)
    closeBtn.Text = "X"
    closeBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Parent = mainFrame
    closeBtn.MouseButton1Click:Connect(function() running = false farmGui:Destroy() end)

    local actionButton = Instance.new("TextButton")
    actionButton.Size = UDim2.new(0, 160, 0, 45)
    actionButton.Position = UDim2.new(0.5, -80, 0.6, -20)
    actionButton.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    actionButton.Text = "ENABLE"
    actionButton.TextColor3 = Color3.new(1, 1, 1)
    actionButton.Font = Enum.Font.SourceSansBold
    actionButton.Parent = mainFrame

    local modelNames = {
        "Baby Avoider", "Baby Bling Pursuer", "Baby ClawsGuy", "Baby FriendnBro",
        "Baby HardestGame", "Baby MazeGuy", "Baby Meatwad", "Baby Mequot",
        "Baby Miso", "Baby Phantasm", "Baby Pursuer Female", "Baby SeeSaws",
        "Baby Stalker", "Baby Zombie", "Baby Zombie-1", "Baby Zombie-2"
    }

    local function simulateKeyPress(keyCode)
        vim:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.1)
        vim:SendKeyEvent(false, keyCode, false, game)
    end

    local function loop()
        while running do
            for _, name in ipairs(modelNames) do
                if not running then break end
                local model = workspace:FindFirstChild(name)
                
                if model and model:IsA("Model") and model.PrimaryPart then
                    -- 1. TP al centro del modelo
                    rootPart.CFrame = model.PrimaryPart.CFrame
                    task.wait(0.2)
                    
                    -- 2. Presionar Q
                    simulateKeyPress(Enum.KeyCode.Q)
                    task.wait(0.2)
                    
                    -- 3. TP a la posición fija (40 studs arriba de la base)
                    rootPart.CFrame = CFrame.new(POSICION_FIJA)
                    rootPart.Anchored = true
                    
                    -- 4. Esperar 0.3 segundos antes de la T
                    task.wait(0.3)
                    
                    -- 5. Presionar T
                    simulateKeyPress(Enum.KeyCode.T)
                    task.wait(0.2)
                    
                    rootPart.Anchored = false
                end
            end
            task.wait(0.2)
        end
    end

    actionButton.MouseButton1Click:Connect(function()
        running = not running
        actionButton.Text = running and "DISABLE" or "ENABLE"
        actionButton.BackgroundColor3 = running and Color3.fromRGB(150, 50, 50) or Color3.fromRGB(50, 150, 50)
        if running then task.spawn(loop) else rootPart.Anchored = false end
    end)
end

-- ==========================================
-- 3. LÓGICA DE VERIFICACIÓN DE KEY
-- ==========================================
verifyBtn.MouseButton1Click:Connect(function()
    if keyInput.Text == "Gnarpy" then
        keyGui:Destroy()
        IniciarScriptPrincipal()
    else
        keyInput.Text = ""
        keyInput.PlaceholderText = "Wrong Key! Try again"
    end
end)
