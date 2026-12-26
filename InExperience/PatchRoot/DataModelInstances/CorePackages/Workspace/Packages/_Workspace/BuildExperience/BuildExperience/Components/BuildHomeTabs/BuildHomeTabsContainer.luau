-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceFoundationTabsModule = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildExperienceUnreadDotPolishModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadServiceModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildExperienceUnreadMetricsModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadMetrics)
local FFlagBuildExperienceHomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildInspirationTabModule = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGAModule = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local BuildHomeTabsViewModule = require(script.Parent.BuildHomeTabsView)
local _ = require(BuildExperience.Chat.chatTypes)
local CreateBuildHomeTabStoreModule = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local _ = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local GamesFilterModule = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local GetPreviewsFilterStoreModule = require(BuildExperience.Stores.GetPreviewsFilterStore)
local MyCreationsFilterContainerModule = require(BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer)
local PreviewsTabViewModule = require(BuildExperience.Components.PreviewsTab.PreviewsTabView)
local UseBuildHomeTabsFillBehaviorModule = require(script.Parent.useBuildHomeTabsFillBehavior)
local UseBuildHomeTabsViewModelModule = require(script.Parent.useBuildHomeTabsViewModel)
local UsePreviewResultsModule = require(BuildExperience.Components.PreviewsTab.usePreviewResults)
local UsePreviewsTabViewModelModule = require(BuildExperience.Components.PreviewsTab.usePreviewsTabViewModel)
local UnreadDotTelemetryModule = if FFlagBuildExperienceUnreadMetricsModule then require(BuildExperience.Telemetry.unreadDotTelemetry) else nil
local BuildInspirationTabModule = if FFlagBuildInspirationTabModule then require(BuildExperience.Inspiration.BuildInspirationTab) else nil
local BuildHomeTab = CreateBuildHomeTabStoreModule.BUILD_HOME_TAB
local Options = {
	GamesFilterModule.All,
	GamesFilterModule.GroupGames,
	GamesFilterModule.SharedGames
}
local DefaultFilter = { games = GamesFilterModule.SharedGames }

