-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserInputService = game:GetService("UserInputService")
local IsGamepadInputModule = require(script.Parent.isGamepadInput)

return function()
	-- upvalues: UserInputService (copy), IsGamepadInputModule (copy)
	return IsGamepadInputModule((UserInputService:GetLastInputType()))
end