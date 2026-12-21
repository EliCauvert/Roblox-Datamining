local SendRequestFunction = require(script:FindFirstAncestor("SearchPeoplePage").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetOmniSearchUsers = {
		analyticsKey = "OmniSearchUsers",
		base = "apis",
		from = "src/internal/LuaApp/Modules/LuaApp/Components/UserSearch/Thunks/ApiFetchPlayerSearch.lua:40-78",
		method = "GET",
		name = "GetOmniSearchUsers",
		path = "/search-api/omni-search",
		responseEncoding = "json",
		pagination = {
			requestField = "pageToken",
			token = { path = "nextPageToken" }
		},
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
			pageToken = { field = "pageToken", kind = "field" },
			searchQuery = { field = "searchQuery", kind = "field" },
			sessionId = { field = "sessionId", kind = "field" },
			systemVersion = { field = "systemVersion", kind = "field" },
			verticalType = { field = "verticalType", kind = "field" }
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

local function decodeGetOmniSearchUsers(p1)
	return p1
end

local function decodeGetSduiTemplates(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetOmniSearchUsers = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetOmniSearchUsers (copy)
		return SendRequestFunction(config.GetOmniSearchUsers, p1, { decode = p2 or decodeGetOmniSearchUsers })
	end,
	GetSduiTemplates = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSduiTemplates (copy)
		return SendRequestFunction(config.GetSduiTemplates, p1, { decode = p2 or decodeGetSduiTemplates })
	end
}