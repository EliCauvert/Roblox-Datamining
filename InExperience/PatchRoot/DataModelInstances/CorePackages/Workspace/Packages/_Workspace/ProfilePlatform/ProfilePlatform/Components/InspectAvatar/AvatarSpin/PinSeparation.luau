-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

return {
	resolve = function(Tbl, p1)
		local Copy = table.clone(Tbl)
		table.sort(Copy, function(A, B): boolean
			return if A.priority == B.priority then A.id < B.id else B.priority < A.priority
		end)
		local PreviouslyHidden = p1.previouslyHidden or {}
		local Hysteresis = p1.hysteresis or 0
		local List = {}
		local T = {}
		local Flag = nil
		
		for _, Value in Copy do
			local NewMinDistance = p1.minDistance + (if PreviouslyHidden[Value.id] then Hysteresis else 0)
			Flag = false
			
			for _, Value1 in List do
				if (Value.position - Value1.position).Magnitude < NewMinDistance then
					Flag = true
					break
				end
			end
			if Flag then
				T[Value.id] = true
			else
				table.insert(List, Value)
			end
		end
		return T
	end,
	pinStatesEqual = function(List, List1): boolean
		for i, Value in List do
			local Item = List1[i]
			
			if not Item or Item.position ~= Value.position or Item.opacity ~= Value.opacity or Item.isFocused ~= Value.isFocused then
				return false
			end
		end
		for i1 in List1 do
			if not List[i1] then
				return false
			end
		end
		return true
	end
}