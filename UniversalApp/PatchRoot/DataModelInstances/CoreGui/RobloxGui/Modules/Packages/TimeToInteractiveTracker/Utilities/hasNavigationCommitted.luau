local MilestoneNamesModule = require(script:FindFirstAncestor("TimeToInteractiveTracker").Milestones.MilestoneNames)

return function(p1): boolean
	-- upvalues: MilestoneNamesModule (copy)
	if p1 == nil or p1.milestones == nil then
		return false
	end
	for _, milestone in p1.milestones do
		if milestone.name == MilestoneNamesModule.NavigationCommitted then
			return true
		end
	end
	return false
end