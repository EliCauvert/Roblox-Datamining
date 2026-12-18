local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CreatorAnalyticsModule = require(Parent.DataHydration.CreatorAnalytics)
local GetCreatorAnalyticsStoreFunction = CreatorAnalyticsModule.getCreatorAnalyticsStore
local DataStatus = CreatorAnalyticsModule.DataStatus
local _ = require(BuildExperience.Analytics.AnalyticsWindow)
local PeriodSummaryModule = require(BuildExperience.Analytics.PeriodSummary)
local _ = require(BuildExperience.Analytics.Goals.GoalTypes)
local FFlagBuildAnalyticsPeriodSummary = CreatorAnalyticsModule.FFlagBuildAnalyticsPeriodSummary
local FFlagBuildAnalyticsGoalsModule = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)

local function toParams(UniverseId, Params, Params1, DateInfo)
	-- upvalues: FFlagBuildAnalyticsGoalsModule (copy), CreatorAnalyticsModule (copy)
	local DateInfo1: string = DateInfo
	local EndOffsetDays: number = Params.endOffsetDays
	
	if EndOffsetDays ~= nil then
		local _DateTime = DateTime.fromIsoDate(DateInfo)
		
		if _DateTime ~= nil then
			DateInfo1 = os.date("!%Y-%m-%dT%H:%M:%SZ", _DateTime.UnixTimestamp - EndOffsetDays * 86400)
		end
	end
	local ScaledLookbackSeconds = Params1.lookbackSeconds * (Params.lookbackWindows or 1)
	
	if FFlagBuildAnalyticsGoalsModule and Params.metric == CreatorAnalyticsModule.MetricId.TotalSessionsEndedInBucket then
		ScaledLookbackSeconds -= 86400
	end
	return {
		universeId = UniverseId,
		metric = Params.metric,
		granularity = Params.granularity or Params1.granularity,
		lookbackSeconds = ScaledLookbackSeconds,
		endTime = DateInfo1,
		filters = Params.filters,
		breakdowns = Params.breakdowns
	}
end

return function(UniverseId, p1, Params, p2)
	-- upvalues: ReactModule (copy), SignalsModule (copy), DataStatus (copy), GetCreatorAnalyticsStoreFunction (copy), toParams (copy), FFlagBuildAnalyticsPeriodSummary (copy), PeriodSummaryModule (copy), SignalsReactModule (copy)
	local Query = p1.query
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p2 (copy), DataStatus (upval), GetCreatorAnalyticsStoreFunction (upval), toParams (upval), UniverseId (copy), Query (copy), Params (copy), FFlagBuildAnalyticsPeriodSummary (upval), PeriodSummaryModule (upval)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: p2 (upval), DataStatus (upval), GetCreatorAnalyticsStoreFunction (upval), toParams (upval), UniverseId (upval), Query (upval), Params (upval), FFlagBuildAnalyticsPeriodSummary (upval), PeriodSummaryModule (upval)
			if p2 == nil then
				return { series = nil, status = DataStatus.NotReady }
			end
			local CreatorAnalyticsStore = GetCreatorAnalyticsStoreFunction(p3)
			local Params1 = toParams(UniverseId, Query, Params, p2)
			local AndFetchMetric = CreatorAnalyticsStore.getAndFetchMetric(Params1)
			local CurrentSummary = nil
			local PriorSummary = nil
			
			if FFlagBuildAnalyticsPeriodSummary and Query.usePeriodSummary then
				CurrentSummary, PriorSummary = PeriodSummaryModule.readCompanions(CreatorAnalyticsStore, Params1, p3)
			end
			return {
				currentSummary = CurrentSummary,
				priorSummary = PriorSummary,
				series = AndFetchMetric.data(p3),
				status = if FFlagBuildAnalyticsPeriodSummary and CurrentSummary ~= nil then DataStatus.Ready else AndFetchMetric.status(p3)
			}
		end)
	end, { UniverseId, Query, Params, p2 })))
	
	return {
		status = UseSignalStateResult.status,
		value = ReactModule.useMemo(function()
			-- upvalues: UseSignalStateResult (copy), FFlagBuildAnalyticsPeriodSummary (upval), Query (copy), Params (copy), p2 (copy), p1 (copy)
			local Series = UseSignalStateResult.series
			
			if FFlagBuildAnalyticsPeriodSummary and Query.usePeriodSummary and Series == nil and UseSignalStateResult.currentSummary ~= nil then
				Series = { granularity = Params.granularity, dataPoints = {} }
			end
			if Series == nil or p2 == nil then
				return nil
			end
			local _DateTime = DateTime.fromIsoDate(p2)
			
			if _DateTime then
				local config = {
					lookbackSeconds = Params.lookbackSeconds,
					endUnix = _DateTime.UnixTimestamp - (Query.endOffsetDays or 0) * 86400
				}
				
				return if FFlagBuildAnalyticsPeriodSummary and Query.usePeriodSummary then p1.derive(Series, config, UseSignalStateResult.currentSummary, UseSignalStateResult.priorSummary) else p1.derive(Series, config)
			else
				return nil
			end
		end, {
			UseSignalStateResult.series, p1, Query, Params, p2,
			if FFlagBuildAnalyticsPeriodSummary then UseSignalStateResult.currentSummary else nil,
			if FFlagBuildAnalyticsPeriodSummary then UseSignalStateResult.priorSummary else nil
		})
	}
end