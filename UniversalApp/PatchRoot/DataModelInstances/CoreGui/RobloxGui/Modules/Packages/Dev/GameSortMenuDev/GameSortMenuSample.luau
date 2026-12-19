local Parent = script:FindFirstAncestor("GameSortMenuDev").Parent.Parent
local _ = Parent.GameSortMenu
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		items = ConstantGetterModule({
			{ id = "default", text = "Recommended" },
			{ id = "top-rated", text = "Top Rated" },
			{ id = "most-played", text = "Most Played" }
		}),
		selectedSortId = ConstantGetterModule("default"),
		onItemChanged = function(_) end
	}
end