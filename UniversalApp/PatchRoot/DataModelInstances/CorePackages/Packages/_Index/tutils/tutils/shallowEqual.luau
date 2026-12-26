-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

return function(List, List1, p1): boolean
	if not List or not List1 then
		return false
	end
	if List == List1 then
		return true
	end
	if not p1 then
		p1 = {}
	end
	for i, Value in pairs(List) do
		if List1[i] ~= Value and not p1[i] then
			return false
		end
	end
	for i1, Value1 in pairs(List1) do
		if List[i1] ~= Value1 and not p1[i1] then
			return false
		end
	end
	return true
end