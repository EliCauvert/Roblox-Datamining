-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2, p3)
	local T = {}
	local CountP0 = #p1
	assert(p2 <= CountP0, "index must be less or equal than the list length")
	
	for i = 1, CountP0 do
		if i == p2 then
			T[i] = p3
		else
			T[i] = p1[i]
		end
	end
	return T
end