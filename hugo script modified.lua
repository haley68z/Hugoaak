local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local enabled = false
local SPEED = 27
local TOGGLE_KEY = Enum.KeyCode.E
local speedConn

local function getChar()
	local c = player.Character or player.CharacterAdded:Wait()
	local hrp = c:WaitForChild("HumanoidRootPart")
	local hum = c:FindFirstChildWhichIsA("Humanoid")
	return c, hrp, hum
end

local function getMoveDir()
	local _, _, hum = getChar()
	local move = hum.MoveDirection
	return move.Magnitude > 0.1 and move.Unit or Vector3.zero
end

local function startSpeed()
	if speedConn then return end
	speedConn = RunService.Heartbeat:Connect(function()
		local _, hrp, hum = getChar()
		if not hrp or not hum then return end
		local dir = getMoveDir()
		if dir.Magnitude > 0 then
			hrp.AssemblyLinearVelocity = Vector3.new(
				dir.X * SPEED,
				hrp.AssemblyLinearVelocity.Y,
				dir.Z * SPEED
			)
		end
	end)
end

local function stopSpeed()
	if speedConn then
		speedConn:Disconnect()
		speedConn = nil
	end
end

-- UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HugoBoosterGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 150, 0, 150)
Main.Position = UDim2.new(1, -165, 0.3, 0)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

-- Contour Gris
local Stroke = Instance.new("UIStroke", Main)
Stroke.Thickness = 2
Stroke.Color = Color3.fromRGB(150, 150, 150)

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 20)
Title.Position = UDim2.new(0, 0, 0, 8)
Title.BackgroundTransparency = 1
Title.Text = "HUGO'S SCRIPT"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- Credit
local Credit = Instance.new("TextLabel")
Credit.Size = UDim2.new(1, 0, 0, 15)
Credit.Position = UDim2.new(0, 0, 0, 28)
Credit.BackgroundTransparency = 1
Credit.Text = "SPEED BOOST"
Credit.TextColor3 = Color3.fromRGB(150, 150, 150)
Credit.TextSize = 10
Credit.Font = Enum.Font.GothamBold
Credit.Parent = Main

-- Speed Section
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0, 40, 0, 20)
SpeedLabel.Position = UDim2.new(0, 15, 0, 55)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Speed:"
SpeedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
SpeedLabel.TextSize = 12
SpeedLabel.Font = Enum.Font.GothamMedium
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.Parent = Main

local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0, 70, 0, 20)
SpeedBox.Position = UDim2.new(0, 65, 0, 55)
SpeedBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
SpeedBox.Text = tostring(SPEED)
SpeedBox.TextColor3 = Color3.new(1,1,1)
SpeedBox.TextSize = 12
SpeedBox.Font = Enum.Font.Gotham
SpeedBox.Parent = Main
Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", SpeedBox).Color = Color3.fromRGB(150,150,150)

-- Keybind Section
local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(0, 40, 0, 20)
KeyLabel.Position = UDim2.new(0, 15, 0, 85)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Text = "Key:"
KeyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
KeyLabel.TextSize = 12
KeyLabel.Font = Enum.Font.GothamMedium
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.Parent = Main

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0, 70, 0, 20)
KeyBox.Position = UDim2.new(0, 65, 0, 85)
KeyBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
KeyBox.Text = "E"
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.TextSize = 12
KeyBox.Font = Enum.Font.Gotham
KeyBox.Parent = Main
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 4)
Instance.new("UIStroke", KeyBox).Color = Color3.fromRGB(150,150,150)

-- Toggle
local Toggle = Instance.new("Frame")
Toggle.Size = UDim2.new(0, 40, 0, 18)
Toggle.Position = UDim2.new(0.5, -20, 1, -25)
Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Toggle.Parent = Main
Instance.new("UICorner", Toggle).CornerRadius = UDim.new(1, 0)

local Knob = Instance.new("Frame")
Knob.Size = UDim2.new(0, 14, 0, 14)
Knob.Position = UDim2.new(0, 2, 0.5, -7)
Knob.BackgroundColor3 = Color3.new(1,1,1)
Knob.Parent = Toggle
Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

-- Logique
local function toggleAction()
	enabled = not enabled
	TweenService:Create(Knob, TweenInfo.new(0.2), {Position = enabled and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)}):Play()
	TweenService:Create(Toggle, TweenInfo.new(0.2), {BackgroundColor3 = enabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(50, 50, 50)}):Play()
	if enabled then startSpeed() else stopSpeed() end
end

Toggle.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		toggleAction()
	end
end)

SpeedBox:GetPropertyChangedSignal("Text"):Connect(function()
	local val = tonumber(SpeedBox.Text)
	if val then SPEED = val end
end)

KeyBox:GetPropertyChangedSignal("Text"):Connect(function()
	local text = KeyBox.Text:upper()
	if #text > 0 then
		local success, keyCode = pcall(function() return Enum.KeyCode[text] end)
		if success then
			TOGGLE_KEY = keyCode
			KeyBox.TextColor3 = Color3.new(1,1,1)
		else
			KeyBox.TextColor3 = Color3.fromRGB(150, 150, 150)
		end
	end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
	if not gpe and input.KeyCode == TOGGLE_KEY then
		toggleAction()
	end
end)

print("HUGO'S SCRIPT - Speed Boost Loaded. Keybind: " .. KeyBox.Text)
