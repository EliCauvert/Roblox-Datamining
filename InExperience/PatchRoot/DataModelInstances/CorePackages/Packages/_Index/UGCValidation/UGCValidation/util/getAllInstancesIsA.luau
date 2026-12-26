-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Object, ClassName)
	local Success, _ = pcall(Instance.new, ClassName)
	assert(Success, `{ClassName} does not exist. Did you make a typo?`)
	local Descendants = Object:GetDescendants()
	table.insert(Descendants, Object)
	local List = {}
	
	for _, Descendant in Descendants do
		if Descendant:IsA(ClassName) then
			table.insert(List, Descendant)
		end
	end
	return List
end