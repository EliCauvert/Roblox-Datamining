local _ = script:FindFirstAncestor("MockLeaderboardSeeAll").Parent

return table.freeze({
	adapter = "sdui",
	name = "MockLeaderboardSeeAll",
	route = "MockLeaderboardSeeAll",
	titleKey = "LuaAppsNext.MockLeaderboardSeeAll.Title",
	data = {
		request = require(script.Parent.MockLeaderboardSeeAllRequests).definitions.GetMockLeaderboardSeeAll
	},
	layout = { composition = "discovery", content = "scroll" },
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "ProtobufJson",
		surfaceKey = "MockLeaderboardSeeAll",
		proto = {
			package = "apppageplatform.home.home_page",
			request = "HomePageRequest",
			response = "HomePageResponse"
		}
	}
})