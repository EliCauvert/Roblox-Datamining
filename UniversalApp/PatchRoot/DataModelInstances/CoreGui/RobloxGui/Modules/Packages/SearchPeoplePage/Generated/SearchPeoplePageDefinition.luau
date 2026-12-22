local _ = script:FindFirstAncestor("SearchPeoplePage").Parent
local SearchPeoplePageRequestsModule = require(script.Parent.SearchPeoplePageRequests)

return table.freeze({
	adapter = "sdui",
	name = "SearchPeoplePage",
	route = "SearchPage",
	data = {
		request = SearchPeoplePageRequestsModule.definitions.GetSduiTemplates
	},
	layout = { composition = "discovery", content = "scroll" },
	requestOptions = {
		requestFields = {
			globalSessionId = { routeParameter = "globalSessionId" },
			searchQuery = { routeParameter = "searchKeyword" },
			sessionId = { routeParameter = "playersSearchUuid" },
			verticalType = { literal = "user" }
		},
		systemInfo = {
			GPU = "GPU",
			appVersion = "appVersion",
			availRAM = "availRAM",
			cpuCores = "cpuCoreCount",
			cpuLogicalCount = "cpuLogicalCount",
			cpuMake = "cpuMake",
			cpuPhysCount = "cpuPhysCount",
			cpuSpeed = "cpuSpeed",
			deviceManufacturer = "manufacturer",
			deviceName = "deviceName",
			if64Bit = "is64bit",
			maxMemory = "maxMemory",
			maxResolution = "maxResolution",
			networkType = "networkType",
			operatingSystemVersion = "baseOs",
			systemVersion = "systemVersion"
		}
	},
	sduiPage = {
		appPage = "SearchPage",
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "Protobuf",
		surfaceKey = "SearchPeople",
		dataRequest = table.freeze({
			name = "SearchPeoplePageData",
			data = table.freeze({
				request = SearchPeoplePageRequestsModule.definitions.GetOmniSearchUsers
			})
		}),
		proto = {
			package = "apppageplatform.templates.template_api_messages",
			request = "GetTemplatesRequest",
			response = "GetTemplatesResponse"
		},
		templates = { displayLocation = "DISPLAY_LOCATION_SEARCH_RESULTS" }
	}
})