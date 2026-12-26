-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List, p1)
	local T = {}
	
	for i, Value in List do
		if not p1[i] then
			T[i] = Value
		end
	end
	return T
end