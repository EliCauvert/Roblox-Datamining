-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local AppStorageService = game:GetService("AppStorageService")
local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlagsModule.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagSplitPaneEducationalTour = SharedFlagsModule.FFlagSplitPaneEducationalTour
local FFlagPlusUpsellSheetHomePromptModule = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local FFlagTTOnboardingSheet = require(Parent.RobloxSubscriptionPurchaseApp).Flags.FFlagTTOnboardingSheet
local FFlagAppThemeChristmas2026Module = require(Parent.SharedFlags.FFlagAppThemeChristmas2026)
local FFlagAppThemeChristmas2026ForAllModule = require(Parent.SharedFlags.FFlagAppThemeChristmas2026ForAll)
local FFlagUIScaleDiscoveryEducation = SharedFlagsModule.FFlagUIScaleDiscoveryEducation
local PromiseModule = require(Parent.Promise)
local NotificationsUpsellModule = require(Parent.NotificationsUpsell)
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local GetAppFeaturePoliciesFunction = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local PromptsEntryPointModule = require(script.Parent.PromptsEntryPoint)
local AppPage = RobloxAppEnumsModule.AppPage
local PushNotificationsUpsellPromptsClientAttributesTimeoutMs = game:DefineFastInt("PushNotificationsUpsellPromptsClientAttributesTimeoutMs", 1000)
local v1 = nil
local Count = 0

local function homePageSessionOrdinalFor(HomePageSessionTimestamp): number --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v1 (ref), Count (ref)
	if HomePageSessionTimestamp ~= nil and HomePageSessionTimestamp ~= v1 then
		v1 = HomePageSessionTimestamp
		Count += 1
	end
	return Count
end

local function readStoredNumber(p1)
	-- upvalues: AppStorageService (copy)
	local Success, Result = pcall(AppStorageService.GetItem, AppStorageService, p1)
	
	if Success then
		return true, tonumber(Result) or 0
	else
		return false, -1
	end
end

local function getUIScaleSavedHundredths()
	-- upvalues: Parent (copy), SharedFlagsModule (copy)
	if require(Parent.AppCommonLib).isTenFootInterface() and SharedFlagsModule.FFlagUnifyConsoleSettingsPage and SharedFlagsModule.FFlagUIScaleEngineOptions then
		local GetResult = require(Parent.Responsive).UIScaleOptions.get(game:GetService("GuiService"))
		
		return if GetResult == nil then nil else tostring(GetResult.savedHundredths)
	else
		return nil
	end
end

local function getExistingHomepageClientAttributes()
	-- upvalues: FFlagSplitPaneEducationalTour (copy), Parent (copy), FFlagPlusUpsellSheetHomePromptModule (copy), FFlagTTOnboardingSheet (copy), GetAppFeaturePoliciesFunction (copy), FFlagUIScaleDiscoveryEducation (copy), getUIScaleSavedHundredths (copy), AppStorageService (copy), FFlagAppThemeChristmas2026Module (copy), FFlagAppThemeChristmas2026ForAllModule (copy)
	local T = {}
	
	if FFlagSplitPaneEducationalTour and require(Parent.SplitPane).isSplitPaneTourSupported() then
		T.isSplitPaneTourSupported = "true"
	end
	if FFlagPlusUpsellSheetHomePromptModule and FFlagTTOnboardingSheet and not GetAppFeaturePoliciesFunction().getDisableBlackbirdEntrypoints() then
		T.isPlusUpsellSheetPromptSupported = "true"
	end
	if FFlagUIScaleDiscoveryEducation then
		local UIScaleSavedHundredths = getUIScaleSavedHundredths()
		
		if UIScaleSavedHundredths ~= nil then
			T.uiScaleSavedHundredths = UIScaleSavedHundredths
		end
	end
	local Success, Result = pcall(AppStorageService.GetItem, AppStorageService, "KidsAccountHasResetToDefaultTheme")
	
	if Success and typeof(Result) == "string" and Result ~= "" then
		T.KidsAccountHasResetToDefaultTheme = Result
	end
	T.applicablePlusThemes = if FFlagAppThemeChristmas2026Module then "Christmas2026" else ""
	T.applicableDeviceThemes = if FFlagAppThemeChristmas2026Module and FFlagAppThemeChristmas2026ForAllModule then "Christmas2026" else ""
	
	return T
end

