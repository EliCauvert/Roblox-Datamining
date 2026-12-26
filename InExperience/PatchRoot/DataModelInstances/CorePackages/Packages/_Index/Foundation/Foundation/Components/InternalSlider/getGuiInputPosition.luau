-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GuiService = require(script:FindFirstAncestor("Foundation").Utility.Wrappers).Services.GuiService

return function(p1, p2)
	-- upvalues: GuiService (copy)
	local ScreenGui = p2:FindFirstAncestorWhichIsA("ScreenGui")
	
	return if ScreenGui and ScreenGui.IgnoreGuiInset then p1 + GuiService:GetInsetArea(if ScreenGui.ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets then Enum.ScreenInsets.DeviceSafeInsets else Enum.ScreenInsets.None).Min else p1
end