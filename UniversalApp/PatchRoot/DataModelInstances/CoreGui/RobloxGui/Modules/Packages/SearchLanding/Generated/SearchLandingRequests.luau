local SendRequestFunction = require(script:FindFirstAncestor("SearchLanding").Parent.HttpClient.buildRequest).sendRequest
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
	GetSearchLandingPage = {
		analyticsKey = "SearchLandingPage",
		base = "apis",
		method = "GET",
		name = "GetSearchLandingPage",
		path = "/search-landing-page-api/v1",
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
			if64Bit = { field = "if64Bit", kind = "field" },
			maxMemory = { field = "maxMemory", kind = "field" },
			maxResolution = { field = "maxResolution", kind = "field" },
			networkType = { field = "networkType", kind = "field" },
			operatingSystemVersion = { field = "operatingSystemVersion", kind = "field" },
			sessionId = { field = "sessionId", kind = "field" },
			surface = { field = "surface", kind = "field" },
			systemVersion = { field = "systemVersion", kind = "field" }
		}
	}
}

local function decodeGetSduiTemplates(p1)
	return p1
end

local function decodeGetSearchLandingPage(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetSduiTemplates = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSduiTemplates (copy)
		return SendRequestFunction(config.GetSduiTemplates, p1, { decode = p2 or decodeGetSduiTemplates })
	end,
	GetSearchLandingPage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSearchLandingPage (copy)
		return SendRequestFunction(config.GetSearchLandingPage, p1, { decode = p2 or decodeGetSearchLandingPage })
	end
}