local Players = game:GetService("Players")

local SECRET_KEY = "sigma" -- change this if you want

local function createKeyUI(player)

	local gui = Instance.new("ScreenGui")
	gui.Name = "ServerCodeRunner"
	gui.ResetOnSpawn = false
	gui.Parent = player:WaitForChild("PlayerGui")

	-- Main Frame
	local main = Instance.new("Frame")
	main.Size = UDim2.new(0, 500, 0, 350)
	main.Position = UDim2.new(0.5, -250, 0.5, -175)
	main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	main.Parent = gui
	
	local mainCorner = Instance.new("UICorner", main)
	mainCorner.CornerRadius = UDim.new(0, 20)

	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 50)
	title.BackgroundTransparency = 1
	title.Text = "Server Code Runner"
	title.TextColor3 = Color3.fromRGB(255,255,255)
	title.TextScaled = true
	title.Font = Enum.Font.GothamBold
	title.Parent = main

	-- Key Box
	local keyBox = Instance.new("TextBox")
	keyBox.Size = UDim2.new(0.6, 0, 0, 40)
	keyBox.Position = UDim2.new(0.2, 0, 0.25, 0)
	keyBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
	keyBox.TextColor3 = Color3.fromRGB(255,255,255)
	keyBox.PlaceholderText = "Enter Key..."
	keyBox.ClearTextOnFocus = false
	keyBox.Font = Enum.Font.Gotham
	keyBox.TextScaled = true
	keyBox.Parent = main
	
	local keyCorner = Instance.new("UICorner", keyBox)
	keyCorner.CornerRadius = UDim.new(0, 12)

	-- Unlock Button
	local unlock = Instance.new("TextButton")
	unlock.Size = UDim2.new(0.4, 0, 0, 40)
	unlock.Position = UDim2.new(0.3, 0, 0.4, 0)
	unlock.BackgroundColor3 = Color3.fromRGB(0,170,255)
	unlock.Text = "Unlock"
	unlock.TextColor3 = Color3.fromRGB(255,255,255)
	unlock.TextScaled = true
	unlock.Font = Enum.Font.GothamBold
	unlock.Parent = main
	
	local unlockCorner = Instance.new("UICorner", unlock)
	unlockCorner.CornerRadius = UDim.new(0, 12)

	-- Code UI (hidden until unlocked)
	local codeBox = Instance.new("TextBox")
	codeBox.Size = UDim2.new(0.9, 0, 0.4, 0)
	codeBox.Position = UDim2.new(0.05, 0, 0.2, 0)
	codeBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	codeBox.TextColor3 = Color3.fromRGB(0,255,170)
	codeBox.MultiLine = true
	codeBox.TextWrapped = true
	codeBox.ClearTextOnFocus = false
	codeBox.Text = "-- write server code here"
	codeBox.Font = Enum.Font.Code
	codeBox.TextSize = 16
	codeBox.Visible = false
	codeBox.Parent = main
	
	local codeCorner = Instance.new("UICorner", codeBox)
	codeCorner.CornerRadius = UDim.new(0, 15)

	local output = Instance.new("TextLabel")
	output.Size = UDim2.new(0.9, 0, 0.15, 0)
	output.Position = UDim2.new(0.05, 0, 0.65, 0)
	output.BackgroundColor3 = Color3.fromRGB(40,40,40)
	output.TextColor3 = Color3.fromRGB(255,255,255)
	output.Text = "Output..."
	output.TextWrapped = true
	output.Visible = false
	output.Parent = main
	
	local outputCorner = Instance.new("UICorner", output)
	outputCorner.CornerRadius = UDim.new(0, 15)

	local execute = Instance.new("TextButton")
	execute.Size = UDim2.new(0.5, 0, 0, 40)
	execute.Position = UDim2.new(0.25, 0, 0.82, 0)
	execute.BackgroundColor3 = Color3.fromRGB(0,170,255)
	execute.Text = "Execute"
	execute.TextColor3 = Color3.fromRGB(255,255,255)
	execute.TextScaled = true
	execute.Font = Enum.Font.GothamBold
	execute.Visible = false
	execute.Parent = main
	
	local execCorner = Instance.new("UICorner", execute)
	execCorner.CornerRadius = UDim.new(0, 15)

	-- Unlock Logic
	unlock.MouseButton1Click:Connect(function()
		if keyBox.Text == SECRET_KEY then
			keyBox.Visible = false
			unlock.Visible = false
			
			codeBox.Visible = true
			output.Visible = true
			execute.Visible = true
		else
			keyBox.Text = ""
			keyBox.PlaceholderText = "Wrong Key!"
		end
	end)

	-- Execute Logic
	execute.MouseButton1Click:Connect(function()
		local code = codeBox.Text
		
		local success, result = pcall(function()
			return loadstring(code)()
		end)
		
		if success then
			output.Text = "Success: " .. tostring(result)
		else
			output.Text = "Error: " .. tostring(result)
		end
	end)
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Wait()
	createKeyUI(player)
end)
