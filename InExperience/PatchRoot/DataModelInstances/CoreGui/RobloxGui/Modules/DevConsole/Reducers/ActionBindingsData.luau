-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local ActionBindingsUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ActionBindingsUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: ActionBindingsUpdateSearchFilterModule (copy), ImmutableModule (copy)
	local p3 = p1 or { bindingsSearchTerm = "" }
	
	return if p2.type == ActionBindingsUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "bindingsSearchTerm", p2.searchTerm) else p3
end