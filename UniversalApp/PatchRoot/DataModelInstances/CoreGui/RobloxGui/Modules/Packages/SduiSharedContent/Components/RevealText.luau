local Components = script:FindFirstAncestor("Components")
local RevealText = Components.RevealText

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "RevealText" }, {
	viewModel = require(RevealText.RevealTextViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: RevealText (copy)
			return require(RevealText.View.React.RevealTextView)
		end
	}
})