local GameDetailsSquad = script:FindFirstAncestor("GameDetailsSquad")
local Parent = GameDetailsSquad.Parent

return require(Parent.PageRuntime.routePage)(require(GameDetailsSquad.Generated.GameDetailsSquadDefinition), {
	viewModel = require(GameDetailsSquad.GameDetailsSquadViewModel),
	view = {
		react = function()
			-- upvalues: GameDetailsSquad (copy)
			return require(GameDetailsSquad.View.React.GameDetailsSquadView)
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