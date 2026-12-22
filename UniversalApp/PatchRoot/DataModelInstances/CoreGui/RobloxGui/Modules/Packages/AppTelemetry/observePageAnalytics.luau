local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
local SignalsModule = require(Parent.Signals)
local CreatePageVisitPerformanceTrackerModule = require(Parent.IntervalPerformanceTracker.createPageVisitPerformanceTracker)
local PageAnalyticsModule = require(script.Parent.PageAnalytics)
local Frozen = table.freeze({ 2, 10 })

return function(p1)
	-- upvalues: CreatePageVisitPerformanceTrackerModule (copy), Parent (copy), PageAnalyticsModule (copy), SignalsModule (copy), Frozen (copy), DelayWhileActiveModule (copy)
	local List = {}
	
	local function _()
		-- upvalues: List (ref)
		for _, value in List do
			value()
		end
		List = {}
	end
	
	local PageVisitPerformanceTrackerModule = CreatePageVisitPerformanceTrackerModule()
	local Flag = false
	local v1 = nil
	local NowResult = 0
	local RuntimeHost = require(Parent.Host.RuntimeHost).getRuntimeHost()
	local Lifecycle = RuntimeHost.lifecycle
	local Clock = RuntimeHost.clock
	local OnExperienceJoinResult = Lifecycle.onExperienceJoin(function(p2)
		-- upvalues: p1 (copy), Clock (copy), PageAnalyticsModule (upval), NowResult (ref)
		local CurrentRouteResult = p1.navigation.currentRoute(false)
		local NowResult1 = Clock.now()
		
		if CurrentRouteResult ~= nil then
			PageAnalyticsModule.logLuaPageUnload(CurrentRouteResult, "Experience", p2, NowResult1 - NowResult)
		end
		NowResult = NowResult1
	end)
	local OnExperienceLeaveResult = Lifecycle.onExperienceLeave(function(p2)
		-- upvalues: p1 (copy), PageAnalyticsModule (upval), NowResult (ref), Clock (copy)
		local CurrentRouteResult = p1.navigation.currentRoute(false)
		
		if CurrentRouteResult ~= nil then
			PageAnalyticsModule.logLuaPageLoad(CurrentRouteResult, "Experience", p2)
		end
		NowResult = Clock.now()
	end)
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), List (ref), PageVisitPerformanceTrackerModule (copy), Flag (ref), PageAnalyticsModule (upval), v1 (ref), Clock (copy), NowResult (ref), Frozen (upval), DelayWhileActiveModule (upval)
		local CurrentRouteResult = p1.navigation.currentRoute(p2)
		
		for _, value in List do
			value()
		end
		List = {}
		PageVisitPerformanceTrackerModule.visit(CurrentRouteResult)
		
		if Flag then
			PageAnalyticsModule.logUserInteractions("luaPage")
		end
		Flag = true
		
		if CurrentRouteResult == nil then return end
		if CurrentRouteResult ~= v1 then
			local NowResult1 = Clock.now()
			PageAnalyticsModule.logLuaPageLoad(CurrentRouteResult, v1)
			
			if v1 ~= nil then
				PageAnalyticsModule.logLuaPageUnload(v1, CurrentRouteResult, nil, NowResult1 - NowResult)
			end
			v1 = CurrentRouteResult
			NowResult = NowResult1
		end
		for i, value1 in Frozen do
			table.insert(List, DelayWhileActiveModule(value1, function()
				-- upvalues: p1 (upval), CurrentRouteResult (copy), PageAnalyticsModule (upval), i (copy)
				if p1.navigation.currentRoute(false) == CurrentRouteResult then
					PageAnalyticsModule.logPageHeartbeat(i, CurrentRouteResult)
				end
			end))
		end
	end)
	
	return function()
		-- upvalues: OnExperienceJoinResult (copy), OnExperienceLeaveResult (copy), Effect (copy), List (ref), PageVisitPerformanceTrackerModule (copy)
		OnExperienceJoinResult()
		OnExperienceLeaveResult()
		Effect()
		
		for _, value in List do
			value()
		end
		List = {}
		PageVisitPerformanceTrackerModule.stop()
	end
end