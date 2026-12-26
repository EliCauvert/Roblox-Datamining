-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetCreatorAnalyticsStoreFunction = require(Parent.DataHydration.CreatorAnalytics).getCreatorAnalyticsStore
local DataStatus = require(Parent.DataHydration.CreatorAnalytics).DataStatus
local _ = require(BuildExperience.Analytics.AnalyticsMetric)
local _ = require(BuildExperience.Analytics.AnalyticsWindow)
local GetMetricQueryParamsModule = require(BuildExperience.Analytics.getMetricQueryParams)
local DeriveMetricSummaryModule = require(BuildExperience.Analytics.deriveMetricSummary)
local FFlagBuildAnalyticsCreatorHubWindowFixModule = require(BuildExperience.Flags.FFlagBuildAnalyticsCreatorHubWindowFix)

return function(p1, p2, p3, p4, p5)
	-- upvalues: ReactModule (copy), SignalsModule (copy), DataStatus (copy), GetMetricQueryParamsModule (copy), GetCreatorAnalyticsStoreFunction (copy), SignalsReactModule (copy), FFlagBuildAnalyticsCreatorHubWindowFixModule (copy), DeriveMetricSummaryModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p4 (copy), DataStatus (upval), GetMetricQueryParamsModule (upval), p1 (copy), p2 (copy), p3 (copy), GetCreatorAnalyticsStoreFunction (upval)
		return SignalsModule.createComputed(function(p6)
			-- upvalues: p4 (upval), DataStatus (upval), GetMetricQueryParamsModule (upval), p1 (upval), p2 (upval), p3 (upval), GetCreatorAnalyticsStoreFunction (upval)
			if p4 == nil then
				return { series = nil, status = DataStatus.NotReady }
			else
				local MetricQueryParamsModule = GetMetricQueryParamsModule(p1, p2, p3, p4)
				local AndFetchMetric = GetCreatorAnalyticsStoreFunction(p6).getAndFetchMetric(MetricQueryParamsModule)
				
				return {
					series = AndFetchMetric.data(p6),
					status = AndFetchMetric.status(p6)
				}
			end
		end)
	end, { p1, p2, p3, p4 })))
	local Delay = p5 or 600
	ReactModule.useEffect(function()
		-- upvalues: FFlagBuildAnalyticsCreatorHubWindowFixModule (upval), p4 (copy), GetMetricQueryParamsModule (upval), p1 (copy), p2 (copy), p3 (copy), Delay (copy), GetCreatorAnalyticsStoreFunction (upval)
		if not FFlagBuildAnalyticsCreatorHubWindowFixModule then return end
		if p4 == nil then return end
		local MetricQueryParamsModule = GetMetricQueryParamsModule(p1, p2, p3, p4)
		local DelayedThread = nil
		
		local function scheduleRefresh()
			-- upvalues: DelayedThread (ref), Delay (upval), GetCreatorAnalyticsStoreFunction (upval), MetricQueryParamsModule (copy), scheduleRefresh (copy)
			DelayedThread = task.delay(Delay, function()
				-- upvalues: GetCreatorAnalyticsStoreFunction (upval), MetricQueryParamsModule (upval), scheduleRefresh (upval)
				GetCreatorAnalyticsStoreFunction(false).refetchMetric(MetricQueryParamsModule)
				scheduleRefresh()
			end)
		end
		
		DelayedThread = task.delay(Delay, function()
			-- upvalues: GetCreatorAnalyticsStoreFunction (upval), MetricQueryParamsModule (copy), scheduleRefresh (copy)
			GetCreatorAnalyticsStoreFunction(false).refetchMetric(MetricQueryParamsModule)
			scheduleRefresh()
		end)
		
		return function()
			-- upvalues: DelayedThread (ref)
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
			end
		end
	end, {
		p1,
		p2,
		p3,
		p4,
		Delay
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p4 (copy), p3 (copy), DeriveMetricSummaryModule (upval), UseSignalStateResult (copy)
		local v1 = nil
		
		if p4 ~= nil then
			local _DateTime = DateTime.fromIsoDate(p4)
			
			if _DateTime ~= nil then
				v1 = {
					lookbackSeconds = p3.lookbackSeconds,
					endUnix = _DateTime.UnixTimestamp
				}
			end
		end
		return DeriveMetricSummaryModule(UseSignalStateResult.series, v1)
	end, { UseSignalStateResult.series, p3, p4 })
	
	return {
		series = UseSignalStateResult.series,
		status = UseSignalStateResult.status,
		hasData = UseMemoResult.hasData,
		latest = UseMemoResult.latest,
		trendPct = UseMemoResult.trendPct,
		priorValue = UseMemoResult.priorValue
	}
end