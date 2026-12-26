-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local RobloxAppEnumsModule = require(Parent1.RobloxAppEnums)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local FoundationModule = require(Parent1.Foundation)
local PeopleServiceModule = require(Parent1.PeopleService)
local SwitchServerModule = require(Parent1.SwitchServer)
local UseDeviceOrientationFunction = RobloxAppHooksModule.useDeviceOrientation
local UseGetPeopleServiceModule = require(Parent.Hooks.useGetPeopleService)
local UseScrollingFrameStoreModule = require(Parent.Hooks.useScrollingFrameStore)
local UsePeopleWindowWidthModule = require(Parent.Hooks.usePeopleWindowWidth)
local View = FoundationModule.View
local PeopleListModule = require(Parent.Components.PeopleList)
local PeopleCardsModule = require(Parent.Components.PeopleCards)
local CoreButtonRowModule = require(Parent.Components.CoreButtonRow)
local MenuButtonsWrapperModule = require(Parent.Components.MenuButtonsWrapper)
local TitleBarModule = require(Parent.Components.TitleBar)
local ConstantsModule = require(Parent.Constants)
local IsPeoplePageCompactModule = require(Parent.Utils.isPeoplePageCompact)
local PeoplePageLayoutContextModule = require(Parent.PeoplePageLayoutContext)
local GameSettings = UserSettings().GameSettings
local SwitchServerConfirmation = SwitchServerModule.SwitchServerConfirmation
local SwitchServerTelemetry = SwitchServerModule.SwitchServerTelemetry
local SharedFlagsModule = require(Parent1.SharedFlags)
local IsSideSheetEnabledModule = require(Parent1.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagShowSwitchServerButton = SharedFlagsModule.FFlagShowSwitchServerButton
local FFlagPeopleTabSkipSwitchServerInSideSheetModule = require(Parent.Flags.FFlagPeopleTabSkipSwitchServerInSideSheet)
local FFlagSideSheetOpenPeoplePage = SharedFlagsModule.FFlagSideSheetOpenPeoplePage
local FFlagPeopleListButtonOverflowModule = require(Parent.Flags.FFlagPeopleListButtonOverflow)
local GetFFlagAddPeoplePageCardLayoutFunction = PeopleServiceModule.getService("Flags").GetFFlagAddPeoplePageCardLayout
local IsSideSheetEnabledModule1 = FFlagPeopleTabSkipSwitchServerInSideSheetModule and IsSideSheetEnabledModule

return function(p1)
	-- upvalues: GetFFlagAddPeoplePageCardLayoutFunction (copy), UseGetPeopleServiceModule (copy), ReactModule (copy), PeopleServiceModule (copy), UseDeviceOrientationFunction (copy), RobloxAppEnumsModule (copy), FFlagPeopleListButtonOverflowModule (copy), UsePeopleWindowWidthModule (copy), IsPeoplePageCompactModule (copy), GameSettings (copy), UseScrollingFrameStoreModule (copy), PeopleCardsModule (copy), FFlagSideSheetOpenPeoplePage (copy), PeopleListModule (copy), FFlagShowSwitchServerButton (copy), IsSideSheetEnabledModule1 (copy), View (copy), IsSideSheetEnabledModule (copy), MenuButtonsWrapperModule (copy), CoreButtonRowModule (copy), ConstantsModule (copy), SwitchServerTelemetry (copy), TitleBarModule (copy), SwitchServerConfirmation (copy), PeoplePageLayoutContextModule (copy)
	local PeopleAnalyticsManager = if GetFFlagAddPeoplePageCardLayoutFunction() then UseGetPeopleServiceModule("PeopleAnalyticsManager") else nil
	local PeopleBlockingModalManager = nil
	PeopleBlockingModalManager = if GetFFlagAddPeoplePageCardLayoutFunction() then UseGetPeopleServiceModule("PeopleBlockingModalManager") else ReactModule.useMemo(function()
		-- upvalues: PeopleServiceModule (upval)
		return PeopleServiceModule.getService("PeopleBlockingModalManager")
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PeopleBlockingModalManager (ref), p1 (copy)
		return PeopleBlockingModalManager.getModalManager(p1.blockingModalScreen, p1.blockingFlags)
	end, {
		PeopleBlockingModalManager,
		p1.blockingModalScreen,
		p1.blockingFlags
	})
	local IsUseDeviceOrientationResultMatch = UseDeviceOrientationFunction() == RobloxAppEnumsModule.DeviceOrientationMode.Portrait
	local v1 = nil
	local IsCompact = false
	
	if FFlagPeopleListButtonOverflowModule then
		local UsePeopleWindowWidthModuleResult, UsePeopleWindowWidthModuleResult2 = UsePeopleWindowWidthModule()
		v1 = UsePeopleWindowWidthModuleResult2
		IsCompact = IsPeoplePageCompactModule(UsePeopleWindowWidthModuleResult)
	end
	local UseMemoResult1 = if FFlagPeopleListButtonOverflowModule then ReactModule.useMemo(function()
		-- upvalues: IsCompact (ref)
		return { isCompact = IsCompact }
	end, { IsCompact }) else nil
	local Layout = nil
	local Callback = nil
	
	if GetFFlagAddPeoplePageCardLayoutFunction() then
		Layout, Callback = ReactModule.useState(GameSettings.PeoplePageLayout)
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseScrollingFrameStoreModuleResult = UseScrollingFrameStoreModule(p1.scrollingFrame)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseScrollingFrameStoreModuleResult (copy)
		UseScrollingFrameStoreModuleResult.setCanvasPositionYOffset(-Frame.AbsoluteSize.Y)
	end, { UseScrollingFrameStoreModuleResult })
	local UseResult1 = if GetFFlagAddPeoplePageCardLayoutFunction() then ReactModule.useCallback(function(p2)
		-- upvalues: PeopleAnalyticsManager (copy), Callback (ref)
		PeopleAnalyticsManager:trackPeoplePageLayoutChanged(p2)
		Callback(p2)
	end, {}) else nil
	local Element = if Layout == Enum.PeoplePageLayout.Card then ReactModule.createElement(PeopleCardsModule, {
		LayoutOrder = 3,
		getUniversesExposedTo = p1.getUniversesExposedTo,
		addUniverseToExposureList = p1.addUniverseToExposureList,
		minimumCardWidth = if FFlagSideSheetOpenPeoplePage then p1.minimumCardWidth else nil,
		scrollingFrameStore = if p1.scrollingFrame then UseScrollingFrameStoreModuleResult else nil
	}) else ReactModule.createElement(PeopleListModule, {
		LayoutOrder = 3,
		scrollingFrameStore = if p1.scrollingFrame then UseScrollingFrameStoreModuleResult else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local v2 = nil
	local Callback1 = nil
	
	if FFlagShowSwitchServerButton and not IsSideSheetEnabledModule1 then
		v2, Callback1 = ReactModule.useState(false)
	end
	local Element1 = ReactModule.createElement(View, {
		testId = "mainView",
		tag = {
			["size-full col padding-bottom-small"] = true,
			["padding-x-medium"] = not IsUseDeviceOrientationResultMatch
		},
		ref = if FFlagPeopleListButtonOverflowModule then v1 else nil
	}, {
		PeopleHeader = ReactModule.createElement(View, {
			tag = "size-full-0 auto-y col gap-large padding-bottom-large",
			LayoutOrder = 1,
			onAbsoluteSizeChanged = UseResult
		}, {
			MenuButtonsWrapper = if IsSideSheetEnabledModule then nil else ReactModule.createElement(MenuButtonsWrapperModule),
			CoreButtonRow = ReactModule.createElement(CoreButtonRowModule, {
				chromeEnabled = p1.chromeEnabled,
				LayoutOrder = if GetFFlagAddPeoplePageCardLayoutFunction() then 1 else nil,
				buttonActivatedTable = if FFlagShowSwitchServerButton and not IsSideSheetEnabledModule1 then {
					[ConstantsModule.PEOPLEPAGE.BUTTON_ACTIVATED_TABLE_KEYS.SWITCH_SERVER] = function()
						-- upvalues: SwitchServerTelemetry (upval), Callback1 (ref)
						SwitchServerTelemetry.sendSwitchServerButtonActions({ event_type = "click" })
						Callback1(true)
					end
				} else nil
			}),
			TitleBar = if GetFFlagAddPeoplePageCardLayoutFunction() then ReactModule.createElement(TitleBarModule, { LayoutOrder = 2, layout = Layout, setLayout = UseResult1 }) else nil
		}),
		People = if UseStateResult then if GetFFlagAddPeoplePageCardLayoutFunction() then Element else ReactModule.createElement(PeopleListModule, {
			scrollingFrameStore = if p1.scrollingFrame then UseScrollingFrameStoreModuleResult else nil
		}) else nil,
		BlockingModalManager = ReactModule.createElement(UseMemoResult),
		SwitchServerConfirmation = if FFlagShowSwitchServerButton and (not IsSideSheetEnabledModule1 and v2) then ReactModule.createElement(SwitchServerConfirmation, { setSwitchServerConfirmationOpen = Callback1 }) else nil
	})
	
	if FFlagPeopleListButtonOverflowModule then
		return ReactModule.createElement(PeoplePageLayoutContextModule.Provider, { value = UseMemoResult1 }, { Page = Element1 })
	else
		return Element1
	end
end