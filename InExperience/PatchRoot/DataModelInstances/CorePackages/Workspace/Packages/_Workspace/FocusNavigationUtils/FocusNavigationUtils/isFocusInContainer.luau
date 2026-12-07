local GuiService = game:GetService("GuiService")

return function(Ancestor): boolean
	-- upvalues: GuiService (copy)
	local SelectedCoreObject = GuiService.SelectedCoreObject
	
	return if Ancestor and SelectedCoreObject then (SelectedCoreObject == Ancestor or SelectedCoreObject:IsDescendantOf(Ancestor)) and SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil else false
end