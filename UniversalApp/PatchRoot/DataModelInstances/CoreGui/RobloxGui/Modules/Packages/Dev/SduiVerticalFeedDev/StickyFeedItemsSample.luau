local Parent = script:FindFirstAncestor("SduiVerticalFeedDev").Parent.Parent
local _ = Parent.SduiVerticalFeed.Components.StickyFeedItems
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		header = ConstantGetterModule({
			contentTag = "sticky-feed-items",
			paddingTop = 8,
			paddingBottom = 8,
			rows = {},
			contentLayout = { Padding = UDim.new(0, 8) }
		})
	}
end