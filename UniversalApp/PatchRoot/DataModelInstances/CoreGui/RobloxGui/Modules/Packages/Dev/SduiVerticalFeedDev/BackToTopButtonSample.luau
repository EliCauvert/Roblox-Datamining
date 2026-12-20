local Parent = script:FindFirstAncestor("SduiVerticalFeedDev").Parent.Parent
local _ = Parent.SduiVerticalFeed.Components.BackToTopButton
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		text = ConstantGetterModule("Back to top"),
		layoutOrder = ConstantGetterModule(1),
		onActivated = function(_) end
	}
end