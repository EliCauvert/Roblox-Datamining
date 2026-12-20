local Components = script:FindFirstAncestor("Components")
local VirtualGameItemText = Components.VirtualGameItemText

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "VirtualGameItemText" }, {
	viewModel = require(VirtualGameItemText.VirtualGameItemTextViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: VirtualGameItemText (copy)
			return require(VirtualGameItemText.View.React.VirtualGameItemTextView)
		end
	}
})