local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiSharedContent.Components.ShimmerText.View.React.ShimmerTextView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiSharedContent.Components.ShimmerText.View.React.ShimmerTextView)
	
	return {
		text = "Thinking...",
		componentConfig = {
			componentType = "ShimmerText",
			props = {},
			analyticsContext = {}
		},
		analyticsContext = { analyticsData = {}, ancestorAnalyticsData = {} }
	}
end