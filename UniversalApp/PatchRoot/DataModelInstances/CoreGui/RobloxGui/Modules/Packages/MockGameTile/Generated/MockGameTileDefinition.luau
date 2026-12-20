local _ = script:FindFirstAncestor("MockGameTile").Parent

return table.freeze({
	adapter = "sdui",
	name = "MockGameTile",
	route = "MockGameTile",
	titleKey = "LuaAppsNext.MockGameTile.Title",
	data = {
		request = require(script.Parent.MockGameTileRequests).definitions.GetMockGameTilePage
	},
	layout = { composition = "discovery", content = "scroll" },
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "Protobuf",
		surfaceKey = "MockGameTile",
		proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsSortDetailRequest",
			response = "GetChartsSortDetailResponse"
		},
		videoPlayback = {}
	}
})