-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local _ = require(Parent.Chrome)
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local AnalyticsConstantsModule = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalyticsModule = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local ConstantsModule = require(InExperienceSideSheet.Common.Constants)
local GetSideSheetConfigStoreModule = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local ClosePeoplePageOpenedWithSideSheetModule = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local RegisterInGameMenuPeoplePageActionsModule = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local SideSheetBesideMenuPolicyModule = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)
local ToggleSideSheetModule = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FlagsModule = require(InExperienceSideSheet.Flags)
local FFlagKeepSideSheetOpenBesideMenu = FlagsModule.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = FlagsModule.FFlagSideSheetOpenPeoplePage

local function isIntegrationShownBesideSideSheet(People) --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetSideSheetConfigStoreModule (copy), FFlagSideSheetOpenPeoplePage (copy), ConstantsModule (copy)
	if People == nil then
		return false
	else
		local SideSheetConfigStoreModule = GetSideSheetConfigStoreModule(false)
		
		return SideSheetConfigStoreModule.getWindowShownBesideSideSheet(false) == People or FFlagSideSheetOpenPeoplePage and (People == ConstantsModule.IntegrationIds.People and SideSheetConfigStoreModule.getIsPeoplePageOpen(false))
	end
end

local function activateBesideSideSheet(IntegrationId, SideSheetOpenBehavior, Callback: () -> ())
	-- upvalues: GetSideSheetConfigStoreModule (copy), FFlagSideSheetOpenPeoplePage (copy), ConstantsModule (copy), SideSheetBesideMenuPolicyModule (copy), RegisterInGameMenuPeoplePageActionsModule (copy), isIntegrationShownBesideSideSheet (copy)
	local IsIntegrationShownBesideSideSheet = isIntegrationShownBesideSideSheet(IntegrationId)
	if not IsIntegrationShownBesideSideSheet then
		local SideSheetConfigStoreModule = GetSideSheetConfigStoreModule(false)
		
		if FFlagSideSheetOpenPeoplePage then
			SideSheetConfigStoreModule.setDidSideSheetOpenWithPeoplePage(false)
		end
		RegisterInGameMenuPeoplePageActionsModule.closeWindowShownBesideSideSheet()
		local IsWindowBesideSideSheet = SideSheetBesideMenuPolicyModule.isWindowBesideSideSheet(SideSheetOpenBehavior)
		
		if IsWindowBesideSideSheet then
			SideSheetConfigStoreModule.setWindowShownBesideSideSheet(IntegrationId)
		end
		Callback()
		
		if IsWindowBesideSideSheet then
			RegisterInGameMenuPeoplePageActionsModule.closeMenuShownBesideSideSheet()
		end
	elseif SideSheetBesideMenuPolicyModule.isWindowBesideSideSheet(SideSheetOpenBehavior) then
		RegisterInGameMenuPeoplePageActionsModule.closeWindowShownBesideSideSheet()
	else
		RegisterInGameMenuPeoplePageActionsModule.closeMenuShownBesideSideSheet()
	end
end

local function activateAndCloseSideSheet(Callback: () -> ()) --[[ Line: 91 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagSideSheetOpenPeoplePage (copy), ClosePeoplePageOpenedWithSideSheetModule (copy), ToggleSideSheetModule (copy), SidesheetAnalyticsModule (copy), AnalyticsConstantsModule (copy)
	Callback()
	
	if FFlagSideSheetOpenPeoplePage then
		ClosePeoplePageOpenedWithSideSheetModule()
	end
	ToggleSideSheetModule(false)
	SidesheetAnalyticsModule.logSidesheetClosed(AnalyticsConstantsModule.Source.ItemSelected)
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), FFlagKeepSideSheetOpenBesideMenu (copy), SideSheetBesideMenuPolicyModule (copy), activateBesideSideSheet (copy), FFlagSideSheetOpenPeoplePage (copy), ClosePeoplePageOpenedWithSideSheetModule (copy), ToggleSideSheetModule (copy), SidesheetAnalyticsModule (copy), AnalyticsConstantsModule (copy), View (copy), Text (copy), activateAndCloseSideSheet (copy)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), SideSheetBesideMenuPolicyModule (upval), p1 (copy), activateBesideSideSheet (upval), FFlagSideSheetOpenPeoplePage (upval), ClosePeoplePageOpenedWithSideSheetModule (upval), ToggleSideSheetModule (upval), SidesheetAnalyticsModule (upval), AnalyticsConstantsModule (upval), activateAndCloseSideSheet (upval)
		if FFlagKeepSideSheetOpenBesideMenu and not SideSheetBesideMenuPolicyModule.shouldCloseSideSheetOnItemActivated(p1.sideSheetOpenBehavior) then
			activateBesideSideSheet(p1.integrationId, p1.sideSheetOpenBehavior, p1.onActivated)
			
			return
		end
		activateAndCloseSideSheet(p1.onActivated)
	end, if FFlagKeepSideSheetOpenBesideMenu then { p1.onActivated, p1.sideSheetOpenBehavior } else { p1.onActivated })
	local UseRefResult = ReactModule.useRef(nil)
	
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-none size-full-1000 padding-left-xsmall radius-medium",
		LayoutOrder = p1.layoutOrder,
		onActivated = UseResult,
		selection = if p1.disableGamepadDirections then {
			NextSelectionRight = if p1.disableGamepadDirections.right then UseRefResult else nil,
			NextSelectionLeft = if p1.disableGamepadDirections.left then UseRefResult else nil
		} else nil,
		ref = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy), p1 (copy)
			UseRefResult.current = Current
			
			if Current and p1.firstIntegrationToFocusCallback then
				p1.firstIntegrationToFocusCallback(Current)
			end
		end, { p1.firstIntegrationToFocusCallback })
	}, {
		IconContainer = ReactModule.createElement(View, {
			tag = "align-x-center align-y-center size-1000",
			LayoutOrder = 1
		}, { Icon = p1.icon({ visible = true }) }),
		Label = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "auto-xy padding-x-small text-label-medium text-align-x-left text-truncate-split content-emphasis",
			Text = p1.label
		})
	})
end)