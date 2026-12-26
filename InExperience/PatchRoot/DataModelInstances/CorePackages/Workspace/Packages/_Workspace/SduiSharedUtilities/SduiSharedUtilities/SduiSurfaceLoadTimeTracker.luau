-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiLoadTimerModule = require(SduiSharedUtilities.SduiLoadTimer)
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local _ = require(SduiSharedUtilities.SduiPageAnalytics)
local GetSduiClientPageScopeFunction = require(Parent.SduiCoreSystem).getSduiClientPageScope
local FFlagEDPTTIParityDefinitions = require(Parent.SharedFlags).FFlagEDPTTIParityDefinitions
local Milestone = TimeToInteractiveTracker.Milestone

return {
	SURFACE_LOAD_TIME_PAGE_SCOPE_KEY = "__sduiSurfaceLoadTimeTracker",
	createLoadTimerWithSurfaceLoadTime = function(p1, p2, p3)
		-- upvalues: FFlagEDPTTIParityDefinitions (copy), SduiLoadTimerModule (copy), TimeToInteractiveTracker (copy), Milestone (copy), GetSduiClientPageScopeFunction (copy)
		local EventName = p2.eventName
		local IsManualSurfaceReady = p2.manualSurfaceReady == true
		local IsManualFunctionallyReady: boolean = FFlagEDPTTIParityDefinitions and p2.manualFunctionallyReady == true
		local LoadTimer = SduiLoadTimerModule.createLoadTimer(p1, p3)
		local Flag = false
		local T = {}
		
		local function trackOnce(Name) --[[ Line: 70 | Recovered 9 calls inlined by the compiler ]]
			-- upvalues: T (copy), TimeToInteractiveTracker (upval), EventName (copy)
			if not T[Name] then
				T[Name] = true
				TimeToInteractiveTracker.trackMilestone(EventName, Name)
			end
		end
		
		local function trackSurfaceReady(p4)
			-- upvalues: T (copy), Milestone (upval), TimeToInteractiveTracker (upval), EventName (copy), trackOnce (copy)
			if T[Milestone.SurfaceReady] then return end
			if p4 then
				TimeToInteractiveTracker.updateMetadata(EventName, p4)
			end
			local SurfaceReady = Milestone.SurfaceReady
			trackOnce(SurfaceReady)
			TimeToInteractiveTracker.trackEnd(EventName)
		end
		
		local function ensureStarted() --[[ Line: 90 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Flag (ref), TimeToInteractiveTracker (upval), EventName (copy), p2 (copy)
			if not Flag then
				Flag = true
				TimeToInteractiveTracker.trackStart(EventName, true)
				
				if p2.metadata then
					TimeToInteractiveTracker.updateMetadata(EventName, p2.metadata)
				end
			end
		end
		
		local function logRenderStarted()
			-- upvalues: Flag (ref), TimeToInteractiveTracker (upval), EventName (copy), p2 (copy), Milestone (upval), T (copy), trackOnce (copy), ensureStarted (copy)
			ensureStarted()
			local RenderStarted = Milestone.RenderStarted
			trackOnce(RenderStarted)
		end
		
		local LogUiRequestSentFunction = LoadTimer.logUiRequestSent
		
		function LoadTimer.logUiRequestSent()
			-- upvalues: LogUiRequestSentFunction (copy), Flag (ref), TimeToInteractiveTracker (upval), EventName (copy), p2 (copy), Milestone (upval), T (copy), trackOnce (copy), ensureStarted (copy)
			LogUiRequestSentFunction()
			ensureStarted()
			local Name = Milestone.PrimaryDataStarted.Name
			trackOnce(Name)
		end
		
		local LogUiRequestQueuedFunction = LoadTimer.logUiRequestQueued
		
		function LoadTimer.logUiRequestQueued()
			-- upvalues: LogUiRequestQueuedFunction (copy), Flag (ref), TimeToInteractiveTracker (upval), EventName (copy), p2 (copy), ensureStarted (copy)
			LogUiRequestQueuedFunction()
			ensureStarted()
		end
		
		local LogResponseDecodeBeginFunction = LoadTimer.logResponseDecodeBegin
		
		function LoadTimer.logResponseDecodeBegin()
			-- upvalues: LogResponseDecodeBeginFunction (copy), Milestone (upval), T (copy), TimeToInteractiveTracker (upval), EventName (copy), trackOnce (copy)
			LogResponseDecodeBeginFunction()
			local Name = Milestone.PrimaryDataReady.Name
			trackOnce(Name)
			local Name1 = Milestone.DataProcessingStarted.Name
			trackOnce(Name1)
		end
		
		local LogComponentMountedFunction = LoadTimer.logComponentMounted
		
		function LoadTimer.logComponentMounted()
			-- upvalues: LogComponentMountedFunction (copy), Milestone (upval), T (copy), TimeToInteractiveTracker (upval), EventName (copy), trackOnce (copy)
			LogComponentMountedFunction()
			local SurfaceMounted = Milestone.SurfaceMounted
			trackOnce(SurfaceMounted)
		end
		
		local LogComponentReadyFunction = LoadTimer.logComponentReady
		
		function LoadTimer.logComponentReady()
			-- upvalues: Milestone (upval), T (copy), TimeToInteractiveTracker (upval), EventName (copy), LogComponentReadyFunction (copy), IsManualFunctionallyReady (copy), IsManualSurfaceReady (copy), trackOnce (copy)
			local Name = Milestone.DataProcessingCompleted.Name
			trackOnce(Name)
			LogComponentReadyFunction()
			
			if not IsManualFunctionallyReady then
				local FunctionallyReady = Milestone.FunctionallyReady
				trackOnce(FunctionallyReady)
			end
			if not IsManualSurfaceReady then
				if T[Milestone.SurfaceReady] then return end
				local SurfaceReady = Milestone.SurfaceReady
				trackOnce(SurfaceReady)
				TimeToInteractiveTracker.trackEnd(EventName)
			end
		end
		
		LoadTimer.logRenderStarted = logRenderStarted
		LoadTimer.trackOnce = trackOnce
		LoadTimer.trackSurfaceReady = trackSurfaceReady
		LoadTimer.surfaceLoadTimeEventName = EventName
		GetSduiClientPageScopeFunction(p1).set("__sduiSurfaceLoadTimeTracker", LoadTimer)
		
		if FFlagEDPTTIParityDefinitions and p2.startImmediately == true and not Flag then
			Flag = true
			TimeToInteractiveTracker.trackStart(EventName, true)
			
			if p2.metadata then
				TimeToInteractiveTracker.updateMetadata(EventName, p2.metadata)
			end
		end
		return LoadTimer
	end
}