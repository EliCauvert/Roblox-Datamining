local Parent = script:FindFirstAncestor("MockSortDetailList").Parent

return table.freeze({
	adapter = "sdui",
	name = "MockSortDetailList",
	route = "MockSortDetailList",
	surfaceLoadTime = "MockSortDetailList_SurfaceLoadTime",
	titleKey = "CommonUI.Features.Label.Charts",
	data = {
		request = require(script.Parent.MockSortDetailListRequests).definitions.GetChartsSortDetail
	},
	layout = {
		composition = "discovery",
		content = "surfacing",
		contentDefault = "scroll"
	},
	requestOptions = {
		session = {
			rotation = "none",
			getStore = function()
				-- upvalues: Parent (copy)
				return require(Parent.Games.Generated.StateStores.ChartsPageSessionStateStore).get()
			end
		}
	},
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "Protobuf",
		routeName = "MockSortDetailList",
		surfaceKey = "MockSortDetailList",
		appPage = { default = "Games", parameter = "pageContext" },
		localAnalyticsData = { pageContext = { parameter = "pageContext" } },
		proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsSortDetailRequest",
			response = "GetChartsSortDetailResponse"
		}
	}
})