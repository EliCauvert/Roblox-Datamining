local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local MilestoneNamesModule = require(TimeToInteractiveTracker.Milestones.MilestoneNames)
local NavigationEventPrefixModule = require(TimeToInteractiveTracker.Utilities.navigationEventPrefix)
local HasNavigationCommittedModule = require(TimeToInteractiveTracker.Utilities.hasNavigationCommitted)

return function(p1, Text)
	-- upvalues: NavigationEventPrefixModule (copy), HasNavigationCommittedModule (copy), MilestoneNamesModule (copy)
	local Text1 = NavigationEventPrefixModule .. Text
	local Event = p1.getEvent(Text1)
	
	if not Event or not Event.startTime or Event.isSent then return end
	if not HasNavigationCommittedModule(Event) then
		p1.trackMilestone(Text1, MilestoneNamesModule.NavigationCommitted)
		
		return
	end
end