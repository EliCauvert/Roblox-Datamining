local SendRequestFunction = require(script:FindFirstAncestor("ChartsSortDetail").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetChartsSortDetail = {
		analyticsKey = "ChartsSortDetail",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetChartsSortDetail",
		path = "/charts-api/v1/charts-sort-detail",
		retry = false,
		pagination = {
			requestField = "content_page_token",
			token = { path = "next_content_page_token" }
		}
	}
}

local function decodeGetChartsSortDetail(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetChartsSortDetail = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetChartsSortDetail (copy)
		return SendRequestFunction(config.GetChartsSortDetail, p1, { decode = p2 or decodeGetChartsSortDetail })
	end
}