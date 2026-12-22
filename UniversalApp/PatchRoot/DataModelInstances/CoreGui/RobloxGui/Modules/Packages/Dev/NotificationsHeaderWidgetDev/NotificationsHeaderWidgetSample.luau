local Parent = script:FindFirstAncestor("NotificationsHeaderWidgetDev").Parent.Parent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local _ = Parent.NotificationsHeaderWidget.Components.NotificationsHeaderWidget

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		badge = ConstantGetterModule(0),
		onActivated = function() end
	}
end