-- Luna Script v2
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.Name = "LunaScript"

local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 250, 0, 120)
mainFrame.Position = UDim2.new(0.5, -125, 0.5, -60)
mainFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
mainFrame.Active = true
mainFrame.Draggable = true

local closeButton = Instance.new("TextButton", mainFrame)
closeButton.Size = UDim2.new(0, 40, 0, 25)
closeButton.Position = UDim2.new(1, -45, 0, 5)
closeButton.Text = "X"
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

local minimizeButton = Instance.new("TextButton", mainFrame)
minimizeButton.Size = UDim2.new(0, 40, 0, 25)
minimizeButton.Position = UDim2.new(1, -90, 0, 5)
minimizeButton.Text = "-"
minimizeButton.BackgroundColor3 = Color3.fromRGB(150, 150, 150)

local minimized = false
minimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    mainFrame.Size = minimized and UDim2.new(0,250,0,35) or UDim2.new(0,250,0,120)
end)

local spawnButton = Instance.new("TextButton", mainFrame)
spawnButton.Size = UDim2.new(0, 230, 0, 50)
spawnButton.Position = UDim2.new(0, 10, 0, 35)
spawnButton.Text = "Spawn Fruit"
spawnButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
spawnButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local fruits = {"Dragon (West)", "Kitsune", "Dragon (East)", "Lightning"}

spawnButton.MouseButton1Click:Connect(function()
    local chosenFruit = fruits[math.random(1,#fruits)]
    game.ReplicatedStorage.Events.GiveFruit:FireServer(chosenFruit)
    spawnButton.Text = "Spawned: "..chosenFruit
end)

local autoSpawn = false
local autoBtn = Instance.new("TextButton", mainFrame)
autoBtn.Size = UDim2.new(0,230,0,25)
autoBtn.Position = UDim2.new(0,10,0,90)
autoBtn.Text = "Auto Spawn OFF"
autoBtn.BackgroundColor3 = Color3.fromRGB(255,170,0)

autoBtn.MouseButton1Click:Connect(function()
    autoSpawn = not autoSpawn
    autoBtn.Text = autoSpawn and "Auto Spawn ON" or "Auto Spawn OFF"
    while autoSpawn do
        local chosenFruit = fruits[math.random(1,#fruits)]
        game.ReplicatedStorage.Events.GiveFruit:FireServer(chosenFruit)
        spawnButton.Text = "Spawned: "..chosenFruit
        wait(0.1)
    end
end)
