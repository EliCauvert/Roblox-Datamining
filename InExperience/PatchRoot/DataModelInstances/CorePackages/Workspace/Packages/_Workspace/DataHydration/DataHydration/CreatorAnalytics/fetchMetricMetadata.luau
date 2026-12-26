-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local _ = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local PollAnalyticsOperationModule = require(script.Parent.pollAnalyticsOperation)
local _ = require(script.Parent.CreatorAnalyticsStoreTypes)

local function toMap(p1)
	if p1.metricMetadataResult == nil then
		error({
			errorMessage = "analytics metadata response missing metricMetadataResult"
		})
	end
	local Metadata = p1.metricMetadataResult.metadata
	local LatestAvailableTimes = {}
	
	if Metadata ~= nil then
		for _, Value in Metadata do
			if Value.metric ~= nil and Value.latestAvailableTime ~= nil then
				LatestAvailableTimes[Value.metric] = Value.latestAvailableTime
			end
		end
	end
	return LatestAvailableTimes
end

return function(Metrics, p2)
	-- upvalues: UrlBase (copy), PollAnalyticsOperationModule (copy), toMap (copy)
	local p3 = p2 or {}
	
	return PollAnalyticsOperationModule({
		analyticsKey = "build-experience.experience-analytics-metadata",
		timeoutMessage = "analytics metadata query did not complete after polling",
		network = p3.network,
		url = (p3.baseUrl or UrlBase.APIS) .. "/analytics-query-gateway/v1/metrics/metadata",
		body = { query = { metrics = Metrics } },
		mapResult = toMap,
		delay = p3.delay
	})
end