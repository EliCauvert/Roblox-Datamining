local _ = script.Parent.Parent

return table.freeze({
	create = function(_)
		return {
			initial = "DemoList",
			version = 1,
			bar = {
				{
					icon = "RectangleList",
					id = "demoList",
					labelKey = "Previews.Label",
					route = "DemoList"
				},
				{
					icon = "Compass",
					id = "mockRootDiscovery",
					labelKey = "LuaAppsNext.MockRootDiscovery.NavLabel",
					route = "MockRootDiscovery"
				},
				{
					icon = "House",
					id = "mockRootDetail",
					labelKey = "LuaAppsNext.MockRootDetail.NavLabel",
					route = "MockRootDetail"
				},
				{
					icon = "TwoStackedSquares",
					id = "mockSubtabs",
					labelKey = "LuaAppsNext.MockSubtabs.NavLabel",
					route = "MockSubtabs"
				},
				{
					icon = "Clock",
					id = "mockAsyncFocus",
					labelKey = "LuaAppsNext.MockAsyncFocus.NavLabel",
					route = "MockAsyncFocus"
				}
			},
			containers = {
				MockSubtabs = {
					initial = "MockViewSwitching",
					subtabs = {
						{
							id = "mockViewSwitching",
							labelKey = "LuaAppsNext.MockSubtabs.ViewSwitchingLabel",
							route = "MockViewSwitching"
						},
						{
							id = "mockViewSwitchingPeer",
							labelKey = "LuaAppsNext.MockSubtabs.PeerLabel",
							route = "MockViewSwitchingPeer"
						}
					}
				},
				SearchResultsContainer = {
					initial = "SearchPage",
					subtabs = {
						{
							id = "top",
							labelKey = "Search.GlobalSearch.TopResultsLabel",
							route = "SearchPage"
						},
						{
							id = "games",
							labelKey = "CommonUI.Features.Label.Games",
							route = "SearchGamesPage"
						},
						{
							id = "people",
							labelKey = "CommonUI.Features.Label.Players",
							route = "SearchPeoplePage"
						}
					}
				}
			},
			routes = {
				Games = { region = "content" },
				GamesList = { region = "content" },
				Home = { region = "content" },
				Landing = { contextual = true },
				MockBundledSduiPage = { contextual = true },
				MockContextualScreen = { contextual = true },
				MockGameTile = { contextual = true },
				MockLeaderboardSeeAll = { contextual = true },
				MockNoFocusTarget = { contextual = true },
				MockPromotedScreen = { contextual = true },
				MockSduiPage = { contextual = true },
				MockSortDetailList = { region = "content" },
				MockTemplateApiPage = { contextual = true },
				Startup = { contextual = true }
			}
		}
	end
})