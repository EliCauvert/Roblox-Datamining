-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local CreatorAnalyticsModule = require(Parent.DataHydration.CreatorAnalytics)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetPostInsightsQueryParamsModule = require(script.Parent.getPostInsightsQueryParams)
local MetricSeriesToChartPointsModule = require(script.Parent.metricSeriesToChartPoints)
local DataStatus = CreatorAnalyticsModule.DataStatus
local GetCreatorAnalyticsStoreFunction = CreatorAnalyticsModule.getCreatorAnalyticsStore
local Config = {
	views = "lifetime_views",
	watchTime = "lifetime_watch_time",
	watchTimeNoReplay = "lifetime_watch_time_no_replay",
	joins = "lifetime_joins"
}

local function seriesTotal(LifetimeEntry): number? --[[ Line: 80 | Recovered 1 call inlined by the compiler ]]
	if LifetimeEntry == nil then
		return nil
	end
	local NewValue = 0
	
	for _, DataPoint in LifetimeEntry.dataPoints do
		NewValue += DataPoint.value
	end
	return NewValue
end

local function combineStatus(StatusResults)
	-- upvalues: DataStatus (copy)
	local Ready = DataStatus.Ready
	
	for _, StatusResult in StatusResults do
		if StatusResult == DataStatus.Failed then
			return DataStatus.Failed
		elseif StatusResult == DataStatus.NotReady then
			Ready = DataStatus.NotReady
		end
	end
	return Ready
