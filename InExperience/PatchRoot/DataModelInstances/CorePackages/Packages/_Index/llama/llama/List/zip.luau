-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(...)
	local T = {}
	local Selected = select("#", ...)
	local Count = #select(1, ...)
	
	for i = 2, Selected do
		local Count1 = #select(i, ...)
		
		if Count1 < Count then
			Count = Count1
		end
	end
	for i1 = 1, Count do
		T[i1] = {}
		
		for i = 1, Selected do
			T[i1][i] = select(i, ...)[i1]
		end
	end
	return T
end