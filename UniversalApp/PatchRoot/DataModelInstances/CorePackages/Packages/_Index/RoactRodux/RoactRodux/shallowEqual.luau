-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(List, List1): boolean
	if List == nil then
		return List1 == nil
	end
	if List1 == nil then
		return List == nil
	end
	for i, Value in pairs(List) do
		if Value ~= List1[i] then
			return false
		end
	end
	for i1, Value1 in pairs(List1) do
		if Value1 ~= List[i1] then
			return false
		end
	end
	return true
end