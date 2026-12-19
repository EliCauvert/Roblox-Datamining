local _ = script:FindFirstAncestor("SduiCollections").Parent

return table.freeze({
	nestedChildProps = function(p1)
		return table.freeze({
			collectionComponent = table.freeze({
				index = function(p2)
					-- upvalues: p1 (copy)
					return p1.props(p2).index
				end,
				selectionOrderBase = function(p2)
					-- upvalues: p1 (copy)
					return p1.props(p2).selectionOrderBase
				end,
				startRow = function(p2)
					-- upvalues: p1 (copy)
					return p1.props(p2).startRow
				end
			})
		})
	end
})