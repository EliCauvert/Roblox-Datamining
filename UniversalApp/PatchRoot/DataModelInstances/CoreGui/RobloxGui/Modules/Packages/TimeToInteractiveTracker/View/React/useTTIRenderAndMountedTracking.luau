local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MilestoneNamesModule = require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames)
local GetTimeToInteractiveStoreModule = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)

return function(p1)
	-- upvalues: GetTimeToInteractiveStoreModule (copy), TypedReactModule (copy), MilestoneNamesModule (copy)
	local TrackMilestoneFunction: (any, any) -> () = GetTimeToInteractiveStoreModule().trackMilestone
	local UseRefResult = TypedReactModule.useRef(false)
	
	if not UseRefResult.current then
		UseRefResult.current = true
		TrackMilestoneFunction(p1, MilestoneNamesModule.RenderStarted)
	end
	TypedReactModule.useEffect(function()
		-- upvalues: TrackMilestoneFunction (copy), p1 (copy), MilestoneNamesModule (upval)
		TrackMilestoneFunction(p1, MilestoneNamesModule.SurfaceMounted)
	end, {})
end