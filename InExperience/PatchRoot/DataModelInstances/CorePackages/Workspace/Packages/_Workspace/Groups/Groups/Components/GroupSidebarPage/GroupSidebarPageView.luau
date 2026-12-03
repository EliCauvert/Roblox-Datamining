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
local GroupPageContentLoadingModule = if FFlagEnableGroupHeader then require(Groups.Components.GroupPageFrame.GroupPageContentLoading) else nil
local GroupPageFrameContextModule = if FFlagEnableGroupHeader then require(Groups.Contexts.GroupPageFrameContext) else nil
local GroupPageFrameSelectionScrollModule = if FFlagEnableGroupHeader then require(Groups.Components.GroupPageFrame.GroupPageFrameSelectionScroll) else nil
local _ = require(Groups.Common.Types)
local ConstantsModule = require(Groups.Common.constants)
local GroupSidebarSkeletonModule = require(script.Parent.GroupSidebarSkeleton)
local GroupSidebarHeaderBarModule = require(script.Parent.GroupSidebarHeaderBar)

local function pageEntry(View, p1, UseSignalStateResult, Element, UseContextResult)
	-- upvalues: ReactModule (copy), SduiSharedUtilitiesModule (copy), AppPage (copy), FFlagSduiPageEntryUseSharedHooks (copy), FFlagEnableGroupHeader (copy), ConstantsModule (copy)
	local IsGroupSidebar = p1 == "groupSidebar"
	
	return ReactModule.createElement(SduiSharedUtilitiesModule.SduiPageEntryPoint, {
		includeNavigationHeaderBar = false,
		disableRootPadding = true,
		appPage = AppPage.Groups,
		routeName = View.routeName,
		configKey = View.configKey,
		identifier = if UseSignalStateResult == nil or FFlagSduiPageEntryUseSharedHooks then UseSignalStateResult else `{View.configKey}_{UseSignalStateResult}`,
		pageTimer = if IsGroupSidebar then View.pageTimer else nil,
		refresh = if FFlagEnableGroupHeader and UseContextResult then function()
			-- upvalues: View (copy), UseContextResult (copy)
			View.refresh()
			UseContextResult.retryFailedHeader()
		end else View.refresh,
		contentTag = if FFlagEnableGroupHeader and UseContextResult and not IsGroupSidebar then ConstantsModule.OVERVIEW_UNDER_HEADER_CONTENT_TAG else nil,
		loadingSlot = Element,
		scrollingFrameRef = if FFlagEnableGroupHeader and UseContextResult then UseContextResult.scrollingFrameRef else nil,
		clipsDescendantsOverride = (not FFlagEnableGroupHeader or not UseContextResult) and nil
	})
end

local function EmbeddedOverview(p1)
	-- upvalues: ReactModule (copy), GroupPageFrameContextModule (copy), pageEntry (copy), GroupPageContentLoadingModule (copy), GroupPageFrameSelectionScrollModule (copy)
	local UseContextResult = ReactModule.useContext(GroupPageFrameContextModule)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Page = pageEntry(p1.view, "overviewPane", "overviewPane", ReactModule.createElement(GroupPageContentLoadingModule), UseContextResult),
		SelectionScroll = if UseContextResult then ReactModule.createElement(GroupPageFrameSelectionScrollModule, {
			identifier = "overviewPane",
			configKey = p1.view.configKey,
			scrollingFrameRef = UseContextResult.scrollingFrameRef
		}) else nil
	})
end

local function communityPage(View, GroupId)
	-- upvalues: ReactModule (copy), GroupPageFrameModule (copy), ConstantsModule (copy), EmbeddedOverview (copy), GroupOverviewPaneModule (copy)
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		[GroupId] = ReactModule.createElement(GroupPageFrameModule, {
			groupId = GroupId,
			locationTab = ConstantsModule.OVERVIEW_LOCATION_TAB,
			enterFrom = View.enterFrom
		}, {
			Content = if View.isOverviewEmbedded then ReactModule.createElement(EmbeddedOverview, { view = View }) else ReactModule.createElement(GroupOverviewPaneModule, { source = "communitySidebar", groupId = GroupId })
		})
	})
end

return ReactModule.memo(function(View)
	-- upvalues: FoundationModule (copy), ReactModule (copy), SignalsModule (copy), GetSidebarEntryIdentifierModule (copy), SignalsReactModule (copy), GroupSidebarHeaderBarModule (copy), pageEntry (copy), GroupSidebarSkeletonModule (copy), FFlagEnableGroupHeader (copy), communityPage (copy), GroupOverviewPaneModule (copy), AppBloxModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local ShowOverview = View.showOverview
	local SelectedId = View.selectedId
	local Element = ReactModule.createElement(FoundationModule.View, {
		testId = "GroupSidebarPage.Sidebar",
		LayoutOrder = 1,
		tag = "col bg-surface-0",
		Size = if ShowOverview then UDim2.new(0, View.sidebarWidth, 1, 0) else UDim2.fromScale(1, 1)
	}, {
		Header = ReactModule.createElement(GroupSidebarHeaderBarModule, {
			LayoutOrder = 1,
			title = View.title,
			createLabel = View.createLabel,
			canCreate = View.canCreate,
			onBack = View.onClose,
			onCreate = View.onCreate,
			isCompactTouch = View.isCompactTouch
		}),
		Content = ReactModule.createElement(FoundationModule.View, { tag = "fill size-full-0", LayoutOrder = 2 }, {
			Entry = pageEntry(View, "groupSidebar", SignalsReactModule.useSignalState((ReactModule.useMemo(function()
				-- upvalues: SignalsModule (upval), GetSidebarEntryIdentifierModule (upval), View (copy)
				return SignalsModule.createComputed(function(p1)
					-- upvalues: GetSidebarEntryIdentifierModule (upval), View (upval)
					return GetSidebarEntryIdentifierModule(View.configKey, p1)
				end)
			end, { View.configKey }))), ReactModule.createElement(GroupSidebarSkeletonModule))
		})
	})
	local Element1 = if ShowOverview then ReactModule.createElement(FoundationModule.View, {
		LayoutOrder = 3,
		tag = "fill size-0-full clip",
		testId = "GroupSidebarPage.Overview"
	}, {
		Content = if SelectedId and SelectedId ~= "" then if FFlagEnableGroupHeader then communityPage(View, SelectedId) elseif View.isOverviewEmbedded then pageEntry(View, "overviewPane", "overviewPane") else ReactModule.createElement(GroupOverviewPaneModule, { source = "communitySidebar", groupId = SelectedId }) else nil
	}) else nil
	
	return ReactModule.createElement(AppBloxModule.FullscreenPageWithSafeArea, {
		includeStatusBar = true,
		BackgroundColor3 = UseTokensResult.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = UseTokensResult.Color.Surface.Surface_0.Transparency
	}, {
		Layout = ReactModule.createElement(FoundationModule.View, { tag = "size-full", testId = "GroupSidebarPage" }, {
			Content = if ShowOverview then ReactModule.createElement(FoundationModule.View, { tag = "row size-full" }, {
				Sidebar = Element,
				Divider = ReactModule.createElement(FoundationModule.Divider, {
					LayoutOrder = 2,
					testId = "GroupSidebarPage.Divider",
					orientation = FoundationModule.Enums.Orientation.Vertical
				}),
				Overview = Element1
			}) else Element
		})
	})
end)