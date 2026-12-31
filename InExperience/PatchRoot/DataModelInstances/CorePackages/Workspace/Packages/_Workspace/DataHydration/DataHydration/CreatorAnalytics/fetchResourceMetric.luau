local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FFlagBuildAnalyticsPeriodSummaryModule = require(script.Parent.FFlagBuildAnalyticsPeriodSummary)
local FFlagBuildExperienceAnalyticsBreakdownsModule = require(DataHydration.CreatorAnalytics.FFlagBuildExperienceAnalyticsBreakdowns)
local PollAnalyticsOperationModule = require(script.Parent.pollAnalyticsOperation)
local CreatorAnalyticsStoreTypesModule = require(script.Parent.CreatorAnalyticsStoreTypes)
local MetricGranularity = CreatorAnalyticsStoreTypesModule.MetricGranularity
local FilterOperation = CreatorAnalyticsStoreTypesModule.FilterOperation
local config = {
	[MetricGranularity.OneMinute] = "METRIC_GRANULARITY_ONE_MINUTE",
	[MetricGranularity.HalfHour] = "METRIC_GRANULARITY_HALF_HOUR",
	[MetricGranularity.OneHour] = "METRIC_GRANULARITY_ONE_HOUR",
	[MetricGranularity.OneDay] = "METRIC_GRANULARITY_ONE_DAY",
	[MetricGranularity.OneWeek] = "METRIC_GRANULARITY_ONE_WEEK",
	[MetricGranularity.OneMonth] = "METRIC_GRANULARITY_ONE_MONTH",
	[MetricGranularity.None] = "METRIC_GRANULARITY_NONE"
}
local config1 = {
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

local function _(p1): string
	return (os.date("!%Y-%m-%dT%H:%M:%SZ", p1))
end

local function readPeriodSummary(Values)
	if type(Values) ~= "table" then
		return nil
	end
	local v1 = nil
	
	for _, value in Values do
		if type(value) == "table" then
			local BreakdownValue = value.breakdownValue
			
			if BreakdownValue == nil or type(BreakdownValue) == "table" and next(BreakdownValue) == nil then
				local PeriodSummary = value.periodSummary
				
				if type(PeriodSummary) == "table" then
					local Method = PeriodSummary.method
					
					if Method == "PERIOD_SUMMARY_METHOD_WEIGHTED_AVERAGE" or Method == "PERIOD_SUMMARY_METHOD_AVERAGE_OF_DAILY_VALUES" then
						local Value = if PeriodSummary.value == nil then 0 else PeriodSummary.value
						
						if type(Value) == "number" and Value > -1e999 and Value < 1e999 then
							if v1 ~= nil then
								return nil
							end
							v1 = { method = Method, value = Value }
						end
					end
				end
			end
		end
	end
	return v1
end

local function toSeries(p1, Granularity, IncludeAdvancedFields, p2)
	-- upvalues: FFlagBuildAnalyticsPeriodSummaryModule (copy), readPeriodSummary (copy)
	if p1.queryResult == nil then
		error({
			errorMessage = "analytics metric response missing queryResult"
		})
	end
	local Values = p1.queryResult.values
	
	if FFlagBuildAnalyticsPeriodSummaryModule and p2 then
		return {
			dataPoints = {},
			granularity = Granularity,
			periodSummary = if p1.queryResult.truncated then nil else readPeriodSummary(Values)
		}
	end
	local Value = if Values == nil then nil else Values[1]
	local DataPoints = if Value == nil then nil else Value.dataPoints
	local Values1 = nil
	
	if IncludeAdvancedFields then
		local List = {}
		
		if Values ~= nil then
			for _, value in Values do
				table.insert(List, {
					breakdownValues = value.breakdownValue or {},
					dataPoints = value.dataPoints or {}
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

return function(Query, p3)
	-- upvalues: UrlBase (copy), FFlagBuildExperienceAnalyticsBreakdownsModule (copy), PromiseModule (copy), config (copy), FFlagBuildAnalyticsPeriodSummaryModule (copy), config1 (copy), PollAnalyticsOperationModule (copy), toSeries (copy)
	local P7 = p3 or {}
	local BaseUrl = P7.baseUrl or UrlBase.APIS
	local HasResourceType = Query.resourceType ~= nil
	local ResourceType = if HasResourceType then Query.resourceType else "RESOURCE_TYPE_UNIVERSE"
	local ResourceId = if HasResourceType then Query.resourceId else tostring(Query.universeId)
	local Filters = Query.filters
	local Breakdowns = Query.breakdowns
	local HasResourceType1 = if P7.includeAdvancedFields == nil then HasResourceType or FFlagBuildExperienceAnalyticsBreakdownsModule else P7.includeAdvancedFields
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
		granularity = config[Query.granularity] or Query.granularity,
		startTime = os.date("!%Y-%m-%dT%H:%M:%SZ", UnixTimestamp - Query.lookbackSeconds),
		endTime = os.date("!%Y-%m-%dT%H:%M:%SZ", UnixTimestamp + 86400)
	}
	local RequestSummary = if FFlagBuildAnalyticsPeriodSummaryModule then Query.requestSummary else nil
	
	if RequestSummary then
		Query1.endTime = os.date("!%Y-%m-%dT%H:%M:%SZ", UnixTimestamp)
		Query1.requestSummary = true
	end
	if HasResourceType1 then
		if Filters ~= nil and #Filters > 0 then
			local Filter = {}
			
			for _, filter in Filters do
				table.insert(Filter, {
					dimension = filter.dimension,
					values = filter.values,
					operation = config1[filter.operation] or filter.operation
				})
			end
			Query1.filter = Filter
		end
		if Breakdowns ~= nil and #Breakdowns > 0 then
			local Breakdown = {}
			
			for _, breakdown in Breakdowns do
				table.insert(Breakdown, { dimensions = breakdown.dimensions })
			end
			Query1.breakdown = Breakdown
		end
	end
	return PollAnalyticsOperationModule({
		timeoutMessage = "analytics metric query did not complete after polling",
		network = P7.network,
		url = BaseUrl .. "/analytics-query-gateway/v1/metrics/resource/" .. ResourceType .. "/id/" .. ResourceId,
		body = { query = Query1 },
		analyticsKey = P7.analyticsKey or (if HasResourceType then "data-hydration.resource-analytics-metric" else "build-experience.experience-analytics-metric"),
		mapResult = function(p4)
			-- upvalues: FFlagBuildAnalyticsPeriodSummaryModule (upval), RequestSummary (copy), toSeries (upval), Query (copy), HasResourceType1 (copy)
			return if FFlagBuildAnalyticsPeriodSummaryModule and RequestSummary then toSeries(p4, Query.granularity, HasResourceType1, true) else toSeries(p4, Query.granularity, HasResourceType1)
		end,
		delay = P7.delay
	})
end