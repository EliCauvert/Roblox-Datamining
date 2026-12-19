local Cases = {}
local InitialCase = nil

for _, value in {
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsCheckboxFeedbackFormModal),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsDebugSettings),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsExperienceDetail),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsGameDetailsSquad),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsGameFilterMenuPeekView),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsGameSortMenuPeek),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsGames),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsGamesList),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsHome),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsLanding),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsPlacesList),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsPlayButtonUpsellDialog),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsPortPlaceholder),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsProfilePlatform),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsSduiDialogRoute),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsSearchGamesPage),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsSearchLandingPage),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsSearchPage),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsSearchPeoplePage),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsSearchResultsContainer),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsStartup),
	require(script.Parent.RobloxCoreScriptsRoutes.RobloxCoreScriptsTextFeedbackFormModal)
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
	initial = "ExperienceSurface",
	initialCase = InitialCase,
	cases = Cases
})