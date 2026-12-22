local LayoutCasesModule = require(script.Parent.LayoutCases)
local list = {
	"AvatarExperienceRoot", "Build", "Chat", "CheckboxFeedbackFormModal",
	"DebugSettings", "DemoList", "ExperienceDetail", "ExperienceSurface",
	"FlyoutSidePanel", "GameDetailsSquad", "GameFilterMenuPeekView",
	"GameSortMenuPeek", "Games", "GamesList", "Home", "HomeContainer", "Landing",
	"MockAffixedConditional", "MockAffixedPersistent", "MockAsyncFocus",
	"MockAsyncFocusDialog", "MockBottomSheet", "MockBundledSduiPage",
	"MockCallOverlay", "MockCallOverlayCall", "MockCenterSheet",
	"MockContextualScreen", "MockDialog", "MockDrawer", "MockGameInvite",
	"MockGameTile", "MockGlobalPage", "MockLeaderboardSeeAll", "MockListPage",
	"MockNavigationDrawer", "MockNoFocusTarget", "MockNoFocusTargetBare",
	"MockNonDismissibleDialog", "MockNotification", "MockPageDetail",
	"MockPageDiscovery", "MockPersistentPanel", "MockProgressivePromotion",
	"MockPromotedScreen", "MockQueuedTransitions", "MockRegionNavigation",
	"MockRootDetail", "MockRootDiscovery", "MockSduiPage", "MockSduiSheet",
	"MockSnackbar", "MockSortDetailList", "MockSubtabs", "MockTemplateApiPage",
	"MockViewSwitching", "MockViewSwitchingPeer", "Moments", "PlacesList",
	"PlayButtonUpsellDialog", "PortPlaceholder", "ProfilePlatform",
	"RoseSideSheet", "SduiDialogRoute", "SduiTemplatePreview", "SearchGamesPage",
	"SearchLandingPage", "SearchPage", "SearchPeoplePage",
	"SearchResultsContainer", "Startup", "TextFeedbackFormModal"
}
local list1 = {
	{
		screen = "MockSubtabs",
		subtabs = { "MockViewSwitching", "MockViewSwitchingPeer" }
	},
	{
		screen = "SearchResultsContainer",
		subtabs = { "SearchPage", "SearchGamesPage", "SearchPeoplePage" }
	},
	{
		screen = "HomeContainer",
		subtabs = if require(script:FindFirstAncestor("TemplateConformance").Parent.UniversalAppRoot.UniversalAppRootPatches).HomeDebugSubtab() then { "Home", "Games", "DebugSettings" } else { "Home", "Games" }
	},
	{
		screen = "SearchResultsContainer",
		subtabs = { "SearchPage", "SearchGamesPage", "SearchPeoplePage" }
	},
	{
		screen = "SearchResultsContainer",
		subtabs = { "SearchPage", "SearchGamesPage", "SearchPeoplePage" }
	}
}
local LAYOUTROUTES: string = _G.LAYOUT_ROUTES
local v1 = nil

if type(LAYOUTROUTES) == "string" then
	local t = {}
	
	if LayoutCasesModule.initial ~= nil then
		t[LayoutCasesModule.initial] = true
	end
	for _, cas in LayoutCasesModule.cases do
		t[cas.route] = true
	end
	for _, container in LayoutCasesModule.containers do
		t[container.screen] = true
		
		for _, subtab in container.subtabs do
			t[subtab] = true
		end
	end
	for _, featureOpen in LayoutCasesModule.featureOpens do
		t[featureOpen.route] = true
	end
	for _, value in list do
		t[value] = true
	end
	for _, value1 in list1 do
		t[value1.screen] = true
		
		for _, subtab1 in value1.subtabs do
			t[subtab1] = true
		end
	end
	local t1 = {}
	local List = {}
	
	for i in string.gmatch(LAYOUTROUTES, "[^,]+") do
		local Match: string = string.match(i, "^%s*(.-)%s*$") or ""
		local IsMatchMatch = Match == ""
		
		if not IsMatchMatch then
			t1[Match] = true
			IsMatchMatch = t[Match]
		end
		if not IsMatchMatch then
			table.insert(List, Match)
		end
	end
	if next(t1) == nil or #List > 0 then
		local List1 = {}
		
		for i1 in t do
			table.insert(List1, i1)
		end
		table.sort(List1)
		error(`LAYOUT_ROUTES {if #List > 0 then `lists {table.concat(List, ", ")}, which is no route` else "lists no route"}; the routes are: {table.concat(List1, ", ")}`)
	end
	v1 = t1
