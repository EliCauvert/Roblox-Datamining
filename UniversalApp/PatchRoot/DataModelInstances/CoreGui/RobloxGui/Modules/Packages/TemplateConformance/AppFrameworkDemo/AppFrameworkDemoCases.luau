local Cases = {}
local InitialCase = nil

for _, value in {
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoCheckboxFeedbackFormModal),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoDebugSettings),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoExperienceDetail),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoGameDetailsSquad),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoGameFilterMenuPeekView),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoGameSortMenuPeek),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoGames),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoGamesList),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoHome),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoLanding),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockAffixedConditional),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockAffixedPersistent),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockAsyncFocus),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockAsyncFocusDialog),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockBottomSheet),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockBundledSduiPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockCallOverlay),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockCenterSheet),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockContextualScreen),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockDialog),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockDrawer),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockGameInvite),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockGameTile),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockGlobalPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockLeaderboardSeeAll),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockListPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockNoFocusTarget),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockNoFocusTargetBare),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockNonDismissibleDialog),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockNotification),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockPageDetail),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockPageDiscovery),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockPersistentPanel),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockProgressivePromotion),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockPromotedScreen),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockQueuedTransitions),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockRegionNavigation),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockRootDetail),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockRootDiscovery),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockSduiPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockSduiSheet),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockSnackbar),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockSortDetailList),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockSubtabs),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoMockTemplateApiPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoPlacesList),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoPlayButtonUpsellDialog),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoPortPlaceholder),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoProfilePlatform),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoSduiDialogRoute),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoSearchGamesPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoSearchLandingPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoSearchPage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoSearchPeoplePage),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoSearchResultsContainer),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoStartup),
	require(script.Parent.AppFrameworkDemoRoutes.AppFrameworkDemoTextFeedbackFormModal)
} do
	for _, value1 in value do
		if value1.open == "initial" then
			InitialCase = value1
		else
			table.insert(Cases, value1)
		end
	end
end
return table.freeze({
	initial = "DemoList",
	initialCase = InitialCase,
	cases = Cases
})