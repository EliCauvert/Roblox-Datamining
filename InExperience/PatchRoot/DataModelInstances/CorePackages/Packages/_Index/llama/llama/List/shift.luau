-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1, p2)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local p3 = p2 or 1
	local ValueType1 = type(p3)
	assert(ValueType1 == "number" and p3 % 1 == 0, "expected an integer for second argument, got " .. ValueType1)
	local T = {}
	
	for i = 1 + p3, #p1 do
		T[i - p3] = p1[i]
	end
	return T
end