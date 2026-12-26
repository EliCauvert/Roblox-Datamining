-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

return function(List, List1): boolean
	if List == List1 then
		return true
	end
	for i, Value in pairs(List) do
		local Item = List1[i]
		
		if Item == nil then
			return false
		end
		if Value.kind ~= Item.kind or Value.keyCode ~= Item.keyCode or Value.action ~= Item.action then
			return false
		end
		local Meta = Value.meta
		local Meta1 = Item.meta
		
		if Meta ~= Meta1 then
			if typeof(Meta) ~= "table" or typeof(Meta1) ~= "table" then
				return false
			end
			for i1, Value1 in pairs(Meta) do
				if Value1 ~= Meta1[i1] then
					return false
				end
			end
			for i2 in pairs(Meta1) do
				if Meta[i2] == nil then
					return false
				end
			end
		end
	end
	for i3 in pairs(List1) do
		if List[i3] == nil then
			return false
		end
	end
	return true
end