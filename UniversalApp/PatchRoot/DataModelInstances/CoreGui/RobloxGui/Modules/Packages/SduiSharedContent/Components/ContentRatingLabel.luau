local Components = script:FindFirstAncestor("Components")
local ContentRatingLabel = Components.ContentRatingLabel

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: ContentRatingLabel (copy)
			return require(ContentRatingLabel.View.React.ContentRatingLabelView)
		end
	}
})