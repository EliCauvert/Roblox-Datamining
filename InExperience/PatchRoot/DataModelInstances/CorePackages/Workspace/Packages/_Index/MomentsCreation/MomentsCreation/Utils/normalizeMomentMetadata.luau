-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function normalizeValue(List)
	-- upvalues: normalizeValue (copy)
	if typeof(List) == "EnumItem" then
		return List.Name
	end
	if typeof(List) ~= "table" then
		return List
	end
	local T = {}
	
	for i, Value in List do
		T[i] = normalizeValue(Value)
	end
	return T
end

return normalizeValue