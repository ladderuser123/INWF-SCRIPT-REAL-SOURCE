local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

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
InstPrompt.Parent = Frame
InstPrompt.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
InstPrompt.BorderSizePixel = 0
InstPrompt.Font = Enum.Font.SourceSans
InstPrompt.TextColor3 = Color3.fromRGB(0, 0, 0)
InstPrompt.TextScaled = true
InstPrompt.Parent = Frame

local AutoPress = Instance.new("TextButton")
AutoPress.Name = "Auto_Press_Prompts"
AutoPress.Position = UDim2.new(-0.002, 0, 0.386, 0) -- +33 pattern
AutoPress.Size = UDim2.new(0.4428, 0, 0.07235, 0)
AutoPress.Text = "Auto Press Prompts: OFF"
AutoPress.Parent = Frame
AutoPress.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AutoPress.BorderSizePixel = 0
AutoPress.Font = Enum.Font.SourceSans
AutoPress.TextColor3 = Color3.fromRGB(0, 0, 0)
AutoPress.TextScaled = true


local bool00 = false
local bool01 = false
local bool02 = false
local base_best_pos = Vector3.new(72.07501220703125, 5.425000190734863, 319.0250244140625)
local base_away_pos = Vector3.new(1000, 1000, 1000)
local base_best_size = Vector3.new(1.799997091293335, 0.8500000238418579, 1.850000023841858)

local Zones = workspace.Shop.FunMachine.Zones
local BEST = Zones.BESTTTT
local OriginalPositions = {}
local OriginalSizes = {}

for _, zone in ipairs(Zones:GetChildren()) do
	if zone:IsA("BasePart") then
		OriginalPositions[zone] = zone.Position
		OriginalSizes[zone] = zone.Size
	end
end

local function OnClick()
	bool00 = not bool00

	if bool00 then
		Gamble.Text = "Always Win Gamble: ON"
	else
		Gamble.Text = "Always Win Gamble: OFF"
	end
end

local function OnClick2()
    bool01 = not bool01

    if bool01 then
        InstPrompt.Text = "Instant Prompts: ON"
    else
        InstPrompt.Text = "Instant Prompts: OFF"
    end
end

local function OnClick3()
    bool02 = not bool02

    if bool02 then
        AutoPress.Text = "Auto Press Prompts: ON"
    else
        AutoPress.Text = "Auto Press Prompts: OFF"
    end
end

Gamble.MouseButton1Click:Connect(OnClick)
InstPrompt.MouseButton1Click:Connect(OnClick2)
AutoPress.MouseButton1Click:Connect(OnClick3)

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
local stop_bool00 = false

local conn = RunService.RenderStepped:Connect(function()
	if not UI.Parent then
		return
	end

    if BEST:GetAttribute("MULT") == 2 then
        stop_bool00 = false
    else
        stop_bool00 = true
    end

    if bool01 then
        for _, descendant in ipairs(workspace:GetDescendants()) do
            if descendant:IsA("ProximityPrompt") then
                if not og_hold_dur[descendant] then
                    og_hold_dur[descendant] = descendant.HoldDuration
                end

                descendant.HoldDuration = 0
            end
        end
    else
        for descendant, hold_duration in pairs(og_hold_dur) do
            if descendant.Parent then
                descendant.HoldDuration = hold_duration
            end
        end

        og_hold_dur = {}
    end

    if bool02 then
        for _, descendant in ipairs(workspace:GetDescendants()) do
            if descendant:IsA("ProximityPrompt") then
                if table.find(using, descendant) then
                    continue
                end

                descendant:InputHoldBegin()

                table.insert(using, descendant)

                task.delay(descendant.HoldDuration, function()
                    descendant:InputHoldEnd()
                    table.remove(using, table.find(using, descendant))
                end)
            end
        end
    end
end)

local conn2 = RunService.RenderStepped:Connect(function()
    if not UI.Parent then
        return
    end

    if bool00 and not stop_bool00 then
        for _, zone in ipairs(Zones:GetChildren()) do
            if zone:IsA("BasePart") then

                if zone == BEST then
                    if zone:GetAttribute("MULT") == 2 then
                        zone.Position = base_best_pos
                        zone.Size = Vector3.new(50, 50, 2)
                    else
                        zone.Position = base_away_pos
                        zone.Size = base_best_size
                    end
                else
                                    if not OriginalPositions[zone] then
                    OriginalPositions[zone] = zone.Position
                end

                zone.Position = base_away_pos
                end
            end
        end
    else
        for zone, position in pairs(OriginalPositions) do
            if zone.Parent then
                zone.Position = position
                zone.Size = OriginalSizes[zone]
            end
        end
    end
end)

Delete.MouseButton1Click:Connect(function()
    conn:Disconnect()
    conn2:Disconnect()

    for zone, position in pairs(OriginalPositions) do
        if zone.Parent then
            zone.Position = position
            zone.Size = OriginalSizes[zone]
        end
    end

    for desc, hold_duration in pairs(og_hold_dur) do
        if desc.Parent then
            desc.HoldDuration = hold_duration
        end
    end

    og_hold_dur = {}
    using = {}

    BEST.Position = base_best_pos
    BEST.Size = base_best_size

    UI:Destroy()
end)

UI.Parent = PlayerGui
