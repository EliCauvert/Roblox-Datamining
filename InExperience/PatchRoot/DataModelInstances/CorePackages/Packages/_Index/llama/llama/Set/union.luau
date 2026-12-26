-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(...)
	local T = {}
	
	for i = 1, select("#", ...) do
		for i1, _ in pairs(select(i, ...)) do
			T[i1] = true
		end
	end
	return T
end