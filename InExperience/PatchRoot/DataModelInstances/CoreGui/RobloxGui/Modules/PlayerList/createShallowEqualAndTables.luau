-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

return function(List)
	local T = {}
	
	for _, Value in List do
		T[Value] = true
	end
	return function(List, List1): boolean
		-- upvalues: T (copy)
		for i, Value in List do
			local Item = List1[i]
			
			if not T[i] then
				if Value ~= Item then
					return false
				end
				continue
			end
			if typeof(Value) ~= "table" or typeof(Item) ~= "table" then
				return false
			end
			for i1, Value1 in Value do
				if Value1 ~= Item[i1] then
					return false
				end
			end
			for i2, _ in Item do
				if Value[i2] == nil then
					return false
				end
			end
		end
		for i3, _ in List1 do
			if List[i3] == nil then
				return false
			end
		end
		return true
	end
end