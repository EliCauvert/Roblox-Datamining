-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(List, p1): string
	local List1 = {}
	
	for _, Value in List do
		local v1 = if p1 then p1[Value] else nil
		
		if v1 == 0 then
			table.insert(List1, `{Value} (must be empty)`)
		elseif v1 == nil then
			table.insert(List1, Value)
		else
			table.insert(List1, `{Value} (limit {v1} bytes)`)
		end
	end
	return table.concat(List1, ", ")
end