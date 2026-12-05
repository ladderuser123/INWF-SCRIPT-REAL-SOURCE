local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local existingGui = PlayerGui:FindFirstChild("INWF_Script")
if existingGui then
	existingGui:Destroy()
end

local UI = Instance.new("ScreenGui")
UI.Name = "INWF_Script"
UI.ResetOnSpawn = false
UI.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
UI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local Frame = Instance.new("Frame")
Frame.Name = "INWF_Script_Frame"
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(109, 109, 109)
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame.Size = UDim2.new(0.35, 0, 0.35, 0)
Frame.Parent = UI

local DragDetector = Instance.new("UIDragDetector")
DragDetector.Parent = Frame

local Label = Instance.new("TextLabel")
Label.Name = "INWF_Script_Label"
Label.BackgroundColor3 = Color3.new(0, 0, 0)
Label.BorderSizePixel = 0
Label.Size = UDim2.new(1, 0, 0.1024, 0)
Label.Font = Enum.Font.SourceSans
Label.Text = "INWF Script"
Label.TextColor3 = Color3.new(1, 1, 1)
Label.TextScaled = true
Label.Parent = Frame

local Gamble = Instance.new("TextButton")
Gamble.Name = "Always_Win_Gamble"
Gamble.BackgroundColor3 = Color3.new(1, 1, 1)
Gamble.BorderSizePixel = 0
Gamble.Position = UDim2.new(0, 0, 0.1389, 0)
Gamble.Size = UDim2.new(0.4428, 0, 0.07235, 0)
Gamble.Font = Enum.Font.SourceSans
Gamble.Text = "Always Win Gamble: OFF"
Gamble.TextColor3 = Color3.new(0, 0, 0)
Gamble.TextScaled = true
Gamble.Parent = Frame

local Disable = Instance.new("TextButton")
Disable.Name = "Disable"
Disable.AnchorPoint = Vector2.new(0.5, 0.5)
Disable.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Disable.BorderSizePixel = 0
Disable.Position = UDim2.new(0.8287, 0, 0.0529, 0)
Disable.Size = UDim2.new(0.0558, 0, 0.1, 0)
Disable.Font = Enum.Font.SourceSans
Disable.Text = "−"
Disable.TextColor3 = Color3.new(1, 1, 1)
Disable.TextSize = 25
Disable.Parent = Frame

local Delete = Instance.new("TextButton")
Delete.Name = "Delete"
Delete.BackgroundTransparency = 1
Delete.BorderSizePixel = 0
Delete.Position = UDim2.new(0.8867, 0, 0, 0)
Delete.Size = UDim2.new(0.0996, 0, 0.1024, 0)
Delete.Font = Enum.Font.SourceSans
Delete.Text = "X"
Delete.TextColor3 = Color3.new(1, 0, 0)
Delete.TextSize = 33
Delete.Parent = Frame

local Enable = Instance.new("TextButton")
Enable.Name = "Enable"
Enable.BackgroundColor3 = Color3.fromRGB(109, 109, 109)
Enable.BorderSizePixel = 0
Enable.Position = UDim2.new(0.0138, 0, 0.8752, 0)
Enable.Size = UDim2.new(0.0583, 0, 0.1001, 0)
Enable.Font = Enum.Font.SourceSans
Enable.Text = "INWF"
Enable.TextColor3 = Color3.new(1, 1, 1)
Enable.TextSize = 25
Enable.Visible = false
Enable.Parent = UI

local InstPrompt = Instance.new("TextButton")
InstPrompt.Name = "Instant_Prompt"
InstPrompt.Position = UDim2.new(-0.002, 0, 0.262, 0)
InstPrompt.Size = UDim2.new(0.4428, 0, 0.07235, 0)
InstPrompt.Text = "Instant Prompts: OFF"
InstPrompt.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
InstPrompt.BorderSizePixel = 0
InstPrompt.Font = Enum.Font.SourceSans
InstPrompt.TextColor3 = Color3.fromRGB(0, 0, 0)
InstPrompt.TextScaled = true
InstPrompt.Parent = Frame

local AutoPress = Instance.new("TextButton")
AutoPress.Name = "Auto_Press_Prompts"
AutoPress.Position = UDim2.new(-0.002, 0, 0.386, 0)
AutoPress.Size = UDim2.new(0.4428, 0, 0.07235, 0)
AutoPress.Text = "Auto Press Prompts: OFF"
AutoPress.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AutoPress.BorderSizePixel = 0
AutoPress.Font = Enum.Font.SourceSans
AutoPress.TextColor3 = Color3.fromRGB(0, 0, 0)
AutoPress.TextScaled = true
AutoPress.Parent = Frame

