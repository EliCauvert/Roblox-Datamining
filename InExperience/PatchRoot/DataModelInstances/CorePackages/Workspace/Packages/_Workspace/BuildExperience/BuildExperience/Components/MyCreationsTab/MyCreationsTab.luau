-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = game:GetService("AppLifecycleObserverService")
local Players = game:GetService("Players")
local FFlagBuildExperienceMyCreationsCreateGameButtonModule = require(BuildExperience.Flags.FFlagBuildExperienceMyCreationsCreateGameButton)
local FFlagBuildExperienceMyCreationsLongPressMenuModule = require(BuildExperience.Flags.FFlagBuildExperienceMyCreationsLongPressMenu)
local FFlagBuildWithGroupsModule = require(BuildExperience.Flags.FFlagBuildWithGroups)
local FFlagBuildExperienceEventContextTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildUpdatedSearchUXForGAModule = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FFlagBuildExperienceStepListModule = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local _ = require(Parent.DataHydration.UniverseConfiguration)
local _ = require(Parent.DataHydration.UniverseSearch)
local FFlagBuildExperienceStepListModule1 = CreatorAgentChatModule.FFlagBuildExperienceGameListLiveHeader and FFlagBuildExperienceStepListModule
local Button = FoundationModule.Button
local List = FoundationModule.List
local View = FoundationModule.View
local RefreshScrollingFrame = LuaSocialLibrariesDepsModule.SocialLibraries.config({}).Components.RefreshScrollingFrame
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local ListItemInputType = FoundationModule.Enums.ListItemInputType
local MyCreationsTabNewGameRow = if FFlagBuildExperienceMyCreationsLongPressMenuModule then "MyCreationsTab.NewGameRow" else nil
local BuildEmptyStateModule = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local SearchEmptyStateModule = require(BuildExperience.Components.SearchEmptyState.SearchEmptyState)
local ChatConstantsModule = require(script.Parent.Parent.Parent.Chat.chatConstants)
local _ = require(script.Parent.Parent.Parent.Chat.chatTypes)
local GetMyCreationsFilterStoreModule = require(script.Parent.Parent.Parent.Stores.GetMyCreationsFilterStore)
local GetSearchQueryStoreModule = require(script.Parent.Parent.Parent.Stores.GetSearchQueryStore)
local _ = require(script.Parent.Parent.Parent.Stores.GetSearchQueryStore.createSearchQueryStore)
local UseScrollPerformanceTrackerModule = require(script.Parent.Parent.Parent.Telemetry.useScrollPerformanceTracker)
local ExperienceResultsListModule = require(script.Parent.ExperienceResultsList)
local ExperienceResultsLoadingSkeletonModule = require(script.Parent.ExperienceResultsLoadingSkeleton)
local MyCreationsFilterContainerModule = require(BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer)
local UseMyCreationsResultsModule = require(script.Parent.useMyCreationsResults)

