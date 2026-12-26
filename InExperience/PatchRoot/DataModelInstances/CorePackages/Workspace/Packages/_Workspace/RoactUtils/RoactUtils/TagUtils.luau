-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	combineReactTags = function(...)
		local Packed = table.pack(...)
		local List = {}
		
		for i = 1, Packed.n do
			local Entry = Packed[i]
			
			if Entry and Entry ~= "" then
				table.insert(List, Entry)
			end
		end
		return if #List > 0 then table.concat(List, " ") else nil
	end
}