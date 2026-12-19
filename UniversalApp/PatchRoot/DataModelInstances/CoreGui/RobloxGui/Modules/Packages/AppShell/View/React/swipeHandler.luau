return function(List, Callback)
	return function(_, Value)
		-- upvalues: List (copy), Callback (copy)
		if table.find(List, Value) ~= nil then
			Callback()
		end
	end
end