return function(Frame: Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildExperienceMyCreationsCreateGameButtonModule (copy), FFlagBuildUpdatedSearchUXForGAModule (copy), GetSearchQueryStoreModule (copy), ReactModule (copy), UseScrollPerformanceTrackerModule (copy), FFlagBuildWithGroupsModule (copy), GetMyCreationsFilterStoreModule (copy), UseMyCreationsResultsModule (copy), FFlagBuildExperienceStepListModule1 (copy), ChatConstantsModule (copy), Players (copy), FFlagBuildExperienceEventContextTelemetryModule (copy), FFlagBuildExperienceMyCreationsLongPressMenuModule (copy), ListItemInputType (copy), ExperienceResultsLoadingSkeletonModule (copy), List (copy), IconName (copy), MyCreationsTabNewGameRow (copy), SearchEmptyStateModule (copy), View (copy), InputSize (copy), BuildEmptyStateModule (copy), ExperienceResultsListModule (copy), RefreshScrollingFrame (copy), MyCreationsFilterContainerModule (copy), Button (copy), ButtonVariant (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		building = LocalizationStringsModule.MY_CREATIONS_BUILDING,
		buildWithAI = LocalizationStringsModule.MY_CREATIONS_BUILD_WITH_AI,
		createNewGame = if FFlagBuildExperienceMyCreationsCreateGameButtonModule then LocalizationStringsModule.MY_CREATIONS_CREATE_NEW_GAME else nil,
		inputNeeded = LocalizationStringsModule.MY_CREATIONS_INPUT_NEEDED,
		loadError = LocalizationStringsModule.MY_CREATIONS_LOAD_ERROR,
		newGame = LocalizationStringsModule.MY_CREATIONS_NEW_GAME,
		noGames = LocalizationStringsModule.MY_CREATIONS_NO_GAMES,
		noSearchResults = if FFlagBuildUpdatedSearchUXForGAModule then LocalizationStringsModule.LIBRARY_SEARCH_EMPTY else nil,
		private = LocalizationStringsModule.MY_CREATIONS_PRIVATE,
		public = LocalizationStringsModule.MY_CREATIONS_PUBLIC,
		publiclyUnavailable = LocalizationStringsModule.MY_CREATIONS_PUBLICLY_UNAVAILABLE,
		ready = LocalizationStringsModule.MY_CREATIONS_READY,
		restricted = LocalizationStringsModule.MY_CREATIONS_RESTRICTED
	})
	local BuildWithAI = UseLocalizationResult.buildWithAI
	local CreateNewGame = UseLocalizationResult.createNewGame
	local LoadError = UseLocalizationResult.loadError
	local NewGame = UseLocalizationResult.newGame
	local NoGames = UseLocalizationResult.noGames
	local SearchQueryStore = Frame.searchQueryStore or GetSearchQueryStoreModule()
	local IsIsFocused = Frame.isFocused ~= false
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(false)
	UseScrollPerformanceTrackerModule("LuaApp_Build_Home_Scroll", UseRefResult)
	local UseShowEmptyStateResult = if FFlagBuildUpdatedSearchUXForGAModule then nil else SearchQueryStore.useShowEmptyState()
	local UseIsSearchActiveResult = if FFlagBuildUpdatedSearchUXForGAModule or FFlagBuildWithGroupsModule or FFlagBuildExperienceMyCreationsCreateGameButtonModule then SearchQueryStore.useIsSearchActive() else false
	local UseDraftQueryResult = SearchQueryStore.useDraftQuery()
	local FilterStore = if FFlagBuildWithGroupsModule then Frame.filterStore or GetMyCreationsFilterStoreModule() else nil
	local UseFilterResult = if FFlagBuildWithGroupsModule then FilterStore.useFilter() else nil
	local UseMyCreationsResultsModuleResult = UseMyCreationsResultsModule({
		creatorAgentChatStore = Frame.creatorAgentChatStore,
		unreadStore = Frame.unreadStore,
		creatorGroupsStore = Frame.creatorGroupsStore,
		configurationStore = Frame.configurationStore,
		searchStore = Frame.searchStore,
		searchQueryStore = SearchQueryStore,
		appLifecycleObserverService = Frame.appLifecycleObserverService,
		isActiveTab = if FFlagBuildUpdatedSearchUXForGAModule or FFlagBuildExperienceStepListModule1 then Frame.isActiveTab else nil,
		isFocused = IsIsFocused,
		pollingIntervalSeconds = Frame.pollingIntervalSeconds,
		userId = Frame.userId,
		filter = if FFlagBuildUpdatedSearchUXForGAModule or not UseIsSearchActiveResult then UseFilterResult else nil
	})
	local DisplayedItems = UseMyCreationsResultsModuleResult.displayedItems
	local Items = UseMyCreationsResultsModuleResult.items
	local HasPendingSummary = UseMyCreationsResultsModuleResult.hasPendingSummary
	local ListStatus = UseMyCreationsResultsModuleResult.listStatus
	local HasDisplayedResult = UseMyCreationsResultsModuleResult.hasDisplayedResult
	local FailedLoadMore = UseMyCreationsResultsModuleResult.failedLoadMore
	local RetryLoadMore = UseMyCreationsResultsModuleResult.retryLoadMore
	local Refresh = UseMyCreationsResultsModuleResult.refresh
	local LoadMoreIfNeeded = UseMyCreationsResultsModuleResult.loadMoreIfNeeded
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult1 (copy), Frame (copy), ChatConstantsModule (upval), Players (upval), FFlagBuildExperienceEventContextTelemetryModule (upval)
		UseRefResult1.current = true
		Frame.onOpenChat({
			isNewGameTarget = true,
			experienceName = ChatConstantsModule.BUILD_CHAT_PAGE_TITLE,
			creatorName = if Players.LocalPlayer then Players.LocalPlayer.Name else nil
		}, if FFlagBuildExperienceEventContextTelemetryModule then if p1 == "auto_new_game" then "auto_new_game" else "new_game" else nil)
	end, { Frame.onOpenChat })
	local UseResult1 = if FFlagBuildUpdatedSearchUXForGAModule and FFlagBuildExperienceEventContextTelemetryModule then ReactModule.useCallback(function(p1)
		-- upvalues: Frame (copy), UseMyCreationsResultsModuleResult (copy)
		Frame.onOpenChat(p1, if UseMyCreationsResultsModuleResult.query == "" then nil else "search_results")
	end, {
		Frame.onOpenChat,
		UseMyCreationsResultsModuleResult.query
	}) else nil
	local IsUseDraftQueryResultMatch: boolean = UseMyCreationsResultsModuleResult.hasCompletedFocusedRefresh and (UseMyCreationsResultsModuleResult.sessionListStatus == "Ready" and UseMyCreationsResultsModuleResult.sessionCount == 0 and UseDraftQueryResult == "")
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), IsIsFocused (copy), IsUseDraftQueryResultMatch (copy), UseRefResult1 (copy), UseResult (copy), FFlagBuildExperienceEventContextTelemetryModule (upval)
		if Frame.autoOpenNewGame ~= false and IsIsFocused and IsUseDraftQueryResultMatch and not UseRefResult1.current then
			UseResult(if FFlagBuildExperienceEventContextTelemetryModule then "auto_new_game" else nil)
		end
	end, {
		IsUseDraftQueryResultMatch,
		UseResult,
		IsIsFocused,
		Frame.autoOpenNewGame
	})
	local None = if FFlagBuildExperienceMyCreationsLongPressMenuModule and Frame.onOpenConfigurationPage ~= nil then ListItemInputType.None else nil
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseMyCreationsResultsModuleResult (copy), ReactModule (upval), ExperienceResultsLoadingSkeletonModule (upval)
		if UseMyCreationsResultsModuleResult.isLoadingMore then
			return ReactModule.createElement(ExperienceResultsLoadingSkeletonModule, {
				LayoutOrder = 1,
				index = 1,
				testIdPrefix = "MyCreationsTab"
			})
		else
			return nil
		end
	end, { UseMyCreationsResultsModuleResult.isLoadingMore })
	local UseMemoResult = if FFlagBuildExperienceMyCreationsCreateGameButtonModule then nil else ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), List (upval), IconName (upval), NewGame (copy), BuildWithAI (copy), MyCreationsTabNewGameRow (upval), UseResult (copy), None (copy)
		return {
			CreateRow = ReactModule.createElement(List.Item, {
				LayoutOrder = 1,
				leading = IconName.PlusLarge,
				title = NewGame,
				description = BuildWithAI,
				testId = MyCreationsTabNewGameRow,
				onActivated = UseResult,
				input = None
			})
		}
	end, { BuildWithAI, UseResult, NewGame, None })
	local Element = ReactModule.createElement(View, {
		tag = "composition-content-body col size-full-0 auto-y",
		testId = "MyCreationsTab.ContentBody"
	}, if FFlagBuildUpdatedSearchUXForGAModule or not UseShowEmptyStateResult then if HasDisplayedResult and not HasPendingSummary and #DisplayedItems == 0 then {
		EmptyContent = ReactModule.createElement(View, { tag = "col size-full" }, {
			CreateList = if FFlagBuildExperienceMyCreationsCreateGameButtonModule or FFlagBuildUpdatedSearchUXForGAModule and UseIsSearchActiveResult then nil else ReactModule.createElement(List.Root, {
				LayoutOrder = 1,
				hasDivider = false,
				isContained = { isContained = false, hasMargin = false },
				size = InputSize.Large
			}, {
				CreateRow = ReactModule.createElement(List.Item, {
					LayoutOrder = 1,
					leading = IconName.PlusLarge,
					title = NewGame,
					description = BuildWithAI,
					testId = MyCreationsTabNewGameRow,
					onActivated = UseResult,
					input = None
				})
			}),
			EmptyState = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "col align-x-center align-y-center fill size-full-0 padding-large",
				testId = "MyCreationsTab.Empty"
			}, {
				Content = ReactModule.createElement(BuildEmptyStateModule, {
					message = if FFlagBuildUpdatedSearchUXForGAModule and UseMyCreationsResultsModuleResult.query ~= "" then UseLocalizationResult.noSearchResults elseif FFlagBuildWithGroupsModule then NoGames else nil
				})
			})
		})
	} else {
		ExperienceList = ReactModule.createElement(ExperienceResultsListModule, {
			firstResultLayoutOrder = 2,
			testIdPrefix = "MyCreationsTab",
			items = Items,
			hasDisplayedItems = #DisplayedItems > 0,
			hasDisplayedResult = HasDisplayedResult,
			hasPendingSummary = HasPendingSummary,
			listStatus = ListStatus,
			failedLoadMore = FailedLoadMore,
			retryLoadMore = RetryLoadMore,
			loadError = LoadError,
			onOpenChat = if FFlagBuildUpdatedSearchUXForGAModule and FFlagBuildExperienceEventContextTelemetryModule then UseResult1 else Frame.onOpenChat,
			onRowOpened = UseMyCreationsResultsModuleResult.acknowledgeGame,
			onOpenConfigurationPage = Frame.onOpenConfigurationPage,
			leadingItems = UseMemoResult
		})
	} else {
		SearchEmptyState = ReactModule.createElement(SearchEmptyStateModule, { testId = "MyCreationsTab.SearchEmptyState" })
	})
	local Element1 = ReactModule.createElement(RefreshScrollingFrame, {
		usesBuilderIcon = true,
		refresh = Refresh,
		ref = UseRefResult,
		onCanvasPositionChangedCallback = LoadMoreIfNeeded,
		onCanvasSizeChangedCallback = LoadMoreIfNeeded,
		createFooter = UseResult2,
		scrollingElementProps = {
			LayoutOrder = if FFlagBuildExperienceMyCreationsCreateGameButtonModule or FFlagBuildWithGroupsModule then 1 else Frame.LayoutOrder,
			ZIndex = 1,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.new(1, 0, 1, 1),
			AutomaticCanvasSize = Enum.AutomaticSize.XY,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			[ReactModule.Tag] = "fill"
		}
	}, {
		ContentLayout = ReactModule.createElement(View, {
			testId = "MyCreationsTab.ContentLayout",
			tag = {
				["composition-layout-detail"] = true,
				["size-full-0 auto-y"] = true
			}
		}, { ContentBody = Element })
	})
	local Element2 = if FFlagBuildWithGroupsModule then ReactModule.createElement(MyCreationsFilterContainerModule, {
		LayoutOrder = 0,
		filterStore = FilterStore,
		creatorGroupsStore = Frame.creatorGroupsStore
	}) else nil
	
	if FFlagBuildExperienceMyCreationsCreateGameButtonModule then
		local Element21 = ReactModule.createElement(View, {
			tag = "composition-content-body col size-full-0 auto-y padding-y-medium"
		}, {
			CreateGameButton = ReactModule.createElement(Button, {
				testId = "MyCreationsTab.CreateGameButton",
				text = CreateNewGame,
				onActivated = UseResult,
				variant = ButtonVariant.Emphasis,
				size = InputSize.Medium,
				width = UDim.new(1, 0)
			})
		})
		
		return ReactModule.createElement(View, {
			tag = "col fill size-full",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Filter = if FFlagBuildUpdatedSearchUXForGAModule or not UseIsSearchActiveResult then Element2 else nil,
			Results = Element1,
			CreateGameFooter = if UseIsSearchActiveResult then nil else ReactModule.createElement(View, {
				LayoutOrder = 2,
				testId = "MyCreationsTab.CreateGameLayout",
				tag = {
					["composition-layout-detail"] = true,
					["size-full-0 auto-y"] = true
				}
			}, { CreateGameBody = Element21 })
		})
	elseif Element2 == nil then
		return Element1
	else
		return ReactModule.createElement(View, {
			tag = "col fill size-full",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Filter = if FFlagBuildUpdatedSearchUXForGAModule or not UseIsSearchActiveResult then Element2 else nil,
			Results = Element1
		})
	end
end