local _ = script:FindFirstAncestor("SduiSharedContent").Parent

return table.freeze({
	startRow = function(p1, p2)
		local PropsResult = p1.props(p2)
		
		return PropsResult.startRow or PropsResult.index
	end,
	nestedChildProps = function(p1)
		local Frozen = table.freeze({
			index = function(p2)
				-- upvalues: p1 (copy)
				return p1.props(p2).index
			end,
			startRow = function(p2)
				-- upvalues: p1 (copy)
				local PropsResult = p1.props(p2)
				
				return PropsResult.startRow or PropsResult.index
			end
		})
		
		return table.freeze({ content = Frozen, footer = Frozen })
	end
})