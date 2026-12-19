local Cases = {}
local InitialCase = nil

for _, value in {
	require(script.Parent.Routes.PagesAvatarExperienceRoot),
	require(script.Parent.Routes.PagesBuild),
	require(script.Parent.Routes.PagesChat),
	require(script.Parent.Routes.PagesCheckboxFeedbackFormModal),
	require(script.Parent.Routes.PagesDebugSettings),
	require(script.Parent.Routes.PagesExperienceDetail),
	require(script.Parent.Routes.PagesGameDetailsSquad),
	require(script.Parent.Routes.PagesGameFilterMenuPeekView),
	require(script.Parent.Routes.PagesGameSortMenuPeek),
	require(script.Parent.Routes.PagesGamesList),
	require(script.Parent.Routes.PagesHomeContainer),
	require(script.Parent.Routes.PagesLanding),
	require(script.Parent.Routes.PagesMoments),
	require(script.Parent.Routes.PagesPlacesList),
	require(script.Parent.Routes.PagesPlayButtonUpsellDialog),
	require(script.Parent.Routes.PagesPortPlaceholder),
	require(script.Parent.Routes.PagesProfilePlatform),
	require(script.Parent.Routes.PagesSduiDialogRoute),
	require(script.Parent.Routes.PagesSearchLandingPage),
	require(script.Parent.Routes.PagesSearchResultsContainer),
	require(script.Parent.Routes.PagesStartup),
	require(script.Parent.Routes.PagesTextFeedbackFormModal)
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