local FirstSelectableFunction = require(script:FindFirstAncestor("AppShell").Parent.AppFocus.Selection).firstSelectable

local function isShownWithin(Gui, Ancestor): boolean
	local Gui1 = Gui
	while Gui1 ~= nil do
		if Gui1:IsA("GuiObject") and not Gui1.Visible then
			return false
		end
		if Gui1 == Ancestor then break end
		Gui1 = Gui1.Parent
	end
	return true
end

return function(p1, Enabled, p2, Ancestor, Enabled1)
	-- upvalues: isShownWithin (copy), FirstSelectableFunction (copy)
	if Enabled ~= false then
		p1.selectableVersion(Enabled)
	end
	local List = {}
	
	for _, value in { p1.screenDefaults(Enabled), p1.defaults(Enabled) } do
		local Object = value[p2]
		local FirstSelectableResult = if Object == nil or not Object:IsDescendantOf(Ancestor) or Enabled1 == true and not isShownWithin(Object, Ancestor) then nil else FirstSelectableFunction(Object, nil, Enabled1)
		
		if FirstSelectableResult ~= nil then
			table.insert(List, FirstSelectableResult)
		end
	end
	return List
end