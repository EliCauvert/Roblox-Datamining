local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent
local _ = Parent.SduiSharedContent.Components.AiOverview
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		titleComponent = ConstantGetterModule(nil),
		descriptionComponent = ConstantGetterModule(nil),
		content = ConstantGetterModule(nil),
		footer = ConstantGetterModule(nil),
		compactHeight = ConstantGetterModule(nil),
		headerGap = ConstantGetterModule(4),
		sectionGap = ConstantGetterModule(12),
		backgroundStyle = ConstantGetterModule(nil),
		layoutOrder = ConstantGetterModule(nil),
		testId = ConstantGetterModule(nil),
		expandButtonText = ConstantGetterModule("Show more"),
		isCompact = ConstantGetterModule(false),
		shouldReserveCompactHeight = ConstantGetterModule(false),
		useCompactViewport = ConstantGetterModule(false),
		targetViewportHeight = ConstantGetterModule(0),
		isExpanding = ConstantGetterModule(false),
		isReducedMotion = ConstantGetterModule(false),
		onHeaderHeight = function(_) end,
		onContentHeight = function(_) end,
		onExpand = function() end,
		onExpansionComplete = function() end
	}
end