-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local ConstantsModule = require(TimeToInteractiveTracker.Milestones.constants)
local _ = require(TimeToInteractiveTracker.Stores.types)

return function(p1): boolean
	-- upvalues: ConstantsModule (copy)
	if p1 == nil or p1.milestones == nil then
		return false
	end
	for _, Milestone in p1.milestones do
		if Milestone.name == ConstantsModule.NavigationCommitted then
			return true
		end
	end
	return false
end