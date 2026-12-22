local _ = script:FindFirstAncestor("SearchGamesPage").Parent
local SearchGamesPageRequestsModule = require(script.Parent.SearchGamesPageRequests)

return table.freeze({
	adapter = "sdui",
	name = "SearchGamesPage",
	route = "SearchPage",
	data = {
		request = SearchGamesPageRequestsModule.definitions.GetSduiTemplates
	},
	layout = { composition = "discovery", content = "scroll" },
	requestOptions = {
		requestFields = {
			GlobalSessionId = { routeParameter = "globalSessionId" },
			PageToken = { owned = true },
			PageType = { literal = "all" },
			SearchQuery = { routeParameter = "searchKeyword" },
			SessionId = { routeParameter = "gamesSearchUuid" },
			viewportHeight = { owned = true },
			viewportWidth = { owned = true }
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
		appPage = "SearchGamesPage",
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "Protobuf",
		surfaceKey = "SearchGames",
		dataRequest = table.freeze({
			name = "SearchGamesPageData",
			data = table.freeze({
				request = SearchGamesPageRequestsModule.definitions.GetOmniSearchGames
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