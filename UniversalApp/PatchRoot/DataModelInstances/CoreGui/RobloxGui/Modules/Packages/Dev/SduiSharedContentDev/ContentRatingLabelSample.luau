local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiSharedContent.Components.ContentRatingLabel.View.React.ContentRatingLabelView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiSharedContent.Components.ContentRatingLabel.View.React.ContentRatingLabelView)
	
	return {
		mode = "iarc",
		title = "Ages 13+",
		description = "Violence, Blood",
		width = 450
	}
end