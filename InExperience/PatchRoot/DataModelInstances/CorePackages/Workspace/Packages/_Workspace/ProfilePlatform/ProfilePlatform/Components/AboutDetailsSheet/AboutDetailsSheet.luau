-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local PeekViewModule = require(Parent.PeekView)
local RoactUtilsModule = require(Parent.RoactUtils)
local NavigationRoduxModule = require(Parent.NavigationRodux)
local FoundationModule = require(Parent.Foundation)
local InputUiModule = require(Parent.InputUi)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local _ = require(Parent.ReactFocusNavigation)
local UseNavigationPropsFunction = require(Parent.RobloxAppNavigation).useNavigationProps
local SharedFlagsModule = require(Parent.SharedFlags)
local UseProfileFormFactorModule = require(ProfilePlatform.Hooks.useProfileFormFactor)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local UseProfileCardWidthModule = require(ProfilePlatform.Hooks.useProfileCardWidth)
local UseProfileCardWidthFunction = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local NavigateBackFunction = NavigationRoduxModule.Thunks.NavigateBack
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local UseTopBarHeightFunction = RobloxAppHooksModule.useTopBarHeight
local GetSafeAreaSizeFunction = InputUiModule.getSafeAreaSize
local PeekViewWithTopBar = PeekViewModule.PeekViewWithTopBar
local PeekViewState = PeekViewModule.PeekViewState
local FFlagProfilePlatformNewProfileHeader = SharedFlagsModule.FFlagProfilePlatformNewProfileHeader
local FFlagSwitchProfileWidthHookToSocialCommon = SharedFlagsModule.FFlagSwitchProfileWidthHookToSocialCommon
local FFlagSignalsNavP3Dispatch = SharedFlagsModule.FFlagSignalsNavP3Dispatch
local FFlagProfileAboutDetailsUseSheet = SharedFlagsModule.FFlagProfileAboutDetailsUseSheet
local FFlagEnableSplitPane = SharedFlagsModule.FFlagEnableSplitPane
local FFlagEnableGroupHeader = SharedFlagsModule.FFlagEnableGroupHeader
local FFlagTrustedFriendStarEnabled = SharedFlagsModule.FFlagTrustedFriendStarEnabled
local SplitPaneStore = if FFlagEnableSplitPane then require(Parent.SplitPane).SplitPaneStore else nil
local UseSignalState = if FFlagEnableSplitPane then require(Parent.SignalsReact).useSignalState else nil
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local IconButton = FoundationModule.IconButton
local View = FoundationModule.View
local Text = FoundationModule.Text
local Sheet = FoundationModule.Sheet
local OverlayProvider = FoundationModule.OverlayProvider
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}
local SnapPoints = { 0.55, 1 }
local Config = {
	position = UDim2.fromScale(0, 0),
	size = UDim2.fromScale(1, 1),
	anchorPoint = Vector2.new(0, 0)
}

local function AboutDetailsSheetLegacy(_)
	-- upvalues: UseTopBarHeightFunction (copy), UseDispatchFunction (copy), UseProfileFormFactorModule (copy), EnumsModule (copy), FFlagEnableSplitPane (copy), UseSignalState (copy), SplitPaneStore (copy), UseScreenSizeFunction (copy), UseSelectorFunction (copy), GetSafeAreaSizeFunction (copy), FFlagProfilePlatformNewProfileHeader (copy), FFlagSwitchProfileWidthHookToSocialCommon (copy), UseProfileCardWidthFunction (copy), UseProfileCardWidthModule (copy), ConstantsModule (copy), ReactModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateBackFunction (copy), PeekViewState (copy), UseNavigationPropsFunction (copy), Config (copy), View (copy), PeekViewWithTopBar (copy), IconButton (copy)
	local UseTopBarHeightResult = UseTopBarHeightFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseProfileFormFactorModuleResult = UseProfileFormFactorModule()
	local IsFormFactorMatch = UseProfileFormFactorModuleResult.formFactor == EnumsModule.ProfileFormFactor.Wide
	local UseSignalStateResult = if FFlagEnableSplitPane then UseSignalState(SplitPaneStore.getStore().getIsSplitEnabled) else false
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseSelectorResult = UseSelectorFunction(function(p1)
		return p1.GlobalGuiInset
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		return p1.TopBar.statusBarHeight
	end)
	local SafeAreaSize = GetSafeAreaSizeFunction(UseScreenSizeResult, UseSelectorResult)
	local XScale = (if FFlagProfilePlatformNewProfileHeader then if FFlagSwitchProfileWidthHookToSocialCommon then UseProfileCardWidthFunction() else UseProfileCardWidthModule(IsFormFactorMatch) else math.min(SafeAreaSize.X.Offset, ConstantsModule.MAXIMUM_CONTAINER_WIDTH)) / SafeAreaSize.X.Offset
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateBackFunction (upval)
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.back(true)
		else
			UseDispatchResult(NavigateBackFunction(true))
		end
	end, { UseDispatchResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy)
		UseResult()
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function(Closed, _, _)
		-- upvalues: PeekViewState (upval), UseResult (copy)
		if Closed == PeekViewState.Closed then
			UseResult()
		end
	end, { UseResult })
	local Sections = UseNavigationPropsFunction(function(_, p1)
		return { sections = p1.sections }
	end).sections or {}
	local Data = {
		position = UDim2.fromScale(1, 0),
		size = UDim2.fromScale(XScale, 1),
		anchorPoint = Vector2.new(1, 0)
	}
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagEnableSplitPane (upval), UseSignalStateResult (copy), Config (upval), IsFormFactorMatch (copy), Data (copy)
		return if FFlagEnableSplitPane and UseSignalStateResult then Config elseif IsFormFactorMatch then Data else Config
	end, {
		UseProfileFormFactorModuleResult.formFactor,
		UseSignalStateResult
	})
	
	return ReactModule.createElement(View, {
		Size = UseMemoResult.size,
		Position = UseMemoResult.position,
		AnchorPoint = UseMemoResult.anchorPoint
	}, {
		AboutDetailsSheet = ReactModule.createElement(PeekViewWithTopBar, {
			briefViewContentHeight = UDim.new(0.55, 0),
			fullViewContentHeight = UDim.new(1, -UseTopBarHeightResult),
			onViewStateChanged = UseResult2,
			topBarHeight = UseTopBarHeightResult,
			topBarSlot = ReactModule.createElement(View, {
				tag = "bg-surface-100",
				Active = true,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(0, 0, 0, UseTopBarHeightResult)
			}, {
				LeftNavigationButton = ReactModule.createElement(IconButton, {
					BackgroundTransparency = 1,
					icon = "icons/navigation/close",
					Position = UDim2.new(0, 15, 0, UseSelectorResult1),
					onActivated = UseResult1
				})
			}),
			contentSlot = ReactModule.createElement(View, {
				tag = "auto-y align-x-center col padding-bottom-large",
				Size = UDim2.new(1, 0, 1, -UseTopBarHeightResult)
			}, {
				Contents = ReactModule.createElement(View, {
					tag = "align-x-center col padding-x-xlarge gap-xlarge padding-top-large padding-bottom-large",
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}, {
					ContentSections = ReactModule.createElement(ReactModule.Fragment, {}, Sections)
				})
			})
		})
	})
