-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local function deepCopy(Key, p1)
	-- upvalues: deepCopy (copy)
	if type(Key) ~= "table" then
		return Key
	end
	if p1 and p1[Key] then
		return p1[Key]
	end
	local p2 = p1 or {}
	local Meta = setmetatable({}, (getmetatable(Key)))
	p2[Key] = Meta
	
	for i, Value in pairs(Key) do
		Meta[deepCopy(i, p2)] = deepCopy(Value, p2)
	end
	return Meta
end

return deepCopy