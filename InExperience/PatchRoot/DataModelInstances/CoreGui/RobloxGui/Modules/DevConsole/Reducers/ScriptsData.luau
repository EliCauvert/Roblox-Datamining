-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local ClientScriptsUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ClientScriptsUpdateSearchFilter)
local ServerScriptsUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ServerScriptsUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: ClientScriptsUpdateSearchFilterModule (copy), ImmutableModule (copy), ServerScriptsUpdateSearchFilterModule (copy)
	local p3 = p1 or {
		clientSearchTerm = "",
		serverSearchTerm = "",
		clientTypeFilters = {},
		serverTypeFilters = {}
	}
	
	return if p2.type == ClientScriptsUpdateSearchFilterModule.name then ImmutableModule.JoinDictionaries(p3, {
		clientSearchTerm = p2.searchTerm,
		clientTypeFilters = ImmutableModule.JoinDictionaries(p3.clientTypeFilters, p2.filterTypes)
	}) elseif p2.type == ServerScriptsUpdateSearchFilterModule.name then ImmutableModule.JoinDictionaries(p3, {
		serverSearchTerm = p2.searchTerm,
		serverTypeFilters = ImmutableModule.JoinDictionaries(p3.serverTypeFilters, p2.filterTypes)
	}) else p3
end