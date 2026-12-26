-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(...)
	local T = {}
	
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		
		if Selected ~= nil then
			for i1, Value in pairs(Selected) do
				T[i1] = Value
			end
		end
	end
	return T
end