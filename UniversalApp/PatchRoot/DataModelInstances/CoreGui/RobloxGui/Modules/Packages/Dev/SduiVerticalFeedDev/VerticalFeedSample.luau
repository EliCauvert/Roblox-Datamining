local Parent = script:FindFirstAncestor("SduiVerticalFeedDev").Parent.Parent
local _ = Parent.SduiVerticalFeed.Components.VerticalFeed
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		contentTag = ConstantGetterModule("vertical-feed"),
		layoutOrder = ConstantGetterModule(1),
		backgroundStyle = ConstantGetterModule(nil),
		rows = ConstantGetterModule({}),
		isReady = ConstantGetterModule(true),
		stickyGap = ConstantGetterModule(nil),
		topMargin = ConstantGetterModule(16),
		pageBottomPadding = ConstantGetterModule(24),
		backToTop = ConstantGetterModule(nil),
		impressions = ConstantGetterModule(nil),
		onContentRef = function(_) end,
		onListLayoutRef = function(_) end
	}
end