-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UserInputService = game:GetService("UserInputService")

return function(GamepadKeyCodes, GamepadNum): boolean
	-- upvalues: UserInputService (copy)
	for _, GamepadKeyCode in GamepadKeyCodes do
		if not UserInputService:GamepadSupports(GamepadNum, GamepadKeyCode) then
			return false
		end
	end
	return true
end