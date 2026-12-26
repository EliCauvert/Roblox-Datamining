-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local ClientMemoryUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ClientMemoryUpdateSearchFilter)
local ServerMemoryUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ServerMemoryUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: ClientMemoryUpdateSearchFilterModule (copy), ImmutableModule (copy), ServerMemoryUpdateSearchFilterModule (copy)
	local p3 = p1 or { clientSearchTerm = "", serverSearchTerm = "" }
	
	return if p2.type == ClientMemoryUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "clientSearchTerm", p2.searchTerm) elseif p2.type == ServerMemoryUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "serverSearchTerm", p2.searchTerm) else p3
end