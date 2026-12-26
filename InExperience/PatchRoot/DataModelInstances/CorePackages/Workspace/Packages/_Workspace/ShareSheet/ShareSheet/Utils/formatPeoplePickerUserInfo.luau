-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	formatDescription = function(List): string
		local List1 = {}
		
		for _, Value in List do
			if Value.username ~= nil and Value.username ~= "" then
				table.insert(List1, `@{Value.username}`)
			end
		end
		return table.concat(List1, ", ")
	end,
	formatTitle = function(List): string
		local Buffer = table.create(#List)
		
		for i, Value in List do
			Buffer[i] = Value.displayName
		end
		return table.concat(Buffer, ", ")
	end
}