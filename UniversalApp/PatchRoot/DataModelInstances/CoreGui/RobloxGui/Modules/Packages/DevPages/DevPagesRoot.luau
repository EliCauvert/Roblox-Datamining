local DevPagesModule = require(script.Parent.DevPages)
local AppLayoutsModule = require(script.Parent.Parent.AppShell.AppLayouts)

local function _(p1)
	return function(p2, At)
		-- upvalues: p1 (copy)
		p1.load().preload({
			source = "navigate",
			key = p2.key,
			at = At,
			scope = p2.scope,
			routeParameters = p2.routeParameters
		})
	end
end

local _ = function(p1)
	return function(p2, p3)
		-- upvalues: p1 (copy)
		return p1.load().createEntryViewModel(p2, p3)
	end
end

return table.freeze({
	create = function()
		-- upvalues: AppLayoutsModule (copy), DevPagesModule (copy)
		local RootFunction = AppLayoutsModule.root
		local t = {}
		local Charts = DevPagesModule.Charts
		local Charts1 = DevPagesModule.Charts
		local Games = AppLayoutsModule.page("Games", {
			chrome = { hasThemeBackground = true, shouldScrollAway = true },
			header = {
				leadingAction = "back",
				titleKey = "CommonUI.Features.Label.Charts",
				actions = {
					{ id = "userInfo" },
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" },
					{ id = "splitPane" }
				},
				policyTitle = {
					policy = "GamesPageCreationCenterTitle",
					titleKey = "CommonUI.Features.Label.CreationCenter"
				}
			},
			layout = { composition = "discovery", content = "surfacing" }
		}, DevPagesModule.Charts.load, function(p1, At)
			-- upvalues: Charts (copy)
			Charts.load().preload({
				source = "navigate",
				key = p1.key,
				at = At,
				scope = p1.scope,
				routeParameters = p1.routeParameters
			})
		end, function(p1, p2)
			-- upvalues: Charts1 (copy)
			return Charts1.load().createEntryViewModel(p1, p2)
		end)
		local ChartsSortDetail = DevPagesModule.ChartsSortDetail
		local ChartsSortDetail1 = DevPagesModule.ChartsSortDetail
		local GamesList = AppLayoutsModule.page("GamesList", {
			chrome = { shouldScrollAway = true },
			header = {
				leadingAction = "back",
				titleKey = "CommonUI.Features.Label.Charts",
				actions = {
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" },
					{ id = "splitPane" }
				},
				policyTitle = {
					policy = "GamesPageCreationCenterTitle",
					titleKey = "CommonUI.Features.Label.CreationCenter"
				}
			},
			layout = { composition = "discovery", content = "surfacing" },
			parameters = {
				pageContext = { type = "string" },
				sortId = { required = true, type = "string" },
				sortKind = { type = "string" }
			},
			parent = {
				default = "Games",
				parameter = "sortKind",
				routes = {
					charts = "Games",
					home = "Home",
					["search-landing"] = "Home"
				}
			}
		}, DevPagesModule.ChartsSortDetail.load, function(p1, At)
			-- upvalues: ChartsSortDetail (copy)
			ChartsSortDetail.load().preload({
				source = "navigate",
				key = p1.key,
				at = At,
				scope = p1.scope,
				routeParameters = p1.routeParameters
			})
		end, function(p1, p2)
			-- upvalues: ChartsSortDetail1 (copy)
			return ChartsSortDetail1.load().createEntryViewModel(p1, p2)
		end)
		local DemoList = DevPagesModule.DemoList
		local DemoList1 = AppLayoutsModule.page("DemoList", {
			header = { titleKey = "Previews.Title" },
			layout = { composition = "discovery" }
		}, DevPagesModule.DemoList.load, nil, function(p1, p2)
			-- upvalues: DemoList (copy)
			return DemoList.load().createEntryViewModel(p1, p2)
		end)
		local GameDetails = DevPagesModule.GameDetails
		local ExperienceDetail = AppLayoutsModule.page("ExperienceDetail", {
			layout = { composition = "discovery" },
			parameters = {
				index = { type = "number" },
				placeIdOverride = { type = "string" },
				universeId = { required = true, type = "string" }
			}
		}, DevPagesModule.GameDetails.load, nil, function(p1, p2)
			-- upvalues: GameDetails (copy)
			return GameDetails.load().createEntryViewModel(p1, p2)
		end)
		local Home = DevPagesModule.Home
		local Landing = DevPagesModule.Landing
		local MockAffixedConditional = DevPagesModule.MockAffixedConditional
		local MockAffixedConditional1 = AppLayoutsModule.page("MockAffixedConditional", {
			chrome = { navBar = "hidden" },
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockAffixedConditional.Title",
				actions = {}
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockAffixedConditional.load, nil, function(p1, p2)
			-- upvalues: MockAffixedConditional (copy)
			return MockAffixedConditional.load().createEntryViewModel(p1, p2)
		end)
		local MockAffixedPersistent = DevPagesModule.MockAffixedPersistent
		local MockAsyncFocus = DevPagesModule.MockAsyncFocus
		local MockAsyncFocus1 = AppLayoutsModule.page("MockAsyncFocus", {
			header = { titleKey = "LuaAppsNext.MockAsyncFocus.Title" },
			layout = { composition = "discovery" }
		}, DevPagesModule.MockAsyncFocus.load, nil, function(p1, p2)
			-- upvalues: MockAsyncFocus (copy)
			return MockAsyncFocus.load().createEntryViewModel(p1, p2)
		end)
		local MockBundledSduiPage = DevPagesModule.MockBundledSduiPage
		local MockBundledSduiPage1 = DevPagesModule.MockBundledSduiPage
		local MockBundledSduiPage2 = AppLayoutsModule.page("MockBundledSduiPage", {
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockBundledSduiPage.Title"
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockBundledSduiPage.load, function(p1, At)
			-- upvalues: MockBundledSduiPage (copy)
			MockBundledSduiPage.load().preload({
				source = "navigate",
				key = p1.key,
				at = At,
				scope = p1.scope,
				routeParameters = p1.routeParameters
			})
		end, function(p1, p2)
			-- upvalues: MockBundledSduiPage1 (copy)
			return MockBundledSduiPage1.load().createEntryViewModel(p1, p2)
		end)
		local MockCallOverlay = DevPagesModule.MockCallOverlay
		local MockContextualScreen = DevPagesModule.MockContextualScreen
		local MockDrawer = DevPagesModule.MockDrawer
		local MockDrawer1 = AppLayoutsModule.page("MockDrawer", {
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockDrawer.Title",
				actions = {}
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockDrawer.load, nil, function(p1, p2)
			-- upvalues: MockDrawer (copy)
			return MockDrawer.load().createEntryViewModel(p1, p2)
		end)
		local MockGameTile = DevPagesModule.MockGameTile
		local MockGameTile1 = DevPagesModule.MockGameTile
		local MockGlobalPage = DevPagesModule.MockGlobalPage
		local MockGlobalPage1 = AppLayoutsModule.page("MockGlobalPage", {
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockGlobalPage.Title",
				actions = {}
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockGlobalPage.load, nil, function(p1, p2)
			-- upvalues: MockGlobalPage (copy)
			return MockGlobalPage.load().createEntryViewModel(p1, p2)
		end)
		local MockLeaderboardSeeAll = DevPagesModule.MockLeaderboardSeeAll
		local MockLeaderboardSeeAll1 = DevPagesModule.MockLeaderboardSeeAll
		local MockListPage = DevPagesModule.MockListPage
		local MockNoFocusTarget = DevPagesModule.MockNoFocusTarget
		local MockNoFocusTarget1 = AppLayoutsModule.page("MockNoFocusTarget", {
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockNoFocusTarget.Title"
			},
			layout = { composition = "detail" }
		}, DevPagesModule.MockNoFocusTarget.load, nil, function(p1, p2)
			-- upvalues: MockNoFocusTarget (copy)
			return MockNoFocusTarget.load().createEntryViewModel(p1, p2)
		end)
		local MockNoFocusTargetBare = DevPagesModule.MockNoFocusTargetBare
		local MockNotification = DevPagesModule.MockNotification
		local MockPageDetail = DevPagesModule.MockPageDetail
		local MockPageDiscovery = DevPagesModule.MockPageDiscovery
		local MockPageDiscovery1 = AppLayoutsModule.page("MockPageDiscovery", {
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockPageDiscovery.Title",
				actions = {}
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockPageDiscovery.load, nil, function(p1, p2)
			-- upvalues: MockPageDiscovery (copy)
			return MockPageDiscovery.load().createEntryViewModel(p1, p2)
		end)
		local MockPersistentPanel = DevPagesModule.MockPersistentPanel
		local MockPromotedScreen = DevPagesModule.MockPromotedScreen
		local MockPromotedScreen1 = AppLayoutsModule.page("MockPromotedScreen", {
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockPromotedScreen.Title"
			},
			layout = { composition = "detail" }
		}, DevPagesModule.MockPromotedScreen.load, nil, function(p1, p2)
			-- upvalues: MockPromotedScreen (copy)
			return MockPromotedScreen.load().createEntryViewModel(p1, p2)
		end)
		local MockQueuedTransitions = DevPagesModule.MockQueuedTransitions
		local MockRegionNavigation = DevPagesModule.MockRegionNavigation
		local MockRootDetail = DevPagesModule.MockRootDetail
		local MockRootDiscovery = DevPagesModule.MockRootDiscovery
		local MockRootDiscovery1 = AppLayoutsModule.page("MockRootDiscovery", {
			header = {
				leadingAction = "navigationDrawer",
				titleKey = "LuaAppsNext.MockRootDiscovery.Title",
				actions = {
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" }
				}
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockRootDiscovery.load, nil, function(p1, p2)
			-- upvalues: MockRootDiscovery (copy)
			return MockRootDiscovery.load().createEntryViewModel(p1, p2)
		end)
		local MockSduiPage = DevPagesModule.MockSduiPage
		local MockSduiPage1 = DevPagesModule.MockSduiPage
		local MockSnackbar = DevPagesModule.MockSnackbar
		local MockSnackbar1 = AppLayoutsModule.page("MockSnackbar", {
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockSnackbar.Title",
				actions = {}
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockSnackbar.load, nil, function(p1, p2)
			-- upvalues: MockSnackbar (copy)
			return MockSnackbar.load().createEntryViewModel(p1, p2)
		end)
		local MockSortDetailList = DevPagesModule.MockSortDetailList
		local MockSortDetailList1 = DevPagesModule.MockSortDetailList
		local MockSubtabs = DevPagesModule.MockSubtabs
		local MockTemplateApiPage = DevPagesModule.MockTemplateApiPage
		local MockTemplateApiPage1 = DevPagesModule.MockTemplateApiPage
		local MockTemplateApiPage2 = AppLayoutsModule.page("MockTemplateApiPage", {
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockTemplateApiPage.Title"
			},
			layout = { composition = "discovery" }
		}, DevPagesModule.MockTemplateApiPage.load, function(p1, At)
			-- upvalues: MockTemplateApiPage (copy)
			MockTemplateApiPage.load().preload({
				source = "navigate",
				key = p1.key,
				at = At,
				scope = p1.scope,
				routeParameters = p1.routeParameters
			})
		end, function(p1, p2)
			-- upvalues: MockTemplateApiPage1 (copy)
			return MockTemplateApiPage1.load().createEntryViewModel(p1, p2)
		end)
		local MockViewSwitching = DevPagesModule.MockViewSwitching
		local MockViewSwitchingPeer = DevPagesModule.MockViewSwitchingPeer
		local SearchGamesPage = DevPagesModule.SearchGamesPage
		local SearchPeoplePage = DevPagesModule.SearchPeoplePage
		local SearchResultsContainer = DevPagesModule.SearchResultsContainer
		local SearchResultsContainer1 = AppLayoutsModule.page("SearchResultsContainer", {
			header = {
				leadingAction = "back",
				titleKey = "CommonUI.Features.Label.ControllerBar.Search",
				actions = {
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" }
				}
			},
			layout = { composition = "discovery" },
			parameters = {
				gamesSearchUuid = { required = true, type = "string" },
				globalSessionId = { required = true, type = "string" },
				playersSearchUuid = { required = true, type = "string" },
				searchKeyword = { required = true, type = "string" },
				searchOriginPage = { type = "string" },
				searchType = { type = "string" },
				searchUuid = { required = true, type = "string" },
				subtab = { type = "string" },
				subtabs = { type = "string" },
				topResultsSearchUuid = { required = true, type = "string" }
			}
		}, DevPagesModule.SearchResultsContainer.load, nil, function(p1, p2)
			-- upvalues: SearchResultsContainer (copy)
			return SearchResultsContainer.load().createEntryViewModel(p1, p2)
		end)
		local SearchResultsPage = DevPagesModule.SearchResultsPage
		local SearchResultsPage1 = DevPagesModule.SearchResultsPage
		local Startup = DevPagesModule.Startup
		t.pages = {
			Games,
			GamesList,
			DemoList1,
			ExperienceDetail,
			AppLayoutsModule.page("Home", {
				chrome = { hasThemeBackground = true, shouldScrollAway = true },
				header = {
					hasThemeArt = true,
					leadingAction = "back",
					titleKey = "CommonUI.Features.Label.Home"
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.Home.load, nil, function(p1, p2)
				-- upvalues: Home (copy)
				return Home.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("Landing", {
				chrome = { hasHeaderBar = false, navBar = "hidden" },
				header = { titleKey = "CommonUI.Features.Label.Startup" },
				layout = { composition = "discovery" }
			}, DevPagesModule.Landing.load, nil, function(p1, p2)
				-- upvalues: Landing (copy)
				return Landing.load().createEntryViewModel(p1, p2)
			end),
			MockAffixedConditional1,
			AppLayoutsModule.page("MockAffixedPersistent", {
				chrome = { navBar = "visible" },
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockAffixedPersistent.Title",
					actions = {}
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockAffixedPersistent.load, nil, function(p1, p2)
				-- upvalues: MockAffixedPersistent (copy)
				return MockAffixedPersistent.load().createEntryViewModel(p1, p2)
			end),
			MockAsyncFocus1,
			MockBundledSduiPage2,
			AppLayoutsModule.page("MockCallOverlay", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockCallOverlay.Title",
					actions = {}
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockCallOverlay.load, nil, function(p1, p2)
				-- upvalues: MockCallOverlay (copy)
				return MockCallOverlay.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockContextualScreen", {
				header = {
					leadingAction = "close",
					titleKey = "LuaAppsNext.MockContextualScreen.Title"
				},
				layout = { composition = "detail" }
			}, DevPagesModule.MockContextualScreen.load, nil, function(p1, p2)
				-- upvalues: MockContextualScreen (copy)
				return MockContextualScreen.load().createEntryViewModel(p1, p2)
			end),
			MockDrawer1,
			AppLayoutsModule.page("MockGameTile", {
				header = {
					leadingAction = "close",
					titleKey = "LuaAppsNext.MockGameTile.Title"
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockGameTile.load, function(p1, At)
				-- upvalues: MockGameTile (copy)
				MockGameTile.load().preload({
					source = "navigate",
					key = p1.key,
					at = At,
					scope = p1.scope,
					routeParameters = p1.routeParameters
				})
			end, function(p1, p2)
				-- upvalues: MockGameTile1 (copy)
				return MockGameTile1.load().createEntryViewModel(p1, p2)
			end),
			MockGlobalPage1,
			AppLayoutsModule.page("MockLeaderboardSeeAll", {
				header = {
					leadingAction = "close",
					titleKey = "LuaAppsNext.MockLeaderboardSeeAll.Title"
				},
				layout = { composition = "discovery" },
				parameters = { id = { type = "string" } }
			}, DevPagesModule.MockLeaderboardSeeAll.load, function(p1, At)
				-- upvalues: MockLeaderboardSeeAll (copy)
				MockLeaderboardSeeAll.load().preload({
					source = "navigate",
					key = p1.key,
					at = At,
					scope = p1.scope,
					routeParameters = p1.routeParameters
				})
			end, function(p1, p2)
				-- upvalues: MockLeaderboardSeeAll1 (copy)
				return MockLeaderboardSeeAll1.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockListPage", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockListPage.Title",
					actions = {}
				},
				layout = { composition = "discovery", content = "list" }
			}, DevPagesModule.MockListPage.load, nil, function(p1, p2)
				-- upvalues: MockListPage (copy)
				return MockListPage.load().createEntryViewModel(p1, p2)
			end),
			MockNoFocusTarget1,
			AppLayoutsModule.page("MockNoFocusTargetBare", {
				chrome = { hasHeaderBar = false, navBar = "hidden" },
				layout = { composition = "discovery" }
			}, DevPagesModule.MockNoFocusTargetBare.load, nil, function(p1, p2)
				-- upvalues: MockNoFocusTargetBare (copy)
				return MockNoFocusTargetBare.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockNotification", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockNotification.Title",
					actions = {}
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockNotification.load, nil, function(p1, p2)
				-- upvalues: MockNotification (copy)
				return MockNotification.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockPageDetail", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockPageDetail.Title",
					actions = { { icon = "PencilSquare", id = "createChat" } }
				},
				layout = { composition = "detail" }
			}, DevPagesModule.MockPageDetail.load, nil, function(p1, p2)
				-- upvalues: MockPageDetail (copy)
				return MockPageDetail.load().createEntryViewModel(p1, p2)
			end),
			MockPageDiscovery1,
			AppLayoutsModule.page("MockPersistentPanel", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockPersistentPanel.Title",
					actions = {}
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockPersistentPanel.load, nil, function(p1, p2)
				-- upvalues: MockPersistentPanel (copy)
				return MockPersistentPanel.load().createEntryViewModel(p1, p2)
			end),
			MockPromotedScreen1,
			AppLayoutsModule.page("MockQueuedTransitions", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockQueuedTransitions.Title",
					actions = {}
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockQueuedTransitions.load, nil, function(p1, p2)
				-- upvalues: MockQueuedTransitions (copy)
				return MockQueuedTransitions.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockRegionNavigation", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockRegionNavigation.Title",
					actions = {}
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockRegionNavigation.load, nil, function(p1, p2)
				-- upvalues: MockRegionNavigation (copy)
				return MockRegionNavigation.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockRootDetail", {
				header = { titleKey = "LuaAppsNext.MockRootDetail.Title" },
				layout = { composition = "detail" }
			}, DevPagesModule.MockRootDetail.load, nil, function(p1, p2)
				-- upvalues: MockRootDetail (copy)
				return MockRootDetail.load().createEntryViewModel(p1, p2)
			end),
			MockRootDiscovery1,
			AppLayoutsModule.page("MockSduiPage", {
				header = {
					leadingAction = "close",
					titleKey = "LuaAppsNext.MockSduiPage.Title"
				},
				layout = { composition = "discovery" },
				parameters = { id = { type = "string" } }
			}, DevPagesModule.MockSduiPage.load, function(p1, At)
				-- upvalues: MockSduiPage (copy)
				MockSduiPage.load().preload({
					source = "navigate",
					key = p1.key,
					at = At,
					scope = p1.scope,
					routeParameters = p1.routeParameters
				})
			end, function(p1, p2)
				-- upvalues: MockSduiPage1 (copy)
				return MockSduiPage1.load().createEntryViewModel(p1, p2)
			end),
			MockSnackbar1,
			AppLayoutsModule.page("MockSortDetailList", {
				header = {
					leadingAction = "back",
					titleKey = "CommonUI.Features.Label.Charts",
					actions = {}
				},
				layout = { composition = "discovery", content = "surfacing" },
				parameters = {
					pageContext = { type = "string" },
					sortId = { type = "string" },
					sortKind = { type = "string" }
				}
			}, DevPagesModule.MockSortDetailList.load, function(p1, At)
				-- upvalues: MockSortDetailList (copy)
				MockSortDetailList.load().preload({
					source = "navigate",
					key = p1.key,
					at = At,
					scope = p1.scope,
					routeParameters = p1.routeParameters
				})
			end, function(p1, p2)
				-- upvalues: MockSortDetailList1 (copy)
				return MockSortDetailList1.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockSubtabs", {
				header = { titleKey = "LuaAppsNext.MockSubtabs.Title" },
				layout = { composition = "discovery" },
				parameters = {
					subtab = { type = "string" },
					subtabs = { type = "string" }
				}
			}, DevPagesModule.MockSubtabs.load, nil, function(p1, p2)
				-- upvalues: MockSubtabs (copy)
				return MockSubtabs.load().createEntryViewModel(p1, p2)
			end),
			MockTemplateApiPage2,
			AppLayoutsModule.page("MockViewSwitching", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockViewSwitching.Title"
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockViewSwitching.load, nil, function(p1, p2)
				-- upvalues: MockViewSwitching (copy)
				return MockViewSwitching.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("MockViewSwitchingPeer", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.MockViewSwitchingPeer.Title"
				},
				layout = { composition = "discovery" }
			}, DevPagesModule.MockViewSwitchingPeer.load, nil, function(p1, p2)
				-- upvalues: MockViewSwitchingPeer (copy)
				return MockViewSwitchingPeer.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("SearchGamesPage", {
				layout = { composition = "discovery" },
				parameters = {
					gamesSearchUuid = { required = true, type = "string" },
					globalSessionId = { required = true, type = "string" },
					playersSearchUuid = { required = true, type = "string" },
					searchKeyword = { required = true, type = "string" },
					searchOriginPage = { type = "string" },
					searchType = { type = "string" },
					searchUuid = { required = true, type = "string" },
					topResultsSearchUuid = { required = true, type = "string" }
				}
			}, DevPagesModule.SearchGamesPage.load, nil, function(p1, p2)
				-- upvalues: SearchGamesPage (copy)
				return SearchGamesPage.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("SearchPeoplePage", {
				layout = { composition = "discovery" },
				parameters = {
					gamesSearchUuid = { required = true, type = "string" },
					globalSessionId = { required = true, type = "string" },
					playersSearchUuid = { required = true, type = "string" },
					searchKeyword = { required = true, type = "string" },
					searchOriginPage = { type = "string" },
					searchType = { type = "string" },
					searchUuid = { required = true, type = "string" },
					topResultsSearchUuid = { required = true, type = "string" }
				}
			}, DevPagesModule.SearchPeoplePage.load, nil, function(p1, p2)
				-- upvalues: SearchPeoplePage (copy)
				return SearchPeoplePage.load().createEntryViewModel(p1, p2)
			end),
			SearchResultsContainer1,
			AppLayoutsModule.page("SearchPage", {
				chrome = { shouldScrollAway = true },
				layout = { composition = "discovery" },
				parameters = {
					gamesSearchUuid = { required = true, type = "string" },
					globalSessionId = { required = true, type = "string" },
					playersSearchUuid = { required = true, type = "string" },
					searchKeyword = { required = true, type = "string" },
					searchOriginPage = { type = "string" },
					searchType = { type = "string" },
					searchUuid = { required = true, type = "string" },
					topResultsSearchUuid = { required = true, type = "string" }
				}
			}, DevPagesModule.SearchResultsPage.load, function(p1, At)
				-- upvalues: SearchResultsPage (copy)
				SearchResultsPage.load().preload({
					source = "navigate",
					key = p1.key,
					at = At,
					scope = p1.scope,
					routeParameters = p1.routeParameters
				})
			end, function(p1, p2)
				-- upvalues: SearchResultsPage1 (copy)
				return SearchResultsPage1.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("Startup", {
				chrome = {
					hasHeaderBar = false,
					navBar = "hidden",
					shouldDisableTopBanner = true
				},
				header = { titleKey = "CommonUI.Features.Label.Startup" },
				layout = { composition = "discovery" }
			}, DevPagesModule.Startup.load, nil, function(p1, p2)
				-- upvalues: Startup (copy)
				return Startup.load().createEntryViewModel(p1, p2)
			end)
		}
		local GameDetailsSquad = DevPagesModule.GameDetailsSquad
		local GameDetailsSquad1 = AppLayoutsModule.transient("GameDetailsSquad", {
			parameters = {
				referralSource = { type = "string" },
				universeId = { required = true, type = "string" }
			}
		}, DevPagesModule.GameDetailsSquad.load, nil, function(p1, p2)
			-- upvalues: GameDetailsSquad (copy)
			return GameDetailsSquad.load().createEntryViewModel(p1, p2)
		end)
		local GameFilterMenu = DevPagesModule.GameFilterMenu
		local GameSortMenu = DevPagesModule.GameSortMenu
		local JoinFriends = DevPagesModule.JoinFriends
		local MockAsyncFocusDialog = DevPagesModule.MockAsyncFocusDialog
		local MockBottomSheet = DevPagesModule.MockBottomSheet
		local MockCallOverlayCall = DevPagesModule.MockCallOverlayCall
		local MockCallOverlayCall1 = AppLayoutsModule.transient("MockCallOverlayCall", { isAppWide = true, companion = {} }, DevPagesModule.MockCallOverlayCall.load, nil, function(p1, p2)
			-- upvalues: MockCallOverlayCall (copy)
			return MockCallOverlayCall.load().createEntryViewModel(p1, p2)
		end)
		local MockCenterSheet = DevPagesModule.MockCenterSheet
		local MockDialog = DevPagesModule.MockDialog
		local MockGameInvite = DevPagesModule.MockGameInvite
		local MockNavigationDrawer = DevPagesModule.MockNavigationDrawer
		local MockNonDismissibleDialog = DevPagesModule.MockNonDismissibleDialog
		local MockProgressivePromotion = DevPagesModule.MockProgressivePromotion
		local MockProgressivePromotion1 = AppLayoutsModule.transient("MockProgressivePromotion", {
			promotesTo = "MockPromotedScreen",
			header = { titleKey = "LuaAppsNext.MockProgressivePromotion.Title" },
			sheet = { snapPoints = { 0.5, 1 } }
		}, DevPagesModule.MockProgressivePromotion.load, nil, function(p1, p2)
			-- upvalues: MockProgressivePromotion (copy)
			return MockProgressivePromotion.load().createEntryViewModel(p1, p2)
		end)
		local MockSduiSheet = DevPagesModule.MockSduiSheet
		local MockSduiSheet1 = DevPagesModule.MockSduiSheet
		local NotInterestedFeedback = DevPagesModule.NotInterestedFeedback
		local PlayButtonUpsellDialog = DevPagesModule.PlayButtonUpsellDialog
		local PortPlaceholder = DevPagesModule.PortPlaceholder
		local ProfilePeek = DevPagesModule.ProfilePeek
		local SduiDialogRoute = DevPagesModule.SduiDialogRoute
		local SearchLanding = DevPagesModule.SearchLanding
		local TextFeedbackForm = DevPagesModule.TextFeedbackForm
		t.transients = {
			GameDetailsSquad1,
			AppLayoutsModule.transient("GameFilterMenuPeekView", { chrome = { navBar = "policy" } }, DevPagesModule.GameFilterMenu.load, nil, function(p1, p2)
				-- upvalues: GameFilterMenu (copy)
				return GameFilterMenu.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("GameSortMenuPeek", nil, DevPagesModule.GameSortMenu.load, nil, function(p1, p2)
				-- upvalues: GameSortMenu (copy)
				return GameSortMenu.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("PlacesList", {
				parameters = {
					placeId = { required = true, type = "string" },
					universeId = { required = true, type = "string" }
				}
			}, DevPagesModule.JoinFriends.load, nil, function(p1, p2)
				-- upvalues: JoinFriends (copy)
				return JoinFriends.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("MockAsyncFocusDialog", {
				dialog = { size = "Medium" },
				header = { titleKey = "LuaAppsNext.MockAsyncFocusDialog.Title" }
			}, DevPagesModule.MockAsyncFocusDialog.load, nil, function(p1, p2)
				-- upvalues: MockAsyncFocusDialog (copy)
				return MockAsyncFocusDialog.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("MockBottomSheet", {
				header = { titleKey = "LuaAppsNext.MockBottomSheet.Title" },
				sheet = { snapPoints = { 0.5, 1 } }
			}, DevPagesModule.MockBottomSheet.load, nil, function(p1, p2)
				-- upvalues: MockBottomSheet (copy)
				return MockBottomSheet.load().createEntryViewModel(p1, p2)
			end),
			MockCallOverlayCall1,
			AppLayoutsModule.transient("MockCenterSheet", {
				header = { titleKey = "LuaAppsNext.MockCenterSheet.Title" },
				sheet = { preferCenterSheet = true }
			}, DevPagesModule.MockCenterSheet.load, nil, function(p1, p2)
				-- upvalues: MockCenterSheet (copy)
				return MockCenterSheet.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("MockDialog", {
				dialog = { size = "Medium" },
				header = { titleKey = "LuaAppsNext.MockDialog.Title" }
			}, DevPagesModule.MockDialog.load, nil, function(p1, p2)
				-- upvalues: MockDialog (copy)
				return MockDialog.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("MockGameInvite", {
				dialog = { size = "Medium" },
				header = { titleKey = "LuaAppsNext.MockGameInvite.Title" }
			}, DevPagesModule.MockGameInvite.load, nil, function(p1, p2)
				-- upvalues: MockGameInvite (copy)
				return MockGameInvite.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("MockNavigationDrawer", { isAppWide = true, drawer = {} }, DevPagesModule.MockNavigationDrawer.load, nil, function(p1, p2)
				-- upvalues: MockNavigationDrawer (copy)
				return MockNavigationDrawer.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("MockNonDismissibleDialog", {
				isAppWide = true,
				isDismissible = false,
				chrome = { navBar = "hidden" },
				dialog = { size = "Small" },
				header = { titleKey = "LuaAppsNext.MockNonDismissibleDialog.Title" }
			}, DevPagesModule.MockNonDismissibleDialog.load, nil, function(p1, p2)
				-- upvalues: MockNonDismissibleDialog (copy)
				return MockNonDismissibleDialog.load().createEntryViewModel(p1, p2)
			end),
			MockProgressivePromotion1,
			AppLayoutsModule.transient("MockSduiSheet", {
				header = { titleKey = "LuaAppsNext.MockSduiSheet.Title" }
			}, DevPagesModule.MockSduiSheet.load, function(p1, At)
				-- upvalues: MockSduiSheet (copy)
				MockSduiSheet.load().preload({
					source = "navigate",
					key = p1.key,
					at = At,
					scope = p1.scope,
					routeParameters = p1.routeParameters
				})
			end, function(p1, p2)
				-- upvalues: MockSduiSheet1 (copy)
				return MockSduiSheet1.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("CheckboxFeedbackFormModal", {
				dialog = { size = "Medium" },
				header = {
					titleKey = "Feature.GameDetails.Label.ProvideFeedbackTitle"
				},
				parameters = {
					appPage = { required = true, type = "string" },
					collectionId = { required = true, type = "string" },
					isSponsored = { type = "boolean" },
					placeId = { type = "string" },
					universeId = { required = true, type = "string" }
				}
			}, DevPagesModule.NotInterestedFeedback.load, nil, function(p1, p2)
				-- upvalues: NotInterestedFeedback (copy)
				return NotInterestedFeedback.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("PlayButtonUpsellDialog", {
				dialog = { size = "Medium" },
				parameters = {
					actionButtonText = { required = true, type = "string" },
					bodyText = { required = true, type = "string" },
					secondaryActionText = { required = true, type = "string" },
					titleText = { required = true, type = "string" }
				}
			}, DevPagesModule.PlayButtonUpsellDialog.load, nil, function(p1, p2)
				-- upvalues: PlayButtonUpsellDialog (copy)
				return PlayButtonUpsellDialog.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("PortPlaceholder", {
				dialog = { size = "Small" },
				parameters = { surface = { required = true, type = "string" } }
			}, DevPagesModule.PortPlaceholder.load, nil, function(p1, p2)
				-- upvalues: PortPlaceholder (copy)
				return PortPlaceholder.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("ProfilePlatform", {
				parameters = {
					source = { type = "string" },
					userId = { required = true, type = "string" }
				}
			}, DevPagesModule.ProfilePeek.load, nil, function(p1, p2)
				-- upvalues: ProfilePeek (copy)
				return ProfilePeek.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("SduiDialogRoute", { dialog = { size = "Medium" } }, DevPagesModule.SduiDialogRoute.load, nil, function(p1, p2)
				-- upvalues: SduiDialogRoute (copy)
				return SduiDialogRoute.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("SearchLandingPage", {
				parameters = {
					initialSearchText = { type = "string" },
					searchType = { type = "string" }
				},
				spotlight = { anchorAction = "search" }
			}, DevPagesModule.SearchLanding.load, nil, function(p1, p2)
				-- upvalues: SearchLanding (copy)
				return SearchLanding.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.transient("TextFeedbackFormModal", { dialog = { size = "Medium" } }, DevPagesModule.TextFeedbackForm.load, nil, function(p1, p2)
				-- upvalues: TextFeedbackForm (copy)
				return TextFeedbackForm.load().createEntryViewModel(p1, p2)
			end)
		}
		
		return RootFunction(t)
	end,
	createNavigationStructure = require(script.Parent.DevPagesNavigationStructureDefaults).create
})