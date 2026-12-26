-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List, List1)
	local T = {}
	
	for i, Value in pairs(List) do
		if List1[i] ~= List[i] then
			T[i] = Value
		end
	end
	for i, Value in pairs(List1) do
		if List1[i] ~= List[i] then
			T[i] = Value
		end
	end
	return T
end