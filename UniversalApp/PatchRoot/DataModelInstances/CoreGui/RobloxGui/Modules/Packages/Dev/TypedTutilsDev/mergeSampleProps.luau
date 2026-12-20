return function(Tbl, List)
	local Copy = table.clone(Tbl)
	
	if List then
		for i, value in List do
			Copy[i] = value
		end
	end
	return Copy
end