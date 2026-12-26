-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GuiService = game:GetService("GuiService")

return function(Ancestor): boolean
	-- upvalues: GuiService (copy)
	local SelectedCoreObject = GuiService.SelectedCoreObject
	
	return if Ancestor and SelectedCoreObject then (SelectedCoreObject == Ancestor or SelectedCoreObject:IsDescendantOf(Ancestor)) and SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil else false
end