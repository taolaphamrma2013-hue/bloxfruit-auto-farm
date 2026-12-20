local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "BlackRedXeno"
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 250)
frame.Position = UDim2.new(0.5, -150, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
title.Text = "BLACK RED XENO"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = frame

local farm = false

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 240, 0, 45)
button.Position = UDim2.new(0, 30, 0, 70)
button.BackgroundColor3 = Color3.fromRGB(160, 0, 0)
button.Text = "AUTO FARM: OFF"
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 17
button.Font = Enum.Font.GothamBold
button.Parent = frame

button.MouseButton1Click:Connect(function()
    farm = not farm
    button.Text = farm and "AUTO FARM: ON" or "AUTO FARM: OFF"
end)

local sea = Instance.new("TextLabel")
sea.Size = UDim2.new(1, 0, 0, 35)
sea.Position = UDim2.new(0, 0, 0, 130)
sea.BackgroundTransparency = 1
sea.Text = "SUPPORTED: SEA 1 | SEA 2 | SEA 3"
sea.TextColor3 = Color3.new(1, 1, 1)
sea.TextSize = 13
sea.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 240, 0, 40)
close.Position = UDim2.new(0, 30, 0, 180)
close.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
close.Text = "CLOSE GUI"
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = frame

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
