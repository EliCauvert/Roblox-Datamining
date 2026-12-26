-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local ServerJobsUpdateSearchFilterModule = require(script.Parent.Parent.Actions.ServerJobsUpdateSearchFilter)

return function(p1, p2)
	-- upvalues: ServerJobsUpdateSearchFilterModule (copy), ImmutableModule (copy)
	local p3 = p1 or { jobsSearchTerm = "" }
	
	return if p2.type == ServerJobsUpdateSearchFilterModule.name then ImmutableModule.Set(p3, "jobsSearchTerm", p2.searchTerm) else p3
end