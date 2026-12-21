local SendRequestFunction = require(script:FindFirstAncestor("SearchAutocomplete").Parent.HttpClient.buildRequest).sendRequest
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
	SearchAutocomplete = {
		base = "apis",
		from = "modules/discovery/search-results/src/SduiSearchAutocomplete/fetchSearchAutocompleteIfNeeded.lua:45-62",
		method = "GET",
		name = "SearchAutocomplete",
		path = "/games-autocomplete/v2/get-suggestion/{prefix}",
		responseEncoding = "protobuf",
		retry = false,
		shouldSendAnalytics = false,
		pathEncode = { prefix = "url" }
	}
}

local function decodeGetSduiTemplates(p1)
	return p1
end

local function decodeSearchAutocomplete(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetSduiTemplates = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSduiTemplates (copy)
		return SendRequestFunction(config.GetSduiTemplates, p1, { decode = p2 or decodeGetSduiTemplates })
	end,
	SearchAutocomplete = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeSearchAutocomplete (copy)
		return SendRequestFunction(config.SearchAutocomplete, p1, { decode = p2 or decodeSearchAutocomplete })
	end
}