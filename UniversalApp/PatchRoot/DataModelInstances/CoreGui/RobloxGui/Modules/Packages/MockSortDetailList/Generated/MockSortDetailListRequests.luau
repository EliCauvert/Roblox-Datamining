local SendRequestFunction = require(script:FindFirstAncestor("MockSortDetailList").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetChartsSortDetail = {
		analyticsKey = "ChartsSortDetail",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetChartsSortDetail",
		path = "/mock-sort-detail-list/v1/page",
		retry = false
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