return {
	sessionClientAttribute = "homePageSessionOrdinal",
	get = function()
		-- upvalues: getExistingHomepageClientAttributes (copy)
		local ExistingHomepageClientAttributes = getExistingHomepageClientAttributes()
		
		return if next(ExistingHomepageClientAttributes) == nil then nil else ExistingHomepageClientAttributes
	end,
	use = function(HomepageLaunch, p1)
		-- upvalues: PromptsEntryPointModule (copy), FFlagEdpGameLeavePromptsHandlerEnabled (copy), UseLocalUserIdFunction (copy), UseSelectorFunction (copy), AppPage (copy), ReactModule (copy), getExistingHomepageClientAttributes (copy), NotificationsUpsellModule (copy), AppStorageService (copy), v1 (ref), Count (ref), PromiseModule (copy), PushNotificationsUpsellPromptsClientAttributesTimeoutMs (copy), homePageSessionOrdinalFor (copy)
		local Inverted: boolean = HomepageLaunch == PromptsEntryPointModule.HomepageLaunch and not (FFlagEdpGameLeavePromptsHandlerEnabled and p1 ~= nil)
		local UseLocalUserIdResult = UseLocalUserIdFunction()
		local UseSelectorResult = UseSelectorFunction(function(p2)
			return p2.LaunchContext
		end)
		local UseSelectorResult1 = UseSelectorFunction(function(p2)
			-- upvalues: AppPage (upval)
			return p2.Personalization and p2.Personalization.PageSessionTimestamp[AppPage.Home]
		end)
		local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
		local Number: number = tonumber(UseLocalUserIdResult) or 0
		ReactModule.useEffect(function()
			-- upvalues: Inverted (copy), UseSelectorResult (copy), getExistingHomepageClientAttributes (upval), NotificationsUpsellModule (upval), AppStorageService (upval), UseSelectorResult1 (copy), v1 (upval), Count (upval), UseStateResult2 (copy), Number (copy), PromiseModule (upval), PushNotificationsUpsellPromptsClientAttributesTimeoutMs (upval), homePageSessionOrdinalFor (upval)
			if not Inverted then return end
			local Flag = true
			local UseSelectorResult2 = UseSelectorResult or "Unknown"
			local ExistingHomepageClientAttributes = getExistingHomepageClientAttributes()
			local ExistingHomepageClientAttributes1 = (if next(ExistingHomepageClientAttributes) == nil then nil else ExistingHomepageClientAttributes) or {}
			local SysPromptShownTimestamp = NotificationsUpsellModule.NotificationsUpsellConstants.LocalStorageKeys.SysPromptShownTimestamp
			local Success, Result = pcall(AppStorageService.GetItem, AppStorageService, NotificationsUpsellModule.NotificationsUpsellConstants.LocalStorageKeys.PromptShownCount)
			local Flag1 = nil
			local Number1 = nil
			
			if Success then
				Flag1 = true
				Number1 = tonumber(Result) or 0
			else
				Flag1 = false
				Number1 = -1
			end
			local Success1, Result1 = pcall(AppStorageService.GetItem, AppStorageService, SysPromptShownTimestamp)
			local Flag2 = nil
			local Number2 = nil
			
			if Success1 then
				Flag2 = true
				Number2 = tonumber(Result1) or 0
			else
				Flag2 = false
				Number2 = -1
			end
			local HomePageSessionTimestamp = UseSelectorResult1
			local HomePageSessionOrdinalForResult: number = homePageSessionOrdinalFor(HomePageSessionTimestamp)
			local Flag3 = false
			
			local function resolveWithNativeStatus(Result)
				-- upvalues: Flag3 (ref), ExistingHomepageClientAttributes1 (copy), UseSelectorResult2 (copy), UseSelectorResult1 (upval), HomePageSessionOrdinalForResult (copy), Flag1 (copy), Flag2 (copy), Number1 (copy), Number2 (copy), Flag (ref), UseStateResult2 (upval), Number (upval)
				if Flag3 then return end
				Flag3 = true
				ExistingHomepageClientAttributes1.nativePushPermissionUpsellStatus = Result
				ExistingHomepageClientAttributes1.launchContext = UseSelectorResult2
				
				if UseSelectorResult1 ~= nil then
					ExistingHomepageClientAttributes1.homePageSessionTimestamp = tostring(UseSelectorResult1)
					ExistingHomepageClientAttributes1.homePageSessionOrdinal = tostring(HomePageSessionOrdinalForResult)
				end
				ExistingHomepageClientAttributes1.legacyPushHistoryReadStatus = if Flag1 and Flag2 then "SUCCESS" else "ERROR"
				ExistingHomepageClientAttributes1.legacyPushPromptShownCount = tostring(Number1)
				ExistingHomepageClientAttributes1.legacyPushSystemPromptShownTimestamp = tostring(Number2)
				
				if Flag then
					UseStateResult2({
						attributes = ExistingHomepageClientAttributes1,
						homePageSessionTimestamp = UseSelectorResult1,
						launchContext = UseSelectorResult2,
						userId = Number
					})
				end
			end
			
			NotificationsUpsellModule.setupPushNotificationsUpsell.GetPushNotificationPermissionUpsellStatus():andThen(resolveWithNativeStatus)
			PromiseModule.delay(PushNotificationsUpsellPromptsClientAttributesTimeoutMs / 1000):andThen(function()
				-- upvalues: resolveWithNativeStatus (copy)
				resolveWithNativeStatus("TIMEOUT")
			end)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = false
			end
		end, { Inverted, UseSelectorResult1, UseSelectorResult, Number })
		local Attributes = if UseStateResult == nil or UseStateResult.homePageSessionTimestamp ~= UseSelectorResult1 or UseStateResult.launchContext ~= (UseSelectorResult or "Unknown") or UseStateResult.userId ~= Number then nil else UseStateResult.attributes
		
		return if Inverted then Attributes else nil
	end
}