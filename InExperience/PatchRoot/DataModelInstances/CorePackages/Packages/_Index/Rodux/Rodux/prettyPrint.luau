-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local function prettyPrint(List, p1): string
	-- upvalues: prettyPrint (copy)
	local p2 = p1 or 0
	local List1 = {}
	
	if typeof(List) == "table" then
		table.insert(List1, "{\n")
		
		for i, Value in pairs(List) do
			table.insert(List1, ("    "):rep(p2 + 1))
			table.insert(List1, (tostring(i)))
			table.insert(List1, " = ")
			table.insert(List1, prettyPrint(Value, p2 + 1))
			table.insert(List1, "\n")
		end
		table.insert(List1, ("    "):rep(p2))
		table.insert(List1, "}")
	elseif typeof(List) == "string" then
		table.insert(List1, string.format("%q", List))
		table.insert(List1, " (string)")
	else
		table.insert(List1, (tostring(List)))
		table.insert(List1, " (")
		table.insert(List1, (typeof(List)))
		table.insert(List1, ")")
	end
	return table.concat(List1, "")
end

return prettyPrint