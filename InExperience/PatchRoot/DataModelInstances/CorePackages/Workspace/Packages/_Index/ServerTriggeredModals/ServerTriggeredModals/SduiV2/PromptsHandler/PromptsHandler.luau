local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local ReactModule = require(Parent.React)
local AppNavBarModule = require(Parent.AppNavBar)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local SignalsReactModule = require(Parent.SignalsReact)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagPushNotificationsUpsellPassClientAttributesToPrompts = SharedFlagsModule.FFlagPushNotificationsUpsellPassClientAttributesToPrompts
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseStoreFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local SduiFeatureEntryPoint = SduiSharedUtilitiesModule.SduiFeatureEntryPoint
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local View = require(Parent.Foundation).View
local LoggerModule = require(ServerTriggeredModals.Logger)
local ReportPromptImpressionModule = require(ServerTriggeredModals.reportPromptImpression)
local LogPromptModalSkippedModule = require(ServerTriggeredModals.logPromptModalSkipped)
local SendModalImpressionEventFunction = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local FetchPromptsModule = require(ServerTriggeredModals.SduiV2.fetchPrompts)
local PromptsEntryPointModule = require(ServerTriggeredModals.SduiV2.PromptsEntryPoint)
local PromptStyleModule = require(ServerTriggeredModals.SduiV2.PromptStyle)
local UsePromptEntriesModule = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local _ = require(ServerTriggeredModals.SduiV2.Types.PromptEntry)
local UseModalSignalStoreModule = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local FFlagPromptsActionEventLoggingModule = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)
local FFlagPlusUpsellSheetHomePromptModule = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local PlusUpsellSheetPromptModule = if FFlagPlusUpsellSheetHomePromptModule then require(script.Parent.Parent.PlusUpsellSheetPrompt) else nil
local GetEntryPointSurfaceConfigModule = require(script.Parent.getEntryPointSurfaceConfig)
local GetHomepagePromptsClientAttributesModule = require(script.Parent.Parent.getHomepagePromptsClientAttributes)
local CoachmarkRendererModule = require(script.Parent.CoachmarkRenderer)
local SurfaceBannerModule = require(script.Parent.SurfaceBanner)
local FFlagSduiAllowNoConfigsBuilt = SharedFlagsModule.FFlagSduiAllowNoConfigsBuilt
local FFlagPromptsImpressionUsesTitle = SharedFlagsModule.FFlagPromptsImpressionUsesTitle
local FFlagPromptsHandlerCoachmarkEnabled = SharedFlagsModule.FFlagPromptsHandlerCoachmarkEnabled
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlagsModule.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlagsModule.FFlagEdpOpenPromptsHandlerEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlagsModule.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagNotificationStreamPromptsSessionCache = SharedFlagsModule.FFlagNotificationStreamPromptsSessionCache
local FFlagSduiSystemBannerComponent = SharedFlagsModule.FFlagSduiSystemBannerComponent
local FFlagSduiSurfaceBannerScrollAwaySticky = SharedFlagsModule.FFlagSduiSurfaceBannerScrollAwaySticky
local FFlagSduiSurfaceBannerAlwaysMounted = SharedFlagsModule.FFlagSduiSurfaceBannerAlwaysMounted
local FFlagAppIaScrollAway = SharedFlagsModule.FFlagAppIaScrollAway
local FFlagSduiDismissPromptAction = SharedFlagsModule.FFlagSduiDismissPromptAction
local FFlagHomepagePromptsPaddingFix = SharedFlagsModule.FFlagHomepagePromptsPaddingFix
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlagsModule.FFlagPromptsEdpOpenReplaceOnFetch
local FFlagPromptsHandlerFetchOncePerSession = SharedFlagsModule.FFlagPromptsHandlerFetchOncePerSession
local FIntPromptsHandlerSessionTimeoutMs = SharedFlagsModule.FIntPromptsHandlerSessionTimeoutMs
local FFlagChatPushUpsellPromptsEnabled = SharedFlagsModule.FFlagChatPushUpsellPromptsEnabled
local Tbl = {}
local CurrentUserIds = {}
local T = if FFlagNotificationStreamPromptsSessionCache then {} else nil
local T1 = if FFlagNotificationStreamPromptsSessionCache then {} else nil
local T2 = if FFlagNotificationStreamPromptsSessionCache then {} else nil
local T3 = if FFlagNotificationStreamPromptsSessionCache then {} else nil