end
local function isSelected(p1): boolean
	-- upvalues: v1 (ref)
	return v1 == nil or v1[p1] == true
end

local t2 = {}

for _, value2 in { LayoutCasesModule.containers, list1 } do
	for _, value3 in value2 do
		for _, subtab2 in value3.subtabs do
			if v1 == nil or v1[subtab2] == true then
				t2[value3.screen] = true
			end
		end
	end
end
local function isInitialSelectedFor(p1): boolean
	-- upvalues: v1 (ref), t2 (copy)
	return v1 == nil or (p1 == nil or (v1 == nil or v1[p1] == true or t2[p1] == true))
end

local function isInitialSelected(): boolean
	-- upvalues: LayoutCasesModule (copy), v1 (ref), t2 (copy)
	local Initial = LayoutCasesModule.initial
	
	return v1 == nil or (Initial == nil or (v1 == nil or v1[Initial] == true or t2[Initial] == true))
end

local function isContainerSelected(p1): boolean
	-- upvalues: LayoutCasesModule (copy), v1 (ref), t2 (copy)
	local Initial = LayoutCasesModule.initial
	
	if v1 ~= nil and (Initial ~= nil and (v1 ~= nil and v1[Initial] ~= true and t2[Initial] ~= true)) then
		local Screen = p1.screen
		
		if v1 ~= nil and v1[Screen] ~= true then
			for _, subtab in p1.subtabs do
				if v1 == nil or v1[subtab] == true then
					return true
				end
			end
			return false
		end
	end
	return true
end

local function isCaseSelected(p2): boolean
	-- upvalues: v1 (ref), t2 (copy)
	local Route = p2.route
	
	return v1 == nil or v1[Route] == true or t2[p2.route] == true
end

local function isCoveredSelected(p2, p3)
	-- upvalues: isContainerSelected (copy), v1 (ref), t2 (copy)
	local IsContainerSelected = isContainerSelected(p2)
	
	if not IsContainerSelected then
		local Route = p3.route
		IsContainerSelected = v1 == nil or v1[Route] == true or t2[p3.route] == true
	end
	return IsContainerSelected
end

local function isPushSelected(p2): boolean
	-- upvalues: v1 (ref), t2 (copy), LayoutCasesModule (copy)
	local Route = p2.route
	local v2: boolean = v1 == nil or v1[Route] == true or t2[p2.route] == true
	
	if not v2 then
		local Initial = LayoutCasesModule.initial
		v2 = v1 == nil or (Initial == nil or (v1 == nil or v1[Initial] == true or t2[Initial] == true))
	end
	return v2
end

local Cases = {}

for _, cas1 in LayoutCasesModule.cases do
	local Route = cas1.route
	
	if v1 == nil or v1[Route] == true or t2[cas1.route] == true then
		table.insert(Cases, cas1)
	end
end
local Containers = {}

for _, container1 in LayoutCasesModule.containers do
	if isContainerSelected(container1) then
		table.insert(Containers, container1)
	end
end
local FeatureOpens = {}

for _, featureOpen1 in LayoutCasesModule.featureOpens do
	local Route = featureOpen1.route
	
	if v1 == nil or v1[Route] == true then
		table.insert(FeatureOpens, featureOpen1)
	end
end
local Frozen = table.freeze({
	initial = LayoutCasesModule.initial,
	cases = Cases,
	featureOpens = FeatureOpens,
	containers = Containers,
	shellMotion = LayoutCasesModule.shellMotion,
	storyTies = LayoutCasesModule.storyTies,
	foundationVersion = LayoutCasesModule.foundationVersion
})

if v1 ~= nil then
	print(`LayoutStability: scoped to routes {LAYOUTROUTES}: {#Cases} of {#LayoutCasesModule.cases} cases`)
end
return table.freeze({
	layoutCases = Frozen,
	isSelected = isSelected,
	isCaseSelected = isCaseSelected,
	isInitialSelected = isInitialSelected,
	isInitialSelectedFor = isInitialSelectedFor,
	isCoveredSelected = isCoveredSelected,
	isPushSelected = isPushSelected
})