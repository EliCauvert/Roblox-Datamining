-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local function populateListFromIds(List, p1)
	-- upvalues: populateListFromIds (copy)
	local List1 = {}
	
	for _, Value in ipairs(List) do
		if type(Value) == "table" then
			table.insert(List1, populateListFromIds(Value, p1))
		else
			table.insert(List1, p1[Value])
		end
	end
	return List1
end

return populateListFromIds