end

local function AboutDetailsSheetFoundation(_)
	-- upvalues: UseDispatchFunction (copy), FFlagEnableSplitPane (copy), UseSignalState (copy), SplitPaneStore (copy), ReactModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateBackFunction (copy), FFlagEnableGroupHeader (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), Map (copy), UseNavigationPropsFunction (copy), UseLocalizationFunction (copy), TextKeysModule (copy), View (copy), OverlayProvider (copy), FFlagTrustedFriendStarEnabled (copy), Sheet (copy), SnapPoints (copy), Text (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseSignalStateResult = if FFlagEnableSplitPane then UseSignalState(SplitPaneStore.getStore().getIsSplitEnabled) else false
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateBackFunction (upval)
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.back(true)
		else
			UseDispatchResult(NavigateBackFunction(true))
		end
	end, { UseDispatchResult })
	local UseMemoResult = if FFlagEnableGroupHeader then ReactModule.useMemo(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), UseResult (copy)
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p1)
					-- upvalues: UseResult (upval)
					UseResult()
					p1:cancel()
				end)
			}
		}
	end, { UseResult }) else nil
	local UseFocusRootResult = if FFlagEnableGroupHeader then UseFocusRootFunction({
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = Map,
		eventHandlers = UseMemoResult
	}) else nil
	local UseNavigationPropsResult = UseNavigationPropsFunction(function(_, p1)
		-- upvalues: FFlagEnableGroupHeader (upval)
		return {
			sections = p1.sections,
			profileName = p1.profileName,
			coversScreen = if FFlagEnableGroupHeader then p1.coversScreen else nil
		}
	end)
	local Sections = UseNavigationPropsResult.sections or {}
	local ProfileName = UseNavigationPropsResult.profileName
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseLocalizationResult = UseLocalizationFunction({
		about = TextKeysModule.About,
		aboutHeading = {
			TextKeysModule.AboutDetailsHeading,
			name = ProfileName or ""
		}
	})
	local Gui = UseStateResult
	local HasUseStateResult = UseStateResult ~= nil
	
	if FFlagEnableSplitPane and UseSignalStateResult or FFlagEnableGroupHeader and UseNavigationPropsResult.coversScreen == true then
		Gui = nil
		HasUseStateResult = true
	end
	return ReactModule.createElement(View, { ref = UseStateResult2, Size = UDim2.fromScale(1, 1) }, {
		Overlay = HasUseStateResult and ReactModule.createElement(OverlayProvider, {
			gui = Gui,
			DisplayOrder = if FFlagTrustedFriendStarEnabled and Gui == nil then 2147483646 else nil
		}, {
			AboutSheet = ReactModule.createElement(Sheet.Root, {
				isOpen = true,
				preferCenterSheet = true,
				defaultSnapPointIndex = 1,
				ref = if FFlagEnableGroupHeader and UseNavigationPropsResult.coversScreen == true then UseFocusRootResult else nil,
				onClose = UseResult,
				snapPoints = SnapPoints
			}, {
				Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = true }, {
					HeaderContent = ReactModule.createElement(Text, {
						LayoutOrder = 1,
						tag = "size-full-0 auto-y text-heading-small text-align-x-left",
						Text = if ProfileName then UseLocalizationResult.aboutHeading else UseLocalizationResult.about
					})
				}),
				Content = ReactModule.createElement(Sheet.Content, nil, {
					Contents = ReactModule.createElement(View, {
						tag = "col align-x-center gap-xlarge padding-bottom-large",
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y
					}, {
						ContentSections = ReactModule.createElement(ReactModule.Fragment, {}, Sections)
					})
				})
			})
		}) or nil
	})
end

return function(p1)
	-- upvalues: FFlagProfileAboutDetailsUseSheet (copy), AboutDetailsSheetFoundation (copy), AboutDetailsSheetLegacy (copy)
	if FFlagProfileAboutDetailsUseSheet then
		return AboutDetailsSheetFoundation(p1)
	else
		return AboutDetailsSheetLegacy(p1)
	end
end