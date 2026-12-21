local SendRequestFunction = require(script:FindFirstAncestor("MockSduiFeatures").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetMockGameDetails = {
		analyticsKey = "MockGameDetails",
		base = "apis",
		method = "GET",
		name = "GetMockGameDetails",
		path = "/mock-game-details/v1/{gameId}",
		responseEncoding = "protobuf"
	},
	GetMockSuggestions = {
		analyticsKey = "MockSuggestions",
		base = "apis",
		method = "GET",
		name = "GetMockSuggestions",
		path = "/mock-suggestions/v1/get-suggestion/{prefix}",
		responseEncoding = "protobuf",
		pathEncode = { prefix = "url" }
	},
	GetSduiTemplates = {
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetSduiTemplates",
		path = "/landing-page-api/v1/templates",
		retry = false,
		shouldSendAnalytics = false
	}
}

local function decodeGetMockGameDetails(p1)
	return p1
end

local function decodeGetMockSuggestions(p1)
	return p1
end

local function decodeGetSduiTemplates(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetMockGameDetails = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetMockGameDetails (copy)
		return SendRequestFunction(config.GetMockGameDetails, p1, { decode = p2 or decodeGetMockGameDetails })
	end,
	GetMockSuggestions = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetMockSuggestions (copy)
		return SendRequestFunction(config.GetMockSuggestions, p1, { decode = p2 or decodeGetMockSuggestions })
	end,
	GetSduiTemplates = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSduiTemplates (copy)
		return SendRequestFunction(config.GetSduiTemplates, p1, { decode = p2 or decodeGetSduiTemplates })
	end
}