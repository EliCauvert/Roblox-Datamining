local Components = script:FindFirstAncestor("Components")
local GameSortDropDown = Components.GameSortDropDown

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "GameSortDropDown" }, {
	viewModel = require(GameSortDropDown.GameSortDropDownViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: GameSortDropDown (copy)
			return require(GameSortDropDown.View.React.GameSortDropDownView)
		end
	}
})