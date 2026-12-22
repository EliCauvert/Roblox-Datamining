return function(Callback: (any) -> ())
	local List = {}
	Callback(function()
		-- upvalues: List (copy)
		table.clear(List)
	end)
	
	return function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
		
		return p1
	end
end