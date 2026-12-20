local _ = script:FindFirstAncestor("AppFrameworkDemo").Parent
local Groups = {
	{
		id = "screens",
		title = "Screens and tabs",
		description = "Screen Switching: the navigation items switch global Screens; a contextual Screen is entered by navigation and left by Closure.",
		routes = {
			"MockRootDiscovery",
			"MockRootDetail",
			"MockContextualScreen",
			"MockGameTile"
		}
	},
	{
		id = "pages",
		title = "Page navigation",
		description = "Local and Global Page Navigation: pages pushed on the active Screen's PageStack and unwound by Back.",
		routes = {
			"MockPageDiscovery",
			"MockPageDetail",
			"MockGlobalPage",
			"MockListPage",
			"MockSortDetailList"
		}
	},
	{
		id = "views",
		title = "Views and sub-tabs",
		description = "View Switching: peer Content Views of one Page, switched without changing the PageStack.",
		routes = { "MockSubtabs" }
	},
	{
		id = "regions",
		title = "Regions and panes",
		description = "Screen Regions and Affixed Elements: region-scoped navigation, a persistent panel and the AffixedLayer.",
		routes = {
			"MockRegionNavigation",
			"MockPersistentPanel",
			"MockAffixedPersistent",
			"MockAffixedConditional"
		}
	},
	{
		id = "transients",
		title = "Transients",
		description = "Transient Presentation: Dialog, Sheet, Snackbar, Notification, NavigationDrawer and Companion, with promotion and queueing.",
		routes = {
			"MockDialog", "MockNonDismissibleDialog", "MockGameInvite", "MockBottomSheet",
			"MockCenterSheet", "MockProgressivePromotion", "MockSnackbar",
			"MockNotification", "MockDrawer", "MockCallOverlay", "MockQueuedTransitions"
		}
	},
	{
		id = "focus",
		title = "Focus and input",
		description = "Where focus lands when a page opens: content that arrives late, and pages with nothing selectable.",
		routes = {
			"MockAsyncFocus",
			"MockNoFocusTarget",
			"MockNoFocusTargetBare"
		}
	},
	{
		id = "data",
		title = "Data and async",
		description = "Page data through RobloxAppHost: Fixtures answers requests from recorded responses; Reload rebuilds the host and the app. The SDUI page renders a server-driven template from a synthetic fixture; the bundled SDUI page shows a template the page response omits from the template store's bundled source; the Template API page fetches its templates from the Template API and its data from its own request, and shows once both are in; the SDUI sheet is fetched at navigate; the leaderboard see-all serves a live template (the variable-width carousel's impressions fixture).",
		routes = {
			"MockSduiPage",
			"MockBundledSduiPage",
			"MockTemplateApiPage",
			"MockSduiSheet",
			"MockLeaderboardSeeAll"
		}
	}
}
local OpenedBy = {
	MockAsyncFocusDialog = "MockAsyncFocus",
	MockPromotedScreen = "MockProgressivePromotion",
	MockViewSwitching = "MockSubtabs",
	MockViewSwitchingPeer = "MockSubtabs",
	MockNavigationDrawer = "MockDrawer",
	MockCallOverlayCall = "MockCallOverlay"
}
local OfOtherApps = {
	SearchLandingPage = "RobloxApp",
	SearchResultsContainer = "RobloxApp",
	ProfilePlatform = "RobloxApp",
	Charts = "RobloxApp",
	ChartsSortDetail = "RobloxApp",
	GameFilterMenu = "RobloxApp",
	GameSortMenu = "RobloxApp",
	Home = "RobloxApp",
	CheckboxFeedbackFormModal = "RobloxApp",
	ExperienceDetail = "RobloxApp",
	PlacesList = "RobloxApp",
	SearchGamesPage = "RobloxApp",
	SearchPage = "RobloxApp",
	SearchPeoplePage = "RobloxApp",
	TextFeedbackFormModal = "RobloxApp",
	PortPlaceholder = "RobloxApp",
	Startup = "RobloxApp",
	NotInterestedFeedback = "RobloxApp",
	TextFeedbackForm = "RobloxApp",
	GameDetailsSquad = "RobloxApp",
	PlayButtonUpsellDialog = "RobloxApp",
	SduiDialogRoute = "RobloxApp",
	JoinFriends = "RobloxApp",
	Landing = "RobloxApp"
}
local config = {
	id = "ungrouped",
	title = "Not grouped",
	description = "Routes the catalog (dev/app-framework-demo/app-framework-demo/src/demoGroups.luau) does not place yet.",
	routes = {}
}

return {
	groups = Groups,
	openedBy = OpenedBy,
	ofOtherApps = OfOtherApps,
	build = function(List, p1, p2, p3)
		-- upvalues: OfOtherApps (copy), Groups (copy), OpenedBy (copy), config (copy)
		local config1 = { [p3] = true }
		
		local function entryFor(Label)
			-- upvalues: List (copy), OfOtherApps (upval), p1 (copy), p2 (copy)
			local Entry = List[Label]
			local Route = if Entry then Entry.route else nil
			
			return if Entry == nil or Route == nil or OfOtherApps[Label] ~= nil or p1.get(Label) == nil and p1.getTransient(Label) == nil then nil else { name = Label, label = Label, openItems = p2[Label] or {} }
		end
		
		local List1 = {}
		
		for _, group in Groups do
			local Entries = {}
			
			for _, route in group.routes do
				config1[route] = true
				local EntryForResult = entryFor(route)
				
				if EntryForResult then
					table.insert(Entries, EntryForResult)
				end
			end
			table.insert(List1, {
				id = group.id,
				title = group.title,
				description = group.description,
				entries = Entries
			})
		end
		local List2 = {}
		
		for i in List do
			if not config1[i] and OpenedBy[i] == nil then
				local EntryForResult = entryFor(i)
				
				if EntryForResult then
					table.insert(List2, EntryForResult)
				end
			end
		end
		if #List2 > 0 then
			table.sort(List2, function(A, B): boolean
				return A.name < B.name
			end)
			table.insert(List1, {
				id = config.id,
				title = config.title,
				description = config.description,
				entries = List2
			})
		end
		return List1
	end
}