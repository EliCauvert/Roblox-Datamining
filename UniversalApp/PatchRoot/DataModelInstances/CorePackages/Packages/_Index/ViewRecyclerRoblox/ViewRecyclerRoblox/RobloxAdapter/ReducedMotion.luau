-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GuiService = game:GetService("GuiService")

return {
	isEnabled = function()
		-- upvalues: GuiService (copy)
		return GuiService.ReducedMotionEnabled
	end
}