local _ = script:FindFirstAncestor("MockListPage").Parent

return table.freeze({
	name = "MockListCell",
	viewModel = function(p1)
		return {
			label = function(p2)
				-- upvalues: p1 (copy)
				return p1.inputs(p2).label
			end,
			activate = function() end
		}
	end
})