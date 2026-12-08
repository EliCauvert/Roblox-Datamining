local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceFoundationTabsModule = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildExperienceUnreadServiceModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildExperienceHomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildInspirationTabModule = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGAModule = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local BuildHomeTabsViewModule = require(script.Parent.BuildHomeTabsView)
local _ = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local GamesFilterModule = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local GetPreviewsFilterStoreModule = require(BuildExperience.Stores.GetPreviewsFilterStore)
local MyCreationsFilterContainerModule = require(BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer)
local PreviewsTabViewModule = require(BuildExperience.Components.PreviewsTab.PreviewsTabView)
local UseBuildHomeTabsFillBehaviorModule = require(script.Parent.useBuildHomeTabsFillBehavior)
local UseBuildHomeTabsViewModelModule = require(script.Parent.useBuildHomeTabsViewModel)
local UsePreviewResultsModule = require(BuildExperience.Components.PreviewsTab.usePreviewResults)
local UsePreviewsTabViewModelModule = require(BuildExperience.Components.PreviewsTab.usePreviewsTabViewModel)
local BuildInspirationTabModule = if FFlagBuildInspirationTabModule then require(BuildExperience.Inspiration.BuildInspirationTab) else nil
local BUILDHOMETAB = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore).BUILD_HOME_TAB
local Options = {
	GamesFilterModule.All,
	GamesFilterModule.GroupGames,
	GamesFilterModule.SharedGames
}
local DefaultFilter = { games = GamesFilterModule.SharedGames }

