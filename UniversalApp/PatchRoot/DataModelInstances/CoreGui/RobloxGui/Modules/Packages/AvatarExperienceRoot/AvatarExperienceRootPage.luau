local AvatarExperienceRoot = script:FindFirstAncestor("AvatarExperienceRoot")
local Parent = AvatarExperienceRoot.Parent

return require(Parent.PageRuntime.routePage)(require(AvatarExperienceRoot.Generated.AvatarExperienceRootDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	view = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.blankView)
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