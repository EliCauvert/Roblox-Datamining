-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local PollAnalyticsOperationModule = require(DataHydration.pollAnalyticsOperation)
local _ = require(script.Parent.CampaignStatsTypes)
local WindowDays = require(script.Parent.CampaignStatsConstants).WINDOW_DAYS

local function sumByCampaign(QueryResult)
	local T = {}
	
	if QueryResult == nil or QueryResult.values == nil then
		return T
	end
	local v1 = nil
	for _, Value in QueryResult.values do
		v1 = nil
		
		if Value.breakdownValue ~= nil then
			for _, Value1 in Value.breakdownValue do
				if Value1.dimension == "CampaignId" then
					v1 = Value1.value
					break
				end
			end
		end
		if v1 ~= nil and v1 ~= "RAQI_RESERVED_DIMENSION_VALUES_NO_VALUE" then
			local Total = 0
			
			if Value.dataPoints ~= nil then
				for _, DataPoint in Value.dataPoints do
					Total += DataPoint.value or 0
				end
			end
			T[v1] = (T[v1] or 0) + Total
		end
	end
	return T
end

local function queryMetricByCampaign(Metric, p1, p2, p3)
	-- upvalues: UrlBase (copy), PollAnalyticsOperationModule (copy), sumByCampaign (copy)
	return PollAnalyticsOperationModule({
		analyticsKey = "ads-campaign-stats.query",
		timeoutMessage = "analytics-query-gateway: campaign stats query did not complete",
		network = p3.network,
		url = ("%s/analytics-query-gateway/v1/metrics/resource/%s/id/%d"):format(p3.baseUrl or UrlBase.APIS, "RESOURCE_TYPE_UNIVERSE", p1),
		body = {
			resourceType = "RESOURCE_TYPE_UNIVERSE",
			resourceId = tostring(p1),
			query = {
				granularity = "METRIC_GRANULARITY_NONE",
				metric = Metric,
				startTime = p2.startIso,
				endTime = p2.queryEndIso,
				breakdown = { { dimensions = { "CampaignId" } } },
				filter = {
					{
						dimension = "AttributionDateHour",
						operation = "FILTER_OPERATION_GTE",
						values = { (tostring(p2.startMs)) }
					},
					{
						dimension = "AttributionDateHour",
						operation = "FILTER_OPERATION_LT",
						values = { (tostring(p2.endMs)) }
					}
				}
			}
		},
		mapResult = function(p4)
			-- upvalues: sumByCampaign (upval)
			return (sumByCampaign(p4.queryResult))
		end
	})
end

local function captureMetricOutcome(Promise)
	return Promise:andThen(function(Result)
		return { succeeded = true, value = Result }
	end, function(_)
		return { succeeded = false, value = {} }
	end)
end

return {
	fetchCampaignStats = function(p1, p2)
		-- upvalues: WindowDays (copy), PromiseModule (copy), queryMetricByCampaign (copy), captureMetricOutcome (copy)
		local p3 = p2 or {}
		local UnixTimestampMillis = if p3.nowMs == nil then DateTime.now().UnixTimestampMillis else p3.nowMs
		local UnixTimestampMillisDelta = UnixTimestampMillis - UnixTimestampMillis % 3600000
		local UnixTimestampMillisDeltaDelta = UnixTimestampMillisDelta - WindowDays * 86400000
		local Data = {
			startMs = UnixTimestampMillisDeltaDelta,
			endMs = UnixTimestampMillisDelta,
			startIso = DateTime.fromUnixTimestampMillis(UnixTimestampMillisDeltaDelta):ToIsoDate(),
			queryEndIso = DateTime.fromUnixTimestampMillis(UnixTimestampMillisDelta + 2592000000):ToIsoDate()
		}
		
		return PromiseModule.all({
			queryMetricByCampaign("AdsUANumPlaysDefaultViewByUniverse", p1, Data, p3):andThen(function(Result)
				return { succeeded = true, value = Result }
			end, function(_)
				return { succeeded = false, value = {} }
			end),
			queryMetricByCampaign("AdsUANumClicksDefaultViewByUniverse", p1, Data, p3):andThen(function(Result)
				return { succeeded = true, value = Result }
			end, function(_)
				return { succeeded = false, value = {} }
			end),
			queryMetricByCampaign("AdsUANumImpressionsDefaultViewByUniverse", p1, Data, p3):andThen(function(Result)
				return { succeeded = true, value = Result }
			end, function(_)
				return { succeeded = false, value = {} }
			end),
			captureMetricOutcome(queryMetricByCampaign("AdsUAPlaytimeDefaultViewByUniverse", p1, Data, p3))
		}):andThen(function(Entry)
			local Entry1 = Entry[1]
			local Entry2 = Entry[2]
			local Entry3 = Entry[3]
			local Entry4 = Entry[4]
			local ByCampaign = {}
			
			local function entryFor(Key)
				-- upvalues: ByCampaign (copy)
				local ByCampaignEntry = ByCampaign[Key]
				
				if ByCampaignEntry == nil then
					ByCampaignEntry = {
						plays = 0,
						adClicks = 0,
						adViews = 0,
						playtimeSeconds = 0
					}
					ByCampaign[Key] = ByCampaignEntry
				end
				return ByCampaignEntry
			end
			
			for i, Plays in Entry1.value do
				local ByCampaignEntry = ByCampaign[i]
				
				if ByCampaignEntry == nil then
					ByCampaignEntry = {
						plays = 0,
						adClicks = 0,
						adViews = 0,
						playtimeSeconds = 0
					}
					ByCampaign[i] = ByCampaignEntry
				end
				ByCampaignEntry.plays = Plays
			end
			for i, AdClicks in Entry2.value do
				local ByCampaignEntry = ByCampaign[i]
				
				if ByCampaignEntry == nil then
					ByCampaignEntry = {
						plays = 0,
						adClicks = 0,
						adViews = 0,
						playtimeSeconds = 0
					}
					ByCampaign[i] = ByCampaignEntry
				end
				ByCampaignEntry.adClicks = AdClicks
			end
			for i, AdViews in Entry3.value do
				local ByCampaignEntry = ByCampaign[i]
				
				if ByCampaignEntry == nil then
					ByCampaignEntry = {
						plays = 0,
						adClicks = 0,
						adViews = 0,
						playtimeSeconds = 0
					}
					ByCampaign[i] = ByCampaignEntry
				end
				ByCampaignEntry.adViews = AdViews
			end
			for i, PlaytimeSeconds in Entry4.value do
				local ByCampaignEntry = ByCampaign[i]
				
				if ByCampaignEntry == nil then
					ByCampaignEntry = {
						plays = 0,
						adClicks = 0,
						adViews = 0,
						playtimeSeconds = 0
					}
					ByCampaign[i] = ByCampaignEntry
				end
				ByCampaignEntry.playtimeSeconds = PlaytimeSeconds
			end
			return {
				byCampaign = ByCampaign,
				failedMetrics = {
					plays = not Entry1.succeeded,
					adClicks = not Entry2.succeeded,
					adViews = not Entry3.succeeded,
					playtimeSeconds = not Entry4.succeeded
				}
			}
		end)
	end
}