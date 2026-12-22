local Components = script:FindFirstAncestor("Components")
local ShimmerText = Components.ShimmerText

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: ShimmerText (copy)
			return require(ShimmerText.View.React.ShimmerTextView)
		end
	}
})