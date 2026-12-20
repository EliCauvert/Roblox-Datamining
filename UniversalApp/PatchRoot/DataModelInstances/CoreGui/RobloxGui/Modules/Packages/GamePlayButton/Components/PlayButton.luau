local Components = script:FindFirstAncestor("Components")
local PlayButton = Components.PlayButton

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "PlayButton" }, {
	viewModel = require(PlayButton.ViewModel.PlayButtonViewModel),
	extensions = {
		key = function(p1)
			return p1.universeId
		end
	},
	view = {
		react = function()
			-- upvalues: PlayButton (copy)
			return require(PlayButton.View.React.PlayButtonView)
		end
	}
})