-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("AppStartup").Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local AppLogging = require(Parent.RoactServiceTags).AppLogging
local AppAppLifecycleObserverService = require(Parent.RoactServiceTags).AppAppLifecycleObserverService
local AppStartupMessageService = require(Parent.RoactServiceTags).AppStartupMessageService
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseAppFocusRootFunction = FocusNavigationUtilsModule.useAppFocusRoot
local StartupMessageLocalizationKeysModule = require(script.Parent.StartupMessageLocalizationKeys)
local ShowStartupMessageOnUnhide = game:DefineFastFlag("ShowStartupMessageOnUnhide", false)
local StartupMessagePassOsVersionParams = game:DefineFastFlag("StartupMessagePassOsVersionParams", false)
local StartupMessageValidateLocalizationKeys = game:DefineFastFlag("StartupMessageValidateLocalizationKeys", false)
local StartupMessageActionButtonEnabledEngineFeature = game:GetEngineFeature("StartupMessageActionButtonEnabled")

local function selectScreenSize(p1)
	return p1.ScreenSize
end

local function isKnownLocalizationKey(LocalizationKey): boolean --[[ Line: 37 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: StartupMessageLocalizationKeysModule (copy)
	return LocalizationKey ~= nil and StartupMessageLocalizationKeysModule[LocalizationKey] == true
end

return function()
	-- upvalues: UseRoactServiceFunction (copy), AppLinking (copy), AppLogging (copy), ShowStartupMessageOnUnhide (copy), AppAppLifecycleObserverService (copy), AppStartupMessageService (copy), UseSelectorFunction (copy), selectScreenSize (copy), UseDispatchFunction (copy), UseDesignTokensFunction (copy), ReactModule (copy), StartupMessageValidateLocalizationKeys (copy), StartupMessageLocalizationKeysModule (copy), StartupMessageActionButtonEnabledEngineFeature (copy), DashModule (copy), UseLocalizationFunction (copy), LocalizationService (copy), StartupMessagePassOsVersionParams (copy), AppPage (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy), UseAppFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), isKnownLocalizationKey (copy)
	local UseRoactServiceResult = UseRoactServiceFunction(AppLinking)
	local UseRoactServiceResult1 = UseRoactServiceFunction(AppLogging)
	local UseRoactServiceResult2 = if ShowStartupMessageOnUnhide then UseRoactServiceFunction(AppAppLifecycleObserverService) else nil
	local UseRoactServiceResult3 = UseRoactServiceFunction(AppStartupMessageService)
	local UseSelectorResult = UseSelectorFunction(selectScreenSize)
	local UseDispatchResult = UseDispatchFunction()
	local UseDesignTokensResult = UseDesignTokensFunction(function(p1)
		return p1.Color.Common.Scrim
	end)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseResult = if ShowStartupMessageOnUnhide then ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy)
		UseStateResult2(false)
		UseStateResult2_1(false)
	end, {}) else nil
	
	if ShowStartupMessageOnUnhide then
		ReactModule.useEffect(function()
			-- upvalues: UseRoactServiceResult2 (copy), UseResult (copy)
			if not UseRoactServiceResult2 then return end
			local OnUnhideConnection = UseRoactServiceResult2.OnUnhide:Connect(UseResult)
			
			return function()
				-- upvalues: OnUnhideConnection (copy)
				if OnUnhideConnection then
					OnUnhideConnection:Disconnect()
				end
			end
		end, { UseRoactServiceResult2, UseResult })
	end
	local StartupMessage = UseRoactServiceResult3:getStartupMessage()
	local Flag = false
	
	if StartupMessageValidateLocalizationKeys and StartupMessage then
		local TitleLocalizationKey1 = StartupMessage.titleLocalizationKey
		local Flag1 = false
		
		if isKnownLocalizationKey(TitleLocalizationKey1) then
			local BodyLocalizationKey1 = StartupMessage.bodyLocalizationKey
			
			if BodyLocalizationKey1 == nil or StartupMessageLocalizationKeysModule[BodyLocalizationKey1] ~= true then
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			StartupMessage = nil
			Flag = true
		end
	end
	local NoUseStateResult: boolean = StartupMessage and not UseStateResult or false
	local StartupMessage1 = StartupMessage or {}
	local TitleLocalizationKey = StartupMessage1.titleLocalizationKey
	local BodyLocalizationKey = StartupMessage1.bodyLocalizationKey
	local ActionButtonLocalizationKey = if StartupMessageActionButtonEnabledEngineFeature then StartupMessage1.actionButtonLocalizationKey else nil
	
	if StartupMessageValidateLocalizationKeys and ActionButtonLocalizationKey and (ActionButtonLocalizationKey == nil or StartupMessageLocalizationKeysModule[ActionButtonLocalizationKey] ~= true) then
		ActionButtonLocalizationKey = nil
		Flag = true
	end
	local LoggingEventName = StartupMessage1.loggingEventName
	local Links = StartupMessage1.links or {}
	
	if StartupMessageValidateLocalizationKeys then
		local FilterResult = DashModule.filter(Links, function(p1): boolean
			-- upvalues: StartupMessageLocalizationKeysModule (upval), isKnownLocalizationKey (upval)
			local LocalizationKey = p1.localizationKey
			
			return isKnownLocalizationKey(LocalizationKey)
		end)
		
		if #FilterResult < #Links then
			Flag = true
		end
		Links = FilterResult
	end
	local UseLocalizationResult = UseLocalizationFunction(DashModule.map(Links, function(p1)
		return p1.localizationKey
	end))
	local ReduceResult = DashModule.reduce(Links, function(p1, p2, p3)
		-- upvalues: DashModule (upval), UseLocalizationResult (copy)
		return DashModule.append(p1, { { label = UseLocalizationResult[p3], url = p2.url } })
	end, {})
	local Date = StartupMessage1.date
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local Number: number? = tonumber(StartupMessage1.date)
	
	if Number then
		Date = DateTime.fromUnixTimestamp(Number):FormatUniversalTime("LL", RobloxLocaleId)
	end
	local UseLocalizationResult1 = UseLocalizationFunction({
		buttonText = "CommonUI.Messages.Action.Dismiss",
		titleText = TitleLocalizationKey,
		bodyText = BodyLocalizationKey and {
			BodyLocalizationKey,
			date = Date,
			currentOsVersion = if StartupMessagePassOsVersionParams then StartupMessage1.currentOsVersion else nil,
			minimumOsVersion = if StartupMessagePassOsVersionParams then StartupMessage1.minimumOsVersion else nil
		},
		actionButtonText = ActionButtonLocalizationKey
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	
	local function onActionButtonActivated()
		-- upvalues: UseRoactServiceResult3 (copy)
		UseRoactServiceResult3:executeActionButton()
	end
	
	local UseResult2 = ReactModule.useCallback(function(Detail, Title)
		-- upvalues: UseRoactServiceResult (copy), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval)
		UseRoactServiceResult:isURLRegistered(Detail):andThen(function(Result)
			-- upvalues: UseRoactServiceResult (upval), Detail (copy), AppPage (upval), Title (copy), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (upval), NavigateDownFunction (upval)
			if not Result then
				local Data = {
					name = AppPage.GenericWebPage,
					detail = Detail,
					extraProps = { title = Title }
				}
				
				if FFlagSignalsNavP3Dispatch then
					NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
				else
					UseDispatchResult(NavigateDownFunction(Data))
				end
			elseif UseRoactServiceResult:isInternalDlicEnabled() then
				UseRoactServiceResult:detectDeeplinkIntent((UseRoactServiceResult:createInternalDlic(Detail, UseRoactServiceResult.DeepLinkSource.LuaInternal)))
			else
				UseRoactServiceResult:detectURL(Detail)
			end
		end)
	end, { UseDispatchResult, UseRoactServiceResult })
	local UseAppFocusRootResult = UseAppFocusRootFunction({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isFocusable = not UseStateResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), NoUseStateResult (copy), LoggingEventName (copy), UseRoactServiceResult1 (copy), UseStateResult2_1 (copy)
		if not UseStateResult1 and NoUseStateResult and LoggingEventName then
			UseRoactServiceResult1:logEphemeralCounterEvent({
				description = "Startup Message Displayed Event",
				eventName = LoggingEventName,
				backends = { "EphemeralCounter" },
				lastUpdated = { 24, 2, 18 }
			})
			UseStateResult2_1(true)
		end
	end, { UseStateResult1, NoUseStateResult, LoggingEventName })
	ReactModule.useEffect(function()
		-- upvalues: Flag (ref), UseRoactServiceResult1 (copy)
		if Flag then
			UseRoactServiceResult1:logEphemeralCounterEvent({
				eventName = "StartupMessageUnknownLocalizationKey",
				description = "Startup message, link or action button dropped for a key not in StartupMessageLocalizationKeys",
				backends = { "EphemeralCounter" },
				lastUpdated = { 26, 12, 3 }
			})
		end
	end, { Flag })
	
	return {
		displayStartupMessage = NoUseStateResult,
		screenSize = UseSelectorResult,
		message = StartupMessage1,
		localizedStrings = UseLocalizationResult1,
		localizedLinks = ReduceResult,
		overlayColor = UseDesignTokensResult,
		onDismissed = UseResult1,
		onOpenUrl = UseResult2,
		onActionButtonActivated = if StartupMessageActionButtonEnabledEngineFeature then onActionButtonActivated else nil,
		focusNavRef = UseAppFocusRootResult
	}
end