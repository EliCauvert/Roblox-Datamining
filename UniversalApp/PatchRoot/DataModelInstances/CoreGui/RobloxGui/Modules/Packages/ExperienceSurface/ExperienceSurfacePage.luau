local ExperienceSurface = script:FindFirstAncestor("ExperienceSurface")
local Parent = ExperienceSurface.Parent

return require(Parent.PageRuntime.routePage)(require(ExperienceSurface.Generated.ExperienceSurfaceDefinition), {
	viewModel = require(ExperienceSurface.ExperienceSurfaceViewModel),
	view = {
		react = function()
			-- upvalues: ExperienceSurface (copy)
			return require(ExperienceSurface.View.React.ExperienceSurfaceView)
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