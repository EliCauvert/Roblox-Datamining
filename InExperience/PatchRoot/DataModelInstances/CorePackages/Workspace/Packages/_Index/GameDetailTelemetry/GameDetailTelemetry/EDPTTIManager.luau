-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("GameDetailTelemetry").Parent
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local PageGateModule = require(Parent.PageGate)
local FFlagEnablePLTPrefetchCallbacks = PageGateModule.FFlagEnablePLTPrefetchCallbacks
local EDPTTIConstantsModule = require(script.Parent.EDPTTIConstants)
local EnableEDPTTIManagerColdWarmDetection = game:DefineFastFlag("EnableEDPTTIManagerColdWarmDetection", false)
local EdpTtiEventName = EDPTTIConstantsModule.EDP_TTI_EVENT_NAME
local FirstMediaResolved = EDPTTIConstantsModule.EDP_MILESTONE.FIRST_MEDIA_RESOLVED
local Flag = false
local Flag1 = false
local Flag2 = false

return {
	startTracking = function(Page)
		-- upvalues: Flag (ref), Flag1 (ref), Flag2 (ref), TimeToInteractiveTracker (copy), EdpTtiEventName (copy), EnableEDPTTIManagerColdWarmDetection (copy)
		Flag = false
		Flag1 = false
		Flag2 = false
		local Event = TimeToInteractiveTracker.getEvents(false)[EdpTtiEventName]
		
		if not Event or not Event.startTime then
			TimeToInteractiveTracker.trackStart(EdpTtiEventName, if EnableEDPTTIManagerColdWarmDetection then true else nil)
			TimeToInteractiveTracker.updateMetadata(EdpTtiEventName, { page = Page })
		end
	end,
	restartTracking = function(Page)
		-- upvalues: Flag (ref), Flag1 (ref), Flag2 (ref), TimeToInteractiveTracker (copy), EdpTtiEventName (copy), EnableEDPTTIManagerColdWarmDetection (copy)
		Flag = false
		Flag1 = false
		Flag2 = false
		TimeToInteractiveTracker.trackStart(EdpTtiEventName, if EnableEDPTTIManagerColdWarmDetection then true else nil)
		TimeToInteractiveTracker.updateMetadata(EdpTtiEventName, { page = Page })
	end,
	setImplementation = function(Category)
		-- upvalues: TimeToInteractiveTracker (copy), EdpTtiEventName (copy)
		TimeToInteractiveTracker.updateMetadata(EdpTtiEventName, { category = Category })
	end,
	trackFunctionallyReady = function()
		-- upvalues: Flag (ref), TimeToInteractiveTracker (copy), EdpTtiEventName (copy), Milestone (copy), FFlagEnablePLTPrefetchCallbacks (copy), PageGateModule (copy)
		if Flag then return end
		Flag = true
		
		if TimeToInteractiveTracker.trackMilestone then
			TimeToInteractiveTracker.trackMilestone(EdpTtiEventName, Milestone.FunctionallyReady)
		end
		if FFlagEnablePLTPrefetchCallbacks then
			PageGateModule.signal(PageGateModule.Page.ExperienceDetail, PageGateModule.Milestone.FunctionallyReady)
		end
	end,
	trackFirstMediaResolved = function(Id)
		-- upvalues: Flag2 (ref), TimeToInteractiveTracker (copy), EdpTtiEventName (copy), FirstMediaResolved (copy)
		if Flag2 then return end
		Flag2 = true
		
		if TimeToInteractiveTracker.trackMilestone then
			TimeToInteractiveTracker.trackMilestone(EdpTtiEventName, FirstMediaResolved, { id = Id })
		end
	end,
	trackSurfaceReady = function(p1)
		-- upvalues: Flag1 (ref), TimeToInteractiveTracker (copy), EdpTtiEventName (copy), Milestone (copy)
		if Flag1 then return end
		Flag1 = true
		
		if p1 then
			TimeToInteractiveTracker.updateMetadata(EdpTtiEventName, p1)
		end
		if TimeToInteractiveTracker.trackMilestone then
			TimeToInteractiveTracker.trackMilestone(EdpTtiEventName, Milestone.SurfaceReady)
		end
		TimeToInteractiveTracker.trackEnd(EdpTtiEventName)
	end
}