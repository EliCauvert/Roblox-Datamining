local Parent = script:FindFirstAncestor("BuyRobuxHeaderWidgetDev").Parent.Parent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local _ = Parent.BuyRobuxHeaderWidget.Components.BuyRobuxHeaderWidget

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		showBadge = ConstantGetterModule(false),
		onActivated = function() end
	}
end