end

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy), GetPostInsightsQueryParamsModule (copy), SignalsModule (copy), DataStatus (copy), GetCreatorAnalyticsStoreFunction (copy), combineStatus (copy), SignalsReactModule (copy), MetricSeriesToChartPointsModule (copy), MomentsCommonModule (copy), Config (copy), seriesTotal (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetPostInsightsQueryParamsModule (upval), p1 (copy), p2 (copy)
		return GetPostInsightsQueryParamsModule(p1, p2 or os.time())
	end, { p1.momentId, p1.createdAt or false, p2 or false })
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), DataStatus (upval), GetCreatorAnalyticsStoreFunction (upval), combineStatus (upval)
		return SignalsModule.createComputed(function(p4)
			-- upvalues: UseMemoResult (upval), DataStatus (upval), GetCreatorAnalyticsStoreFunction (upval), combineStatus (upval)
			if UseMemoResult == nil then
				return {
					views = nil,
					params = UseMemoResult,
					viewsStatus = DataStatus.Failed,
					lifetimeStatus = DataStatus.Failed,
					lifetime = {},
					lifetimeStatuses = {}
				}
			end
			local CreatorAnalyticsStore = GetCreatorAnalyticsStoreFunction(p4)
			local AndFetchResourceMetric = CreatorAnalyticsStore.getAndFetchResourceMetric(UseMemoResult.views)
			local Lifetime = {}
			local LifetimeStatuses = {}
			local StatusResults = {}
			
			for i, Value in UseMemoResult.lifetime do
				local AndFetchResourceMetric1 = CreatorAnalyticsStore.getAndFetchResourceMetric(Value)
				Lifetime[i] = AndFetchResourceMetric1.data(p4)
				LifetimeStatuses[i] = AndFetchResourceMetric1.status(p4)
				table.insert(StatusResults, AndFetchResourceMetric1.status(p4))
			end
			return {
				params = UseMemoResult,
				viewsStatus = AndFetchResourceMetric.status(p4),
				views = AndFetchResourceMetric.data(p4),
				lifetimeStatus = combineStatus(StatusResults),
				lifetime = Lifetime,
				lifetimeStatuses = LifetimeStatuses
			}
		end)
	end, { UseMemoResult })))
	local Current = ReactModule.useRef({
		views = nil,
		params = UseMemoResult,
		lifetimeTotals = {},
		lifetimeFailed = {}
	}).current
	
	if Current.params ~= UseMemoResult then
		Current.params = UseMemoResult
		Current.views = nil
		Current.lifetimeTotals = {}
		Current.lifetimeFailed = {}
	end
	if UseSignalStateResult.params == UseMemoResult then
		if UseSignalStateResult.viewsStatus == DataStatus.Ready then
			Current.views = UseSignalStateResult
		end
		for i, LifetimeStatus in UseSignalStateResult.lifetimeStatuses do
			if LifetimeStatus ~= DataStatus.Ready then
				if LifetimeStatus == DataStatus.Failed then
					Current.lifetimeFailed[i] = true
				end
				continue
			end
			local LifetimeTotals1 = Current.lifetimeTotals
			local LifetimeEntry = UseSignalStateResult.lifetime[i]
			local SeriesTotalResult: number? = seriesTotal(LifetimeEntry)
			LifetimeTotals1[i] = SeriesTotalResult
		end
	end
	local UseSignalStateResult1 = if UseSignalStateResult.viewsStatus == DataStatus.Ready or Current.views == nil then UseSignalStateResult else Current.views
	local LifetimeTotals = Current.lifetimeTotals
	
	local function lifetimeQueryStatus(Str) --[[ Line: 183 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: LifetimeTotals (copy), DataStatus (upval), Current (copy), UseSignalStateResult (copy)
		return if LifetimeTotals[Str] == nil then if Current.lifetimeFailed[Str] then DataStatus.Failed else UseSignalStateResult.lifetimeStatuses[Str] or DataStatus.Failed else DataStatus.Ready
	end
	
	local HasJoins: boolean = UseMemoResult ~= nil and (LifetimeTotals.views ~= nil and (LifetimeTotals.watchTime ~= nil and (LifetimeTotals.watchTimeNoReplay ~= nil and LifetimeTotals.joins ~= nil)))
	local Delay = p3 or 600
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), Delay (copy), GetCreatorAnalyticsStoreFunction (upval)
		if UseMemoResult == nil then return end
		local DelayedThread = nil
		
		local function scheduleRefresh()
			-- upvalues: DelayedThread (ref), Delay (upval), GetCreatorAnalyticsStoreFunction (upval), UseMemoResult (upval), scheduleRefresh (copy)
			DelayedThread = task.delay(Delay, function()
				-- upvalues: GetCreatorAnalyticsStoreFunction (upval), UseMemoResult (upval), scheduleRefresh (upval)
				local CreatorAnalyticsStore = GetCreatorAnalyticsStoreFunction(false)
				CreatorAnalyticsStore.refetchResourceMetric(UseMemoResult.views)
				
				for _, Value in UseMemoResult.lifetime do
					CreatorAnalyticsStore.refetchResourceMetric(Value)
				end
				scheduleRefresh()
			end)
		end
		
		DelayedThread = task.delay(Delay, function()
			-- upvalues: GetCreatorAnalyticsStoreFunction (upval), UseMemoResult (upval), scheduleRefresh (copy)
			local CreatorAnalyticsStore = GetCreatorAnalyticsStoreFunction(false)
			CreatorAnalyticsStore.refetchResourceMetric(UseMemoResult.views)
			
			for _, Value in UseMemoResult.lifetime do
				CreatorAnalyticsStore.refetchResourceMetric(Value)
			end
			scheduleRefresh()
		end)
		
		return function()
			-- upvalues: DelayedThread (ref)
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
			end
		end
	end, { UseMemoResult, Delay })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), UseSignalStateResult1 (copy), DataStatus (upval), MetricSeriesToChartPointsModule (upval)
		if UseMemoResult == nil or UseSignalStateResult1.viewsStatus ~= DataStatus.Ready then
			return nil
		else
			return MetricSeriesToChartPointsModule(UseSignalStateResult1.views, UseMemoResult.window)
		end
	end, {
		UseMemoResult,
		UseSignalStateResult1.viewsStatus,
		UseSignalStateResult1.views
	})
	local UseRefResult = ReactModule.useRef({ params = nil, queries = {}, inFlight = {} })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), UseRefResult (copy), DataStatus (upval), MomentsCommonModule (upval), UseSignalStateResult (copy), Config (upval)
		if UseMemoResult == nil then return end
		local Current = UseRefResult.current
		
		if Current.params ~= UseMemoResult then
			Current.params = UseMemoResult
			Current.queries = {}
			Current.inFlight = {}
		end
		local function reportOnce(p4, LifetimeStatus)
			-- upvalues: Current (copy), DataStatus (upval), MomentsCommonModule (upval)
			if Current.queries[p4] then return end
			if LifetimeStatus ~= DataStatus.NotReady then
				local InFlightEntry = Current.inFlight[p4]
				
				if InFlightEntry == nil then return end
				local Success = if LifetimeStatus == DataStatus.Ready then "success" elseif LifetimeStatus == DataStatus.Failed then "failed" else nil
				
				if Success ~= nil then
					Current.queries[p4] = true
					MomentsCommonModule.Analytics.reportMomentsPostInsightsRequest(p4, Success)
					MomentsCommonModule.Analytics.reportMomentsPostInsightsRequestLatency(p4, Success, (math.round((os.clock() - InFlightEntry) * 1000)))
					
					return
				end
			elseif Current.inFlight[p4] == nil then
				Current.inFlight[p4] = os.clock()
			end
		end
		
		reportOnce("views", UseSignalStateResult.viewsStatus)
		
		for i, Value in Config do
			reportOnce(Value, UseSignalStateResult.lifetimeStatuses[i])
		end
	end, { UseMemoResult, UseSignalStateResult })
	
	return {
		viewsStatus = UseSignalStateResult1.viewsStatus,
		viewsSeries = UseMemoResult1,
		window = if UseMemoResult == nil then nil else UseMemoResult.window,
		lifetimeStatus = if HasJoins then DataStatus.Ready else UseSignalStateResult.lifetimeStatus,
		lifetimeViews = LifetimeTotals.views,
		lifetimeViewsStatus = lifetimeQueryStatus("views"),
		lifetimeWatchTimeSeconds = LifetimeTotals.watchTime,
		lifetimeWatchTimeStatus = lifetimeQueryStatus("watchTime"),
		lifetimeWatchTimeNoReplaySeconds = LifetimeTotals.watchTimeNoReplay,
		lifetimeWatchTimeNoReplayStatus = lifetimeQueryStatus("watchTimeNoReplay"),
		lifetimeJoins = LifetimeTotals.joins,
		lifetimeJoinsStatus = lifetimeQueryStatus("joins")
	}
end