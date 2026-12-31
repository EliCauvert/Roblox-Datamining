local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetCreatorAnalyticsStoreFunction = require(Parent.DataHydration.CreatorAnalytics).getCreatorAnalyticsStore
local CreatorAnalyticsModule = require(Parent.DataHydration.CreatorAnalytics)
local DataStatus = CreatorAnalyticsModule.DataStatus
local _ = require(BuildExperience.Analytics.AnalyticsMetric)
local AnalyticsWindowModule = require(BuildExperience.Analytics.AnalyticsWindow)
local GetMetricQueryParamsModule = require(BuildExperience.Analytics.getMetricQueryParams)
local PeriodSummaryModule = require(BuildExperience.Analytics.PeriodSummary)
local DeriveMetricSummaryModule = require(BuildExperience.Analytics.deriveMetricSummary)
local FFlagBuildAnalyticsPeriodSummary = CreatorAnalyticsModule.FFlagBuildAnalyticsPeriodSummary
local FFlagBuildAnalyticsCreatorHubWindowFixModule = require(BuildExperience.Flags.FFlagBuildAnalyticsCreatorHubWindowFix)

return function(p1, p2, p3, p4, p5)
	-- upvalues: FFlagBuildAnalyticsPeriodSummary (copy), AnalyticsWindowModule (copy), ReactModule (copy), SignalsModule (copy), DataStatus (copy), GetMetricQueryParamsModule (copy), GetCreatorAnalyticsStoreFunction (copy), PeriodSummaryModule (copy), SignalsReactModule (copy), FFlagBuildAnalyticsCreatorHubWindowFixModule (copy), DeriveMetricSummaryModule (copy)
	local EndTime = if FFlagBuildAnalyticsPeriodSummary and p4 ~= nil then AnalyticsWindowModule.getEndTime(p4, p2.endOffsetDays) else p4
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), EndTime (copy), DataStatus (upval), GetMetricQueryParamsModule (upval), p1 (copy), p2 (copy), p3 (copy), GetCreatorAnalyticsStoreFunction (upval), FFlagBuildAnalyticsPeriodSummary (upval), PeriodSummaryModule (upval)
		return SignalsModule.createComputed(function(p6)
			-- upvalues: EndTime (upval), DataStatus (upval), GetMetricQueryParamsModule (upval), p1 (upval), p2 (upval), p3 (upval), GetCreatorAnalyticsStoreFunction (upval), FFlagBuildAnalyticsPeriodSummary (upval), PeriodSummaryModule (upval)
			if EndTime == nil then
				return { series = nil, status = DataStatus.NotReady }
			end
			local MetricQueryParamsModule = GetMetricQueryParamsModule(p1, p2, p3, EndTime)
			local CreatorAnalyticsStore = GetCreatorAnalyticsStoreFunction(p6)
			local AndFetchMetric = CreatorAnalyticsStore.getAndFetchMetric(MetricQueryParamsModule)
			local CurrentSummary = nil
			local PriorSummary = nil
			
			if FFlagBuildAnalyticsPeriodSummary then
				CurrentSummary, PriorSummary = PeriodSummaryModule.readCompanions(CreatorAnalyticsStore, MetricQueryParamsModule, p6)
			end
			return {
				currentSummary = CurrentSummary,
				priorSummary = PriorSummary,
				series = AndFetchMetric.data(p6),
				status = AndFetchMetric.status(p6)
			}
		end)
	end, { p1, p2, p3, EndTime })))
	local Delay = p5 or 600
	ReactModule.useEffect(function()
		-- upvalues: FFlagBuildAnalyticsCreatorHubWindowFixModule (upval), EndTime (copy), GetMetricQueryParamsModule (upval), p1 (copy), p2 (copy), p3 (copy), FFlagBuildAnalyticsPeriodSummary (upval), PeriodSummaryModule (upval), Delay (copy), GetCreatorAnalyticsStoreFunction (upval)
		if not FFlagBuildAnalyticsCreatorHubWindowFixModule then return end
		if EndTime == nil then return end
		local MetricQueryParamsModule = GetMetricQueryParamsModule(p1, p2, p3, EndTime)
		local CompanionParamsResult = if FFlagBuildAnalyticsPeriodSummary then PeriodSummaryModule.companionParams(MetricQueryParamsModule) else nil
		local DelayedThread = nil
		
		local function scheduleRefresh()
			-- upvalues: DelayedThread (ref), Delay (upval), GetCreatorAnalyticsStoreFunction (upval), MetricQueryParamsModule (copy), CompanionParamsResult (copy), scheduleRefresh (copy)
			DelayedThread = task.delay(Delay, function()
				-- upvalues: GetCreatorAnalyticsStoreFunction (upval), MetricQueryParamsModule (upval), CompanionParamsResult (upval), scheduleRefresh (upval)
				local CreatorAnalyticsStore = GetCreatorAnalyticsStoreFunction(false)
				CreatorAnalyticsStore.refetchMetric(MetricQueryParamsModule)
				
				if CompanionParamsResult ~= nil then
					CreatorAnalyticsStore.refetchMetric(CompanionParamsResult)
				end
				scheduleRefresh()
			end)
		end
		
		DelayedThread = task.delay(Delay, function()
			-- upvalues: GetCreatorAnalyticsStoreFunction (upval), MetricQueryParamsModule (copy), CompanionParamsResult (copy), scheduleRefresh (copy)
			local CreatorAnalyticsStore = GetCreatorAnalyticsStoreFunction(false)
			CreatorAnalyticsStore.refetchMetric(MetricQueryParamsModule)
			
			if CompanionParamsResult ~= nil then
				CreatorAnalyticsStore.refetchMetric(CompanionParamsResult)
			end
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
		EndTime,
		Delay
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: EndTime (copy), p3 (copy), FFlagBuildAnalyticsPeriodSummary (upval), DeriveMetricSummaryModule (upval), UseSignalStateResult (copy)
		local v1 = nil
		
		if EndTime ~= nil then
			local _DateTime = DateTime.fromIsoDate(EndTime)
			
			if _DateTime ~= nil then
				v1 = {
					lookbackSeconds = p3.lookbackSeconds,
					endUnix = _DateTime.UnixTimestamp
				}
			end
		end
		return if FFlagBuildAnalyticsPeriodSummary then DeriveMetricSummaryModule(UseSignalStateResult.series, v1, UseSignalStateResult.currentSummary, UseSignalStateResult.priorSummary) else DeriveMetricSummaryModule(UseSignalStateResult.series, v1)
	end, {
		UseSignalStateResult.series,
		p3,
		EndTime,
		if FFlagBuildAnalyticsPeriodSummary then UseSignalStateResult.currentSummary else nil,
		if FFlagBuildAnalyticsPeriodSummary then UseSignalStateResult.priorSummary else nil
	})
	
	return {
		series = UseSignalStateResult.series,
		seriesStatus = if FFlagBuildAnalyticsPeriodSummary then UseSignalStateResult.status else nil,
		windowEndTime = if FFlagBuildAnalyticsPeriodSummary then EndTime else nil,
		status = if FFlagBuildAnalyticsPeriodSummary and UseSignalStateResult.currentSummary ~= nil then DataStatus.Ready else UseSignalStateResult.status,
		hasData = UseMemoResult.hasData,
		latest = UseMemoResult.latest,
		trendPct = UseMemoResult.trendPct,
		priorValue = UseMemoResult.priorValue
	}
end