return function(Frame)
	-- upvalues: GetPreviewsFilterStoreModule (copy), FFlagBuildExperienceUnreadServiceModule (copy), CreatorAgentChatModule (copy), SignalsReactModule (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), ReactModule (copy), UseBuildHomeTabsViewModelModule (copy), FFlagBuildUpdatedSearchUXForGAModule (copy), FFlagBuildExperienceHomeTelemetryModule (copy), UsePreviewResultsModule (copy), BUILDHOMETAB (copy), FFlagBuildExperienceFoundationTabsModule (copy), UseBuildHomeTabsFillBehaviorModule (copy), UsePreviewsTabViewModelModule (copy), FFlagBuildInspirationTabModule (copy), BuildInspirationTabModule (copy), BuildHomeTabsViewModule (copy), PreviewsTabViewModule (copy), MyCreationsFilterContainerModule (copy), DefaultFilter (copy), Options (copy)
	local CreatorGroupsStore = Frame.creatorGroupsStore
	local PreviewsFilterStore = Frame.previewsFilterStore or GetPreviewsFilterStoreModule()
	local UseFilterResult = PreviewsFilterStore.useFilter()
	local Tbl = nil
	local Entries = nil
	local UseResult = nil
	
	if FFlagBuildExperienceUnreadServiceModule then
		local UnreadStore = Frame.unreadStore or CreatorAgentChatModule.getUnreadStore(false)
		local Summary = UnreadStore.getSummary()
		local PlaytestCategory = UnreadStore.getCategory("playtest")
		local UseSignalStateResult = SignalsReactModule.useSignalState(Summary.data)
		local UseSignalStateResult1 = SignalsReactModule.useSignalState(Summary.status)
		local UseSignalStateResult2 = SignalsReactModule.useSignalState(PlaytestCategory.data)
		Tbl = if UseSignalStateResult1 == "Ready" then UseSignalStateResult else nil
		Entries = if SignalsReactModule.useSignalState(PlaytestCategory.status) == "Ready" and UseSignalStateResult2 ~= nil then UseSignalStateResult2.entries else nil
		local GameCategory = UnreadStore.getCategory("game")
		local UseSignalStateResult3 = SignalsReactModule.useSignalState(GameCategory.data)
		local UseSignalStateResult31 = SignalsReactModule.useSignalState(GameCategory.status)
		local HasReasons = Tbl ~= nil and (Tbl.hasUnreadGames and (not FFlagBuildExperienceSuggestedContentRatingModule and CreatorAgentChatModule.unreadGameDots.hasReasons(Tbl)))
		
		if Tbl ~= nil and HasReasons then
			Tbl = table.clone(Tbl)
			Tbl.hasUnreadGames = UseSignalStateResult31 == "Ready" and (UseSignalStateResult3 ~= nil and CreatorAgentChatModule.unreadGameDots.anyShowsDot(UseSignalStateResult3.entries, nil, false))
		end
		UseResult = ReactModule.useCallback(function()
			-- upvalues: UnreadStore (copy)
			UnreadStore.refreshCategory("playtest")
			UnreadStore.refreshSummary()
		end, { UnreadStore })
		local IsIsFocused = Frame.isFocused ~= false
		ReactModule.useEffect(function()
			-- upvalues: IsIsFocused (copy), UnreadStore (copy), HasReasons (copy)
			if IsIsFocused then
				UnreadStore.refreshCategory("playtest")
				
				if HasReasons then
					UnreadStore.refreshCategory("game")
				end
			end
		end, { UnreadStore, IsIsFocused, HasReasons })
	end
	local UseBuildHomeTabsViewModelModuleResult = UseBuildHomeTabsViewModelModule({
		tabStore = Frame.tabStore,
		searchQueryStore = if FFlagBuildUpdatedSearchUXForGAModule then nil else Frame.searchQueryStore,
		isFocused = if FFlagBuildExperienceHomeTelemetryModule then Frame.isFocused else nil,
		unreadSummary = Tbl
	})
	local UsePreviewResultsModuleResult = UsePreviewResultsModule({
		searchStore = Frame.searchStore,
		creatorGroupsStore = CreatorGroupsStore,
		filter = UseFilterResult,
		searchQueryStore = if FFlagBuildUpdatedSearchUXForGAModule then Frame.searchQueryStore else nil,
		isActiveTab = if FFlagBuildUpdatedSearchUXForGAModule then UseBuildHomeTabsViewModelModuleResult.activeTab == BUILDHOMETAB.Previews else nil,
		isFocused = Frame.isFocused
	})
	local UsePreviewsTabViewModelModuleResult = UsePreviewsTabViewModelModule({
		results = UsePreviewResultsModuleResult,
		unreadEntries = Entries,
		refreshUnread = UseResult
	})
	
	return ReactModule.createElement(BuildHomeTabsViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		showTabs = if FFlagBuildUpdatedSearchUXForGAModule then nil else UseBuildHomeTabsViewModelModuleResult.showTabs,
		activeTab = UseBuildHomeTabsViewModelModuleResult.activeTab,
		tabs = UseBuildHomeTabsViewModelModuleResult.tabs,
		onTabActivated = UseBuildHomeTabsViewModelModuleResult.onTabActivated,
		pageOffset = UseBuildHomeTabsViewModelModuleResult.pageOffset,
		tabOrder = UseBuildHomeTabsViewModelModuleResult.tabOrder,
		tabsFillBehavior = if FFlagBuildExperienceFoundationTabsModule then UseBuildHomeTabsFillBehaviorModule() else nil,
		gamesContent = Frame.gamesContent,
		inspirationContent = if FFlagBuildInspirationTabModule then ReactModule.createElement(BuildInspirationTabModule, {
			isActive = UseBuildHomeTabsViewModelModuleResult.activeTab == BUILDHOMETAB.Inspiration,
			onOpenChat = Frame.onOpenChat,
			onOpenSeeMore = Frame.onOpenInspirationSeeMore
		}) else nil,
		previewsContent = ReactModule.createElement(PreviewsTabViewModule, {
			rows = UsePreviewsTabViewModelModuleResult.rows,
			listStatus = UsePreviewsTabViewModelModuleResult.listStatus,
			loadError = UsePreviewsTabViewModelModuleResult.loadError,
			isLoadingMore = UsePreviewsTabViewModelModuleResult.isLoadingMore,
			failedLoadMore = UsePreviewsTabViewModelModuleResult.failedLoadMore,
			refresh = UsePreviewsTabViewModelModuleResult.refresh,
			loadMoreIfNeeded = UsePreviewsTabViewModelModuleResult.loadMoreIfNeeded,
			retryLoadMore = UsePreviewsTabViewModelModuleResult.retryLoadMore,
			emptyText = UsePreviewsTabViewModelModuleResult.emptyText,
			filterHeader = ReactModule.createElement(MyCreationsFilterContainerModule, {
				LayoutOrder = 0,
				testId = "PreviewsFilterView",
				filterStore = PreviewsFilterStore,
				creatorGroupsStore = CreatorGroupsStore,
				groups = UsePreviewResultsModuleResult.previewGroups,
				defaultFilter = DefaultFilter,
				options = Options
			})
		})
	})
end