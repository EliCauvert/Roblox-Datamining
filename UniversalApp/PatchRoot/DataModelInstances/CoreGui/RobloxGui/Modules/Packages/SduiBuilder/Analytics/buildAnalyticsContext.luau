local _ = script:FindFirstAncestor("SduiBuilder")
local Frozen = table.freeze({})

return function(p1, Tbl)
	-- upvalues: Frozen (copy)
	local Copy = table.clone(p1 and p1.ancestorAnalyticsData or Frozen)
	
	for i, value in p1 and p1.analyticsData or Frozen do
		Copy[i] = value
	end
	return {
		analyticsData = if Tbl then table.clone(Tbl) else Frozen,
		ancestorAnalyticsData = Copy,
		getCollectionData = if p1 and p1.getCollectionData then function(_)
			-- upvalues: p1 (copy)
			local GetCollectionDataFunction = p1.getCollectionData
			
			return if GetCollectionDataFunction then GetCollectionDataFunction(p1) else nil
		end else nil
	}
end