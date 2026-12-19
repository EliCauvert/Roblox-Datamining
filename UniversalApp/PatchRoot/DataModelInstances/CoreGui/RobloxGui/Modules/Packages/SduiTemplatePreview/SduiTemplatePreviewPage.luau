local SduiTemplatePreview = script:FindFirstAncestor("SduiTemplatePreview")
local Parent = SduiTemplatePreview.Parent

return require(Parent.PageRuntime.routePage)(require(SduiTemplatePreview.Generated.SduiTemplatePreviewDefinition), {
	viewModel = require(SduiTemplatePreview.SduiTemplatePreviewViewModel),
	view = {
		react = function()
			-- upvalues: SduiTemplatePreview (copy)
			return require(SduiTemplatePreview.View.React.SduiTemplatePreviewView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})