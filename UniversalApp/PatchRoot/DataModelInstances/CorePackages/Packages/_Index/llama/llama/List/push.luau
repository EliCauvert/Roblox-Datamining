-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, ...)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local T = {}
	local CountP0 = #p1
	
	for i = 1, CountP0 do
		T[i] = p1[i]
	end
	for i = 1, select("#", ...) do
		T[CountP0 + i] = select(i, ...)
	end
	return T
end