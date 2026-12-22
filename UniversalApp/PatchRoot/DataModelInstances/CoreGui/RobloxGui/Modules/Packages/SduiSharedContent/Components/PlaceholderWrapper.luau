local Components = script:FindFirstAncestor("Components")
local PlaceholderWrapper = Components.PlaceholderWrapper

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "PlaceholderWrapper" }, {
	viewModel = require(PlaceholderWrapper.PlaceholderWrapperViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: PlaceholderWrapper (copy)
			return require(PlaceholderWrapper.View.React.PlaceholderWrapperView)
		end
	}
})