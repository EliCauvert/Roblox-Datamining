local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiSharedContent.Components.LinkText.View.React.LinkTextView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiSharedContent.Components.LinkText.View.React.LinkTextView)
	
	return {
		text = "By continuing you accept the {linkStart}Terms of Use{linkEnd}.",
		componentConfig = {
			componentType = "LinkText",
			props = {},
			analyticsContext = {}
		},
		analyticsContext = { analyticsData = {}, ancestorAnalyticsData = {} }
	}
end