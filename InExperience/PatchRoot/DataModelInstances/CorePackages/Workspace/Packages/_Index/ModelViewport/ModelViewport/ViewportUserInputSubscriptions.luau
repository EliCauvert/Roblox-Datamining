-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UserInputService = game:GetService("UserInputService")

return {
	connectInputChanged = function(Callback)
		-- upvalues: UserInputService (copy)
		return UserInputService.InputChanged:Connect(Callback)
	end,
	connectInputEnded = function(Callback)
		-- upvalues: UserInputService (copy)
		return UserInputService.InputEnded:Connect(Callback)
	end,
	connectWindowFocusReleased = function(Callback)
		-- upvalues: UserInputService (copy)
		return UserInputService.WindowFocusReleased:Connect(Callback)
	end
}