-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local DataStoresUpdateSearchFilterModule = require(script.Parent.Parent.Actions.DataStoresUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: DataStoresUpdateSearchFilterModule (copy), ImmutableModule (copy)
	local p3 = p1 or { storesSearchTerm = "" }
	
	return if p2.type == DataStoresUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "storesSearchTerm", p2.searchTerm) else p3
end