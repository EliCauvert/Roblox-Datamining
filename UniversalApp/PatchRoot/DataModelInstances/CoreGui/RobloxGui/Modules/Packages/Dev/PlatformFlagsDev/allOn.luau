return function(Tbl)
	local Copy = table.clone(Tbl)
	
	for i, value in Copy do
		if type(value) == "boolean" then
			Copy[i] = true
		end
	end
	return Copy
end