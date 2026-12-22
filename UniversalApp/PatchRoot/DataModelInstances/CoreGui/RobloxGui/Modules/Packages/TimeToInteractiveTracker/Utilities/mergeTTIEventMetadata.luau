local _ = script:FindFirstAncestor("TimeToInteractiveTracker")

return function(Tbl, List)
	local Copy = table.clone(Tbl)
	
	for i, value in List do
		Copy[i] = value
	end
	return Copy
end