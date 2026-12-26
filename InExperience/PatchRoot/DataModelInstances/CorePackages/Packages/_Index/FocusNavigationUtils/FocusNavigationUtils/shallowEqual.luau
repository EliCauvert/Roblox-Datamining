-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List, List1): boolean
	for i, Value in List do
		if List1[i] ~= Value then
			return false
		end
	end
	for i1, Value1 in List1 do
		if List[i1] ~= Value1 then
			return false
		end
	end
	return true
end