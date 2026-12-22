local Parent = script:FindFirstAncestor("SearchLanding").Parent
local SearchLandingRequestsModule = require(script.Parent.SearchLandingRequests)

return table.freeze({
	adapter = "sdui",
	name = "SearchLanding",
	route = "SearchLandingPage",
	data = {
		request = SearchLandingRequestsModule.definitions.GetSduiTemplates
	},
	layout = {
		composition = "none",
		content = "scroll",
		sticky = true,
		padding = { bottom = 38, top = 24 }
	},
	requestOptions = {
		requestFields = {
			sessionId = { session = true },
			surface = { owned = true }
		},
		session = {
			rotation = "perSend",
			getStore = function()
				-- upvalues: Parent (copy)
				return require(Parent.Games.Generated.StateStores.SearchLandingPageSessionStateStore).get()
			end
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
		appPage = "SearchLandingPage",
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "Protobuf",
		surfaceKey = "SearchLanding",
		dataRequest = table.freeze({
			name = "SearchLandingData",
			data = table.freeze({
				request = SearchLandingRequestsModule.definitions.GetSearchLandingPage
			})
		}),
		proto = {
			package = "apppageplatform.templates.template_api_messages",
			request = "GetTemplatesRequest",
			response = "GetTemplatesResponse"
		},
		templates = { displayLocation = "DISPLAY_LOCATION_SEARCH_LANDING" }
	}
})