local function parsePromptStyles(Text: string)
	local List = {}
	
	for i in string.gmatch(Text, "[^,%s]+") do
		table.insert(List, i)
	end
	return if #List == 0 then nil else List
end

local function _(ChatLandingOpen, Key): boolean
	-- upvalues: FFlagChatPushUpsellPromptsEnabled (copy), PromptsEntryPointModule (copy), LocalUserIdStore (copy), CurrentUserIds (copy)
	if not FFlagChatPushUpsellPromptsEnabled or ChatLandingOpen ~= PromptsEntryPointModule.ChatLandingOpen then
		return true
	end
	local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
	
	if CurrentUserIds[Key] == CurrentUserId then
		return false
	else
		CurrentUserIds[Key] = CurrentUserId
		
		return true
	end
end

local _ = function(p1, p2): string
	return `{p1}:{p2}`
end

local function encodeClientAttributes(List): string
	if List == nil then
		return ""
	end
	local List1 = {}
	
	for i, value in List do
		table.insert(List1, `{i}={value}`)
	end
	table.sort(List1)
	
	return table.concat(List1, "&")
end

local function claimStreamRequest(ConfigKey, ClientAttributes)
	-- upvalues: LocalUserIdStore (copy), encodeClientAttributes (copy), T (copy), GetSduiApiStoreFunction (copy)
	local Text: string = `{LocalUserIdStore.getCurrentUserId(false)}:{ConfigKey}`
	local EncodeClientAttributesResult = encodeClientAttributes(ClientAttributes)
	local Entry = T[Text]
	
	if Entry == EncodeClientAttributesResult then
		return false, false
	end
	local HasEntry = Entry ~= nil
	
	if HasEntry and GetSduiApiStoreFunction().isInFlight(ConfigKey) then
		return false, false
	else
		T[Text] = EncodeClientAttributesResult
		
		return true, HasEntry
	end
end

local _ = function(p1): boolean
	-- upvalues: LocalUserIdStore (copy), T1 (copy)
	local Text: string = `{LocalUserIdStore.getCurrentUserId(false)}:{p1}`
	
	if T1[Text] then
		return false
	else
		T1[Text] = true
		
		return true
	end
end

local _ = function(List, Title): boolean
	for _, value in List do
		if value.title == Title then
			return true
		end
	end
	return false
end

local function isPromptTitleInStore(ConfigKey, Title): boolean
	-- upvalues: GetSduiApiStoreFunction (copy)
	local DataResult = GetSduiApiStoreFunction().getData(ConfigKey).data(false)
	
	if not DataResult then
		return false
	end
	for _, value in DataResult do
		if value and value.title == Title then
			return true
		end
	end
	return false
end

local _ = function(ChatLandingOpen): boolean
	-- upvalues: FFlagEdpGameLeavePromptsHandlerEnabled (copy), FFlagEdpOpenPromptsHandlerEnabled (copy), FFlagChatPushUpsellPromptsEnabled (copy), PromptsEntryPointModule (copy)
	return if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then true else FFlagChatPushUpsellPromptsEnabled and ChatLandingOpen == PromptsEntryPointModule.ChatLandingOpen
end

local _ = function(HomepageLaunch)
	-- upvalues: PromptsEntryPointModule (copy), parsePromptStyles (copy), SharedFlagsModule (copy)
	return if HomepageLaunch == PromptsEntryPointModule.HomepageLaunch then parsePromptStyles(SharedFlagsModule.FStringHomePromptsHandlerPromptStyles) else nil
end

