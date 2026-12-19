local SduiDialogRoute = script:FindFirstAncestor("SduiDialogRoute")
local Parent = SduiDialogRoute.Parent

return require(Parent.PageRuntime.routePage)(require(SduiDialogRoute.Generated.SduiDialogRouteDefinition), {
	viewModel = require(SduiDialogRoute.SduiDialogRouteViewModel),
	view = {
		react = function()
			-- upvalues: SduiDialogRoute (copy)
			return require(SduiDialogRoute.View.React.SduiDialogRouteView)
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