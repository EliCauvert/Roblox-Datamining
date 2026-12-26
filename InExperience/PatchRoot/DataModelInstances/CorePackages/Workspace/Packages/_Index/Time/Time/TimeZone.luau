-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Meta = setmetatable({}, {
	__index = function(_, p1)
		error(("Invalid TimeZone \"%s\""):format((tostring(p1))), 2)
	end
})
Meta.UTC = -2
Meta.Current = -1

return Meta