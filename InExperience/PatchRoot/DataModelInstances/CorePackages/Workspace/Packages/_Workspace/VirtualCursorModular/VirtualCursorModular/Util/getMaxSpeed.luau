-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GuiService = game:GetService("GuiService")
local PropertiesModule = require(script.Parent.Parent.Properties)

return function()
	-- upvalues: GuiService (copy), PropertiesModule (copy)
	return GuiService:GetScreenResolution().Magnitude * PropertiesModule.MaxSpeedRelative
end