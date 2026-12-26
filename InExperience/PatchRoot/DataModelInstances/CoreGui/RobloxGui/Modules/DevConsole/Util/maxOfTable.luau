-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(List, p1)
	local T = {}
	
	for i, Value in pairs(List) do
		if not p1[i] then
			error("tables did not have matching indices")
			
			return
		end
		T[i] = Value < p1[i] and p1[i] or Value
	end
	return T
end