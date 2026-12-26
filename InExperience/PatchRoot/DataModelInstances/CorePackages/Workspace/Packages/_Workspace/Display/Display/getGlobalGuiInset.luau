-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GuiService = game:GetService("GuiService")

return function()
	-- upvalues: GuiService (copy)
	local GuiInset, GuiInset2 = GuiService:GetGuiInset()
	
	return {
		top = GuiInset.Y,
		left = GuiInset.X,
		bottom = GuiInset2.Y,
		right = GuiInset2.X
	}
end