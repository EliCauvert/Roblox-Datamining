-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1, p2, p3)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local CountP0 = #p1
	local p4 = p2 or 1
	local p5 = p3 or CountP0
	assert(p4 <= p5, "start index must be less than or equal to end index")
	local T = {}
	local Index = 1
	
	for i = math.max(1, p4), math.min(p5, CountP0) do
		T[Index] = p1[i]
		Index += 1
	end
	return T
end