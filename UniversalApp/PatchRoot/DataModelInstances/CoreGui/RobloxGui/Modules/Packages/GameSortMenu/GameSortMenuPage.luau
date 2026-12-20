local GameSortMenu = script:FindFirstAncestor("GameSortMenu")
local Parent = GameSortMenu.Parent

return require(Parent.PageRuntime.routePage)(require(GameSortMenu.Generated.GameSortMenuDefinition), {
	viewModel = require(GameSortMenu.GameSortMenuViewModel),
	view = {
		react = function()
			-- upvalues: GameSortMenu (copy)
			return require(GameSortMenu.View.React.GameSortMenuView)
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