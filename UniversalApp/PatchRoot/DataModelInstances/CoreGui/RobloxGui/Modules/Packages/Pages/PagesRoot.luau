local PagesModule = require(script.Parent.Pages)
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
		-- upvalues: AppLayoutsModule (copy), PagesModule (copy)
		local AvatarExperienceRoot = PagesModule.AvatarExperienceRoot
		local Build = PagesModule.Build
		local Build1 = AppLayoutsModule.page("Build", {
			chrome = {
				doesOverrideAppRouterTabBarControl = true,
				hasThemeBackground = true
			},
			header = {
				leadingAction = "navigationDrawer",
				titleKey = "CommonUI.Features.NavBar.Build"
			},
			layout = { composition = "discovery" }
		}, PagesModule.Build.load, nil, function(p1, p2)
			-- upvalues: Build (copy)
			return Build.load().createEntryViewModel(p1, p2)
		end)
		local Charts = PagesModule.Charts
		local Charts1 = PagesModule.Charts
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
		}, PagesModule.Charts.load, function(p1, At)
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
		local ChartsSortDetail = PagesModule.ChartsSortDetail
		local ChartsSortDetail1 = PagesModule.ChartsSortDetail
		local Chat = PagesModule.Chat
		local DebugSettings = PagesModule.DebugSettings
		local GameDetails = PagesModule.GameDetails
		local Home = PagesModule.Home
		local Home1 = AppLayoutsModule.page("Home", {
			chrome = { hasThemeBackground = true, shouldScrollAway = true },
			header = {
				hasThemeArt = true,
				leadingAction = "back",
				titleKey = "CommonUI.Features.Label.Home"
			},
			layout = { composition = "discovery" }
		}, PagesModule.Home.load, nil, function(p1, p2)
			-- upvalues: Home (copy)
			return Home.load().createEntryViewModel(p1, p2)
		end)
		local HomeSubtabs = PagesModule.HomeSubtabs
		local Landing = PagesModule.Landing
		local Moments = PagesModule.Moments
		local SearchGamesPage = PagesModule.SearchGamesPage
		local SearchPeoplePage = PagesModule.SearchPeoplePage
		local SearchResultsContainer = PagesModule.SearchResultsContainer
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
		}, PagesModule.SearchResultsContainer.load, nil, function(p1, p2)
			-- upvalues: SearchResultsContainer (copy)
			return SearchResultsContainer.load().createEntryViewModel(p1, p2)
		end)
		local SearchResultsPage = PagesModule.SearchResultsPage
		local SearchResultsPage1 = PagesModule.SearchResultsPage
		local Startup = PagesModule.Startup
		local Pages = {
			AppLayoutsModule.page("AvatarExperienceRoot", {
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
				},
				layout = { composition = "discovery" }
			}, PagesModule.AvatarExperienceRoot.load, nil, function(p1, p2)
				-- upvalues: AvatarExperienceRoot (copy)
				return AvatarExperienceRoot.load().createEntryViewModel(p1, p2)
			end),
			Build1,
			Games,
			AppLayoutsModule.page("GamesList", {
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
			}, PagesModule.ChartsSortDetail.load, function(p1, At)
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
			end),
			AppLayoutsModule.page("Chat", {
				chrome = {
					doesOverrideAppRouterTabBarControl = true,
					hasThemeBackground = true
				},
				header = {
					leadingAction = "navigationDrawer",
					titleKey = "CommonUI.Features.Label.Chat"
				},
				layout = { composition = "discovery" }
			}, PagesModule.Chat.load, nil, function(p1, p2)
				-- upvalues: Chat (copy)
				return Chat.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("DebugSettings", {
				header = {
					leadingAction = "back",
					titleKey = "LuaAppsNext.DebugSettings.Title",
					actions = {}
				},
				layout = { composition = "detail" }
			}, PagesModule.DebugSettings.load, nil, function(p1, p2)
				-- upvalues: DebugSettings (copy)
				return DebugSettings.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("ExperienceDetail", {
				layout = { composition = "discovery" },
				parameters = {
					index = { type = "number" },
					placeIdOverride = { type = "string" },
					universeId = { required = true, type = "string" }
				}
			}, PagesModule.GameDetails.load, nil, function(p1, p2)
				-- upvalues: GameDetails (copy)
				return GameDetails.load().createEntryViewModel(p1, p2)
			end),
			Home1,
			AppLayoutsModule.page("HomeContainer", {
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
				},
				layout = { composition = "discovery" },
				parameters = {
					subtab = { type = "string" },
					subtabs = { type = "string" }
				}
			}, PagesModule.HomeSubtabs.load, nil, function(p1, p2)
				-- upvalues: HomeSubtabs (copy)
				return HomeSubtabs.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("Landing", {
				chrome = { hasHeaderBar = false, navBar = "hidden" },
				header = { titleKey = "CommonUI.Features.Label.Startup" },
				layout = { composition = "discovery" }
			}, PagesModule.Landing.load, nil, function(p1, p2)
				-- upvalues: Landing (copy)
				return Landing.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("Moments", {
				chrome = { doesOverrideAppRouterTabBarControl = true },
				header = {
					leadingAction = "navigationDrawer",
					titleKey = "CommonUI.Features.Label.Moments"
				},
				layout = { composition = "discovery" }
			}, PagesModule.Moments.load, nil, function(p1, p2)
				-- upvalues: Moments (copy)
				return Moments.load().createEntryViewModel(p1, p2)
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
			}, PagesModule.SearchGamesPage.load, nil, function(p1, p2)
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
			}, PagesModule.SearchPeoplePage.load, nil, function(p1, p2)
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
			}, PagesModule.SearchResultsPage.load, function(p1, At)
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
			}, PagesModule.Startup.load, nil, function(p1, p2)
				-- upvalues: Startup (copy)
				return Startup.load().createEntryViewModel(p1, p2)
			end)
		}
		local FlyoutSidePanel = PagesModule.FlyoutSidePanel
		local GameDetailsSquad = PagesModule.GameDetailsSquad
		local GameFilterMenu = PagesModule.GameFilterMenu
		local GameSortMenu = PagesModule.GameSortMenu
		local JoinFriends = PagesModule.JoinFriends
		local NotInterestedFeedback = PagesModule.NotInterestedFeedback
		local PlayButtonUpsellDialog = PagesModule.PlayButtonUpsellDialog
		local PortPlaceholder = PagesModule.PortPlaceholder
		local ProfilePeek = PagesModule.ProfilePeek
		local SduiDialogRoute = PagesModule.SduiDialogRoute
		local SearchLanding = PagesModule.SearchLanding
		local TextFeedbackForm = PagesModule.TextFeedbackForm
		
		return AppLayoutsModule.root({
			pages = Pages,
			transients = {
				AppLayoutsModule.transient("FlyoutSidePanel", { isAppWide = true, drawer = {} }, PagesModule.FlyoutSidePanel.load, nil, function(p1, p2)
					-- upvalues: FlyoutSidePanel (copy)
					return FlyoutSidePanel.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("GameDetailsSquad", {
					parameters = {
						referralSource = { type = "string" },
						universeId = { required = true, type = "string" }
					}
				}, PagesModule.GameDetailsSquad.load, nil, function(p1, p2)
					-- upvalues: GameDetailsSquad (copy)
					return GameDetailsSquad.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("GameFilterMenuPeekView", { chrome = { navBar = "policy" } }, PagesModule.GameFilterMenu.load, nil, function(p1, p2)
					-- upvalues: GameFilterMenu (copy)
					return GameFilterMenu.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("GameSortMenuPeek", nil, PagesModule.GameSortMenu.load, nil, function(p1, p2)
					-- upvalues: GameSortMenu (copy)
					return GameSortMenu.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("PlacesList", {
					parameters = {
						placeId = { required = true, type = "string" },
						universeId = { required = true, type = "string" }
					}
				}, PagesModule.JoinFriends.load, nil, function(p1, p2)
					-- upvalues: JoinFriends (copy)
					return JoinFriends.load().createEntryViewModel(p1, p2)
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
				}, PagesModule.NotInterestedFeedback.load, nil, function(p1, p2)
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
				}, PagesModule.PlayButtonUpsellDialog.load, nil, function(p1, p2)
					-- upvalues: PlayButtonUpsellDialog (copy)
					return PlayButtonUpsellDialog.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("PortPlaceholder", {
					dialog = { size = "Small" },
					parameters = { surface = { required = true, type = "string" } }
				}, PagesModule.PortPlaceholder.load, nil, function(p1, p2)
					-- upvalues: PortPlaceholder (copy)
					return PortPlaceholder.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("ProfilePlatform", {
					parameters = {
						source = { type = "string" },
						userId = { required = true, type = "string" }
					}
				}, PagesModule.ProfilePeek.load, nil, function(p1, p2)
					-- upvalues: ProfilePeek (copy)
					return ProfilePeek.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("SduiDialogRoute", { dialog = { size = "Medium" } }, PagesModule.SduiDialogRoute.load, nil, function(p1, p2)
					-- upvalues: SduiDialogRoute (copy)
					return SduiDialogRoute.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("SearchLandingPage", {
					parameters = {
						initialSearchText = { type = "string" },
						searchType = { type = "string" }
					},
					spotlight = { anchorAction = "search" }
				}, PagesModule.SearchLanding.load, nil, function(p1, p2)
					-- upvalues: SearchLanding (copy)
					return SearchLanding.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("TextFeedbackFormModal", { dialog = { size = "Medium" } }, PagesModule.TextFeedbackForm.load, nil, function(p1, p2)
					-- upvalues: TextFeedbackForm (copy)
					return TextFeedbackForm.load().createEntryViewModel(p1, p2)
				end)
			}
		})
	end,
	createNavigationStructure = require(script.Parent.PagesNavigationStructureDefaults).create
})