-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local CreatorAnalyticsModule = require(Parent.DataHydration.CreatorAnalytics)
local _ = require(Parent.MomentsTypes)
local _ = require(script.Parent.metricSeriesToChartPoints)
local Frozen = table.freeze({
	views = "MomentsLifetimeVideoViews",
	watchTime = "MomentsLifetimeWatchTime",
	watchTimeNoReplay = "MomentsLifetimeWatchTimeNoReplay",
	joins = "MomentsLifetimeJoins"
})

local function toRfc3339(EndUnix): string --[[ Line: 54 | Recovered 1 call inlined by the compiler ]]
	return (os.date("!%Y-%m-%dT%H:%M:%SZ", EndUnix))
end

local function floorTo(UnixTimestamp, A) --[[ Line: 58 | Recovered 3 calls inlined by the compiler ]]
	return math.floor(UnixTimestamp / A) * A
end

return function(p1, p2: number)
	-- upvalues: CreatorAnalyticsModule (copy), Frozen (copy), floorTo (copy), toRfc3339 (copy)
	local RecommendationMetadata = p1.recommendationMetadata
	local FeedItemId = if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId
	
	if FeedItemId == nil or FeedItemId == "" or p1.creatorId == nil then
		return nil
	end
	local FloorToResult: number = floorTo(p2, 3600)
	local Rfc: string = toRfc3339(FloorToResult)
	local _DateTime = if p1.createdAt == nil then nil else DateTime.fromIsoDate(p1.createdAt)
	local UnixTimestamp = if _DateTime == nil then nil else _DateTime.UnixTimestamp
	local Window = nil
	
	if UnixTimestamp ~= nil and p2 - UnixTimestamp < 259200 then
		Window = {
			bucketSeconds = 3600,
			granularity = CreatorAnalyticsModule.MetricGranularity.OneHour,
			startUnix = math.min(floorTo(UnixTimestamp, 3600), FloorToResult - 3600),
			endUnix = FloorToResult
		}
	else
		local ScaledCeiledFloorToResult = math.ceil((FloorToResult - 2592000) / 86400) * 86400
		
		if UnixTimestamp ~= nil then
			ScaledCeiledFloorToResult = math.max(ScaledCeiledFloorToResult, floorTo(UnixTimestamp, 86400))
		end
		Window = {
			bucketSeconds = 86400,
			granularity = CreatorAnalyticsModule.MetricGranularity.OneDay,
			startUnix = ScaledCeiledFloorToResult,
			endUnix = FloorToResult
		}
	end
	local Filters = {
		{
			dimension = "FeedItem",
			values = { FeedItemId },
			operation = CreatorAnalyticsModule.FilterOperation.Equals
		}
	}
	
	local function query(Metric, Granularity, LookbackSeconds)
		-- upvalues: CreatorAnalyticsModule (upval), p1 (copy), Rfc (copy), Filters (copy)
		return {
			resourceType = CreatorAnalyticsModule.ResourceType.Creator,
			resourceId = tostring(p1.creatorId),
			metric = Metric,
			granularity = Granularity,
			lookbackSeconds = LookbackSeconds,
			endTime = Rfc,
			filters = Filters
		}
	end
	
	local None = CreatorAnalyticsModule.MetricGranularity.None
	
	return {
		views = {
			metric = "MomentsVideoViews",
			resourceType = CreatorAnalyticsModule.ResourceType.Creator,
			resourceId = tostring(p1.creatorId),
			granularity = Window.granularity,
			lookbackSeconds = FloorToResult - Window.startUnix,
			endTime = Rfc,
			filters = Filters
		},
		window = Window,
		lifetime = {
			views = {
				lookbackSeconds = 2588400,
				resourceType = CreatorAnalyticsModule.ResourceType.Creator,
				resourceId = tostring(p1.creatorId),
				metric = Frozen.views,
				granularity = None,
				endTime = Rfc,
				filters = Filters
			},
			watchTime = {
				lookbackSeconds = 2588400,
				resourceType = CreatorAnalyticsModule.ResourceType.Creator,
				resourceId = tostring(p1.creatorId),
				metric = Frozen.watchTime,
				granularity = None,
				endTime = Rfc,
				filters = Filters
			},
			watchTimeNoReplay = {
				lookbackSeconds = 2588400,
				resourceType = CreatorAnalyticsModule.ResourceType.Creator,
				resourceId = tostring(p1.creatorId),
				metric = Frozen.watchTimeNoReplay,
				granularity = None,
				endTime = Rfc,
				filters = Filters
			},
			joins = {
				lookbackSeconds = 2588400,
				resourceType = CreatorAnalyticsModule.ResourceType.Creator,
				resourceId = tostring(p1.creatorId),
				metric = Frozen.joins,
				granularity = None,
				endTime = Rfc,
				filters = Filters
			}
		}
	}
end