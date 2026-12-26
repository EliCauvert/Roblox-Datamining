-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Count = 1
local Meta = setmetatable({}, { __mode = "k" })

return function(Key)
	-- upvalues: Meta (copy), Count (ref)
	if Key == nil then
		return 0
	end
	local Entry = Meta[Key]
	
	if not Entry then
		Entry = Count
		Count += 1
		Meta[Key] = Entry
	end
	return Entry
end