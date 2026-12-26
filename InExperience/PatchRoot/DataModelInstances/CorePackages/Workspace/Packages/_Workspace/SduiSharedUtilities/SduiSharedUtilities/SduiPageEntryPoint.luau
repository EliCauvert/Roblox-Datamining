-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.7ms ]]

local CoreGui = game:GetService("CoreGui")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactRobloxModule = require(Parent.ReactRoblox)
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Loading = FoundationModule.Loading
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateBackFunction = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local UseCloseWithBackButtonFunction = require(Parent.AppBlox).useCloseWithBackButton
local SignalsReactModule = require(Parent.SignalsReact)
local GetSduiComponentWrapperFunction = require(Parent.SduiCoreSystem).getSduiComponentWrapper
local CompositionTags = require(Parent.AppComposition).CompositionTags
local GetSduiApiStoreModule = require(SduiSharedUtilities.getSduiApiStore)
local _ = require(SduiSharedUtilities.SduiLoadTimer)
local SduiPageNavigationHeaderModule = require(SduiSharedUtilities.SduiPageNavigationHeader)
local UseCreateClientBindingSduiContextModule = require(SduiSharedUtilities.useCreateClientBindingSduiContext)
local NavButtonType = require(SduiSharedUtilities.SduiIntegrationTypes).NavButtonType
local SduiPageErrorStateModule = require(SduiSharedUtilities.SduiPageErrorState)
local UsePageEntrySnackbarModule = require(SduiSharedUtilities.usePageEntrySnackbar)
local UseComponentLifecycleTimingModule = require(SduiSharedUtilities.hooks.useComponentLifecycleTiming)
local UseLocalAnalyticsDataModule = require(SduiSharedUtilities.hooks.useLocalAnalyticsData)
local UseStatefulRefModule = require(SduiSharedUtilities.hooks.useStatefulRef)
local UseComponentConfigModule = require(SduiSharedUtilities.hooks.useComponentConfig)
local UseUiStatusModule = require(SduiSharedUtilities.hooks.useUiStatus)
local UseDataUpdatedTimestampModule = require(SduiSharedUtilities.hooks.useDataUpdatedTimestamp)
local UiStatus = require(SduiSharedUtilities.SduiIntegrationTypes).UiStatus
local SnackbarDeprecated = FoundationModule.Snackbar_DEPRECATED
local FFlagLuaAppSduiPageEntryPointSnackbar = require(Parent.SharedFlags).FFlagLuaAppSduiPageEntryPointSnackbar
local FFlagSduiPageEntrySnackbarStyleLink = require(Parent.SharedFlags).FFlagSduiPageEntrySnackbarStyleLink
local FFlagSduiPageEntryUseSharedHooks = require(Parent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport
local FFlagSduiVerticalFeedScrollTelemetry = require(Parent.SharedFlags).FFlagSduiVerticalFeedScrollTelemetry
local FFlagSduiImageShare = require(Parent.SharedFlags).FFlagSduiImageShare
local PageEntryImageShareModule = require(SduiSharedUtilities.ImageShare.PageEntryImageShare)

local function SduiPageEntryPoint(p1, p2)
	-- upvalues: UseTokensFunction (copy), UseDispatchFunction (copy), FFlagSduiPageEntryUseSharedHooks (copy), UseComponentConfigModule (copy), ReactModule (copy), GetSduiApiStoreModule (copy), SignalsReactModule (copy), UseUiStatusModule (copy), UiStatus (copy), UseComponentLifecycleTimingModule (copy), UseLocalAnalyticsDataModule (copy), UseStatefulRefModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateBackFunction (copy), ReactFocusNavigationModule (copy), UseCloseWithBackButtonFunction (copy), FFlagLuaAppSduiPageEntryPointSnackbar (copy), UsePageEntrySnackbarModule (copy), FFlagSduiPageEntrySnackbarStyleLink (copy), FoundationModule (copy), UseDataUpdatedTimestampModule (copy), UseCreateClientBindingSduiContextModule (copy), GetSduiComponentWrapperFunction (copy), FFlagLuaAppMediaGalleryGamepadSupport (copy), FFlagSduiVerticalFeedScrollTelemetry (copy), SduiPageNavigationHeaderModule (copy), CompositionTags (copy), NavButtonType (copy), Loading (copy), SduiPageErrorStateModule (copy), FFlagSduiImageShare (copy), PageEntryImageShareModule (copy), ReactRobloxModule (copy), SnackbarDeprecated (copy), CoreGui (copy)
	local AppPage = p1.appPage
	local ConfigKey = p1.configKey or AppPage
	local SduiPageEntryPointName: string = `SduiPageEntryPoint-{ConfigKey}`
	local PageTimer = p1.pageTimer
	local UseTokensResult = UseTokensFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseComponentConfigModuleResult = nil
	UseComponentConfigModuleResult = if FFlagSduiPageEntryUseSharedHooks then UseComponentConfigModule(ConfigKey, p1.identifier) else SignalsReactModule.useSignalState((ReactModule.useCallback(function(p3)
		-- upvalues: GetSduiApiStoreModule (upval), ConfigKey (copy), p1 (copy)
		return GetSduiApiStoreModule().getRootConfig(ConfigKey, p3, p1.identifier)
	end, { ConfigKey, p1.identifier })))
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useCallback(function(p3)
		-- upvalues: GetSduiApiStoreModule (upval), ConfigKey (copy)
		return GetSduiApiStoreModule().getTitle(ConfigKey, p3)
	end, { ConfigKey }))) or p1.pageTitle
	local UseUiStatusModuleResult = UseUiStatusModule(ConfigKey)
	local IsUseUiStatusModuleResultMatch = UseUiStatusModuleResult == UiStatus.Loading
	local IsUseUiStatusModuleResultMatch1 = UseUiStatusModuleResult == UiStatus.Error
	local NoIsUseUiStatusModuleResultMatch1: boolean = p1.resolvedSlot ~= nil and (not IsUseUiStatusModuleResultMatch and not IsUseUiStatusModuleResultMatch1)
	
	if FFlagSduiPageEntryUseSharedHooks then
		UseComponentLifecycleTimingModule(PageTimer, typeof(UseComponentConfigModuleResult) == "table" or NoIsUseUiStatusModuleResultMatch1)
	else
		ReactModule.useEffect(function()
			-- upvalues: PageTimer (copy)
			if PageTimer then
				PageTimer.logComponentMounted()
			end
		end, { PageTimer })
		ReactModule.useEffect(function()
			-- upvalues: PageTimer (copy), UseComponentConfigModuleResult (ref), NoIsUseUiStatusModuleResultMatch1 (copy)
			if PageTimer and (UseComponentConfigModuleResult or NoIsUseUiStatusModuleResultMatch1) then
				PageTimer.logComponentReady()
			end
		end, {
			PageTimer,
			UseComponentConfigModuleResult,
			NoIsUseUiStatusModuleResultMatch1
		})
	end
	local UseLocalAnalyticsDataModuleResult = if FFlagSduiPageEntryUseSharedHooks then UseLocalAnalyticsDataModule(ConfigKey, AppPage, p1.additionalAnalyticsData) else ReactModule.useMemo(function()
		-- upvalues: ConfigKey (copy), AppPage (copy)
		return { configKey = ConfigKey, appPage = AppPage }
	end, { ConfigKey, AppPage })
	local UseStatefulRefModuleResult = nil
	local UseStatefulRefModuleResult2 = nil
	
	if FFlagSduiPageEntryUseSharedHooks then
		UseStatefulRefModuleResult, UseStatefulRefModuleResult2 = UseStatefulRefModule(p2)
	else
		UseStatefulRefModuleResult, UseStatefulRefModuleResult2 = ReactModule.useState(nil)
		ReactModule.useRef(UseStatefulRefModuleResult).current = UseStatefulRefModuleResult
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateBackFunction (upval)
		if p1.onCloseActivated then
			p1.onCloseActivated()
			
			return
		end
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.back()
		else
			UseDispatchResult(NavigateBackFunction())
		end
	end, { UseDispatchResult, p1.onCloseActivated })
	local _, UseMostRecentOrDefaultFocusBehaviorResult2 = ReactFocusNavigationModule.useMostRecentOrDefaultFocusBehavior(UseStatefulRefModuleResult2)
	local UseCloseWithBackButtonResult = UseCloseWithBackButtonFunction(UseMostRecentOrDefaultFocusBehaviorResult2, UseResult)
	local UsePageEntrySnackbarModuleResult = if FFlagLuaAppSduiPageEntryPointSnackbar then UsePageEntrySnackbarModule(ConfigKey) else nil
	local UseStyleSheetResult = if FFlagSduiPageEntrySnackbarStyleLink then FoundationModule.Hooks.useStyleSheet() else nil
	local UseDataUpdatedTimestampModuleResult = UseDataUpdatedTimestampModule(ConfigKey, p1.identifier)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseCreateClientBindingSduiContextModuleResult = UseCreateClientBindingSduiContextModule(AppPage, UseStateResult, nil, UseDataUpdatedTimestampModuleResult, ConfigKey, nil, p1.routeName, p1.scrollAway, p1.videoPlaybackContext)
	local NoUseStatefulRefModuleResult = UseStatefulRefModuleResult == nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseComponentConfigModuleResult (ref), GetSduiComponentWrapperFunction (upval), ReactModule (upval), SduiPageEntryPointName (copy), UseCreateClientBindingSduiContextModuleResult (copy), UseLocalAnalyticsDataModuleResult (copy), p1 (copy), FFlagLuaAppMediaGalleryGamepadSupport (upval), FFlagSduiVerticalFeedScrollTelemetry (upval)
		if UseComponentConfigModuleResult == nil then
			return nil
		else
			return ReactModule.createElement(GetSduiComponentWrapperFunction(UseComponentConfigModuleResult), {
				debugName = SduiPageEntryPointName,
				componentConfig = UseComponentConfigModuleResult,
				sduiContext = UseCreateClientBindingSduiContextModuleResult,
				localAnalyticsData = UseLocalAnalyticsDataModuleResult,
				extraLocalProps = {
					pageBottomPadding = p1.pageBottomPadding,
					feedTopMargin = p1.feedTopMargin,
					scrollingFrameRef = p1.scrollingFrameRef,
					scrollToSelectionRevealOnly = if FFlagLuaAppMediaGalleryGamepadSupport then p1.scrollToSelectionRevealOnly else nil,
					onScrollDirectionChanged = p1.onScrollDirectionChanged,
					defaultContentTag = p1.contentTag,
					defaultStickyContentTag = p1.stickyContentTag,
					scrollPerformanceIntervalName = if FFlagSduiVerticalFeedScrollTelemetry then p1.scrollPerformanceIntervalName else nil,
					backgroundStyle = p1.feedBackgroundStyle
				}
			})
		end
	end, {
		UseComponentConfigModuleResult, SduiPageEntryPointName,
		UseCreateClientBindingSduiContextModuleResult,
		UseLocalAnalyticsDataModuleResult, p1.contentTag, p1.stickyContentTag,
		p1.pageBottomPadding, p1.feedTopMargin, p1.scrollingFrameRef,
		if FFlagLuaAppMediaGalleryGamepadSupport then p1.scrollToSelectionRevealOnly else nil,
		p1.onScrollDirectionChanged,
		if FFlagSduiVerticalFeedScrollTelemetry then p1.scrollPerformanceIntervalName else nil,
		p1.feedBackgroundStyle
	})
	local HasScrollingFrameRef = p1.scrollingFrameRef ~= nil
	
	return ReactModule.createElement("Frame", {
		[ReactModule.Tag] = p1.layoutTag,
		Size = UDim2.new(1, 0, if HasScrollingFrameRef then 0 else 1, 0),
		AutomaticSize = if HasScrollingFrameRef then Enum.AutomaticSize.Y else nil,
		BorderSizePixel = 0,
		BackgroundTransparency = if p1.backgroundStyle then p1.backgroundStyle.Transparency else 0,
		BackgroundColor3 = if p1.backgroundStyle then p1.backgroundStyle.Color3 else UseTokensResult.Color.Surface.Surface_0.Color3,
		ref = UseCloseWithBackButtonResult,
		ClipsDescendants = p1.clipsDescendantsOverride == nil or p1.clipsDescendantsOverride
	}, {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center
		}),
		PageTopPadding = if p1.pageTopPadding and p1.pageTopPadding > 0 then ReactModule.createElement("UIPadding", { PaddingTop = UDim.new(0, p1.pageTopPadding) }) else nil,
		PageHeader = if NoUseStatefulRefModuleResult then nil elseif p1.includeNavigationHeaderBar then ReactModule.createElement(SduiPageNavigationHeaderModule, {
			layoutOrder = 1,
			title = UseSignalStateResult,
			contentTag = p1.headerContentTag or CompositionTags.ContentRegion.Header,
			renderUtilities = p1.renderUtilities,
			navButtonType = p1.navButtonType or NavButtonType.back,
			closeCallback = UseResult,
			scrollAwayHeader = p1.scrollAway ~= nil
		}) else nil,
		PageBody = if IsUseUiStatusModuleResultMatch then if p1.loadingSlot then p1.loadingSlot else ReactModule.createElement(FoundationModule.View, { Size = UDim2.new(1, 0, 1, 0) }, ReactModule.createElement(Loading, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5)
		})) elseif IsUseUiStatusModuleResultMatch1 then if p1.errorSlot then p1.errorSlot else ReactModule.createElement(SduiPageErrorStateModule, { refresh = p1.refresh }) else ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, if HasScrollingFrameRef then 0 else 1, 0),
			AutomaticSize = if HasScrollingFrameRef then Enum.AutomaticSize.Y else nil,
			ref = UseStateResult2
		}, {
			UIFlexItem = if HasScrollingFrameRef then nil else ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
			Content = if NoUseStatefulRefModuleResult then nil elseif p1.resolvedSlot then p1.resolvedSlot else UseMemoResult
		}),
		PageEntryImageShare = if FFlagSduiImageShare then ReactModule.createElement(PageEntryImageShareModule, { configKey = ConfigKey, appPage = AppPage }) else nil,
		SnackbarPortal = if UsePageEntrySnackbarModuleResult and UsePageEntrySnackbarModuleResult.snackbarConfig then ReactRobloxModule.createPortal({
			SduiSnackbarScreenGui = ReactModule.createElement("ScreenGui", {
				IgnoreGuiInset = true,
				DisplayOrder = p1.snackbarPortalLayoutOrder,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			}, {
				StyleLink = if FFlagSduiPageEntrySnackbarStyleLink then ReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetResult }) else nil,
				Snackbar = ReactModule.createElement(SnackbarDeprecated, {
					title = UsePageEntrySnackbarModuleResult.snackbarConfig.title,
					icon = UsePageEntrySnackbarModuleResult.snackbarConfig.icon,
					Position = UDim2.new(0.5, 0, 1, -UseTokensResult.Padding.XLarge),
					AnchorPoint = Vector2.new(0.5, 1),
					AutomaticSize = Enum.AutomaticSize.XY,
					onClose = UsePageEntrySnackbarModuleResult.onDismiss
				})
			})
		}, CoreGui) else nil
	})
end

if FFlagSduiPageEntryUseSharedHooks then
	return ReactModule.memo(ReactModule.forwardRef(SduiPageEntryPoint))
else
	return ReactModule.memo(SduiPageEntryPoint)
end