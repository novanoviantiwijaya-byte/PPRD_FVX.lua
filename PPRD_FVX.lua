--==============================
-- PPRD FVX FULL VERSION
-- Delta / LocalScript Friendly
-- BY PPRD GROUB
--==============================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

-- ANTI DOUBLE LOAD
if game.CoreGui:FindFirstChild("PPRD_FVX") then
	game.CoreGui.PPRD_FVX:Destroy()
end

-------------------------------------------------
-- GUI
-------------------------------------------------
local Gui = Instance.new("ScreenGui", game.CoreGui)
Gui.Name = "PPRD_FVX"

-------------------------------------------------
-- MAIN FRAME
-------------------------------------------------
local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0,420,0,300)
Main.Position = UDim2.new(0.5,-210,0.5,-150)
Main.BackgroundColor3 = Color3.fromRGB(30,30,30)
Main.Active = true
Main.Selectable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,12)

-- TITLE
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1,0,0,45)
Title.BackgroundTransparency = 1
Title.Text = "PPRD FVX"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 26
Title.TextColor3 = Color3.fromRGB(255,255,255)

-- SUBTITLE
local Sub = Instance.new("TextLabel", Main)
Sub.Size = UDim2.new(1,0,0,20)
Sub.Position = UDim2.new(0,0,0,40)
Sub.BackgroundTransparency = 1
Sub.Text = "BY PPRD GROUB"
Sub.Font = Enum.Font.Gotham
Sub.TextSize = 14
Sub.TextColor3 = Color3.fromRGB(200,200,200)

-------------------------------------------------
-- MINI BUTTON (OPEN TEXT GUI)
-------------------------------------------------
local MiniBtn = Instance.new("TextButton", Main)
MiniBtn.Size = UDim2.new(0,32,0,32)
MiniBtn.Position = UDim2.new(1,-42,0,10)
MiniBtn.Text = "+"
MiniBtn.Font = Enum.Font.GothamBold
MiniBtn.TextSize = 20
MiniBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
MiniBtn.TextColor3 = Color3.fromRGB(255,255,255)
Instance.new("UICorner", MiniBtn).CornerRadius = UDim.new(1,0)

-------------------------------------------------
-- TARGET BOX
-------------------------------------------------
local TargetBox = Instance.new("TextBox", Main)
TargetBox.Size = UDim2.new(0,280,0,36)
TargetBox.Position = UDim2.new(0.5,-140,0,90)
TargetBox.PlaceholderText = "Write Target Name"
TargetBox.Text = ""
TargetBox.Font = Enum.Font.Gotham
TargetBox.TextSize = 14
TargetBox.BackgroundColor3 = Color3.fromRGB(240,240,240)
TargetBox.TextColor3 = Color3.fromRGB(0,0,0)
TargetBox.ClearTextOnFocus = false
Instance.new("UICorner", TargetBox).CornerRadius = UDim.new(0,8)

-------------------------------------------------
-- BUTTONS
-------------------------------------------------
local ViewBtn = Instance.new("TextButton", Main)
ViewBtn.Size = UDim2.new(0,180,0,38)
ViewBtn.Position = UDim2.new(0.5,-90,0,140)
ViewBtn.Text = "VIEW TARGET"
ViewBtn.Font = Enum.Font.GothamBold
ViewBtn.TextSize = 16
ViewBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
ViewBtn.TextColor3 = Color3.fromRGB(255,255,255)
Instance.new("UICorner", ViewBtn).CornerRadius = UDim.new(0,10)

local FlingBtn = Instance.new("TextButton", Main)
FlingBtn.Size = UDim2.new(0,180,0,38)
FlingBtn.Position = UDim2.new(0.5,-90,0,190)
FlingBtn.Text = "FLING"
FlingBtn.Font = Enum.Font.GothamBold
FlingBtn.TextSize = 16
FlingBtn.BackgroundColor3 = Color3.fromRGB(150,150,150)
FlingBtn.TextColor3 = Color3.fromRGB(0,0,0)
Instance.new("UICorner", FlingBtn).CornerRadius = UDim.new(0,10)

-------------------------------------------------
-- STATE
-------------------------------------------------
local targetPlayer = nil
local targetValid = false

local function updateFling()
	if targetValid then
		FlingBtn.BackgroundColor3 = Color3.fromRGB(255,0,0)
	else
		FlingBtn.BackgroundColor3 = Color3.fromRGB(150,150,150)
	end
end

-------------------------------------------------
-- VIEW TARGET LOGIC
-------------------------------------------------
ViewBtn.MouseButton1Click:Connect(function()
	local name = TargetBox.Text
	if name == "" then return end

	local plr = Players:FindFirstChild(name)
	if not plr then
		ViewBtn.Text = "NOT FOUND"
		task.wait(1)
		ViewBtn.Text = "VIEW TARGET"
		targetValid = false
		updateFling()
		return
	end

	targetPlayer = plr
	targetValid = true
	updateFling()

	ViewBtn.Text = "LOCKED"
	task.wait(1)
	ViewBtn.Text = "VIEW TARGET"
end)

-------------------------------------------------
-- FLING (PLACEHOLDER)
-------------------------------------------------
FlingBtn.MouseButton1Click:Connect(function()
	if not targetValid then
		FlingBtn.Text = "VIEW FIRST"
		task.wait(1)
		FlingBtn.Text = "FLING"
		return
	end
	FlingBtn.Text = "DONE"
	task.wait(1)
	FlingBtn.Text = "FLING"
end)

----------------------------------------------
-- SWITCH GUI
-------------------------------------------------
MiniBtn.MouseButton1Click:Connect(function()
	Main.Visible = false
	TextFrame.Visible = true
end)

BackBtn.MouseButton1Click:Connect(function()
	TextFrame.Visible = false
	Main.Visible = true
end)

-------------------------------------------------
-- DRAG FUNCTION (REUSABLE)
-------------------------------------------------
local function Dragify(frame)
	local dragging, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

Dragify(Main)
Dragify(TextFrame)
