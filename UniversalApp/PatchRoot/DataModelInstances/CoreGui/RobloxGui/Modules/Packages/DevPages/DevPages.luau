local Parent = script.Parent.Parent

return {
	AvatarExperienceRoot = {
		name = "AvatarExperienceRoot",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			chrome = {
				doesOverrideAppRouterTabBarControl = true,
				shouldDisableGlobalScrollAwayTouch = true,
				shouldDisableTopBanner = true,
				shouldScrollAway = true
			},
			header = {
				isSticky = true,
				leadingAction = "navigationDrawer",
				titleKey = "CommonUI.Features.Label.Me"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.AvatarExperienceRoot.AvatarExperienceRootPage)
		end
	},
	Build = {
		name = "Build",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			chrome = {
				doesOverrideAppRouterTabBarControl = true,
				hasThemeBackground = true
			},
			header = {
				leadingAction = "navigationDrawer",
				titleKey = "CommonUI.Features.NavBar.Build"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.Build.BuildPage)
		end
	},
	Charts = {
		name = "Charts",
		kind = "page",
		templateVersion = 3,
		route = {
			fallbackTimerStart = "mount",
			kind = "page",
			loadTimerStart = "navigate",
			name = "Games",
			region = "content",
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
					cite = "src/internal/Personalization/Modules/Personalization/Games/useChartsTitleText.lua:6-14 (appPolicy.getGamesPageCreationCenterTitle, AppFeaturePolicies.lua:266-267)",
					policy = "GamesPageCreationCenterTitle",
					titleKey = "CommonUI.Features.Label.CreationCenter"
				}
			}
		},
		flags = {},
		fixtures = {
			path = "/charts-api/v1/charts-page",
			proto = {
				package = "apppageplatform.charts.charts_page",
				response = "GetChartsPageResponse",
				streamed = false
			},
			load = function()
				-- upvalues: Parent (copy)
				return (require(Parent.Dev.ChartsDev.ChartsDev))
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.Charts.ChartsPage)
		end
	},
	ChartsSortDetail = {
		name = "ChartsSortDetail",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			loadTimerStart = "navigate",
			name = "GamesList",
			region = "content",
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
					cite = "src/internal/Personalization/Modules/Personalization/Games/useChartsTitleText.lua:6-14 (appPolicy.getGamesPageCreationCenterTitle, AppFeaturePolicies.lua:266-267)",
					policy = "GamesPageCreationCenterTitle",
					titleKey = "CommonUI.Features.Label.CreationCenter"
				}
			},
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
		},
		flags = {},
		fixtures = {
			path = "/charts-api/v1/charts-sort-detail",
			proto = {
				package = "apppageplatform.charts.charts_page",
				response = "GetChartsSortDetailResponse",
				streamed = false
			},
			load = function()
				-- upvalues: Parent (copy)
				return (require(Parent.Dev.ChartsSortDetailDev.ChartsSortDetailDev))
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.ChartsSortDetail.ChartsSortDetailPage)
		end
	},
	Chat = {
		name = "Chat",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			chrome = {
				doesOverrideAppRouterTabBarControl = true,
				hasThemeBackground = true
			},
			header = {
				leadingAction = "navigationDrawer",
				titleKey = "CommonUI.Features.Label.Chat"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.Chat.ChatPage)
		end
	},
	DebugSettings = {
		name = "DebugSettings",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.DebugSettings.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.DebugSettings.DebugSettingsPage)
		end
	},
	DemoList = {
		name = "DemoList",
		kind = "page",
		templateVersion = 3,
		route = { kind = "page", header = { titleKey = "Previews.Title" } },
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.DemoList.DemoListPage)
		end
	},
	FlyoutSidePanel = {
		name = "FlyoutSidePanel",
		kind = "page",
		templateVersion = 3,
		route = { isAppWide = true, kind = "transient", drawer = {} },
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.FlyoutSidePanel.FlyoutSidePanelPage)
		end
	},
	GameDetails = {
		name = "GameDetails",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			name = "ExperienceDetail",
			parameters = {
				index = { type = "number" },
				placeIdOverride = { type = "string" },
				universeId = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.GameDetails.GameDetailsPage)
		end
	},
	GameDetailsSquad = {
		name = "GameDetailsSquad",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "GameDetailsSquad",
			parameters = {
				referralSource = { type = "string" },
				universeId = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.GameDetailsSquad.GameDetailsSquadPage)
		end
	},
	GameFilterMenu = {
		name = "GameFilterMenu",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "GameFilterMenuPeekView",
			chrome = { navBar = "policy" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.GameFilterMenu.GameFilterMenuPage)
		end
	},
	GameSortMenu = {
		name = "GameSortMenu",
		kind = "page",
		templateVersion = 3,
		route = { kind = "transient", name = "GameSortMenuPeek" },
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.GameSortMenu.GameSortMenuPage)
		end
	},
	Home = {
		name = "Home",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			region = "content",
			chrome = { hasThemeBackground = true, shouldScrollAway = true },
			header = {
				hasThemeArt = true,
				leadingAction = "back",
				titleKey = "CommonUI.Features.Label.Home"
			}
		},
		flags = {},
		fixtures = {
			path = "/discovery-api/v2/home-page",
			proto = {
				package = "apppageplatform.home.home_page",
				response = "HomePageResponse",
				streamed = false
			},
			load = function()
				-- upvalues: Parent (copy)
				return (require(Parent.Dev.HomeDev.HomeDev))
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.Home.HomePage)
		end
	},
	HomeSubtabs = {
		name = "HomeSubtabs",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			name = "HomeContainer",
			header = {
				hasThemeArt = true,
				leadingAction = "navigationDrawer",
				titleAlignment = "leading",
				titleKey = "CommonUI.Features.Label.Home",
				titleWidget = "robloxLogo",
				actions = {
					{ id = "userInfo" },
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" },
					{ id = "splitPane" }
				}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.HomeSubtabs.HomeSubtabsPage)
		end
	},
	JoinFriends = {
		name = "JoinFriends",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "PlacesList",
			parameters = {
				placeId = { required = true, type = "string" },
				universeId = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.JoinFriends.JoinFriendsPage)
		end
	},
	Landing = {
		name = "Landing",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			chrome = { hasHeaderBar = false, navBar = "hidden" },
			header = { titleKey = "CommonUI.Features.Label.Startup" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.Landing.LandingPage)
		end
	},
	MockAffixedConditional = {
		name = "MockAffixedConditional",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			chrome = { navBar = "hidden" },
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockAffixedConditional.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockAffixedConditional.MockAffixedConditionalPage)
		end
	},
	MockAffixedPersistent = {
		name = "MockAffixedPersistent",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			chrome = { navBar = "visible" },
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockAffixedPersistent.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockAffixedPersistent.MockAffixedPersistentPage)
		end
	},
	MockAsyncFocus = {
		name = "MockAsyncFocus",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = { titleKey = "LuaAppsNext.MockAsyncFocus.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockAsyncFocus.MockAsyncFocusPage)
		end
	},
	MockAsyncFocusDialog = {
		name = "MockAsyncFocusDialog",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			dialog = { size = "Medium" },
			header = { titleKey = "LuaAppsNext.MockAsyncFocusDialog.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockAsyncFocusDialog.MockAsyncFocusDialogPage)
		end
	},
	MockBottomSheet = {
		name = "MockBottomSheet",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			header = { titleKey = "LuaAppsNext.MockBottomSheet.Title" },
			sheet = { snapPoints = { 0.5, 1 } }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockBottomSheet.MockBottomSheetPage)
		end
	},
	MockBundledSduiPage = {
		name = "MockBundledSduiPage",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			loadTimerStart = "navigate",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockBundledSduiPage.Title"
			}
		},
		flags = {},
		fixtures = {
			path = "/mock-bundled-sdui-page/v1/page",
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.MockBundledSduiPage.MockBundledSduiPage).fixtures()
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockBundledSduiPage.MockBundledSduiPage)
		end
	},
	MockCallOverlay = {
		name = "MockCallOverlay",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockCallOverlay.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockCallOverlay.MockCallOverlayPage)
		end
	},
	MockCallOverlayCall = {
		name = "MockCallOverlayCall",
		kind = "page",
		templateVersion = 3,
		route = { isAppWide = true, kind = "transient", companion = {} },
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockCallOverlayCall.MockCallOverlayCallPage)
		end
	},
	MockCenterSheet = {
		name = "MockCenterSheet",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			header = { titleKey = "LuaAppsNext.MockCenterSheet.Title" },
			sheet = { preferCenterSheet = true }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockCenterSheet.MockCenterSheetPage)
		end
	},
	MockContextualScreen = {
		name = "MockContextualScreen",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockContextualScreen.Title"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockContextualScreen.MockContextualScreenPage)
		end
	},
	MockDialog = {
		name = "MockDialog",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			dialog = { size = "Medium" },
			header = { titleKey = "LuaAppsNext.MockDialog.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockDialog.MockDialogPage)
		end
	},
	MockDrawer = {
		name = "MockDrawer",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockDrawer.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockDrawer.MockDrawerPage)
		end
	},
	MockGameInvite = {
		name = "MockGameInvite",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			dialog = { size = "Medium" },
			header = { titleKey = "LuaAppsNext.MockGameInvite.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockGameInvite.MockGameInvitePage)
		end
	},
	MockGameTile = {
		name = "MockGameTile",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			loadTimerStart = "navigate",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockGameTile.Title"
			}
		},
		flags = {},
		fixtures = {
			path = "/mock-game-tile/v1/page",
			proto = {
				package = "apppageplatform.charts.charts_page",
				response = "GetChartsSortDetailResponse",
				streamed = false
			},
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.MockGameTile.MockGameTilePage).fixtures()
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockGameTile.MockGameTilePage)
		end
	},
	MockGlobalPage = {
		name = "MockGlobalPage",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockGlobalPage.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockGlobalPage.MockGlobalPage)
		end
	},
	MockLeaderboardSeeAll = {
		name = "MockLeaderboardSeeAll",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			loadTimerStart = "navigate",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockLeaderboardSeeAll.Title"
			},
			parameters = { id = { type = "string" } }
		},
		flags = {},
		fixtures = {
			path = "/mock-leaderboard-see-all/v1/page",
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.MockLeaderboardSeeAll.MockLeaderboardSeeAllPage).fixtures()
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockLeaderboardSeeAll.MockLeaderboardSeeAllPage)
		end
	},
	MockListPage = {
		name = "MockListPage",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockListPage.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockListPage.MockListPage)
		end
	},
	MockNavigationDrawer = {
		name = "MockNavigationDrawer",
		kind = "page",
		templateVersion = 3,
		route = { isAppWide = true, kind = "transient", drawer = {} },
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockNavigationDrawer.MockNavigationDrawerPage)
		end
	},
	MockNoFocusTarget = {
		name = "MockNoFocusTarget",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockNoFocusTarget.Title"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockNoFocusTarget.MockNoFocusTargetPage)
		end
	},
	MockNoFocusTargetBare = {
		name = "MockNoFocusTargetBare",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			chrome = { hasHeaderBar = false, navBar = "hidden" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockNoFocusTargetBare.MockNoFocusTargetBarePage)
		end
	},
	MockNonDismissibleDialog = {
		name = "MockNonDismissibleDialog",
		kind = "page",
		templateVersion = 3,
		route = {
			isAppWide = true,
			isDismissible = false,
			kind = "transient",
			chrome = { navBar = "hidden" },
			dialog = { size = "Small" },
			header = { titleKey = "LuaAppsNext.MockNonDismissibleDialog.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockNonDismissibleDialog.MockNonDismissibleDialogPage)
		end
	},
	MockNotification = {
		name = "MockNotification",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockNotification.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockNotification.MockNotificationPage)
		end
	},
	MockPageDetail = {
		name = "MockPageDetail",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockPageDetail.Title",
				actions = { { icon = "PencilSquare", id = "createChat" } }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockPageDetail.MockPageDetailPage)
		end
	},
	MockPageDiscovery = {
		name = "MockPageDiscovery",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockPageDiscovery.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockPageDiscovery.MockPageDiscoveryPage)
		end
	},
	MockPersistentPanel = {
		name = "MockPersistentPanel",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockPersistentPanel.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockPersistentPanel.MockPersistentPanelPage)
		end
	},
	MockProgressivePromotion = {
		name = "MockProgressivePromotion",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			promotesTo = "MockPromotedScreen",
			header = { titleKey = "LuaAppsNext.MockProgressivePromotion.Title" },
			sheet = { snapPoints = { 0.5, 1 } }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockProgressivePromotion.MockProgressivePromotionPage)
		end
	},
	MockPromotedScreen = {
		name = "MockPromotedScreen",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockPromotedScreen.Title"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockPromotedScreen.MockPromotedScreenPage)
		end
	},
	MockQueuedTransitions = {
		name = "MockQueuedTransitions",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockQueuedTransitions.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockQueuedTransitions.MockQueuedTransitionsPage)
		end
	},
	MockRegionNavigation = {
		name = "MockRegionNavigation",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockRegionNavigation.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockRegionNavigation.MockRegionNavigationPage)
		end
	},
	MockRootDetail = {
		name = "MockRootDetail",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = { titleKey = "LuaAppsNext.MockRootDetail.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockRootDetail.MockRootDetailPage)
		end
	},
	MockRootDiscovery = {
		name = "MockRootDiscovery",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "navigationDrawer",
				titleKey = "LuaAppsNext.MockRootDiscovery.Title",
				actions = {
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" }
				}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockRootDiscovery.MockRootDiscoveryPage)
		end
	},
	MockSduiPage = {
		name = "MockSduiPage",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			loadTimerStart = "navigate",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockSduiPage.Title"
			},
			parameters = { id = { type = "string" } }
		},
		flags = {},
		fixtures = {
			path = "/mock-sdui-page/v1/page",
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.MockSduiPage.MockSduiPage).fixtures()
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockSduiPage.MockSduiPage)
		end
	},
	MockSduiSheet = {
		name = "MockSduiSheet",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			loadTimerStart = "navigate",
			header = { titleKey = "LuaAppsNext.MockSduiSheet.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockSduiSheet.MockSduiSheetPage)
		end
	},
	MockSnackbar = {
		name = "MockSnackbar",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockSnackbar.Title",
				actions = {}
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockSnackbar.MockSnackbarPage)
		end
	},
	MockSortDetailList = {
		name = "MockSortDetailList",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			loadTimerStart = "navigate",
			name = "MockSortDetailList",
			region = "content",
			header = {
				leadingAction = "back",
				titleKey = "CommonUI.Features.Label.Charts",
				actions = {}
			},
			parameters = {
				pageContext = { type = "string" },
				sortId = { type = "string" },
				sortKind = { type = "string" }
			}
		},
		flags = {},
		fixtures = {
			path = "/mock-sort-detail-list/v1/page",
			proto = {
				package = "apppageplatform.charts.charts_page",
				response = "GetChartsSortDetailResponse",
				streamed = false
			},
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.MockSortDetailList.MockSortDetailListPage).fixtures()
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockSortDetailList.MockSortDetailListPage)
		end
	},
	MockSubtabs = {
		name = "MockSubtabs",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = { titleKey = "LuaAppsNext.MockSubtabs.Title" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockSubtabs.MockSubtabsPage)
		end
	},
	MockTemplateApiPage = {
		name = "MockTemplateApiPage",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			loadTimerStart = "navigate",
			header = {
				leadingAction = "close",
				titleKey = "LuaAppsNext.MockTemplateApiPage.Title"
			}
		},
		flags = {},
		fixtures = {
			path = "/landing-page-api/v1/templates",
			proto = {
				package = "apppageplatform.templates.template_api_messages",
				response = "GetTemplatesResponse",
				streamed = false
			},
			load = function()
				-- upvalues: Parent (copy)
				return require(Parent.MockTemplateApiPage.MockTemplateApiPage).fixtures()
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockTemplateApiPage.MockTemplateApiPage)
		end
	},
	MockViewSwitching = {
		name = "MockViewSwitching",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockViewSwitching.Title"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockViewSwitching.MockViewSwitchingPage)
		end
	},
	MockViewSwitchingPeer = {
		name = "MockViewSwitchingPeer",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.MockViewSwitchingPeer.Title"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.MockViewSwitchingPeer.MockViewSwitchingPeerPage)
		end
	},
	Moments = {
		name = "Moments",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			chrome = { doesOverrideAppRouterTabBarControl = true },
			header = {
				leadingAction = "navigationDrawer",
				titleKey = "CommonUI.Features.Label.Moments"
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.Moments.MomentsPage)
		end
	},
	NotInterestedFeedback = {
		name = "NotInterestedFeedback",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "CheckboxFeedbackFormModal",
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
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.NotInterestedFeedback.NotInterestedFeedbackPage)
		end
	},
	PlayButtonUpsellDialog = {
		name = "PlayButtonUpsellDialog",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "PlayButtonUpsellDialog",
			dialog = { size = "Medium" },
			parameters = {
				actionButtonText = { required = true, type = "string" },
				bodyText = { required = true, type = "string" },
				secondaryActionText = { required = true, type = "string" },
				titleText = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.PlayButtonUpsellDialog.PlayButtonUpsellDialogPage)
		end
	},
	PortPlaceholder = {
		name = "PortPlaceholder",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "PortPlaceholder",
			dialog = { size = "Small" },
			parameters = { surface = { required = true, type = "string" } }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.PortPlaceholder.PortPlaceholderPage)
		end
	},
	ProfilePeek = {
		name = "ProfilePeek",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "ProfilePlatform",
			parameters = {
				source = { type = "string" },
				userId = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.ProfilePeek.ProfilePeekPage)
		end
	},
	SduiDialogRoute = {
		name = "SduiDialogRoute",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "SduiDialogRoute",
			dialog = { size = "Medium" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiDialogRoute.SduiDialogRoutePage)
		end
	},
	SduiTemplatePreview = {
		name = "SduiTemplatePreview",
		kind = "page",
		route = nil,
		templateVersion = 3,
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiTemplatePreview.SduiTemplatePreviewPage)
		end
	},
	SearchGamesPage = {
		name = "SearchGamesPage",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			name = "SearchGamesPage",
			parameters = {
				globalSessionId = { required = true, type = "string" },
				searchKeyword = { required = true, type = "string" },
				searchType = { type = "string" },
				searchUuid = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.SearchGamesPage.SearchGamesPage)
		end
	},
	SearchLanding = {
		name = "SearchLanding",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "SearchLandingPage",
			parameters = {
				initialSearchText = { type = "string" },
				searchType = { type = "string" }
			},
			spotlight = { anchorAction = "search" }
		},
		flags = {},
		fixtures = {
			path = "/landing-page-api/v1/templates",
			proto = {
				package = "apppageplatform.templates.template_api_messages",
				response = "GetTemplatesResponse",
				streamed = false
			},
			load = function()
				-- upvalues: Parent (copy)
				return (require(Parent.Dev.SearchLandingDev.SearchLandingDev))
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.SearchLanding.SearchLandingPage)
		end
	},
	SearchPeoplePage = {
		name = "SearchPeoplePage",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			name = "SearchPeoplePage",
			parameters = {
				globalSessionId = { required = true, type = "string" },
				searchKeyword = { required = true, type = "string" },
				searchType = { type = "string" },
				searchUuid = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.SearchPeoplePage.SearchPeoplePage)
		end
	},
	SearchResultsContainer = {
		name = "SearchResultsContainer",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			name = "SearchResultsContainer",
			parameters = {
				globalSessionId = { required = true, type = "string" },
				searchKeyword = { required = true, type = "string" },
				searchType = { type = "string" },
				searchUuid = { required = true, type = "string" }
			}
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.SearchResultsContainer.SearchResultsContainerPage)
		end
	},
	SearchResultsPage = {
		name = "SearchResultsPage",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			loadTimerStart = "navigate",
			name = "SearchPage",
			chrome = { shouldScrollAway = true },
			parameters = {
				globalSessionId = { required = true, type = "string" },
				searchKeyword = { required = true, type = "string" },
				searchType = { type = "string" },
				searchUuid = { required = true, type = "string" }
			}
		},
		flags = {},
		fixtures = {
			path = "/search-api/v1/search-results-page-stream",
			proto = {
				package = "apppageplatform.search.search_results_page",
				response = "GetSearchResultsPageResponse",
				streamed = true
			},
			load = function()
				-- upvalues: Parent (copy)
				return (require(Parent.Dev.SearchResultsPageDev.SearchResultsPageDev))
			end
		},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.SearchResultsPage.SearchResultsPage)
		end
	},
	Startup = {
		name = "Startup",
		kind = "page",
		templateVersion = 3,
		route = {
			contextual = true,
			kind = "page",
			chrome = {
				hasHeaderBar = false,
				navBar = "hidden",
				shouldDisableTopBanner = true
			},
			header = { titleKey = "CommonUI.Features.Label.Startup" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.Startup.StartupPage)
		end
	},
	TextFeedbackForm = {
		name = "TextFeedbackForm",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "transient",
			name = "TextFeedbackFormModal",
			dialog = { size = "Medium" }
		},
		flags = {},
		load = function()
			-- upvalues: Parent (copy)
			return require(Parent.TextFeedbackForm.TextFeedbackFormPage)
		end
	}
}