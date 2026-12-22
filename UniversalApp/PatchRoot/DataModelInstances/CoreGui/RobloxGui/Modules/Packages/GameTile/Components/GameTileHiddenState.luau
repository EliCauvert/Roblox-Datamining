local Components = script:FindFirstAncestor("Components")
local GameTileHiddenState = Components.GameTileHiddenState

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: GameTileHiddenState (copy)
			return require(GameTileHiddenState.View.React.GameTileHiddenStateView)
		end
	}
})