-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(List, List1): boolean
	if List == nil or typeof(List) ~= "table" then
		return false
	end
	local T = {}
	
	for _, Value in List1 do
		T[Value] = true
	end
	for _, Value1 in List1 do
		if List[Value1] == nil or typeof(List[Value1]) ~= "number" then
			return false
		end
	end
	for i, _ in List do
		if not T[i] then
			return false
		end
	end
	return true
end