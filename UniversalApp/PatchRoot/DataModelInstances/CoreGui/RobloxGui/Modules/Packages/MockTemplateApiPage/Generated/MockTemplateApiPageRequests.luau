local SendRequestFunction = require(script:FindFirstAncestor("MockTemplateApiPage").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetSduiTemplates = {
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetSduiTemplates",
		path = "/landing-page-api/v1/templates",
		retry = false,
		shouldSendAnalytics = false
	},
	GetSortsMetadata = {
		analyticsKey = "MockTemplateApiPageSorts",
		base = "apis",
		method = "GET",
		name = "GetSortsMetadata",
		path = "/charts-api/v1/get-sorts-metadata",
		retry = false
	}
}

local function decodeGetSduiTemplates(p1)
	return p1
end

local function decodeGetSortsMetadata(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetSduiTemplates = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSduiTemplates (copy)
		return SendRequestFunction(config.GetSduiTemplates, p1, { decode = p2 or decodeGetSduiTemplates })
	end,
	GetSortsMetadata = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSortsMetadata (copy)
		return SendRequestFunction(config.GetSortsMetadata, nil, { decode = p1 or decodeGetSortsMetadata })
	end
}