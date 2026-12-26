-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local ServerStatsUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ServerStatsUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: ServerStatsUpdateSearchFilterModule (copy), ImmutableModule (copy)
	local p3 = p1 or { statsSearchTerm = "" }
	
	return if p2.type == ServerStatsUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "statsSearchTerm", p2.searchTerm) else p3
end