local GameFilterMenu = script:FindFirstAncestor("GameFilterMenu")
local Parent = GameFilterMenu.Parent

return require(Parent.PageRuntime.routePage)(require(GameFilterMenu.Generated.GameFilterMenuDefinition), {
	viewModel = require(GameFilterMenu.GameFilterMenuViewModel),
	view = {
		react = function()
			-- upvalues: GameFilterMenu (copy)
			return require(GameFilterMenu.View.React.GameFilterMenuView)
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