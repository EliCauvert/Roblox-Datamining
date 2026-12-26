-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local AppBloxModule = require(Parent.AppBlox)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local FFlagSduiPageEntryUseSharedHooks = require(Parent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local GetSidebarEntryIdentifierModule = require(Groups.Common.getSidebarEntryIdentifier)
local GroupOverviewPaneModule = require(Groups.Components.GroupOverviewPane)
local GroupPageFrameModule = if FFlagEnableGroupHeader then require(Groups.Components.GroupPageFrame) else nil
local ConstantsModule = require(Groups.Common.constants)
local GroupSidebarSkeletonModule = require(script.Parent.GroupSidebarSkeleton)
local GroupSidebarHeaderBarModule = require(script.Parent.GroupSidebarHeaderBar)

local function sidebarEntry(p1, UseSignalStateResult, LoadingSlot)
	-- upvalues: ReactModule (copy), SduiSharedUtilitiesModule (copy), AppPage (copy), FFlagSduiPageEntryUseSharedHooks (copy)
	return ReactModule.createElement(SduiSharedUtilitiesModule.SduiPageEntryPoint, {
		includeNavigationHeaderBar = false,
		disableRootPadding = true,
		appPage = AppPage.Groups,
		routeName = p1.routeName,
		configKey = p1.configKey,
		identifier = if UseSignalStateResult == nil or FFlagSduiPageEntryUseSharedHooks then UseSignalStateResult else `{p1.configKey}_{UseSignalStateResult}`,
		pageTimer = p1.pageTimer,
		refresh = p1.refresh,
		loadingSlot = LoadingSlot
	})
end

local function communityPage(p1, GroupId)
	-- upvalues: ReactModule (copy), GroupPageFrameModule (copy), ConstantsModule (copy), GroupOverviewPaneModule (copy)
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		[GroupId] = ReactModule.createElement(GroupPageFrameModule, {
			groupId = GroupId,
			locationTab = ConstantsModule.OVERVIEW_LOCATION_TAB,
			enterFrom = p1.enterFrom
		}, {
			Content = ReactModule.createElement(GroupOverviewPaneModule, { source = "communitySidebar", groupId = GroupId })
		})
	})
end

return ReactModule.memo(function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), SignalsModule (copy), GetSidebarEntryIdentifierModule (copy), SignalsReactModule (copy), GroupSidebarHeaderBarModule (copy), sidebarEntry (copy), GroupSidebarSkeletonModule (copy), FFlagEnableGroupHeader (copy), communityPage (copy), GroupOverviewPaneModule (copy), AppBloxModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local ShowOverview = p1.showOverview
	local SelectedId = p1.selectedId
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetSidebarEntryIdentifierModule (upval), p1 (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: GetSidebarEntryIdentifierModule (upval), p1 (upval)
			return GetSidebarEntryIdentifierModule(p1.configKey, p2)
		end)
	end, { p1.configKey })))
	local Element = ReactModule.createElement(FoundationModule.View, {
		testId = "GroupSidebarPage.Sidebar",
		LayoutOrder = 1,
		tag = "col bg-surface-0",
		Size = if ShowOverview then UDim2.new(0, p1.sidebarWidth, 1, 0) else UDim2.fromScale(1, 1)
	}, {
		Header = ReactModule.createElement(GroupSidebarHeaderBarModule, {
			LayoutOrder = 1,
			title = p1.title,
			createLabel = p1.createLabel,
			canCreate = p1.canCreate,
			onBack = p1.onClose,
			onCreate = p1.onCreate,
			isCompactTouch = p1.isCompactTouch
		}),
		Content = ReactModule.createElement(FoundationModule.View, { tag = "fill size-full-0", LayoutOrder = 2 }, {
			Entry = sidebarEntry(p1, UseSignalStateResult, ReactModule.createElement(GroupSidebarSkeletonModule))
		})
	})
	local Element1 = if ShowOverview then ReactModule.createElement(FoundationModule.View, {
		LayoutOrder = 3,
		tag = "fill size-0-full clip",
		testId = "GroupSidebarPage.Overview"
	}, {
		Content = if SelectedId and SelectedId ~= "" then if FFlagEnableGroupHeader then communityPage(p1, SelectedId) else ReactModule.createElement(GroupOverviewPaneModule, { source = "communitySidebar", groupId = SelectedId }) else nil
	}) else nil
	local Element2 = if ShowOverview then ReactModule.createElement(FoundationModule.View, { tag = "row size-full" }, {
		Sidebar = Element,
		Divider = ReactModule.createElement(FoundationModule.Divider, {
			LayoutOrder = 2,
			testId = "GroupSidebarPage.Divider",
			orientation = FoundationModule.Enums.Orientation.Vertical
		}),
		Overview = Element1
	}) else Element
	
	return ReactModule.createElement(AppBloxModule.FullscreenPageWithSafeArea, {
		includeStatusBar = true,
		BackgroundColor3 = UseTokensResult.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = UseTokensResult.Color.Surface.Surface_0.Transparency
	}, {
		Layout = ReactModule.createElement(FoundationModule.View, { tag = "size-full", testId = "GroupSidebarPage" }, { Content = Element2 })
	})
end)