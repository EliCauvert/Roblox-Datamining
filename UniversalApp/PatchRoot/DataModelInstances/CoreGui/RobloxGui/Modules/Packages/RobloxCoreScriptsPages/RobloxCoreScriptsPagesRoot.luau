local RobloxCoreScriptsPagesModule = require(script.Parent.RobloxCoreScriptsPages)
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
		-- upvalues: AppLayoutsModule (copy), RobloxCoreScriptsPagesModule (copy)
		local Charts = RobloxCoreScriptsPagesModule.Charts
		local Charts1 = RobloxCoreScriptsPagesModule.Charts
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
		}, RobloxCoreScriptsPagesModule.Charts.load, function(p1, At)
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
		local ChartsSortDetail = RobloxCoreScriptsPagesModule.ChartsSortDetail
		local ChartsSortDetail1 = RobloxCoreScriptsPagesModule.ChartsSortDetail
		local DebugSettings = RobloxCoreScriptsPagesModule.DebugSettings
		local DebugSettings1 = AppLayoutsModule.page("DebugSettings", {
			header = {
				leadingAction = "back",
				titleKey = "LuaAppsNext.DebugSettings.Title",
				actions = {}
			},
			layout = { composition = "detail" }
		}, RobloxCoreScriptsPagesModule.DebugSettings.load, nil, function(p1, p2)
			-- upvalues: DebugSettings (copy)
			return DebugSettings.load().createEntryViewModel(p1, p2)
		end)
		local ExperienceSurface = RobloxCoreScriptsPagesModule.ExperienceSurface
		local GameDetails = RobloxCoreScriptsPagesModule.GameDetails
		local Home = RobloxCoreScriptsPagesModule.Home
		local SearchGamesPage = RobloxCoreScriptsPagesModule.SearchGamesPage
		local SearchPeoplePage = RobloxCoreScriptsPagesModule.SearchPeoplePage
		local SearchResultsContainer = RobloxCoreScriptsPagesModule.SearchResultsContainer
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
		}, RobloxCoreScriptsPagesModule.SearchResultsContainer.load, nil, function(p1, p2)
			-- upvalues: SearchResultsContainer (copy)
			return SearchResultsContainer.load().createEntryViewModel(p1, p2)
		end)
		local SearchResultsPage = RobloxCoreScriptsPagesModule.SearchResultsPage
		local SearchResultsPage1 = RobloxCoreScriptsPagesModule.SearchResultsPage
		local Startup = RobloxCoreScriptsPagesModule.Startup
		local Pages = {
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
			}, RobloxCoreScriptsPagesModule.ChartsSortDetail.load, function(p1, At)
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
			DebugSettings1,
			AppLayoutsModule.page("ExperienceSurface", {
				chrome = {
					doesRevealSceneBehind = true,
					hasHeaderBar = false,
					navBar = "hidden"
				},
				layout = { composition = "none" }
			}, RobloxCoreScriptsPagesModule.ExperienceSurface.load, nil, function(p1, p2)
				-- upvalues: ExperienceSurface (copy)
				return ExperienceSurface.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("ExperienceDetail", {
				layout = { composition = "discovery" },
				parameters = {
					index = { type = "number" },
					placeIdOverride = { type = "string" },
					universeId = { required = true, type = "string" }
				}
			}, RobloxCoreScriptsPagesModule.GameDetails.load, nil, function(p1, p2)
				-- upvalues: GameDetails (copy)
				return GameDetails.load().createEntryViewModel(p1, p2)
			end),
			AppLayoutsModule.page("Home", {
				chrome = { hasThemeBackground = true, shouldScrollAway = true },
				header = {
					hasThemeArt = true,
					leadingAction = "back",
					titleKey = "CommonUI.Features.Label.Home"
				},
				layout = { composition = "discovery" }
			}, RobloxCoreScriptsPagesModule.Home.load, nil, function(p1, p2)
				-- upvalues: Home (copy)
				return Home.load().createEntryViewModel(p1, p2)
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
			}, RobloxCoreScriptsPagesModule.SearchGamesPage.load, nil, function(p1, p2)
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
			}, RobloxCoreScriptsPagesModule.SearchPeoplePage.load, nil, function(p1, p2)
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
			}, RobloxCoreScriptsPagesModule.SearchResultsPage.load, function(p1, At)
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
			}, RobloxCoreScriptsPagesModule.Startup.load, nil, function(p1, p2)
				-- upvalues: Startup (copy)
				return Startup.load().createEntryViewModel(p1, p2)
			end)
		}
		local GameDetailsSquad = RobloxCoreScriptsPagesModule.GameDetailsSquad
		local GameFilterMenu = RobloxCoreScriptsPagesModule.GameFilterMenu
		local GameSortMenu = RobloxCoreScriptsPagesModule.GameSortMenu
		local JoinFriends = RobloxCoreScriptsPagesModule.JoinFriends
		local NotInterestedFeedback = RobloxCoreScriptsPagesModule.NotInterestedFeedback
		local PlayButtonUpsellDialog = RobloxCoreScriptsPagesModule.PlayButtonUpsellDialog
		local PortPlaceholder = RobloxCoreScriptsPagesModule.PortPlaceholder
		local ProfilePeek = RobloxCoreScriptsPagesModule.ProfilePeek
		local RoseSideSheet = RobloxCoreScriptsPagesModule.RoseSideSheet
		local SduiDialogRoute = RobloxCoreScriptsPagesModule.SduiDialogRoute
		local SearchLanding = RobloxCoreScriptsPagesModule.SearchLanding
		local TextFeedbackForm = RobloxCoreScriptsPagesModule.TextFeedbackForm
		
		return AppLayoutsModule.root({
			pages = Pages,
			transients = {
				AppLayoutsModule.transient("GameDetailsSquad", {
					parameters = {
						referralSource = { type = "string" },
						universeId = { required = true, type = "string" }
					}
				}, RobloxCoreScriptsPagesModule.GameDetailsSquad.load, nil, function(p1, p2)
					-- upvalues: GameDetailsSquad (copy)
					return GameDetailsSquad.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("GameFilterMenuPeekView", { chrome = { navBar = "policy" } }, RobloxCoreScriptsPagesModule.GameFilterMenu.load, nil, function(p1, p2)
					-- upvalues: GameFilterMenu (copy)
					return GameFilterMenu.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("GameSortMenuPeek", nil, RobloxCoreScriptsPagesModule.GameSortMenu.load, nil, function(p1, p2)
					-- upvalues: GameSortMenu (copy)
					return GameSortMenu.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("PlacesList", {
					parameters = {
						placeId = { required = true, type = "string" },
						universeId = { required = true, type = "string" }
					}
				}, RobloxCoreScriptsPagesModule.JoinFriends.load, nil, function(p1, p2)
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
				}, RobloxCoreScriptsPagesModule.NotInterestedFeedback.load, nil, function(p1, p2)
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
				}, RobloxCoreScriptsPagesModule.PlayButtonUpsellDialog.load, nil, function(p1, p2)
					-- upvalues: PlayButtonUpsellDialog (copy)
					return PlayButtonUpsellDialog.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("PortPlaceholder", {
					dialog = { size = "Small" },
					parameters = { surface = { required = true, type = "string" } }
				}, RobloxCoreScriptsPagesModule.PortPlaceholder.load, nil, function(p1, p2)
					-- upvalues: PortPlaceholder (copy)
					return PortPlaceholder.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("ProfilePlatform", {
					parameters = {
						source = { type = "string" },
						userId = { required = true, type = "string" }
					}
				}, RobloxCoreScriptsPagesModule.ProfilePeek.load, nil, function(p1, p2)
					-- upvalues: ProfilePeek (copy)
					return ProfilePeek.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("RoseSideSheet", {
					isAppWide = true,
					drawer = { hasFooter = true, layout = "FullBleed", width = 300 }
				}, RobloxCoreScriptsPagesModule.RoseSideSheet.load, nil, function(p1, p2)
					-- upvalues: RoseSideSheet (copy)
					return RoseSideSheet.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("SduiDialogRoute", { dialog = { size = "Medium" } }, RobloxCoreScriptsPagesModule.SduiDialogRoute.load, nil, function(p1, p2)
					-- upvalues: SduiDialogRoute (copy)
					return SduiDialogRoute.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("SearchLandingPage", {
					parameters = {
						initialSearchText = { type = "string" },
						searchType = { type = "string" }
					},
					spotlight = { anchorAction = "search" }
				}, RobloxCoreScriptsPagesModule.SearchLanding.load, nil, function(p1, p2)
					-- upvalues: SearchLanding (copy)
					return SearchLanding.load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.transient("TextFeedbackFormModal", { dialog = { size = "Medium" } }, RobloxCoreScriptsPagesModule.TextFeedbackForm.load, nil, function(p1, p2)
					-- upvalues: TextFeedbackForm (copy)
					return TextFeedbackForm.load().createEntryViewModel(p1, p2)
				end)
			}
		})
	end,
	createNavigationStructure = require(script.Parent.RobloxCoreScriptsPagesNavigationStructureDefaults).create
})