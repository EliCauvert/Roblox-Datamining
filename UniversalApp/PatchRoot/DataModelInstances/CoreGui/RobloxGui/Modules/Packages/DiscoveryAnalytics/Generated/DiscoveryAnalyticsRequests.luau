local SendRequestFunction = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.HttpClient.buildRequest).sendRequest
local config = {
	RecordSponsoredGameClick = {
		analyticsKey = "sponsoredGamesRecordClick",
		base = "ads",
		bodyField = "code",
		from = "modules/discovery/discovery-analytics/src/Requests/sponsoredGamesRecordClick.lua:6-10",
		method = "POST",
		name = "RecordSponsoredGameClick",
		path = "/v1/sponsored-games/click",
		retry = { maxRetryCount = 4 }
	}
}

local function decodeRecordSponsoredGameClick(p1)
	return p1
end

local DiscoveryAnalyticsRequestsModule = {
	definitions = table.freeze(config),
	RecordSponsoredGameClick = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeRecordSponsoredGameClick (copy)
		return SendRequestFunction(config.RecordSponsoredGameClick, p1, { decode = p2 or decodeRecordSponsoredGameClick })
	end
}

function DiscoveryAnalyticsRequestsModule.sendRecordSponsoredGameClick(p1)
	-- upvalues: DiscoveryAnalyticsRequestsModule (copy)
	DiscoveryAnalyticsRequestsModule.RecordSponsoredGameClick(p1):catch(function() end)
end

return DiscoveryAnalyticsRequestsModule