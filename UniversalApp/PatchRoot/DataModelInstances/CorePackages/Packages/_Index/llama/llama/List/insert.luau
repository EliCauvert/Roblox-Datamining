-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1, p2: number, ...)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local CountP0 = #p1
	assert(p2 >= 1 and p2 <= CountP0 + 1, "index must be in bounds of list")
	local T = {}
	local Index = 1
	
	for i = 1, CountP0 do
		if i == p2 then
			for i1 = 1, select("#", ...) do
				T[Index] = select(i1, ...)
				Index += 1
			end
		end
		T[Index] = p1[i]
		Index += 1
	end
	return T
end