-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local ClientNetworkUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ClientNetworkUpdateSearchFilter)
local ServerNetworkUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ServerNetworkUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: ClientNetworkUpdateSearchFilterModule (copy), ImmutableModule (copy), ServerNetworkUpdateSearchFilterModule (copy)
	local p3 = p1 or { clientSearchTerm = "", serverSearchTerm = "" }
	
	return if p2.type == ClientNetworkUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "clientSearchTerm", p2.searchTerm) elseif p2.type == ServerNetworkUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "serverSearchTerm", p2.searchTerm) else p3
end