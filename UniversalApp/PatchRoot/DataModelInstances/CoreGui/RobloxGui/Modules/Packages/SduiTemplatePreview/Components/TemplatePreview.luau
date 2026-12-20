local Components = script:FindFirstAncestor("Components")

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "TemplatePreview" }, {
	viewModel = require(Components.TemplatePreview.TemplatePreviewViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: Components (copy)
			return require(Components.Parent.View.React.SduiTemplatePreviewView)
		end
	}
})