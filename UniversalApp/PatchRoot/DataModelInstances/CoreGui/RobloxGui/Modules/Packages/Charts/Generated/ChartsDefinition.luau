local Parent = script:FindFirstAncestor("Charts").Parent
local ChartsPatchesModule = require(script.Parent.Parent.ChartsPatches)

return table.freeze({
	adapter = "sdui",
	fallbackTimerStart = "mount",
	name = "Charts",
	route = "Games",
	surfaceLoadTime = "ChartsPage_SurfaceLoadTime",
	testId = "--page-discover",
	titleKey = "CommonUI.Features.Label.Charts",
	data = {
		request = require(script.Parent.ChartsRequests).definitions.GetChartsPage
	},
	layout = {
		composition = "discovery",
		content = "surfacing",
		contentDefault = "scroll"
	},
	requestOptions = {
		requestFields = {
			age_group = {
				key = "ageGroup",
				scopeField = function()
					-- upvalues: Parent (copy)
					return require(Parent.DiscoverySdui.Charts.chartsScopeFields).FilterSelections
				end
			},
			audience = {
				key = "audience",
				gate = function()
					-- upvalues: ChartsPatchesModule (copy)
					return ChartsPatchesModule.ChartsAudienceFilter()
				end,
				scopeField = function()
					-- upvalues: Parent (copy)
					return require(Parent.DiscoverySdui.Charts.chartsScopeFields).FilterSelections
				end
			},
			country = {
				key = "country",
				scopeField = function()
					-- upvalues: Parent (copy)
					return require(Parent.DiscoverySdui.Charts.chartsScopeFields).FilterSelections
				end
			},
			device = {
				key = "device",
				scopeField = function()
					-- upvalues: Parent (copy)
					return require(Parent.DiscoverySdui.Charts.chartsScopeFields).FilterSelections
				end
			},
			include_placeholders = { owned = true },
			page_type = { owned = true },
			session_id = { session = true }
		},
		session = {
			rotation = "perSend",
			getStore = function()
				-- upvalues: Parent (copy)
				return require(Parent.Games.Generated.StateStores.ChartsPageSessionStateStore).get()
			end,
			mirrorToHost = { metadataKey = "discoverSessionId", page = "Games" }
		},
		systemInfo = { max_memory = "maxMemory" }
	},
	responseOptions = { merge = { "entry_order" } },
	sduiPage = {
		clientCapabilities = true,
		configKey = "ChartsPage",
		enableTemplateCache = true,
		responseType = "Protobuf",
		scrollPerformanceIntervalName = "LuaApp_Charts_Scroll",
		surfaceKey = "Games",
		launchPrewarm = { displayLocation = "DISPLAY_LOCATION_CHARTS" },
		pagination = {
			requestField = "feed_page_token",
			token = { field = "next_page_token", pageEntry = "charts_feed" }
		},
		proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsPageRequest",
			response = "GetChartsPageResponse"
		}
	}
})