local MemoResult = ReactModule.memo(function(p1)
	-- upvalues: FFlagNotificationStreamPromptsHandlerEnabled (copy), PromptsEntryPointModule (copy), FFlagNotificationStreamPromptsSessionCache (copy), SharedFlagsModule (copy), UseDispatchFunction (copy), FFlagSduiDismissPromptAction (copy), UseStoreFunction (copy), UseModalSignalStoreModule (copy), FFlagEdpGameLeavePromptsHandlerEnabled (copy), FFlagEdpOpenPromptsHandlerEnabled (copy), FFlagPromptsEdpOpenReplaceOnFetch (copy), FFlagPushNotificationsUpsellPassClientAttributesToPrompts (copy), GetHomepagePromptsClientAttributesModule (copy), ReactModule (copy), GetEntryPointSurfaceConfigModule (copy), SignalsReactModule (copy), FFlagChatPushUpsellPromptsEnabled (copy), FFlagSduiAllowNoConfigsBuilt (copy), SduiLoadTimer (copy), parsePromptStyles (copy), FIntPromptsHandlerSessionTimeoutMs (copy), FFlagPromptsHandlerFetchOncePerSession (copy), Tbl (copy), FetchPromptsModule (copy), claimStreamRequest (copy), LocalUserIdStore (copy), CurrentUserIds (copy), UsePromptEntriesModule (copy), PromptStyleModule (copy), LogPromptModalSkippedModule (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), FFlagPromptsImpressionUsesTitle (copy), FFlagPlusUpsellSheetHomePromptModule (copy), PlusUpsellSheetPromptModule (copy), T2 (copy), T3 (copy), ReportPromptImpressionModule (copy), LoggerModule (copy), SendModalImpressionEventFunction (copy), T1 (copy), isPromptTitleInStore (copy), FFlagPromptsHandlerCoachmarkEnabled (copy), FFlagSduiSurfaceBannerScrollAwaySticky (copy), FFlagAppIaScrollAway (copy), AppNavBarModule (copy), FFlagSduiSurfaceBannerAlwaysMounted (copy), FFlagSduiSystemBannerComponent (copy), SurfaceBannerModule (copy), SduiFeatureEntryPoint (copy), FFlagPromptsActionEventLoggingModule (copy), FFlagHomepagePromptsPaddingFix (copy), View (copy), CoachmarkRendererModule (copy)
	local EntryPoint = p1.entryPoint
	local IsEntryPointMatch: boolean = FFlagNotificationStreamPromptsHandlerEnabled and EntryPoint == PromptsEntryPointModule.NotificationStreamOpen
	local IsEntryPointMatch1: boolean = FFlagNotificationStreamPromptsSessionCache and EntryPoint == PromptsEntryPointModule.NotificationStreamOpen
	local PromptStyle = p1.promptStyle
	local FFlagLuaAppEnableSduiHomePage = SharedFlagsModule.FFlagHomePromptsHandlerRestrictPromptStyles and SharedFlagsModule.FFlagLuaAppEnableSduiHomePage
	local UseDispatchResult = UseDispatchFunction()
	local UseStoreResult = if FFlagSduiDismissPromptAction then UseStoreFunction() else nil
	local UseModalSignalStoreModuleResult = UseModalSignalStoreModule()
	local UniverseId = if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then if p1.clientAttributes == nil then nil else p1.clientAttributes.universeId else nil
	local ReplaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then p1.replaceOnFetch else nil
	local UseResult = if FFlagPushNotificationsUpsellPassClientAttributesToPrompts then GetHomepagePromptsClientAttributesModule.use(EntryPoint, p1.clientAttributes) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagEdpGameLeavePromptsHandlerEnabled (upval), FFlagEdpOpenPromptsHandlerEnabled (upval), GetEntryPointSurfaceConfigModule (upval), EntryPoint (copy), UniverseId (copy)
		return if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then GetEntryPointSurfaceConfigModule(EntryPoint, UniverseId) else GetEntryPointSurfaceConfigModule(EntryPoint)
	end, if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then { EntryPoint, UniverseId } else { EntryPoint })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseModalSignalStoreModuleResult.getHasShownGetter(EntryPoint))
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseModalSignalStoreModuleResult.getMetadataGetter(EntryPoint))
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: IsEntryPointMatch (copy), p1 (copy), FFlagPushNotificationsUpsellPassClientAttributesToPrompts (upval), EntryPoint (copy), PromptsEntryPointModule (upval), FFlagEdpGameLeavePromptsHandlerEnabled (upval), FFlagEdpOpenPromptsHandlerEnabled (upval), UseResult (copy), FFlagChatPushUpsellPromptsEnabled (upval), GetHomepagePromptsClientAttributesModule (upval)
		if IsEntryPointMatch then
			return p1.clientAttributes
		elseif FFlagPushNotificationsUpsellPassClientAttributesToPrompts and EntryPoint == PromptsEntryPointModule.HomepageLaunch and (not FFlagEdpGameLeavePromptsHandlerEnabled and not FFlagEdpOpenPromptsHandlerEnabled or p1.clientAttributes == nil) then
			return UseResult
		else
			local IsEntryPointMatch1: boolean = if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then true else FFlagChatPushUpsellPromptsEnabled and EntryPoint == PromptsEntryPointModule.ChatLandingOpen
			
			return if IsEntryPointMatch1 and p1.clientAttributes ~= nil then p1.clientAttributes elseif EntryPoint == PromptsEntryPointModule.HomepageLaunch then GetHomepagePromptsClientAttributesModule.get() else nil
		end
	end, {
		EntryPoint,
		UseResult,
		p1.clientAttributes,
		IsEntryPointMatch
	})
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: EntryPoint (copy), UseMemoResult (copy), FFlagSduiAllowNoConfigsBuilt (upval), SduiLoadTimer (upval), UseMemoResult1 (copy), FFlagPromptsEdpOpenReplaceOnFetch (upval), ReplaceOnFetch (copy), FFlagLuaAppEnableSduiHomePage (copy), PromptsEntryPointModule (upval), parsePromptStyles (upval), SharedFlagsModule (upval)
		return {
			clearOnEmptyResponse = true,
			entryPoint = EntryPoint,
			surfaceKey = UseMemoResult.surfaceKey,
			configKey = UseMemoResult.configKey,
			allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then true else nil,
			loadTimer = SduiLoadTimer.createLoadTimer(UseMemoResult.configKey),
			clientAttributes = UseMemoResult1,
			replaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then ReplaceOnFetch else nil,
			promptStyles = if FFlagLuaAppEnableSduiHomePage and EntryPoint == PromptsEntryPointModule.HomepageLaunch then parsePromptStyles(SharedFlagsModule.FStringHomePromptsHandlerPromptStyles) else nil
		}
	end, {
		EntryPoint,
		UseMemoResult,
		UseMemoResult1,
		FFlagLuaAppEnableSduiHomePage,
		if FFlagPromptsEdpOpenReplaceOnFetch then ReplaceOnFetch else nil
	})
	local UseRefResult = ReactModule.useRef(os.clock() + FIntPromptsHandlerSessionTimeoutMs / 1000)
	
	if FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
		ReactModule.useEffect(function()
			-- upvalues: EntryPoint (copy), PromptsEntryPointModule (upval), FFlagEdpGameLeavePromptsHandlerEnabled (upval), FFlagEdpOpenPromptsHandlerEnabled (upval), p1 (copy), GetHomepagePromptsClientAttributesModule (upval), UseMemoResult1 (copy), FFlagPromptsHandlerFetchOncePerSession (upval), UseMemoResult2 (copy), Tbl (upval), UseRefResult (copy), FetchPromptsModule (upval), IsEntryPointMatch1 (copy), claimStreamRequest (upval), FFlagChatPushUpsellPromptsEnabled (upval), LocalUserIdStore (upval), CurrentUserIds (upval), IsEntryPointMatch (copy)
			local Inverted: boolean = EntryPoint == PromptsEntryPointModule.HomepageLaunch and not (if FFlagEdpGameLeavePromptsHandlerEnabled then p1.clientAttributes ~= nil else FFlagEdpOpenPromptsHandlerEnabled and p1.clientAttributes ~= nil)
			local SessionClientAttribute = if Inverted then GetHomepagePromptsClientAttributesModule.sessionClientAttribute else nil
			
			if Inverted and UseMemoResult1 == nil and (not FFlagPromptsHandlerFetchOncePerSession or SessionClientAttribute == nil) then return end
			if FFlagPromptsHandlerFetchOncePerSession and SessionClientAttribute ~= nil then
				local ConfigKey = UseMemoResult2.configKey
				local UseMemoResultEntry = if UseMemoResult1 then UseMemoResult1[SessionClientAttribute] else nil
				
				if UseMemoResultEntry == nil then
					if Tbl[ConfigKey] ~= nil then return end
					local DelayedThread = task.delay(math.max(0, UseRefResult.current - os.clock()), function()
						-- upvalues: Tbl (upval), ConfigKey (copy), FetchPromptsModule (upval), UseMemoResult2 (upval)
						if Tbl[ConfigKey] == nil then
							Tbl[ConfigKey] = false
							FetchPromptsModule(UseMemoResult2, true)
						end
					end)
					
					return function()
						-- upvalues: DelayedThread (copy)
						task.cancel(DelayedThread)
					end
				elseif Tbl[ConfigKey] == false then
					Tbl[ConfigKey] = UseMemoResultEntry
					
					return
				else
					if Tbl[ConfigKey] ~= UseMemoResultEntry then
						Tbl[ConfigKey] = UseMemoResultEntry
						FetchPromptsModule(UseMemoResult2, true)
						
						return
					end
					return
				end
			elseif IsEntryPointMatch1 then
				local ClaimStreamRequestResult, ClaimStreamRequestResult2 = claimStreamRequest(UseMemoResult2.configKey, UseMemoResult2.clientAttributes)
				
				if ClaimStreamRequestResult then
					FetchPromptsModule(UseMemoResult2, if ClaimStreamRequestResult2 then true else nil)
				end
				return
			else
				local ConfigKey1 = UseMemoResult2.configKey
				local Flag = nil
				
				if FFlagChatPushUpsellPromptsEnabled and EntryPoint == PromptsEntryPointModule.ChatLandingOpen then
					local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
					
					if CurrentUserIds[ConfigKey1] == CurrentUserId then
						Flag = false
					else
						CurrentUserIds[ConfigKey1] = CurrentUserId
						Flag = true
					end
				else
					Flag = true
				end
				if not Flag then return end
				local Inverted1 = if FFlagEdpOpenPromptsHandlerEnabled then Inverted or EntryPoint == PromptsEntryPointModule.ExperienceDetailsPageOpen else nil
				
				if IsEntryPointMatch or not FFlagEdpOpenPromptsHandlerEnabled and Inverted or FFlagEdpOpenPromptsHandlerEnabled and Inverted1 then
					FetchPromptsModule(UseMemoResult2, true)
					
					return
				else
					FetchPromptsModule(UseMemoResult2)
				end
			end
		end, {
			EntryPoint,
			UseMemoResult2,
			p1.clientAttributes,
			UseMemoResult1,
			IsEntryPointMatch
		})
	else
		ReactModule.useEffect(function()
			-- upvalues: IsEntryPointMatch1 (copy), claimStreamRequest (upval), UseMemoResult2 (copy), FetchPromptsModule (upval), EntryPoint (copy), FFlagChatPushUpsellPromptsEnabled (upval), PromptsEntryPointModule (upval), LocalUserIdStore (upval), CurrentUserIds (upval), FFlagEdpOpenPromptsHandlerEnabled (upval), IsEntryPointMatch (copy)
			if IsEntryPointMatch1 then
				local ClaimStreamRequestResult, ClaimStreamRequestResult2 = claimStreamRequest(UseMemoResult2.configKey, UseMemoResult2.clientAttributes)
				
				if ClaimStreamRequestResult then
					FetchPromptsModule(UseMemoResult2, if ClaimStreamRequestResult2 then true else nil)
				end
				return
			else
				local ConfigKey = UseMemoResult2.configKey
				local Flag = nil
				
				if FFlagChatPushUpsellPromptsEnabled and EntryPoint == PromptsEntryPointModule.ChatLandingOpen then
					local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
					
					if CurrentUserIds[ConfigKey] == CurrentUserId then
						Flag = false
					else
						CurrentUserIds[ConfigKey] = CurrentUserId
						Flag = true
					end
				else
					Flag = true
				end
				if not Flag then return end
				local IsEntryPointMatch2 = if FFlagEdpOpenPromptsHandlerEnabled then EntryPoint == PromptsEntryPointModule.ExperienceDetailsPageOpen else nil
				
				if IsEntryPointMatch or FFlagEdpOpenPromptsHandlerEnabled and IsEntryPointMatch2 then
					FetchPromptsModule(UseMemoResult2, true)
					
					return
				else
					FetchPromptsModule(UseMemoResult2)
				end
			end
		end, {
			UseMemoResult2,
			if FFlagEdpOpenPromptsHandlerEnabled or FFlagChatPushUpsellPromptsEnabled then EntryPoint else nil,
			IsEntryPointMatch
		})
	end
	local UsePromptEntriesModuleResult = UsePromptEntriesModule(UseMemoResult.configKey, PromptStyleModule.Modal)
	local UsePromptEntriesModuleResultEntry = UsePromptEntriesModuleResult[1]
	local UseRefResult1 = if FFlagSduiDismissPromptAction then ReactModule.useRef(nil) else nil
	local UseRefResult2 = if FFlagSduiDismissPromptAction then ReactModule.useRef(nil) else nil
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), LogPromptModalSkippedModule (upval), EntryPoint (copy), UsePromptEntriesModuleResult (copy), UseSignalStateResult1 (copy), UsePromptEntriesModuleResultEntry (copy), UseModalSignalStoreModuleResult (copy), UseDispatchResult (copy), SetCentralOverlayFunction (upval), CentralOverlayType (upval), UseMemoResult (copy), FFlagPromptsImpressionUsesTitle (upval), FFlagSduiDismissPromptAction (upval), UseRefResult1 (copy), UseRefResult2 (copy)
		if UseSignalStateResult then
			LogPromptModalSkippedModule.logAll(LogPromptModalSkippedModule.Reason.AlreadyShown, EntryPoint, UsePromptEntriesModuleResult)
			
			return
		end
		if UseSignalStateResult1 then
			LogPromptModalSkippedModule.logAll(LogPromptModalSkippedModule.Reason.LegacyMetadata, EntryPoint, UsePromptEntriesModuleResult)
			
			return
		end
		if UsePromptEntriesModuleResultEntry ~= nil and UsePromptEntriesModuleResultEntry.config ~= nil and UsePromptEntriesModuleResultEntry.identifier ~= nil and UsePromptEntriesModuleResultEntry.robloxComponentType ~= nil and UsePromptEntriesModuleResultEntry.title ~= nil then
			UseModalSignalStoreModuleResult.setHasShown(EntryPoint, true)
			LogPromptModalSkippedModule.markShown(EntryPoint, UsePromptEntriesModuleResultEntry)
			UseDispatchResult(SetCentralOverlayFunction(CentralOverlayType.SduiPromptModal, {
				configKey = UseMemoResult.configKey,
				appPage = UseMemoResult.appPage,
				modalId = UsePromptEntriesModuleResultEntry.identifier,
				modalType = if FFlagPromptsImpressionUsesTitle then UsePromptEntriesModuleResultEntry.title else UsePromptEntriesModuleResultEntry.robloxComponentType
			}))
			
			if FFlagSduiDismissPromptAction then
				UseRefResult1.current = UsePromptEntriesModuleResultEntry.title
				UseRefResult2.current = UsePromptEntriesModuleResultEntry.identifier
			end
			return
		elseif UsePromptEntriesModuleResultEntry ~= nil then
			LogPromptModalSkippedModule.log(LogPromptModalSkippedModule.Reason.IncompleteEntry, EntryPoint, UsePromptEntriesModuleResultEntry)
		end
	end, {
		UseSignalStateResult, UseSignalStateResult1, UseDispatchResult,
		UseModalSignalStoreModuleResult, UsePromptEntriesModuleResultEntry,
		UseMemoResult, EntryPoint, UsePromptEntriesModuleResult
	})
	
	if FFlagSduiDismissPromptAction then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult1 (copy), UsePromptEntriesModuleResult (copy), UseRefResult2 (copy), UseStoreResult (copy), CentralOverlayType (upval), UseDispatchResult (copy), SetCentralOverlayFunction (upval)
			local Current = UseRefResult1.current
			
			if Current == nil then return end
			for _, value in UsePromptEntriesModuleResult do
				if value.title == Current then return end
			end
			local Current1 = UseRefResult2.current
			UseRefResult1.current = nil
			UseRefResult2.current = nil
			local CentralOverlay = UseStoreResult:getState().CentralOverlay
			
			if CentralOverlay ~= nil and CentralOverlay.OverlayType == CentralOverlayType.SduiPromptModal and CentralOverlay.Arguments ~= nil and CentralOverlay.Arguments.modalId == Current1 then
				UseDispatchResult(SetCentralOverlayFunction())
			end
		end, {
			UsePromptEntriesModuleResult,
			UseDispatchResult,
			UseStoreResult
		})
	end
	if FFlagPlusUpsellSheetHomePromptModule then
		PlusUpsellSheetPromptModule.usePlusUpsellSheetPrompt({
			entryPoint = EntryPoint,
			hasShownKey = EntryPoint,
			modalSignalStore = UseModalSignalStoreModuleResult
		})
	end
	local IsPromptStyleMatch = PromptStyle == PromptStyleModule.SurfaceBanner
	local UsePromptEntriesModuleResult1 = UsePromptEntriesModule(UseMemoResult.configKey, PromptStyleModule.SurfaceBanner)
	local UsePromptEntriesModuleResultEntry1 = if IsPromptStyleMatch then UsePromptEntriesModuleResult1[1] else nil
	local Identifier = UsePromptEntriesModuleResultEntry1 and UsePromptEntriesModuleResultEntry1.identifier or nil
	local Title = if UsePromptEntriesModuleResultEntry1 then if FFlagPromptsImpressionUsesTitle then UsePromptEntriesModuleResultEntry1.title else UsePromptEntriesModuleResultEntry1.robloxComponentType else nil
	local IsPromptStyleMatch1 = PromptStyle == PromptStyleModule.InlineBanner
	local UsePromptEntriesModuleResult2 = UsePromptEntriesModule(UseMemoResult.configKey, PromptStyleModule.InlineBanner)
	local Text = if IsEntryPointMatch1 then `{LocalUserIdStore.getCurrentUserId(false)}:{UseMemoResult.configKey}` else nil
	local Entry = if Text then T2[Text] else nil
	local Flag = false
	
	if Text ~= nil then
		Flag = true
		
		if T3[Text] ~= true then
			Flag = false
			
			if Entry ~= nil then
				local Flag1 = false
				
				for _, value1 in UsePromptEntriesModuleResult2 do
					if value1.title == Entry then
						Flag1 = true
						break
					end
				end
				Flag = not Flag1
			end
		end
	end
	local UsePromptEntriesModuleResultEntry2 = if IsPromptStyleMatch1 and not Flag then UsePromptEntriesModuleResult2[1] else nil
	local Identifier1 = UsePromptEntriesModuleResultEntry2 and UsePromptEntriesModuleResultEntry2.identifier or nil
	local Title1 = if UsePromptEntriesModuleResultEntry2 then if FFlagPromptsImpressionUsesTitle then UsePromptEntriesModuleResultEntry2.title else UsePromptEntriesModuleResultEntry2.robloxComponentType else nil
	ReactModule.useEffect(function()
		-- upvalues: Identifier (copy), Title (copy), ReportPromptImpressionModule (upval), LoggerModule (upval), SendModalImpressionEventFunction (upval)
		if Identifier and Title then
			ReportPromptImpressionModule(Title, Identifier):catch(function()
				-- upvalues: LoggerModule (upval)
				LoggerModule:warning("Failed to report prompt impression")
			end)
			SendModalImpressionEventFunction(Identifier, Title)
		end
	end, { Identifier, Title })
	ReactModule.useEffect(function()
		-- upvalues: Identifier1 (copy), Title1 (copy), IsEntryPointMatch1 (copy), LocalUserIdStore (upval), T1 (upval), ReportPromptImpressionModule (upval), LoggerModule (upval), SendModalImpressionEventFunction (upval)
		if Identifier1 and Title1 then
			if IsEntryPointMatch1 then
				local Text: string = `{LocalUserIdStore.getCurrentUserId(false)}:{Title1}`
				local Flag = nil
				
				if T1[Text] then
					Flag = false
				else
					T1[Text] = true
					Flag = true
				end
				if not Flag then return end
			end
			ReportPromptImpressionModule(Title1, Identifier1):catch(function()
				-- upvalues: LoggerModule (upval)
				LoggerModule:warning("Failed to report prompt impression")
			end)
			SendModalImpressionEventFunction(Identifier1, Title1)
		end
	end, { Identifier1, Title1 })
	
	if FFlagNotificationStreamPromptsSessionCache then
		ReactModule.useEffect(function()
			-- upvalues: Text (copy), T2 (upval), UsePromptEntriesModuleResult2 (copy), T3 (upval), UsePromptEntriesModuleResultEntry2 (copy)
			if Text == nil then return end
			local Entry = T2[Text]
			
			if Entry ~= nil then
				local Flag = false
				
				for _, value in UsePromptEntriesModuleResult2 do
					if value.title == Entry then
						Flag = true
						break
					end
				end
				if not Flag then
					T3[Text] = true
					T2[Text] = nil
				end
			end
			if UsePromptEntriesModuleResultEntry2 ~= nil and UsePromptEntriesModuleResultEntry2.title ~= nil then
				T2[Text] = UsePromptEntriesModuleResultEntry2.title
			end
		end, {
			UsePromptEntriesModuleResult2,
			UsePromptEntriesModuleResultEntry2,
			Text
		})
		ReactModule.useEffect(function()
			-- upvalues: Text (copy), T2 (upval), isPromptTitleInStore (upval), UseMemoResult (copy), T3 (upval)
			return function()
				-- upvalues: Text (upval), T2 (upval), isPromptTitleInStore (upval), UseMemoResult (upval), T3 (upval)
				if Text == nil then return end
				local Entry = T2[Text]
				
				if Entry ~= nil and not isPromptTitleInStore(UseMemoResult.configKey, Entry) then
					T3[Text] = true
					T2[Text] = nil
				end
			end
		end, { Text, UseMemoResult })
	end
	local Flag2 = false
	
	if FFlagPromptsHandlerCoachmarkEnabled then
		for _, value in UsePromptEntriesModule(UseMemoResult.configKey, PromptStyleModule.Coachmark) do
			if value.config and value.identifier and value.title then
				Flag2 = true
				break
			end
		end
	end
	local ScrollAwayEnabled = FFlagSduiSurfaceBannerScrollAwaySticky and (FFlagAppIaScrollAway and AppNavBarModule.getScrollAwayEnabled())
	local HasUsePromptEntriesModuleResultEntry = UsePromptEntriesModuleResultEntry1 ~= nil or FFlagSduiSurfaceBannerAlwaysMounted
	local Frame = nil
	
	if IsPromptStyleMatch then
		Frame = if FFlagSduiSystemBannerComponent and (HasUsePromptEntriesModuleResultEntry and ScrollAwayEnabled) then ReactModule.createElement(SurfaceBannerModule, {
			identifier = if UsePromptEntriesModuleResultEntry1 then UsePromptEntriesModuleResultEntry1.identifier else nil,
			configKey = UseMemoResult.configKey,
			appPage = UseMemoResult.appPage,
			surfaceBannerContent = p1.surfaceBannerContent
		}) elseif FFlagSduiSystemBannerComponent and HasUsePromptEntriesModuleResultEntry then ReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0) }, {
			Layout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			SurfaceBanner = if UsePromptEntriesModuleResultEntry1 then ReactModule.createElement(SduiFeatureEntryPoint, {
				shouldDisplayLoading = false,
				shouldDisplayError = false,
				LayoutOrder = 1,
				configKey = UseMemoResult.configKey,
				identifier = UsePromptEntriesModuleResultEntry1.identifier,
				appPage = UseMemoResult.appPage,
				additionalAnalyticsData = if FFlagPromptsActionEventLoggingModule then {
					promptInstanceId = if UsePromptEntriesModuleResultEntry1.identifier then UsePromptEntriesModuleResultEntry1.identifier else nil
				} else nil
			}) else nil,
			ContentContainer = ReactModule.createElement("Frame", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0)
			}, {
				UIFlexItem = ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
				Content = p1.surfaceBannerContent
			})
		}) else p1.surfaceBannerContent
	elseif IsPromptStyleMatch1 then
		Frame = if UsePromptEntriesModuleResultEntry2 then ReactModule.createElement(SduiFeatureEntryPoint, {
			shouldDisplayLoading = false,
			shouldDisplayError = false,
			configKey = UseMemoResult.configKey,
			identifier = UsePromptEntriesModuleResultEntry2.identifier,
			appPage = UseMemoResult.appPage,
			additionalAnalyticsData = if FFlagPromptsActionEventLoggingModule then {
				promptInstanceId = if UsePromptEntriesModuleResultEntry2.identifier then UsePromptEntriesModuleResultEntry2.identifier else nil
			} else nil
		}) else p1.inlineBannerFallback
	end
	if (FFlagHomepagePromptsPaddingFix or IsEntryPointMatch) and IsPromptStyleMatch1 then
		local HasUsePromptEntriesModuleResultEntry1 = UsePromptEntriesModuleResult1[1] ~= nil
		
		if Frame ~= nil then
			local HasTopPadding: boolean = HasUsePromptEntriesModuleResultEntry1 and p1.topPadding ~= nil
			local HasBottomPadding = p1.bottomPadding ~= nil
			Frame = ReactModule.createElement(View, {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				padding = {
					top = if HasTopPadding then UDim.new(0, p1.topPadding) else nil,
					bottom = if HasBottomPadding then UDim.new(0, p1.bottomPadding) else nil
				}
			}, { InlineBanner = Frame })
		elseif HasUsePromptEntriesModuleResultEntry1 and p1.topPadding then
			Frame = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, p1.topPadding)
			})
		end
	end
	return if FFlagPromptsHandlerCoachmarkEnabled and Flag2 then ReactModule.createElement(ReactModule.Fragment, nil, {
		Slot = Frame,
		Coachmarks = ReactModule.createElement(CoachmarkRendererModule, { surfaceConfig = UseMemoResult, hasShownKey = EntryPoint })
	}) else Frame
end)

function MemoResult.resetFetchedSessionsForTests()
	-- upvalues: Tbl (copy), CurrentUserIds (copy), FFlagNotificationStreamPromptsSessionCache (copy), T (copy), T1 (copy), T2 (copy), T3 (copy)
	table.clear(Tbl)
	table.clear(CurrentUserIds)
	
	if FFlagNotificationStreamPromptsSessionCache then
		table.clear(T)
		table.clear(T1)
		table.clear(T2)
		table.clear(T3)
	end
end

return MemoResult