-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1, p2: number, p3)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local CountP0 = #p1
	assert(p2 <= CountP0, "index must be less than or equal to the list length")
	assert(p2 >= 1, "index must be greater than or equal to 1")
	local T = {}
	local Index = 1
	
	for i = 1, CountP0 do
		if i == p2 then
			T[Index] = p3
		else
			T[Index] = p1[i]
		end
		Index += 1
	end
	return T
end