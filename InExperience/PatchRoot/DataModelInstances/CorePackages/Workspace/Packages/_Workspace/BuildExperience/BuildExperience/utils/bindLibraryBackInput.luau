-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

return function(Callback)
	-- upvalues: UserInputService (copy), CoreGui (copy)
	local BuildLibraryBack = Instance.new("InputContext")
	BuildLibraryBack.Name = "BuildLibraryBack"
	BuildLibraryBack.Priority = 2000
	BuildLibraryBack.Sink = true
	local Back = Instance.new("InputAction")
	Back.Name = "Back"
	Back.Type = Enum.InputActionType.Bool
	
	for _, KeyCode in { Enum.KeyCode.Escape, Enum.KeyCode.ButtonB } do
		local InputBinding = Instance.new("InputBinding")
		InputBinding.KeyCode = KeyCode
		InputBinding.Parent = Back
	end
	Back.Parent = BuildLibraryBack
	local ChatOpen = false
	local IsKeyDown = false
	local Enabled = false
	
	local function update() --[[ Line: 33 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: ChatOpen (ref), IsKeyDown (ref), UserInputService (upval), Enabled (ref), BuildLibraryBack (copy)
		local NoFocusedTextBox: boolean = not ChatOpen and (not IsKeyDown and UserInputService:GetFocusedTextBox() == nil)
		
		if not NoFocusedTextBox then
			Enabled = false
		end
		BuildLibraryBack.Enabled = NoFocusedTextBox
	end
	
	
	
	update()
	local Connections = {
		Back.Pressed:Connect(function()
			-- upvalues: Enabled (ref), BuildLibraryBack (copy)
			Enabled = BuildLibraryBack.Enabled
		end),
		Back.Released:Connect(function()
			-- upvalues: Enabled (ref), Callback (copy)
			if Enabled then
				Enabled = false
				Callback()
			end
		end),
		UserInputService.TextBoxFocused:Connect(update),
		UserInputService.TextBoxFocusReleased:Connect(function()
			-- upvalues: IsKeyDown (ref), UserInputService (upval), ChatOpen (ref), Enabled (ref), BuildLibraryBack (copy), update (copy)
			IsKeyDown = UserInputService:IsKeyDown(Enum.KeyCode.Escape) or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonB)
			update()
		end),
		UserInputService.InputEnded:Connect(function(Input)
			-- upvalues: IsKeyDown (ref), ChatOpen (ref), UserInputService (upval), Enabled (ref), BuildLibraryBack (copy), update (copy)
			if IsKeyDown and (Input.KeyCode == Enum.KeyCode.Escape or Input.KeyCode == Enum.KeyCode.ButtonB) then
				IsKeyDown = false
				update()
			end
		end)
	}
	BuildLibraryBack.Parent = CoreGui
	
	return {
		setChatOpen = function(Value)
			-- upvalues: ChatOpen (ref), IsKeyDown (ref), UserInputService (upval), Enabled (ref), BuildLibraryBack (copy), update (copy)
			ChatOpen = Value
			update()
		end,
		unbind = function()
			-- upvalues: Connections (copy), BuildLibraryBack (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			BuildLibraryBack:Destroy()
		end
	}
end