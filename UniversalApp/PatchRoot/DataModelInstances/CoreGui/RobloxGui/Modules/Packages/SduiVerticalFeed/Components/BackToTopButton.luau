local Components = script:FindFirstAncestor("Components")
local BackToTopButton = Components.BackToTopButton

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "BackToTopButton" }, {
	viewModel = require(BackToTopButton.BackToTopButtonViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: BackToTopButton (copy)
			return require(BackToTopButton.View.React.BackToTopButtonView)
		end
	}
})