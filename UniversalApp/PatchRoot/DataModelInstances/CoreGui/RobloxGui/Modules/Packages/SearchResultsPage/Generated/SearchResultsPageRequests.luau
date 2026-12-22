local SendRequestFunction = require(script:FindFirstAncestor("SearchResultsPage").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetSearchResultsPageStream = {
		analyticsKey = "SearchResultsPageStream",
		base = "apis",
		bodyField = "message",
		encoding = "json",
		isStreaming = true,
		method = "POST",
		name = "GetSearchResultsPageStream",
		path = "/search-api/v1/search-results-page-stream",
		responseEncoding = "protobuf",
		retry = false,
		query = {
			GPU = { field = "GPU", kind = "field" },
			appVersion = { field = "appVersion", kind = "field" },
			availRAM = { field = "availRAM", kind = "field" },
			cpuCores = { field = "cpuCores", kind = "field" },
			cpuLogicalCount = { field = "cpuLogicalCount", kind = "field" },
			cpuMake = { field = "cpuMake", kind = "field" },
			cpuPhysCount = { field = "cpuPhysCount", kind = "field" },
			cpuSpeed = { field = "cpuSpeed", kind = "field" },
			deviceManufacturer = { field = "deviceManufacturer", kind = "field" },
			deviceName = { field = "deviceName", kind = "field" },
			globalSessionId = { field = "globalSessionId", kind = "field" },
			if64Bit = { field = "if64Bit", kind = "field" },
			maxMemory = { field = "maxMemory", kind = "field" },
			maxResolution = { field = "maxResolution", kind = "field" },
			networkType = { field = "networkType", kind = "field" },
			operatingSystemVersion = { field = "operatingSystemVersion", kind = "field" },
			searchQuery = { field = "searchQuery", kind = "field" },
			sessionId = { field = "sessionId", kind = "field" },
			systemVersion = { field = "systemVersion", kind = "field" }
		}
	}
}

local function decodeGetSearchResultsPageStream(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetSearchResultsPageStream = function(p1, OnMessage, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSearchResultsPageStream (copy)
		return SendRequestFunction(config.GetSearchResultsPageStream, p1, {
			decode = p2 or decodeGetSearchResultsPageStream,
			onMessage = OnMessage
		})
	end
}