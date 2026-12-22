local SendRequestFunction = require(script:FindFirstAncestor("SearchGamesPage").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetOmniSearchGames = {
		analyticsKey = "OmniSearchGames",
		base = "apis",
		method = "GET",
		name = "GetOmniSearchGames",
		path = "/search-api/omni-search",
		query = {
			GPU = { field = "GPU", kind = "field" },
			GlobalSessionId = { field = "GlobalSessionId", kind = "field" },
			PageToken = { field = "PageToken", kind = "field" },
			PageType = { field = "PageType", kind = "field" },
			SearchQuery = { field = "SearchQuery", kind = "field" },
			SessionId = { field = "SessionId", kind = "field" },
			appVersion = { field = "appVersion", kind = "field" },
			availRAM = { field = "availRAM", kind = "field" },
			cpuCores = { field = "cpuCores", kind = "field" },
			cpuLogicalCount = { field = "cpuLogicalCount", kind = "field" },
			cpuMake = { field = "cpuMake", kind = "field" },
			cpuPhysCount = { field = "cpuPhysCount", kind = "field" },
			cpuSpeed = { field = "cpuSpeed", kind = "field" },
			deviceManufacturer = { field = "deviceManufacturer", kind = "field" },
			deviceName = { field = "deviceName", kind = "field" },
			if64Bit = { field = "if64Bit", kind = "field" },
			maxMemory = { field = "maxMemory", kind = "field" },
			maxResolution = { field = "maxResolution", kind = "field" },
			networkType = { field = "networkType", kind = "field" },
			operatingSystemVersion = { field = "operatingSystemVersion", kind = "field" },
			systemVersion = { field = "systemVersion", kind = "field" },
			viewportHeight = { field = "viewportHeight", kind = "field" },
			viewportWidth = { field = "viewportWidth", kind = "field" }
		}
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

local function decodeGetOmniSearchGames(p1)
	return p1
end

local function decodeGetSduiTemplates(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetOmniSearchGames = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetOmniSearchGames (copy)
		return SendRequestFunction(config.GetOmniSearchGames, p1, { decode = p2 or decodeGetOmniSearchGames })
	end,
	GetSduiTemplates = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSduiTemplates (copy)
		return SendRequestFunction(config.GetSduiTemplates, p1, { decode = p2 or decodeGetSduiTemplates })
	end
}