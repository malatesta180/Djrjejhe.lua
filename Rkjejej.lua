-- Configuración ultra turbo
local Loops = 1000     -- Toques por drop (muy alto)
local WaitTime = 0.01  -- Espera mínima para no saturar FPS

if not shared.booster then shared.booster = false end

-- Función para obtener tu tycoon
local function getTycoon()
    local player = game.Players.LocalPlayer
    for _, tycoon in next, workspace.Tycoons:GetChildren() do
        if tycoon.Name:match(player.Name) then
            return tycoon
        end
    end
    return false
end

-- Función para obtener todos los upgraders comprados
local function getUpgraders(tycoon)
    local found = {}
    if tycoon:FindFirstChild("Bought") then
        for _, upgrader in next, tycoon.Bought:GetChildren() do
            if upgrader.Name:match("Upgrader") then
                table.insert(found, upgrader)
            end
        end
    end
    return found
end

-- Esperar a que tu tycoon cargue
local tycoon = nil
repeat
    tycoon = getTycoon()
    task.wait(1)
until tycoon

-- Esperar a que PlayerGui cargue
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Crear menú
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BoosterGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 150, 0, 80)
frame.Position = UDim2.new(0, 20, 0, 20)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 130, 0, 30)
toggleButton.Position = UDim2.new(0, 10, 0, 10)
toggleButton.Text = "Activar Booster"
toggleButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
toggleButton.TextColor3 = Color3.new(1,1,1)
toggleButton.Parent = frame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0, 130, 0, 30)
statusLabel.Position = UDim2.new(0, 10, 0, 45)
statusLabel.Text = "Estado: Desactivado"
statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
statusLabel.TextColor3 = Color3.new(1,1,1)
statusLabel.Parent = frame

-- Activar/desactivar booster
toggleButton.MouseButton1Click:Connect(function()
    shared.booster = not shared.booster
    if shared.booster then
        toggleButton.Text = "Desactivar Booster"
        statusLabel.Text = "Estado: Activado"
    else
        toggleButton.Text = "Activar Booster"
        statusLabel.Text = "Estado: Desactivado"
    end
end)

-- Bucle principal ultra turbo
spawn(function()
    while true do
        if shared.booster then
            local upgraders = getUpgraders(tycoon)
            if tycoon:FindFirstChild("DropsParts") then
                for _, part in next, tycoon.DropsParts:GetChildren() do
                    for _ = 1, Loops do
                        for _, upgrader in next, upgraders do
                            if upgrader:FindFirstChild("MainPart") then
                                firetouchinterest(part, upgrader.MainPart, 1)
                                firetouchinterest(part, upgrader.MainPart, 0)
                            end
                        end
                        task.wait(WaitTime)
                    end
                end
            end
        else
            task.wait(0.5)
        end
    end
end)