local GoToShop = Instance.new("TextButton")
GoToShop.Name = "Go_to_shop"
GoToShop.Position = UDim2.new(-0.002, 0, 0.51, 0)
GoToShop.Size = UDim2.new(0.4428, 0, 0.07235, 0)
GoToShop.Text = "Go to shop"
GoToShop.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
GoToShop.BorderSizePixel = 0
GoToShop.Font = Enum.Font.SourceSans
GoToShop.TextColor3 = Color3.fromRGB(0, 0, 0)
GoToShop.TextScaled = true
GoToShop.Parent = Frame

local GoToLobby = Instance.new("TextButton")
GoToLobby.Name = "Go_to_lobby"
GoToLobby.Position = UDim2.new(-0.002, 0, 0.634, 0)
GoToLobby.Size = UDim2.new(0.4428, 0, 0.07235, 0)
GoToLobby.Text = "Go to lobby"
GoToLobby.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
GoToLobby.BorderSizePixel = 0
GoToLobby.Font = Enum.Font.SourceSans
GoToLobby.TextColor3 = Color3.fromRGB(0, 0, 0)
GoToLobby.TextScaled = true
GoToLobby.Parent = Frame

local shopPos = Vector3.new(34, 4, 373)
local lobbyPos = Vector3.new(151, 4, -164)

local function teleportCharacter(targetPos)
	local character = LocalPlayer.Character
	if not character then
		return
	end
	character:PivotTo(CFrame.new(targetPos))
end

GoToShop.MouseButton1Click:Connect(function()
	teleportCharacter(shopPos)
end)

GoToLobby.MouseButton1Click:Connect(function()
	teleportCharacter(lobbyPos)
end)

local alwaysWin = false
local instantPrompts = false
local autoPressPrompts = false

local base_best_pos = Vector3.new(72.07501220703125, 5.425000190734863, 319.0250244140625)
local base_away_pos = Vector3.new(1000, 1000, 1000)
local base_best_size = Vector3.new(1.799997091293335, 0.8500000238418579, 1.850000023841858)

local Zones = workspace:WaitForChild("Shop"):WaitForChild("FunMachine"):WaitForChild("Zones")
local BEST = Zones:WaitForChild("BESTTTT")

local OriginalPositions = {}
local OriginalSizes = {}

local function cacheZones()
	for _, zone in ipairs(Zones:GetChildren()) do
		if zone:IsA("BasePart") then
			if OriginalPositions[zone] == nil then
				OriginalPositions[zone] = zone.Position
			end
			if OriginalSizes[zone] == nil then
				OriginalSizes[zone] = zone.Size
			end
		end
	end
end

local function restoreZones()
	for zone, position in pairs(OriginalPositions) do
		if zone and zone.Parent then
			zone.Position = position
			if OriginalSizes[zone] then
				zone.Size = OriginalSizes[zone]
			end
		end
	end
end

cacheZones()

Gamble.MouseButton1Click:Connect(function()
	alwaysWin = not alwaysWin
	Gamble.Text = alwaysWin and "Always Win Gamble: ON" or "Always Win Gamble: OFF"
	if not alwaysWin then
		restoreZones()
	end
end)

InstPrompt.MouseButton1Click:Connect(function()
	instantPrompts = not instantPrompts
	InstPrompt.Text = instantPrompts and "Instant Prompts: ON" or "Instant Prompts: OFF"
end)

AutoPress.MouseButton1Click:Connect(function()
	autoPressPrompts = not autoPressPrompts
	AutoPress.Text = autoPressPrompts and "Auto Press Prompts: ON" or "Auto Press Prompts: OFF"
end)

Disable.MouseButton1Click:Connect(function()
	Frame.Visible = false
	Enable.Visible = true
end)

Enable.MouseButton1Click:Connect(function()
	Frame.Visible = true
	Enable.Visible = false
end)

local og_hold_dur = {}
local using = {}

local function restorePrompts()
	for prompt, holdDuration in pairs(og_hold_dur) do
		if prompt and prompt.Parent then
			prompt.HoldDuration = holdDuration
		end
	end
	table.clear(og_hold_dur)
end

