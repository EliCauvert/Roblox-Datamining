-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(List, ...)
	local T = {}
	
	for i, _ in pairs(List) do
		T[i] = true
	end
	for i1 = 1, select("#", ...) do
		T[select(i1, ...)] = true
	end
	return T
end