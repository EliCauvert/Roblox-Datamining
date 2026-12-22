return table.freeze({
	initial = "HomeContainer",
	foundationVersion = "1.133.0",
	cases = {
		{ route = "HomeContainer", open = "initial" },
		{ route = "Moments", open = "switch" },
		{ route = "AvatarExperienceRoot", open = "switch" },
		{ route = "Build", open = "switch" },
		{ route = "Chat", open = "switch" },
		{ route = "Landing", open = "enter" },
		{ route = "Startup", open = "enter" },
		{
			route = "GamesList",
			open = "push",
			declaresFocus = true,
			routeParameters = { sortId = "sample" },
			opens = {
				{
					name = "game tile hover",
					hover = "--sdui-game-tile",
					draws = "--sdui-game-tile-hover-shadow"
				},
				{
					name = "sort dropdown",
					press = "--game-sort-dropdown--control",
					draws = "--game-sort-dropdown--menu"
				}
			},
			motion = {
				{
					testId = "--sdui-game-tile-zoom",
					cite = "modules/discovery/game-tile/src/ZoomAnimatedFrame.lua:40-58",
					reason = "A hovered game tile zooms on a spring (ZoomAnimatedFrame grows its children by Gap.XSmall): parity hover feedback.",
					kind = "zoom"
				}
			}
		},
		{
			route = "DebugSettings",
			open = "push",
			opens = {
				{
					name = "theme dropdown",
					press = "--debug-settings--theme--control",
					draws = "--debug-settings--theme--menu"
				}
			}
		},
		{
			route = "ExperienceDetail",
			open = "push",
			routeParameters = { universeId = "sample" }
		},
		{
			route = "SearchResultsContainer",
			open = "push",
			routeParameters = {
				gamesSearchUuid = "sample",
				globalSessionId = "sample",
				playersSearchUuid = "sample",
				searchKeyword = "sample",
				searchUuid = "sample",
				topResultsSearchUuid = "sample"
			}
		},
		{
			route = "GameDetailsSquad",
			open = "present",
			routeParameters = { universeId = "sample" }
		},
		{ route = "GameFilterMenuPeekView", open = "present" },
		{ route = "GameSortMenuPeek", open = "present" },
		{
			route = "PlacesList",
			open = "present",
			routeParameters = { placeId = "sample", universeId = "sample" }
		},
		{
			route = "CheckboxFeedbackFormModal",
			open = "present",
			routeParameters = {
				appPage = "sample",
				collectionId = "sample",
				universeId = "sample"
			}
		},
		{
			route = "PlayButtonUpsellDialog",
			open = "present",
			routeParameters = {
				actionButtonText = "sample",
				bodyText = "sample",
				secondaryActionText = "sample",
				titleText = "sample"
			}
		},
		{
			route = "PortPlaceholder",
			open = "present",
			routeParameters = { surface = "sample" }
		},
		{
			route = "ProfilePlatform",
			open = "present",
			routeParameters = { userId = "sample" }
		},
		{ route = "SduiDialogRoute", open = "present" },
		{
			route = "SearchLandingPage",
			open = "present",
			declaresFocus = true,
			motion = {
				{
					testId = "SpotlightSurface",
					cite = "src/internal/LuaApp/Modules/LuaApp/Components/SearchBar.lua:1146-1176",
					reason = "The wide Spotlight card grows from the header's search bar or icon to its centred card on a spring (the card's own rect only; its contents are compared relative to it).",
					kind = "zoom"
				}
			}
		},
		{ route = "TextFeedbackFormModal", open = "present" }
	},
	featureOpens = {
		{
			package = "GameTile",
			route = "MockGameTile",
			name = "game tile overflow menu",
			untriggered = "opens by touch long press only (the engine's 0.5 s timer); dropped from LayoutStability by the user",
			draws = "--overflow-menu--content"
		},
		{
			package = "TetheredPopover",
			route = "MockContextualScreen",
			name = "tethered popover",
			press = "--margin-fixture-popover-trigger",
			draws = "--tethered-popover--content"
		}
	},
	containers = {
		{
			screen = "HomeContainer",
			subtabs = { "Home", "Games" },
			focusSubtabs = { "Home", "Games" },
			opens = {
				{
					view = "Games",
					name = "filter pill",
					press = "--game-filter-pill--control",
					draws = "--game-filter-pill--menu"
				}
			}
		},
		{
			screen = "SearchResultsContainer",
			subtabs = { "SearchPage", "SearchGamesPage", "SearchPeoplePage" },
			routeParameters = {
				gamesSearchUuid = "sample",
				globalSessionId = "sample",
				playersSearchUuid = "sample",
				searchKeyword = "sample",
				searchUuid = "sample",
				topResultsSearchUuid = "sample"
			}
		}
	},
	shellMotion = {
		{
			testId = "SpotlightSurface",
			cite = "src/internal/Personalization/Modules/Personalization/Search/SearchPageOverlay.lua:220-235",
			reason = "The contained Search Spotlight card opens by springing its height from the anchor's to its content's (dampingRatio 0.9, frequency 6); the card's own height only, shown once its position and width are settled."
		},
		{
			testId = "SpotlightCardShadow",
			cite = "src/internal/Personalization/Modules/Personalization/Search/SearchPageOverlay.lua:220-235",
			reason = "The Spotlight card's shadow is the card's size outside its clip, so it springs with the card."
		},
		{
			testId = "SpotlightField",
			cite = "src/internal/Personalization/Modules/Personalization/Search/SearchPageOverlay.lua:544-549",
			reason = "The anchored Search Spotlight's field springs its own frame (dampingRatio 0.9, frequency 6) from the bar's field to the card's top row or the full-screen header row, and back when the Spotlight leaves; its first frame is the bar's field, so nothing jumps. workaround(LPLAT-196): Foundation SearchInput has no expand."
		},
		{
			testId = "AppBottomBar",
			cite = "modules/roblox-app/app-nav-bar/src/VisibilityControl.lua:294-302",
			reason = "A route that shows or hides the bottom bar springs the bar's own position in or out (VisibilityControl setFooterVisible); its contents stay put relative to it; a change of nav placement springs it the same way (lua-apps' setFooterVisible, createScrollAway)."
		},
		{
			testId = "AppNavigationBar--active-indicator",
			cite = "docs/app-framework-specification/components/navigation.md:57",
			reason = "The NavigationBar's active-indicator pill slides to the selected tab (its own position only; the bar's items do not move)."
		},
		{
			testId = "--foundation-sheet--backdrop",
			cite = "docs/app-framework-specification/navigation-model.md:378",
			reason = "A Sheet's backdrop is part of its slide-in (Foundation Sheet open motion)."
		},
		{
			testId = "--foundation-sheet--shadow",
			cite = "docs/app-framework-specification/navigation-model.md:378",
			reason = "A Sheet's shadow slides in with it: Foundation's BottomSheet moves its scroll canvas by a critically damped spring (Foundation Components/Sheet/BottomSheet.lua:37-38, 59-75; reducedMotion jumps), a spring the contract names as intended motion (MeasureBeforeShow header)."
		},
		{
			testId = "--foundation-sheet",
			cite = "docs/app-framework-specification/navigation-model.md:378",
			reason = "A Sheet slides in from its edge (Foundation Sheet open motion; the sheet's own position only, its contents are compared relative to it); the App Framework specification says a Sheet slides in to show it is attached to its parent."
		},
		{
			testId = "--foundation-dialog--content-wrapper",
			cite = "foundation:Foundation/Components/Dialog/Dialog.lua:101-141",
			reason = "A Dialog's open slide-in (Foundation Dialog open motion; the dialog's own position only)."
		}
	},
	storyTies = {
		{
			testId = "ShellFoundationContainer.HeaderBar",
			story = "LPLAT-153",
			release = "unreleased",
			pr = "Roblox/foundation#2490"
		},
		{
			testId = "ShellFoundationContainer.SubTabs",
			story = "LPLAT-254",
			release = "unreleased"
		},
		{
			testId = "AppNavRail",
			story = "LPLAT-255",
			release = "unreleased"
		},
		{
			story = "LPLAT-366",
			release = "unreleased",
			tied = {
				{
					story = "LPLAT-366",
					cases = {
						"DebugSettings (push and pop) at 500",
						"DebugSettings (push and pop) at 500 Largest text",
						"DebugSettings (push and pop) at 1200",
						"DebugSettings (push and pop) at 1200 Largest text"
					}
				}
			}
		},
		{
			testId = "--foundation-sheet",
			story = "LPLAT-251, LPLAT-253, LPLAT-258, LPLAT-261",
			release = "unreleased",
			unstable = {
				{
					story = "LPLAT-258",
					changes = {
						"width 500 -> 1200",
						"rotation portrait -> landscape",
						"Cursor -> Focus (compact)",
						"touch on -> off (compact)"
					},
					cases = {
						"GameDetailsSquad (present) at 500", "GameFilterMenuPeekView (present) at 500",
						"GameSortMenuPeek (present) at 500", "PlacesList (present) at 500",
						"ProfilePlatform (present) at 500", "GameDetailsSquad (present) at 1200",
						"GameFilterMenuPeekView (present) at 1200",
						"GameSortMenuPeek (present) at 1200", "PlacesList (present) at 1200",
						"ProfilePlatform (present) at 1200",
						"GameDetailsSquad (present) after 500 -> 1200",
						"GameFilterMenuPeekView (present) after 500 -> 1200",
						"GameSortMenuPeek (present) after 500 -> 1200",
						"PlacesList (present) after 500 -> 1200",
						"ProfilePlatform (present) after 500 -> 1200"
					}
				},
				{
					story = "LPLAT-253",
					cases = {
						"GameDetailsSquad (present) at 1200 Largest text",
						"GameFilterMenuPeekView (present) at 1200 Largest text",
						"GameSortMenuPeek (present) at 1200 Largest text",
						"PlacesList (present) at 1200 Largest text",
						"ProfilePlatform (present) at 1200 Largest text"
					}
				},
				{
					story = "LPLAT-261",
					cases = { "PlacesList (present) at 500 Largest text" }
				}
			}
		},
		{
			testId = "--foundation-dialog",
			story = "LPLAT-257, LPLAT-264, LPLAT-266",
			release = "unreleased",
			tied = {
				{
					story = "LPLAT-264",
					cases = {
						"CheckboxFeedbackFormModal (present) at 500",
						"TextFeedbackFormModal (present) at 500",
						"CheckboxFeedbackFormModal (present) at 1200",
						"TextFeedbackFormModal (present) at 1200", "PortPlaceholder (present) at 500",
						"PortPlaceholder (present) at 1200", "PlayButtonUpsellDialog (present) at 500",
						"PlayButtonUpsellDialog (present) at 1200",
						"CheckboxFeedbackFormModal (present) at 500 Largest text",
						"TextFeedbackFormModal (present) at 500 Largest text",
						"CheckboxFeedbackFormModal (present) at 1200 Largest text",
						"TextFeedbackFormModal (present) at 1200 Largest text",
						"PlayButtonUpsellDialog (present) at 500 Largest text",
						"PlayButtonUpsellDialog (present) at 1200 Largest text",
						"PortPlaceholder (present) at 500 Largest text",
						"PortPlaceholder (present) at 1200 Largest text",
						"SduiDialogRoute (present) at 500", "SduiDialogRoute (present) at 1200",
						"SduiDialogRoute (present) at 500 Largest text",
						"SduiDialogRoute (present) at 1200 Largest text",
						"CheckboxFeedbackFormModal (present) after 500 -> 1200",
						"TextFeedbackFormModal (present) after 500 -> 1200",
						"PortPlaceholder (present) after 500 -> 1200",
						"PlayButtonUpsellDialog (present) after 500 -> 1200"
					},
					modes = { "default" }
				},
				{
					story = "LPLAT-266",
					cases = {
						"CheckboxFeedbackFormModal (present) at 500",
						"TextFeedbackFormModal (present) at 500",
						"CheckboxFeedbackFormModal (present) at 1200",
						"TextFeedbackFormModal (present) at 1200", "PortPlaceholder (present) at 500",
						"PortPlaceholder (present) at 1200", "SduiDialogRoute (present) at 500",
						"SduiDialogRoute (present) at 1200", "PlayButtonUpsellDialog (present) at 500",
						"PlayButtonUpsellDialog (present) at 1200",
						"CheckboxFeedbackFormModal (present) after 500 -> 1200",
						"TextFeedbackFormModal (present) after 500 -> 1200",
						"PortPlaceholder (present) after 500 -> 1200",
						"PlayButtonUpsellDialog (present) after 500 -> 1200"
					},
					modes = { "allOn" }
				}
			}
		},
		{
			testId = "--foundation-header-bar--leading",
			story = "LPLAT-260",
			release = "unreleased"
		},
		{
			testId = "--foundation-header-bar--content",
			story = "LPLAT-260",
			release = "unreleased"
		},
		{
			testId = "SearchLandingHeader--leading",
			story = "LPLAT-260",
			release = "unreleased"
		},
		{
			testId = "SearchLandingHeader--content",
			story = "LPLAT-260",
			release = "unreleased"
		},
		{
			testId = "AppNavigationBar--active-indicator",
			story = "LPLAT-254",
			release = "unreleased",
			tied = {
				{
					story = "LPLAT-254",
					cases = {
						"HomeContainer (initial) at 500",
						"HomeContainer (initial) at 500 Largest text"
					}
				}
			}
		},
		{
			story = "LPLAT-320",
			release = "unreleased",
			tied = {
				{
					story = "LPLAT-320",
					cases = {
						"HomeContainer (initial) at 1200 Largest text",
						"GameDetailsSquad (present) at 500 Largest text",
						"GameFilterMenuPeekView (present) at 500 Largest text",
						"GameSortMenuPeek (present) at 500 Largest text",
						"ProfilePlatform (present) at 500 Largest text",
						"SearchLandingPage (present) at 500 Largest text",
						"SearchLandingPage (present) at 1200 Largest text",
						"CheckboxFeedbackFormModal (present) at 500 Largest text",
						"TextFeedbackFormModal (present) at 500 Largest text",
						"CheckboxFeedbackFormModal (present) at 1200 Largest text",
						"TextFeedbackFormModal (present) at 1200 Largest text",
						"PlayButtonUpsellDialog (present) at 500 Largest text",
						"PlayButtonUpsellDialog (present) at 1200 Largest text",
						"PortPlaceholder (present) at 500 Largest text",
						"PortPlaceholder (present) at 1200 Largest text",
						"SduiDialogRoute (present) at 500 Largest text",
						"SduiDialogRoute (present) at 1200 Largest text",
						"SearchResultsContainer (push and pop) at 500 Largest text",
						"SearchResultsContainer (push and pop) at 1200 Largest text",
						"SearchResultsContainer view switches at 500 Largest text",
						"SearchResultsContainer view switches at 1200 Largest text"
					}
				},
				{
					story = "LPLAT-320",
					cases = {
						"RobloxApp: initial at 500 Largest text",
						"RobloxApp: GameDetailsSquad (present) at 500 Largest text",
						"RobloxApp: GameFilterMenuPeekView (present) at 500 Largest text",
						"RobloxApp: GameSortMenuPeek (present) at 500 Largest text",
						"RobloxApp: PlacesList (present) at 500 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (present) at 500 Largest text",
						"RobloxApp: TextFeedbackFormModal (present) at 500 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (present) at 500 Largest text",
						"RobloxApp: PortPlaceholder (present) at 500 Largest text",
						"RobloxApp: ProfilePlatform (present) at 500 Largest text",
						"RobloxApp: SearchLandingPage (present) at 500 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (dialog) at 500 Largest text",
						"RobloxApp: TextFeedbackFormModal (dialog) at 500 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (dialog) at 500 Largest text",
						"RobloxApp: PortPlaceholder (dialog) at 500 Largest text",
						"RobloxApp: SduiDialogRoute (present) at 500 Largest text",
						"RobloxApp: SduiDialogRoute (dialog) at 500 Largest text",
						"RobloxApp: initial at 1200 Largest text",
						"RobloxApp: GameDetailsSquad (present) at 1200 Largest text",
						"RobloxApp: GameFilterMenuPeekView (present) at 1200 Largest text",
						"RobloxApp: GameSortMenuPeek (present) at 1200 Largest text",
						"RobloxApp: PlacesList (present) at 1200 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (present) at 1200 Largest text",
						"RobloxApp: TextFeedbackFormModal (present) at 1200 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (present) at 1200 Largest text",
						"RobloxApp: PortPlaceholder (present) at 1200 Largest text",
						"RobloxApp: ProfilePlatform (present) at 1200 Largest text",
						"RobloxApp: SearchLandingPage (present) at 1200 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (dialog) at 1200 Largest text",
						"RobloxApp: TextFeedbackFormModal (dialog) at 1200 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (dialog) at 1200 Largest text",
						"RobloxApp: PortPlaceholder (dialog) at 1200 Largest text",
						"RobloxApp: SduiDialogRoute (present) at 1200 Largest text",
						"RobloxApp: SduiDialogRoute (dialog) at 1200 Largest text"
					},
					hits = {
						"text Frame/Root/Shell/AppArea/Panes/HomeContainer-1/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/Home/Content/Text",
						"text Frame/Root/Shell/AppArea/Panes/HomeContainer-1/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/DebugSettings/Content/Text"
					},
					modes = { "allOn" }
				},
				{
					story = "LPLAT-320",
					cases = {
						"RobloxApp: initial at 500 Largest text",
						"RobloxApp: GameDetailsSquad (present) at 500 Largest text",
						"RobloxApp: GameFilterMenuPeekView (present) at 500 Largest text",
						"RobloxApp: GameSortMenuPeek (present) at 500 Largest text",
						"RobloxApp: PlacesList (present) at 500 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (present) at 500 Largest text",
						"RobloxApp: TextFeedbackFormModal (present) at 500 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (present) at 500 Largest text",
						"RobloxApp: PortPlaceholder (present) at 500 Largest text",
						"RobloxApp: ProfilePlatform (present) at 500 Largest text",
						"RobloxApp: SearchLandingPage (present) at 500 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (dialog) at 500 Largest text",
						"RobloxApp: TextFeedbackFormModal (dialog) at 500 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (dialog) at 500 Largest text",
						"RobloxApp: PortPlaceholder (dialog) at 500 Largest text",
						"RobloxApp: SduiDialogRoute (present) at 500 Largest text",
						"RobloxApp: SduiDialogRoute (dialog) at 500 Largest text",
						"RobloxApp: initial at 1200 Largest text",
						"RobloxApp: GameDetailsSquad (present) at 1200 Largest text",
						"RobloxApp: GameFilterMenuPeekView (present) at 1200 Largest text",
						"RobloxApp: GameSortMenuPeek (present) at 1200 Largest text",
						"RobloxApp: PlacesList (present) at 1200 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (present) at 1200 Largest text",
						"RobloxApp: TextFeedbackFormModal (present) at 1200 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (present) at 1200 Largest text",
						"RobloxApp: PortPlaceholder (present) at 1200 Largest text",
						"RobloxApp: ProfilePlatform (present) at 1200 Largest text",
						"RobloxApp: CheckboxFeedbackFormModal (dialog) at 1200 Largest text",
						"RobloxApp: TextFeedbackFormModal (dialog) at 1200 Largest text",
						"RobloxApp: PlayButtonUpsellDialog (dialog) at 1200 Largest text",
						"RobloxApp: PortPlaceholder (dialog) at 1200 Largest text",
						"RobloxApp: SduiDialogRoute (present) at 1200 Largest text",
						"RobloxApp: SduiDialogRoute (dialog) at 1200 Largest text"
					},
					hits = {
						"text Frame/Root/Shell/AppArea/Panes/HomeContainer-1/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/Home/Content/Text"
					},
					modes = { "default" }
				},
				{
					story = "LPLAT-320",
					cases = {
						"RobloxApp: SearchResultsContainer (push) at 500 Largest text",
						"RobloxApp: SearchResultsContainer (push) at 1200 Largest text"
					},
					hits = {
						"text Frame/Root/Shell/AppArea/Panes/SearchResultsContainer-3/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/SearchPage/Content/Text",
						"text Frame/Root/Shell/AppArea/Panes/SearchResultsContainer-3/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/SearchGamesPage/Content/Text",
						"text Frame/Root/Shell/AppArea/Panes/SearchResultsContainer-3/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/SearchPeoplePage/Content/Text"
					}
				},
				{
					story = "LPLAT-320",
					cases = {
						"AppFrameworkDemo: SearchResultsContainer (push) at 500 Largest text",
						"AppFrameworkDemo: SearchResultsContainer (push) at 1200 Largest text"
					},
					hits = {
						"text Frame/Root/Shell/AppArea/Panes/SearchResultsContainer-2/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/SearchPage/Content/Text",
						"text Frame/Root/Shell/AppArea/Panes/SearchResultsContainer-2/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/SearchGamesPage/Content/Text",
						"text Frame/Root/Shell/AppArea/Panes/SearchResultsContainer-2/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/SearchPeoplePage/Content/Text"
					}
				}
			}
		},
		{
			story = "LPLAT-346",
			release = "unreleased",
			tied = {
				{
					story = "LPLAT-346",
					cases = {
						"GamesList (push and pop) at 500 Largest text",
						"GamesList (push and pop) at 1200 Largest text",
						"HomeContainer view switches at 500 Largest text",
						"HomeContainer view switches at 1200 Largest text"
					}
				},
				{
					story = "LPLAT-346",
					cases = { "RobloxCoreScripts: Games (push) at 500 Largest text" },
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = {
						"RobloxCoreScripts: GamesList (push) at 500 Largest text"
					},
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame7/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame7/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame7/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame7/Content/Row/Row/slot4/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = { "RobloxCoreScripts: Games (push) at 1200 Largest text" },
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item8/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item7/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item9/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item8/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item7/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item9/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item8/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item7/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item9/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = {
						"RobloxCoreScripts: GamesList (push) at 1200 Largest text"
					},
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot6/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = {
						"AppFrameworkDemo: MockSortDetailList (push) at 500 Largest text"
					},
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot3/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = {
						"AppFrameworkDemo: MockSortDetailList (push) at 1200 Largest text"
					},
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/MockSortDetailList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot6/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = { "AppFrameworkDemo: GamesList (push) at 500 Largest text" },
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame6/Content/Row/Row/slot3/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = { "AppFrameworkDemo: Games (push) at 1200 Largest text" },
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item7/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item8/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item7/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item8/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = { "AppFrameworkDemo: Games (push) at 500 Largest text" },
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-playing-now_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_top-trending_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/Games-2/Body/Surface/ChromeInset/Root/Main/Scroller/Canvas/Content/Status/Content/VerticalFeed_up-and-coming_CollectionCarousel/CollectionCarousel/CollectionContent/Items/CarouselClip/ScrollingItems/ScrollingFrame/item5/Content/Tile"
					}
				},
				{
					story = "LPLAT-346",
					cases = {
						"AppFrameworkDemo: GamesList (push) at 1200 Largest text"
					},
					hits = {
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame4/Content/Row/Row/slot6/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot1/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot2/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot3/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot4/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot5/Content/Tile",
						"overflow Frame/Root/Shell/AppArea/Panes/GamesList-2/Body/Surface/ChromeInset/Root/Main/ListPlacement/List/ScrollingFrame/ViewRecyclerStack/Trailing/ListItemViewFrame5/Content/Row/Row/slot6/Content/Tile"
					}
				}
			}
		},
		{
			story = "LPLAT-368",
			release = "unreleased",
			tied = {
				{
					story = "LPLAT-368",
					cases = {
						"RobloxApp: SearchLandingPage (present) at 1200 Largest text"
					},
					hits = {
						"text Frame/Root/Shell/AppArea/Panes/HomeContainer-1/Header/Bar/HeaderSubtabs/Row/Contribution/Tabs/Tabs/Wrapper/ScrollContainer/Scroll/ScrollingFrame/TabList/Home/Content/Text"
					},
					modes = { "default" }
				}
			}
		}
	}
})