local function triggerPrompt(prompt)
	if not prompt or not prompt.Parent or not prompt:IsA("ProximityPrompt") or not prompt.Enabled then
		return
	end

	if using[prompt] then
		return
	end

	local holdDuration = math.max(0, prompt.HoldDuration)
	local delayTime = holdDuration > 0 and (holdDuration + 0.05) or 0.02

	using[prompt] = true
	prompt:InputHoldBegin()

	task.delay(delayTime, function()
		if prompt and prompt.Parent then
			prompt:InputHoldEnd()
		end
		using[prompt] = nil
	end)
end

local function getPromptWorldPos(prompt)
	local parent = prompt.Parent
	if not parent then
		return nil
	end
	if parent:IsA("Attachment") then
		return parent.WorldPosition
	elseif parent:IsA("BasePart") then
		return parent.Position
	elseif parent:IsA("Model") then
		return parent:GetPivot().Position
	end
	return nil
end

local function getCharacterPos()
	local character = LocalPlayer.Character
	if not character then
		return nil
	end
	local root = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
	if root then
		return root.Position
	end
	return character:GetPivot().Position
end

local function isHoveringPrompt(camera, charPos, prompt, centerScreen, maxPixelRadius)
	if not prompt:IsA("ProximityPrompt") or not prompt.Enabled then
		return false
	end

	local worldPos = getPromptWorldPos(prompt)
	if not worldPos then
		return false
	end

	if charPos then
		local charDist = (worldPos - charPos).Magnitude
		if charDist > prompt.MaxActivationDistance then
			return false
		end
	end

	local camPos = camera.CFrame.Position
	local toPos = worldPos - camPos
	local camDist = toPos.Magnitude
	if camDist <= 0 then
		return false
	end

	local screenPos, onScreen = camera:WorldToViewportPoint(worldPos)
	if not onScreen or screenPos.Z <= 0 then
		return false
	end

	local delta2D = Vector2.new(screenPos.X, screenPos.Y) - centerScreen
	if delta2D.Magnitude > maxPixelRadius then
		return false
	end

	if prompt.RequiresLineOfSight then
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { LocalPlayer.Character, prompt.Parent, prompt.Parent and prompt.Parent.Parent }
		local hit = workspace:Raycast(camPos, toPos, params)
		if hit then
			return false
		end
	end

	return true
end

local function checkHoveredPrompts()
	local camera = workspace.CurrentCamera
	if not camera then
		return
	end

	local charPos = getCharacterPos()
	local viewportSize = camera.ViewportSize
	local centerScreen = Vector2.new(viewportSize.X * 0.5, viewportSize.Y * 0.5)
	local maxPixelRadius = math.min(viewportSize.X, viewportSize.Y) * 0.14

	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") and isHoveringPrompt(camera, charPos, descendant, centerScreen, maxPixelRadius) then
			triggerPrompt(descendant)
		end
	end
end

local conn = RunService.RenderStepped:Connect(function()
	if not UI.Parent then
		return
	end

	if instantPrompts then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") then
				if og_hold_dur[descendant] == nil then
					og_hold_dur[descendant] = descendant.HoldDuration
				end
				descendant.HoldDuration = 0
			end
		end
	elseif next(og_hold_dur) ~= nil then
		restorePrompts()
	end

	if autoPressPrompts then
		checkHoveredPrompts()
	end
end)

local conn2 = RunService.RenderStepped:Connect(function()
	if not UI.Parent then
		return
	end

	cacheZones()

	if alwaysWin then
		local isTwoX = BEST:GetAttribute("MULT") == 2

		for _, zone in ipairs(Zones:GetChildren()) do
			if zone:IsA("BasePart") then
				if zone == BEST then
					if isTwoX then
						zone.Position = base_best_pos
						zone.Size = Vector3.new(50, 50, 2)
					else
						zone.Position = base_away_pos
						if OriginalSizes[zone] then
							zone.Size = OriginalSizes[zone]
						end
					end
				else
					zone.Position = base_away_pos
				end
			end
		end
	else
		restoreZones()
	end
end)

Delete.MouseButton1Click:Connect(function()
	conn:Disconnect()
	conn2:Disconnect()

	restoreZones()
	restorePrompts()
	table.clear(using)

	if BEST and BEST.Parent then
		BEST.Position = base_best_pos
		BEST.Size = base_best_size
	end

	UI:Destroy()
end)

UI.Parent = PlayerGui
