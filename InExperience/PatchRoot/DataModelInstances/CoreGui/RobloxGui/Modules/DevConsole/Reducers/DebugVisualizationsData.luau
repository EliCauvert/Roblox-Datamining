-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local DebugVisualizationsUpdateSearchFilterModule = require(script.Parent.Parent.Actions.DebugVisualizationsUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: ImmutableModule (copy), DebugVisualizationsUpdateSearchFilterModule (copy)
	local p3 = p1 or {
		debugVisualizationsSearchTerm = "",
		debugVisualizationsTypeFilters = {}
	}
	local DebugVisualizationsTypeFilters = if p2.filterTypes == nil then p3.debugVisualizationsTypeFilters else ImmutableModule.JoinDictionaries(p3.debugVisualizationsTypeFilters, p2.filterTypes)
	
	if p2.type == DebugVisualizationsUpdateSearchFilterModule.name then
		return ImmutableModule.JoinDictionaries(p3, {
			debugVisualizationsSearchTerm = p2.searchTerm,
			debugVisualizationsTypeFilters = DebugVisualizationsTypeFilters
		})
	else
		return p3
	end
end