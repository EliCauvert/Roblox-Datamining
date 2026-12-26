-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return {
	keysToString = function(List, Separator: string, p1): string
		local List1 = {}
		
		for i in List do
			table.insert(List1, (tostring(i)))
		end
		if p1 then
			table.sort(List1)
		end
		return table.concat(List1, Separator)
	end
}