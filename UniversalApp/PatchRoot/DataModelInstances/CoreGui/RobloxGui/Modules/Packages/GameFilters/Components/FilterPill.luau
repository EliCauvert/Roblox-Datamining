local Components = script:FindFirstAncestor("Components")
local FilterPill = Components.FilterPill

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FilterPill" }, {
	viewModel = require(FilterPill.FilterPillViewModel),
	extensions = {
		key = function(p1)
			return p1.filter.filterId
		end
	},
	view = {
		react = function()
			-- upvalues: FilterPill (copy)
			return require(FilterPill.View.React.FilterPillView)
		end
	}
})