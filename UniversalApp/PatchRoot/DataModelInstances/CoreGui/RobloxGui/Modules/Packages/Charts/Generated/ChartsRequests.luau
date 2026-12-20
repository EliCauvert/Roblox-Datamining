local SendRequestFunction = require(script:FindFirstAncestor("Charts").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetChartsPage = {
		analyticsKey = "Games",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetChartsPage",
		path = "/charts-api/v1/charts-page",
		retry = false,
		pagination = {
			requestField = "feed_page_token",
			token = { field = "next_page_token", pageEntry = "charts_feed" }
		}
	}
}

local function decodeGetChartsPage(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetChartsPage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetChartsPage (copy)
		return SendRequestFunction(config.GetChartsPage, p1, { decode = p2 or decodeGetChartsPage })
	end
}