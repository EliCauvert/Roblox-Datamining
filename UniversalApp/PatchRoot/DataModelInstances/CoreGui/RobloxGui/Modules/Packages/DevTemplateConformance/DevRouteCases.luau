local Cases = {}
local InitialCase = nil

for _, value in {
	require(script.Parent.DevRoutes.DevPagesCheckboxFeedbackFormModal),
	require(script.Parent.DevRoutes.DevPagesDebugSettings),
	require(script.Parent.DevRoutes.DevPagesExperienceDetail),
	require(script.Parent.DevRoutes.DevPagesGameDetailsSquad),
	require(script.Parent.DevRoutes.DevPagesGameFilterMenuPeekView),
	require(script.Parent.DevRoutes.DevPagesGameSortMenuPeek),
	require(script.Parent.DevRoutes.DevPagesGamesList),
	require(script.Parent.DevRoutes.DevPagesLanding),
	require(script.Parent.DevRoutes.DevPagesMockAffixedConditional),
	require(script.Parent.DevRoutes.DevPagesMockAffixedPersistent),
	require(script.Parent.DevRoutes.DevPagesMockAsyncFocus),
	require(script.Parent.DevRoutes.DevPagesMockAsyncFocusDialog),
	require(script.Parent.DevRoutes.DevPagesMockBottomSheet),
	require(script.Parent.DevRoutes.DevPagesMockBundledSduiPage),
	require(script.Parent.DevRoutes.DevPagesMockCallOverlay),
	require(script.Parent.DevRoutes.DevPagesMockCenterSheet),
	require(script.Parent.DevRoutes.DevPagesMockContextualScreen),
	require(script.Parent.DevRoutes.DevPagesMockDialog),
	require(script.Parent.DevRoutes.DevPagesMockDrawer),
	require(script.Parent.DevRoutes.DevPagesMockGameInvite),
	require(script.Parent.DevRoutes.DevPagesMockGameTile),
	require(script.Parent.DevRoutes.DevPagesMockGlobalPage),
	require(script.Parent.DevRoutes.DevPagesMockLeaderboardSeeAll),
	require(script.Parent.DevRoutes.DevPagesMockListPage),
	require(script.Parent.DevRoutes.DevPagesMockNoFocusTarget),
	require(script.Parent.DevRoutes.DevPagesMockNoFocusTargetBare),
	require(script.Parent.DevRoutes.DevPagesMockNonDismissibleDialog),
	require(script.Parent.DevRoutes.DevPagesMockNotification),
	require(script.Parent.DevRoutes.DevPagesMockPageDetail),
	require(script.Parent.DevRoutes.DevPagesMockPageDiscovery),
	require(script.Parent.DevRoutes.DevPagesMockPersistentPanel),
	require(script.Parent.DevRoutes.DevPagesMockProgressivePromotion),
	require(script.Parent.DevRoutes.DevPagesMockPromotedScreen),
	require(script.Parent.DevRoutes.DevPagesMockQueuedTransitions),
	require(script.Parent.DevRoutes.DevPagesMockRegionNavigation),
	require(script.Parent.DevRoutes.DevPagesMockRootDetail),
	require(script.Parent.DevRoutes.DevPagesMockRootDiscovery),
	require(script.Parent.DevRoutes.DevPagesMockSduiPage),
	require(script.Parent.DevRoutes.DevPagesMockSduiSheet),
	require(script.Parent.DevRoutes.DevPagesMockSnackbar),
	require(script.Parent.DevRoutes.DevPagesMockSortDetailList),
	require(script.Parent.DevRoutes.DevPagesMockSubtabs),
	require(script.Parent.DevRoutes.DevPagesMockTemplateApiPage),
	require(script.Parent.DevRoutes.DevPagesPlacesList),
	require(script.Parent.DevRoutes.DevPagesPlayButtonUpsellDialog),
	require(script.Parent.DevRoutes.DevPagesPortPlaceholder),
	require(script.Parent.DevRoutes.DevPagesProfilePlatform),
	require(script.Parent.DevRoutes.DevPagesSduiDialogRoute),
	require(script.Parent.DevRoutes.DevPagesSearchLandingPage),
	require(script.Parent.DevRoutes.DevPagesSearchResultsContainer),
	require(script.Parent.DevRoutes.DevPagesStartup),
	require(script.Parent.DevRoutes.DevPagesTextFeedbackFormModal)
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