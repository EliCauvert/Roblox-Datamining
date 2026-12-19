local Components = script:FindFirstAncestor("Components")
local CollectionGrid = Components.CollectionGrid
local v1 = require(Components.Parent.Parent.PageRuntime.defineGenericComponent)({ name = "CollectionGrid" }, {
	viewModel = require(CollectionGrid.CollectionGridViewModel),
	view = {
		react = function()
			-- upvalues: CollectionGrid (copy)
			return require(CollectionGrid.View.React.CollectionGridView)
		end
	}
})

return {
	definition = function()
		-- upvalues: v1 (copy)
		return v1.definition
	end,
	react = function()
		-- upvalues: v1 (copy)
		return (v1.react())
	end
}