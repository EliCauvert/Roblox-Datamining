local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local MilestoneNamesModule = require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames)
local GetTimeToInteractiveStoreModule = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)
local UseTTIRenderAndMountedTrackingModule = require(script.Parent.useTTIRenderAndMountedTracking)

return function(p1, Callback)
	-- upvalues: UseTTIRenderAndMountedTrackingModule (copy), GetTimeToInteractiveStoreModule (copy), MilestoneNamesModule (copy), TypedReactModule (copy), SignalsModule (copy)
	UseTTIRenderAndMountedTrackingModule(p1)
	local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
	
	local function _()
		-- upvalues: TimeToInteractiveStoreModule (copy), p1 (copy)
		TimeToInteractiveStoreModule.discardOlderNavigationStarts(p1)
		TimeToInteractiveStoreModule.trackEndAtNextFrame(p1)
	end
	
	local _ = function()
		-- upvalues: TimeToInteractiveStoreModule (copy), p1 (copy), MilestoneNamesModule (upval)
		local Event = TimeToInteractiveStoreModule.getEvent(p1)
		
		if Event and Event.startTime then
			TimeToInteractiveStoreModule.trackMilestone(p1, MilestoneNamesModule.RenderStarted)
		end
	end
	
	local _ = function()
		-- upvalues: TimeToInteractiveStoreModule (copy), p1 (copy), MilestoneNamesModule (upval)
		local Event = TimeToInteractiveStoreModule.getEvent(p1)
		
		if Event and Event.startTime then
			TimeToInteractiveStoreModule.trackMilestone(p1, MilestoneNamesModule.SurfaceMounted)
			TimeToInteractiveStoreModule.discardOlderNavigationStarts(p1)
			TimeToInteractiveStoreModule.trackEndAtNextFrame(p1)
			
			return
		end
	end
	
	TypedReactModule.useEffect(function()
		-- upvalues: TimeToInteractiveStoreModule (copy), p1 (copy), Callback (copy), SignalsModule (upval), MilestoneNamesModule (upval)
		TimeToInteractiveStoreModule.discardOlderNavigationStarts(p1)
		TimeToInteractiveStoreModule.trackEndAtNextFrame(p1)
		local CallbackResult = Callback(false)
		
		return (SignalsModule.createEffect(function(p2)
			-- upvalues: Callback (upval), CallbackResult (ref), TimeToInteractiveStoreModule (upval), p1 (upval), MilestoneNamesModule (upval)
			local CallbackResult1 = Callback(p2)
			
			if CallbackResult1 and not CallbackResult then
				local Event = TimeToInteractiveStoreModule.getEvent(p1)
				
				if Event and Event.startTime then
					TimeToInteractiveStoreModule.trackMilestone(p1, MilestoneNamesModule.RenderStarted)
				end
				local Event1 = TimeToInteractiveStoreModule.getEvent(p1)
				
				if Event1 and Event1.startTime then
					TimeToInteractiveStoreModule.trackMilestone(p1, MilestoneNamesModule.SurfaceMounted)
					TimeToInteractiveStoreModule.discardOlderNavigationStarts(p1)
					TimeToInteractiveStoreModule.trackEndAtNextFrame(p1)
				end
			end
			CallbackResult = CallbackResult1
		end))
	end, {})
end