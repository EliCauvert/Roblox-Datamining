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
	SearchGamesPage = {
		name = "SearchGamesPage",
		kind = "page",
		templateVersion = 3,
		route = {
			kind = "page",
			name = "SearchGamesPage",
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
				return (require(Parent.Dev.SearchGamesPageDev.SearchGamesPageDev))
			end
		},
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
				gamesSearchUuid = { required = true, type = "string" },
				globalSessionId = { required = true, type = "string" },
				playersSearchUuid = { required = true, type = "string" },
				searchKeyword = { required = true, type = "string" },
				searchOriginPage = { type = "string" },
				searchType = { type = "string" },
				searchUuid = { required = true, type = "string" },
				topResultsSearchUuid = { required = true, type = "string" }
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
				return (require(Parent.Dev.SearchPeoplePageDev.SearchPeoplePageDev))
			end
		},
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
			header = {
				leadingAction = "back",
				titleKey = "CommonUI.Features.Label.ControllerBar.Search",
				actions = {
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" }
				}
			},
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
				gamesSearchUuid = { required = true, type = "string" },
				globalSessionId = { required = true, type = "string" },
				playersSearchUuid = { required = true, type = "string" },
				searchKeyword = { required = true, type = "string" },
				searchOriginPage = { type = "string" },
				searchType = { type = "string" },
				searchUuid = { required = true, type = "string" },
				topResultsSearchUuid = { required = true, type = "string" }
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