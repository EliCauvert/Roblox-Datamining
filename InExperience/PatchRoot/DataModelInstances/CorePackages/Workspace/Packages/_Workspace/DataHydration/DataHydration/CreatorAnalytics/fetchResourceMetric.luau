-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FFlagBuildExperienceAnalyticsBreakdownsModule = require(DataHydration.CreatorAnalytics.FFlagBuildExperienceAnalyticsBreakdowns)
local PollAnalyticsOperationModule = require(script.Parent.pollAnalyticsOperation)
local CreatorAnalyticsStoreTypesModule = require(script.Parent.CreatorAnalyticsStoreTypes)
local MetricGranularity = CreatorAnalyticsStoreTypesModule.MetricGranularity
local FilterOperation = CreatorAnalyticsStoreTypesModule.FilterOperation
local Map = {
	[MetricGranularity.OneMinute] = "METRIC_GRANULARITY_ONE_MINUTE",
	[MetricGranularity.HalfHour] = "METRIC_GRANULARITY_HALF_HOUR",
	[MetricGranularity.OneHour] = "METRIC_GRANULARITY_ONE_HOUR",
	[MetricGranularity.OneDay] = "METRIC_GRANULARITY_ONE_DAY",
	[MetricGranularity.OneWeek] = "METRIC_GRANULARITY_ONE_WEEK",
	[MetricGranularity.OneMonth] = "METRIC_GRANULARITY_ONE_MONTH",
	[MetricGranularity.None] = "METRIC_GRANULARITY_NONE"
}
local Map1 = {
	[FilterOperation.Contains] = "FILTER_OPERATION_CONTAINS",
	[FilterOperation.NotContains] = "FILTER_OPERATION_NOT_CONTAINS",
	[FilterOperation.GreaterThan] = "FILTER_OPERATION_GT",
	[FilterOperation.GreaterThanOrEqual] = "FILTER_OPERATION_GTE",
	[FilterOperation.LessThan] = "FILTER_OPERATION_LT",
	[FilterOperation.LessThanOrEqual] = "FILTER_OPERATION_LTE",
	[FilterOperation.Match] = "FILTER_OPERATION_MATCH",
	[FilterOperation.Equals] = "FILTER_OPERATION_EQUALS",
	[FilterOperation.NotEqual] = "FILTER_OPERATION_NOT_EQUAL"
}

local function toRfc3339(A): string --[[ Line: 88 | Recovered 2 calls inlined by the compiler ]]
	return (os.date("!%Y-%m-%dT%H:%M:%SZ", A))
end

local function toSeries(p1, Granularity, IncludeAdvancedFields)
	if p1.queryResult == nil then
		error({
			errorMessage = "analytics metric response missing queryResult"
		})
	end
	local Values = p1.queryResult.values
	local Value = if Values == nil then nil else Values[1]
	local DataPoints = if Value == nil then nil else Value.dataPoints
	local Values1 = nil
	
	if IncludeAdvancedFields then
		local List = {}
		
		if Values ~= nil then
			for _, Value1 in Values do
				table.insert(List, {
					breakdownValues = Value1.breakdownValue or {},
					dataPoints = Value1.dataPoints or {}
				})
			end
		end
		Values1 = List
	end
	return {
		dataPoints = DataPoints or {},
		granularity = Granularity,
		values = Values1
	}
end

return function(Query, p2)
	-- upvalues: UrlBase (copy), FFlagBuildExperienceAnalyticsBreakdownsModule (copy), PromiseModule (copy), Map (copy), Map1 (copy), PollAnalyticsOperationModule (copy), toSeries (copy), toRfc3339 (copy)
	local p3 = p2 or {}
	local BaseUrl = p3.baseUrl or UrlBase.APIS
	local HasResourceType = Query.resourceType ~= nil
	local ResourceType = if HasResourceType then Query.resourceType else "RESOURCE_TYPE_UNIVERSE"
	local ResourceId = if HasResourceType then Query.resourceId else tostring(Query.universeId)
	local Filters = Query.filters
	local Breakdowns = Query.breakdowns
	local HasResourceType1 = if p3.includeAdvancedFields == nil then HasResourceType or FFlagBuildExperienceAnalyticsBreakdownsModule else p3.includeAdvancedFields
	local _DateTime = DateTime.fromIsoDate(Query.endTime)
	
	if _DateTime == nil then
		return PromiseModule.reject({
			errorMessage = "invalid endTime for analytics metric query: " .. tostring(Query.endTime)
		})
	end
	local UnixTimestamp: number = _DateTime.UnixTimestamp
	local Query1 = {
		resourceType = ResourceType,
		resourceId = ResourceId,
		metric = Query.metric,
		granularity = Map[Query.granularity] or Query.granularity,
		startTime = toRfc3339(UnixTimestamp - Query.lookbackSeconds),
		endTime = toRfc3339(UnixTimestamp + 86400)
	}
	
	if HasResourceType1 then
		if Filters ~= nil and #Filters > 0 then
			local Filter = {}
			
			for _, Filter1 in Filters do
				table.insert(Filter, {
					dimension = Filter1.dimension,
					values = Filter1.values,
					operation = Map1[Filter1.operation] or Filter1.operation
				})
			end
			Query1.filter = Filter
		end
		if Breakdowns ~= nil and #Breakdowns > 0 then
			local Breakdown = {}
			
			for _, Breakdown1 in Breakdowns do
				table.insert(Breakdown, { dimensions = Breakdown1.dimensions })
			end
			Query1.breakdown = Breakdown
		end
	end
	return PollAnalyticsOperationModule({
		timeoutMessage = "analytics metric query did not complete after polling",
		network = p3.network,
		url = BaseUrl .. "/analytics-query-gateway/v1/metrics/resource/" .. ResourceType .. "/id/" .. ResourceId,
		body = { query = Query1 },
		analyticsKey = p3.analyticsKey or (if HasResourceType then "data-hydration.resource-analytics-metric" else "build-experience.experience-analytics-metric"),
		mapResult = function(p4)
			-- upvalues: toSeries (upval), Query (copy), HasResourceType1 (copy)
			return (toSeries(p4, Query.granularity, HasResourceType1))
		end,
		delay = p3.delay
	})
end