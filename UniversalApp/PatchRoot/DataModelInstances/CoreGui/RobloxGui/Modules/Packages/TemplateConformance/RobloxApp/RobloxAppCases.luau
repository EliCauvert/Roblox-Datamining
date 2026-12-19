local Cases = {}
local InitialCase = nil

for _, value in {
	require(script.Parent.RobloxAppRoutes.RobloxAppAvatarExperienceRoot),
	require(script.Parent.RobloxAppRoutes.RobloxAppBuild),
	require(script.Parent.RobloxAppRoutes.RobloxAppChat),
	require(script.Parent.RobloxAppRoutes.RobloxAppCheckboxFeedbackFormModal),
	require(script.Parent.RobloxAppRoutes.RobloxAppDebugSettings),
	require(script.Parent.RobloxAppRoutes.RobloxAppExperienceDetail),
	require(script.Parent.RobloxAppRoutes.RobloxAppGameDetailsSquad),
	require(script.Parent.RobloxAppRoutes.RobloxAppGameFilterMenuPeekView),
	require(script.Parent.RobloxAppRoutes.RobloxAppGameSortMenuPeek),
	require(script.Parent.RobloxAppRoutes.RobloxAppGamesList),
	require(script.Parent.RobloxAppRoutes.RobloxAppHomeContainer),
	require(script.Parent.RobloxAppRoutes.RobloxAppLanding),
	require(script.Parent.RobloxAppRoutes.RobloxAppMoments),
	require(script.Parent.RobloxAppRoutes.RobloxAppPlacesList),
	require(script.Parent.RobloxAppRoutes.RobloxAppPlayButtonUpsellDialog),
	require(script.Parent.RobloxAppRoutes.RobloxAppPortPlaceholder),
	require(script.Parent.RobloxAppRoutes.RobloxAppProfilePlatform),
	require(script.Parent.RobloxAppRoutes.RobloxAppSduiDialogRoute),
	require(script.Parent.RobloxAppRoutes.RobloxAppSearchLandingPage),
	require(script.Parent.RobloxAppRoutes.RobloxAppSearchResultsContainer),
	require(script.Parent.RobloxAppRoutes.RobloxAppStartup),
	require(script.Parent.RobloxAppRoutes.RobloxAppTextFeedbackFormModal)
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
	initial = "HomeContainer",
	initialCase = InitialCase,
	cases = Cases
})