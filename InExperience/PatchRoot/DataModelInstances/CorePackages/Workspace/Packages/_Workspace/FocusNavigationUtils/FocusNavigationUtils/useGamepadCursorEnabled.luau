-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GamepadService = game:GetService("GamepadService")
local UsePropertyFunction = require(script.Parent.Parent.GuiObjectUtils).useProperty

return function()
	-- upvalues: UsePropertyFunction (copy), GamepadService (copy)
	return (UsePropertyFunction(GamepadService, "GamepadCursorEnabled"))
end