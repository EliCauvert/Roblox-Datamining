-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("GameDetail").Parent
local SduiSurfaceLoadTimeTracker = require(Parent.SduiSharedUtilities).SduiSurfaceLoadTimeTracker
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local EDPTTIConstants = require(Parent.GameDetailTelemetry).EDPTTIConstants
local EdpTtiEventName = EDPTTIConstants.EDP_TTI_EVENT_NAME
local FirstMediaResolved = EDPTTIConstants.EDP_MILESTONE.FIRST_MEDIA_RESOLVED

return function(p1, Metadata)
	-- upvalues: SduiSurfaceLoadTimeTracker (copy), EdpTtiEventName (copy), TimeToInteractiveTracker (copy), FirstMediaResolved (copy)
	local LoadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(p1, {
		manualSurfaceReady = true,
		manualFunctionallyReady = true,
		startImmediately = true,
		eventName = EdpTtiEventName,
		metadata = Metadata
	})
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local v1 = nil
	local TrackSurfaceReadyFunction = LoadTimerWithSurfaceLoadTime.trackSurfaceReady
	
	local function finishSurfaceReady() --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: TrackSurfaceReadyFunction (copy), v1 (ref)
		TrackSurfaceReadyFunction(v1)
	end
	
	local function markPlayButtonReady()
		-- upvalues: Flag2 (ref), Flag1 (ref), TrackSurfaceReadyFunction (copy), v1 (ref), finishSurfaceReady (copy)
		if Flag2 then return end
		Flag2 = true
		
		if Flag1 then
			finishSurfaceReady()
		end
	end
	
	function LoadTimerWithSurfaceLoadTime.trackSurfaceReady(p2)
		-- upvalues: Flag (ref), TimeToInteractiveTracker (upval), EdpTtiEventName (upval), FirstMediaResolved (upval), Flag1 (ref), v1 (ref), Flag2 (ref), TrackSurfaceReadyFunction (copy), finishSurfaceReady (copy)
		if not Flag then
			Flag = true
			local MediaFound = if p2 then p2.mediaFound else nil
			TimeToInteractiveTracker.trackMilestone(EdpTtiEventName, FirstMediaResolved, {
				id = if MediaFound == true then "success" elseif MediaFound == false then "failed" else "unknown"
			})
		end
		if Flag1 then return end
		Flag1 = true
		v1 = p2
		
		if Flag2 then
			finishSurfaceReady()
		end
	end
	
	LoadTimerWithSurfaceLoadTime.markPlayButtonReady = markPlayButtonReady
	
	return LoadTimerWithSurfaceLoadTime
end