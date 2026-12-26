-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Methods = {
	cloneFrozen = function(Tbl)
		return (table.freeze(table.clone(Tbl)))
	end,
	containsEqual = function(p1, p2, List): boolean
		for _, Value in List do
			if p1[Value] ~= p2[Value] then
				return false
			end
		end
		return true
	end
}

function Methods.optionalContainsEqual(p3, p4, p5)
	-- upvalues: Methods (copy)
	return p3 == p4 or p3 ~= nil and (p4 ~= nil and Methods.containsEqual(p3, p4, p5))
end

function Methods.equal(List, List1): boolean
	if List == List1 then
		return true
	end
	for i, Value in List do
		if List1[i] ~= Value then
			return false
		end
	end
	for i1, Value1 in List1 do
		if List[i1] ~= Value1 then
			return false
		end
	end
	return true
end

return table.freeze(Methods)