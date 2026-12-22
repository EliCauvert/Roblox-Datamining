local Parent = script:FindFirstAncestor("ChartsSortDetail").Parent

return table.freeze({
	adapter = "sdui",
	name = "ChartsSortDetail",
	route = "GamesList",
	surfaceLoadTime = "ChartsSortDetail_SurfaceLoadTime",
	titleKey = "CommonUI.Features.Label.Charts",
	data = {
		request = require(script.Parent.ChartsSortDetailRequests).definitions.GetChartsSortDetail
	},
	layout = {
		composition = "discovery",
		content = "surfacing",
		contentDefault = "list"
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
			selected_genre = { owned = true },
			session_id = { session = true },
			sort_id = { routeParameter = "sortId" }
		},
		session = {
			rotation = "none",
			getStore = function()
				-- upvalues: Parent (copy)
				return require(Parent.Games.Generated.StateStores.ChartsPageSessionStateStore).get()
			end
		},
		systemInfo = { max_memory = "maxMemory" }
	},
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		inheritedScopeKey = "ChartsPage",
		responseType = "Protobuf",
		routeName = "GamesList",
		surfaceKey = "ChartsSortDetail",
		appPage = { default = "Games", parameter = "pageContext" },
		localAnalyticsData = { pageContext = { parameter = "pageContext" } },
		pagination = {
			requestField = "content_page_token",
			token = { path = "next_content_page_token" }
		},
		proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsSortDetailRequest",
			response = "GetChartsSortDetailResponse"
		}
	}
})