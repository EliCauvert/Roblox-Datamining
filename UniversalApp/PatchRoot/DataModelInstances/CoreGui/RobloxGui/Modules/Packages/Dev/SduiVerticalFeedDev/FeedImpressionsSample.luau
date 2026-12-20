local Parent = script:FindFirstAncestor("SduiVerticalFeedDev").Parent.Parent
local _ = Parent.SduiVerticalFeed.Components.FeedImpressions
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		scrollingFrameRef = ConstantGetterModule({ current = nil }),
		impressionStamp = ConstantGetterModule(nil),
		hasVideoScrollDetector = ConstantGetterModule(false),
		onVideoScrollStart = function() end,
		onVideoScrollSettled = function(_) end
	}
end