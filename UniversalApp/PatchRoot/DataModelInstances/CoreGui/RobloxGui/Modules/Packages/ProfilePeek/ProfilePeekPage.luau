local ProfilePeek = script:FindFirstAncestor("ProfilePeek")
local Parent = ProfilePeek.Parent

return require(Parent.PageRuntime.routePage)(require(ProfilePeek.Generated.ProfilePeekDefinition), {
	viewModel = require(ProfilePeek.ProfilePeekViewModel),
	view = {
		react = function()
			-- upvalues: ProfilePeek (copy)
			return require(ProfilePeek.View.React.ProfilePeekView)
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