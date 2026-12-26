-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local function deepEqual(List, List1, p1): boolean
	-- upvalues: deepEqual (copy)
	if List == List1 then
		return true
	end
	local ValueType = type(List)
	
	if ValueType ~= type(List1) then
		return false
	end
	if ValueType ~= "table" then
		return false
	end
	if not p1 then
		local Meta = getmetatable(List)
		
		if Meta and Meta.__eq then
			return List == List1
		end
	end
	local T = {}
	
	for i, Value in pairs(List) do
		local Item = List1[i]
		
		if Item == nil or not deepEqual(Value, Item, p1) then
			return false
		end
		T[i] = true
	end
	for i, _ in pairs(List1) do
		if not T[i] then
			return false
		end
	end
	return true
end

return deepEqual