-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(...)
	local List = { ... }
	local CountList = #List
	local Index = 1
	
	return function()
		-- upvalues: Index (ref), CountList (copy), List (copy)
		local List1 = nil
		while Index <= CountList do
			List1 = { List[Index]() }
			
			if List1[1] ~= nil then
				return table.unpack(List1)
			end
			Index += 1
		end
		return nil
	end
end