return function(Frame)
	-- upvalues: GetPreviewsFilterStoreModule (copy), FFlagBuildExperienceUnreadServiceModule (copy), CreatorAgentChatModule (copy), SignalsReactModule (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), FFlagBuildExperienceUnreadMetricsModule (copy), ReactModule (copy), UseBuildHomeTabsViewModelModule (copy), FFlagBuildUpdatedSearchUXForGAModule (copy), FFlagBuildExperienceHomeTelemetryModule (copy), UsePreviewResultsModule (copy), BuildHomeTab (copy), FFlagBuildExperienceFoundationTabsModule (copy), UseBuildHomeTabsFillBehaviorModule (copy), UsePreviewsTabViewModelModule (copy), FFlagBuildExperienceUnreadDotPolishModule (copy), UnreadDotTelemetryModule (copy), FFlagBuildInspirationTabModule (copy), BuildInspirationTabModule (copy), BuildHomeTabsViewModule (copy), PreviewsTabViewModule (copy), MyCreationsFilterContainerModule (copy), DefaultFilter (copy), Options (copy)
	local CreatorGroupsStore = Frame.creatorGroupsStore
	local PreviewsFilterStore = Frame.previewsFilterStore or GetPreviewsFilterStoreModule()
	local UseFilterResult = PreviewsFilterStore.useFilter()
	local Tbl = nil
	local Entries = nil
	local UseResult = nil
	local v1 = nil
	local Enabled = false
	
	if FFlagBuildExperienceUnreadServiceModule then
		local UnreadStore = Frame.unreadStore or CreatorAgentChatModule.getUnreadStore(false)
		v1 = UnreadStore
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
		if FFlagBuildExperienceUnreadMetricsModule then
			Enabled = UseSignalStateResult1 == "Ready" and (not HasReasons or UseSignalStateResult31 == "Ready")
		end
		UseResult = ReactModule.useCallback(function()
			-- upvalues: UnreadStore (copy)
			UnreadStore.refreshCategory("playtest", "PullToRefresh")
			UnreadStore.refreshSummary("PullToRefresh")
		end, { UnreadStore })
		local IsIsFocused = Frame.isFocused ~= false
		ReactModule.useEffect(function()
			-- upvalues: IsIsFocused (copy), UnreadStore (copy), HasReasons (copy)
			if IsIsFocused then
				UnreadStore.refreshCategory("playtest", "Focus")
				
				if HasReasons then
					UnreadStore.refreshCategory("game", "Focus")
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
		isActiveTab = if FFlagBuildUpdatedSearchUXForGAModule then UseBuildHomeTabsViewModelModuleResult.activeTab == BuildHomeTab.Previews else nil,
		isFocused = Frame.isFocused
	})
	local UseBuildHomeTabsFillBehaviorModuleResult = if FFlagBuildExperienceFoundationTabsModule then UseBuildHomeTabsFillBehaviorModule() else nil
	local UsePreviewsTabViewModelModuleResult = UsePreviewsTabViewModelModule({
		results = UsePreviewResultsModuleResult,
		unreadEntries = Entries,
		refreshUnread = UseResult,
		unreadStore = if FFlagBuildExperienceUnreadDotPolishModule then v1 else nil
	})
	local v2: ((any) -> ())? = nil
	
	if FFlagBuildExperienceUnreadMetricsModule then
		local ActiveTab = UseBuildHomeTabsViewModelModuleResult.activeTab
		local Entries1 = Entries
		local Rows = UsePreviewsTabViewModelModuleResult.rows
		local IsIsFocused1 = Frame.isFocused ~= false
		local HasUnreadGames = Tbl ~= nil and Tbl.hasUnreadGames
		local HasUnreadPlaytests = Tbl ~= nil and Tbl.hasUnreadPlaytests
		local HasTbl = Tbl ~= nil
		local OnTabActivatedFunction = UseBuildHomeTabsViewModelModuleResult.onTabActivated
		
		v2 = function(ActiveTab1)
			-- upvalues: ActiveTab (copy), BuildHomeTab (upval), HasUnreadGames (copy), UnreadDotTelemetryModule (upval), HasUnreadPlaytests (copy), OnTabActivatedFunction (copy)
			if ActiveTab1 ~= ActiveTab then
				if ActiveTab1 == BuildHomeTab.Games and HasUnreadGames then
					UnreadDotTelemetryModule.reportUnreadDotOpened("GamesTab")
				elseif ActiveTab1 == BuildHomeTab.Previews and HasUnreadPlaytests then
					UnreadDotTelemetryModule.reportUnreadDotOpened("PlaytestsTab")
				end
			end
			OnTabActivatedFunction(ActiveTab1)
		end
		
		ReactModule.useEffect(function()
			-- upvalues: IsIsFocused1 (copy), HasUnreadGames (copy), UnreadDotTelemetryModule (upval), Enabled (ref), HasUnreadPlaytests (copy), HasTbl (copy)
			if not IsIsFocused1 then return end
			if HasUnreadGames then
				UnreadDotTelemetryModule.reportUnreadDotShown("GamesTab", "Game", nil, nil)
			elseif Enabled then
				UnreadDotTelemetryModule.forgetDot("GamesTab")
			end
			if HasUnreadPlaytests then
				UnreadDotTelemetryModule.reportUnreadDotShown("PlaytestsTab", "Playtest", nil, nil)
				
				return
			end
			if HasTbl then
				UnreadDotTelemetryModule.forgetDot("PlaytestsTab")
			end
		end, {
			IsIsFocused1,
			HasUnreadGames,
			HasUnreadPlaytests,
			Enabled,
			HasTbl
		})
		local IsActiveTabMatch: boolean = IsIsFocused1 and (Entries1 ~= nil and ActiveTab == BuildHomeTab.Previews)
		ReactModule.useEffect(function()
			-- upvalues: IsActiveTabMatch (copy), UnreadDotTelemetryModule (upval), Entries1 (copy), Rows (copy)
			if not IsActiveTabMatch then return end
			local ReasonsByUniverseIdResult = UnreadDotTelemetryModule.reasonsByUniverseId(Entries1)
			
			for _, Row in Rows do
				local Text = tostring(Row.universeId)
				
				if Row.hasUnseenAttention == true then
					UnreadDotTelemetryModule.reportUnreadDotShown("PlaytestRow", "Playtest", Text, ReasonsByUniverseIdResult[Text])
				else
					UnreadDotTelemetryModule.forgetDot("PlaytestRow", Text)
				end
			end
		end, { Entries1, Rows, IsActiveTabMatch })
	end
	local Element = if FFlagBuildInspirationTabModule then ReactModule.createElement(BuildInspirationTabModule, {
		isActive = UseBuildHomeTabsViewModelModuleResult.activeTab == BuildHomeTab.Inspiration,
		onOpenChat = Frame.onOpenChat,
		onOpenSeeMore = Frame.onOpenInspirationSeeMore
	}) else nil
	
	return ReactModule.createElement(BuildHomeTabsViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		showTabs = if FFlagBuildUpdatedSearchUXForGAModule then nil else UseBuildHomeTabsViewModelModuleResult.showTabs,
		activeTab = UseBuildHomeTabsViewModelModuleResult.activeTab,
		tabs = UseBuildHomeTabsViewModelModuleResult.tabs,
		onTabActivated = if FFlagBuildExperienceUnreadMetricsModule then v2 else UseBuildHomeTabsViewModelModuleResult.onTabActivated,
		pageOffset = UseBuildHomeTabsViewModelModuleResult.pageOffset,
		tabOrder = UseBuildHomeTabsViewModelModuleResult.tabOrder,
		tabsFillBehavior = UseBuildHomeTabsFillBehaviorModuleResult,
		gamesContent = Frame.gamesContent,
		inspirationContent = Element,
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