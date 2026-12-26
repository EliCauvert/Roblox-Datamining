-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return {
	findFirstDescendant = function(Object, ClassName, Callback)
		for _, Descendant in Object:GetDescendants() do
			if Descendant:IsA(ClassName) and (Callback == nil or Callback(Descendant)) then
				return Descendant
			end
		end
		return nil
	end,
	findAllDescendants = function(Object, ClassName)
		local List = {}
		
		for _, Descendant in Object:GetDescendants() do
			if Descendant:IsA(ClassName) then
				table.insert(List, Descendant)
			end
		end
		return List
	end
}