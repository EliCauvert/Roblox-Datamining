local _ = script:FindFirstAncestor("SearchResultsPage").Parent

return table.freeze({
	adapter = "sdui",
	name = "SearchResultsPage",
	route = "SearchPage",
	data = {
		request = require(script.Parent.SearchResultsPageRequests).definitions.GetSearchResultsPageStream
	},
	layout = { composition = "discovery", content = "scroll" },
	requestOptions = {
		requestFields = {
			globalSessionId = { routeParameter = "globalSessionId" },
			searchQuery = { routeParameter = "searchKeyword" },
			sessionId = { routeParameter = "topResultsSearchUuid" }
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
		clientCapabilities = true,
		enableStreaming = true,
		enableTemplateCache = true,
		responseType = "Protobuf",
		surfaceKey = "SearchPage",
		proto = {
			package = "apppageplatform.search.search_results_page",
			response = "GetSearchResultsPageResponse"
		}
	}
})