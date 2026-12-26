-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return function(p1, ...)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local Selected: number = select("#", ...)
	local T = {}
	
	for i = 1, Selected do
		T[i] = select(i, ...)
	end
	for i = 1, #p1 do
		T[Selected + i] = p1[i]
	end
	return T
end