-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function deepEqual(List, List1): boolean
	-- upvalues: deepEqual (copy)
	if List == List1 then
		return true
	end
	if type(List) ~= "table" or type(List1) ~= "table" then
		return false
	end
	for i, Value in List do
		if not deepEqual(Value, List1[i]) then
			return false
		end
	end
	for i1 in List1 do
		if List[i1] == nil then
			return false
		end
	end
	return true
end

return deepEqual