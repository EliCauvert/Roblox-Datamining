-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local _ = require(Parent.RoduxSquads)
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local GetRbxthumbWithTypeSizeAndOptionsFunction = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = require(Parent.UserLib).Utils.Constants
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local ConstantsModule = require(SquadsCore.Common.Constants)
local CryoModule = require(Parent.Cryo)
local SquadRegroupExperimentation = require(Parent.SocialExperiments).SquadRegroupExperimentation
local SquadExperienceInviteSourceModule = require(SquadsCore.Enums.SquadExperienceInviteSource)
local SquadToastActionsAndStatesModule = require(SquadsCore.Enums.SquadToastActionsAndStates)
local EventNamesModule = require(SquadsCore.Analytics.EventNames)
local SquadRegroupEntryPointModule = require(SquadsCore.Enums.SquadRegroupEntryPoint)
local SquadExternalContractContextModule = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local RegroupPromptNotificationStateModule = require(SquadsCore.Utils.RegroupPromptNotificationState)
local LoggerModule = require(SquadsCore.Logger)
local SerializeTableModule = require(SquadsCore.Utils.serializeTable)
local SetRegroupPromptShownModule = require(SquadsCore.Thunks.setRegroupPromptShown)
local GetSquadExperienceInviteStoreModule = require(SquadsCore.Stores.GetSquadExperienceInviteStore)
local GuiService = game:GetService("GuiService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local SquadRegroupPromptDebounceTimeMs = game:DefineFastInt("SquadRegroupPromptDebounceTimeMs", 20000)
local FFlagUseSignalsForSquadExperienceInvite = require(Parent.SharedFlags).FFlagUseSignalsForSquadExperienceInvite
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetResult = DataHydrationModule.Presence.PresenceStore.get()
local NormalizePresenceRawDataFunction = DataHydrationModule.Presence.normalizePresenceRawData
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: ReactModule (copy), SquadExternalContractContextModule (copy), UseLocalizationFunction (copy), UseDispatchFunction (copy), UseLocalUserIdFunction (copy), CryoModule (copy), SignalsModule (copy), GetResult (copy), UseSignalStateFunction (copy), FFlagUseSignalsForSquadExperienceInvite (copy), UseSelectorFunction (copy), SquadRegroupPromptDebounceTimeMs (copy), DashModule (copy), GetSquadExperienceInviteStoreModule (copy), PresenceType (copy), SquadRegroupExperimentation (copy), GuiService (copy), EventNamesModule (copy), RbxAnalyticsService (copy), SquadToastActionsAndStatesModule (copy), SquadRegroupEntryPointModule (copy), RegroupPromptNotificationStateModule (copy), LoggerModule (copy), SerializeTableModule (copy), SquadExperienceInviteSourceModule (copy), SetRegroupPromptShownModule (copy), RealtimeDeliveryModule (copy), ConstantsModule (copy), NormalizePresenceRawDataFunction (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy), Constants (copy)
	local UseContextResult = ReactModule.useContext(SquadExternalContractContextModule)
	local UseLocalizationResult = UseLocalizationFunction({
		RegroupPromptTitle = "Notifications.SquadRegroupPrompt.ToastLabel.ContinuePlayingTogether",
		RegroupPromptBody = "Notifications.SquadRegroupPrompt.ToastLabel.JoinANewServer",
		Dismiss = "Notifications.SquadRegroupPrompt.ToastAction.Dismiss",
		Join = "Notifications.SquadRegroupPrompt.ToastAction.Join"
	})
	local UseDispatchResult = UseDispatchFunction()
	local Number: number = tonumber(UseLocalUserIdFunction()) or 0
	local UseRefResult = ReactModule.useRef(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), p1 (copy)
		return CryoModule.List.map(p1.currentSquadMembers, function(p2)
			return p2.userId
		end)
	end, { p1.currentSquadMembers })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local T = {}
		
		for _, CurrentSquadMember in ipairs(p1.currentSquadMembers) do
			T[tostring(CurrentSquadMember.userId)] = true
		end
		return T
	end, { p1.currentSquadMembers })
	local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), GetResult (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval), GetResult (upval)
			local DataResults = {}
			
			for _, Value in ipairs(UseMemoResult) do
				local Text = tostring(Value)
				DataResults[Text] = GetResult.GetPresenceByUserId(Text).data(p2)
			end
			return DataResults
		end)
	end, { UseMemoResult })))
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), GetResult (upval)
		for _, Value in ipairs(UseMemoResult) do
			GetResult.RefreshPresenceByUserId((tostring(Value)))
		end
	end, { UseDispatchResult, UseMemoResult, Number })
	local UseRefResult1 = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseResult (copy)
		UseRefResult1.current = true
		UseResult()
		
		return function()
			-- upvalues: UseRefResult1 (upval)
			UseRefResult1.current = false
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p2)
		return if p2.Squad and p2.Squad.Squad then p2.Squad.Squad.currentExperienceInvite else nil
	end, {})
	local UseSelectorResult = if FFlagUseSignalsForSquadExperienceInvite then nil else UseSelectorFunction(UseResult1)
	local UseRefResult2 = ReactModule.useRef(nil)
	UseRefResult2.current = UseSelectorResult
	local SquadRegroupPromptDebounceTimeMsRatio = SquadRegroupPromptDebounceTimeMs / 1000
	local UseRefResult3 = ReactModule.useRef(nil)
	
	if UseRefResult3.current == nil then
		UseRefResult3.current = DashModule.debounce(function(List, InitiatorId, SquadId, Icon)
			-- upvalues: UseRefResult1 (copy), UseRefResult (copy), FFlagUseSignalsForSquadExperienceInvite (upval), GetSquadExperienceInviteStoreModule (upval), UseRefResult2 (copy), PresenceType (upval), SquadRegroupExperimentation (upval), GuiService (upval), UseLocalizationResult (copy), UseContextResult (copy), EventNamesModule (upval), RbxAnalyticsService (upval), SquadToastActionsAndStatesModule (upval), SquadRegroupEntryPointModule (upval), RegroupPromptNotificationStateModule (upval), LoggerModule (upval), SerializeTableModule (upval), UseDispatchResult (copy), SquadExperienceInviteSourceModule (upval), SetRegroupPromptShownModule (upval)
			if not UseRefResult1.current or UseRefResult.current or (if FFlagUseSignalsForSquadExperienceInvite then GetSquadExperienceInviteStoreModule(false).getHasCurrentExperienceInvite(false) else UseRefResult2.current ~= nil) then return end
			local Item = List[tostring(InitiatorId)]
			
			if Item == nil then return end
			for _, Value in pairs(List) do
				if Value and (Value.userPresenceType == PresenceType.Online or Value.userPresenceType == PresenceType.InGame and (Item.gameId ~= "" and (Value.gameId ~= "" and Item.gameId ~= Value.gameId))) then
					SquadRegroupExperimentation.logExposure()
					
					if not SquadRegroupExperimentation.getSquadRegroupEnabled() then break end
					local SendNotificationResult = nil
					SendNotificationResult = GuiService:SendNotification({
						Title = UseLocalizationResult.RegroupPromptTitle,
						Text = UseLocalizationResult.RegroupPromptBody,
						Icon = Icon,
						Buttons = {
							{
								Text = UseLocalizationResult.Dismiss,
								ButtonType = Enum.NotificationButtonType.Secondary,
								OnActivated = function()
									-- upvalues: UseContextResult (upval), EventNamesModule (upval), SquadId (copy), InitiatorId (copy), Item (copy), RbxAnalyticsService (upval), SquadToastActionsAndStatesModule (upval), SquadRegroupEntryPointModule (upval), RegroupPromptNotificationStateModule (upval), SendNotificationResult (ref), UseRefResult (upval)
									UseContextResult.fireSquadAnalytics(EventNamesModule.SquadRegroupPromptClicked, {
										clientTimestamp = os.time(),
										squadId = SquadId,
										initiatorId = InitiatorId,
										gameInstanceId = Item.gameId,
										rootPlaceId = Item.rootPlaceId,
										placeId = Item.placeId,
										universeId = Item.universeId,
										playSessionId = RbxAnalyticsService:GetPlaySessionId(),
										button = SquadToastActionsAndStatesModule.RegroupDismiss,
										entryPoint = SquadRegroupEntryPointModule.ToastPrompt
									})
									RegroupPromptNotificationStateModule.dismissNotification(SendNotificationResult)
									UseRefResult.current = false
								end
							},
							{
								Text = UseLocalizationResult.Join,
								ButtonType = Enum.NotificationButtonType.Primary,
								OnActivated = function()
									-- upvalues: Item (copy), UseContextResult (upval), LoggerModule (upval), SerializeTableModule (upval), UseDispatchResult (upval), SquadExperienceInviteSourceModule (upval), EventNamesModule (upval), SquadId (copy), InitiatorId (copy), RbxAnalyticsService (upval), SquadToastActionsAndStatesModule (upval), SquadRegroupEntryPointModule (upval), RegroupPromptNotificationStateModule (upval), SendNotificationResult (ref), UseRefResult (upval)
									local RootPlaceId = Item.rootPlaceId
									
									if UseContextResult.createExperienceInvite == nil then
										LoggerModule:warning("SquadRegroupEventReceiver: Join clicked but createExperienceInvite was not supplied in the external contract")
									elseif RootPlaceId == nil or RootPlaceId == "" then
										LoggerModule:warning("SquadRegroupEventReceiver: Join clicked but rootPlaceId is missing from local presence. localPresence={}", SerializeTableModule(Item))
									else
										UseDispatchResult(UseContextResult.createExperienceInvite(tostring(RootPlaceId), SquadExperienceInviteSourceModule.Regroup)):andThen(function(Result)
											-- upvalues: UseContextResult (upval), EventNamesModule (upval), SquadId (upval), InitiatorId (upval), Item (upval), RbxAnalyticsService (upval), SquadToastActionsAndStatesModule (upval), SquadRegroupEntryPointModule (upval)
											UseContextResult.fireSquadAnalytics(EventNamesModule.SquadRegroupPromptClicked, {
												clientTimestamp = os.time(),
												squadId = SquadId,
												initiatorId = InitiatorId,
												gameInstanceId = Item.gameId,
												rootPlaceId = Item.rootPlaceId,
												placeId = Item.placeId,
												universeId = Item.universeId,
												playSessionId = RbxAnalyticsService:GetPlaySessionId(),
												experienceInviteId = Result,
												button = SquadToastActionsAndStatesModule.RegroupJoin,
												entryPoint = SquadRegroupEntryPointModule.ToastPrompt
											})
										end):catch(function(Err)
											-- upvalues: LoggerModule (upval), SerializeTableModule (upval)
											LoggerModule:warning("SquadRegroupEventReceiver: createExperienceInvite failed. err={}", SerializeTableModule(Err))
										end)
									end
									RegroupPromptNotificationStateModule.dismissNotification(SendNotificationResult)
									UseRefResult.current = false
								end
							}
						}
					})
					UseRefResult.current = true
					RegroupPromptNotificationStateModule.setActive(SendNotificationResult, SquadId)
					UseContextResult.fireSquadAnalytics(EventNamesModule.SquadRegroupPromptShown, {
						clientTimestamp = os.time(),
						squadId = SquadId,
						initiatorId = InitiatorId,
						gameInstanceId = Item.gameId,
						rootPlaceId = Item.rootPlaceId,
						placeId = Item.placeId,
						universeId = Item.universeId,
						playSessionId = RbxAnalyticsService:GetPlaySessionId(),
						entryPoint = SquadRegroupEntryPointModule.ToastPrompt
					})
					
					if SquadId then
						UseDispatchResult(SetRegroupPromptShownModule(SquadId))
					end
					break
				end
			end
		end, SquadRegroupPromptDebounceTimeMsRatio, { leading = false, trailing = true })
	end
	RealtimeDeliveryModule.useRealtimeNamespace(ConstantsModule.PRESENCE_BULK_RTN_NAMESPACE, function(List)
		-- upvalues: UseMemoResult1 (copy), GetResult (upval), NormalizePresenceRawDataFunction (upval)
		if type(List) ~= "table" then return end
		for _, Player in ipairs(List) do
			local UserId = Player and Player.UserId
			
			if UserId ~= nil then
				local Text = tostring(UserId)
				
				if UseMemoResult1[Text] then
					local PresenceReport = Player and Player.PresenceReport
					
					if PresenceReport ~= nil then
						GetResult.UpdateUserPresence(Text, NormalizePresenceRawDataFunction(PresenceReport), { isUpdatedRealtime = true })
					end
				end
			end
		end
	end, { UseDispatchResult, p1.currentSquadId, UseMemoResult1 })
	RealtimeDeliveryModule.useRealtimeConnectionStateChanged(ConstantsModule.PRESENCE_BULK_RTN_NAMESPACE, function(ConnectionState, p2)
		-- upvalues: LoggerModule (upval), UseResult (copy)
		if ConnectionState == Enum.ConnectionState.Connected and p2 then
			LoggerModule:info("Connection re-established, fetching squad presences.")
			UseResult()
		end
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseSignalStateResult (copy), Number (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (upval), Constants (upval), UseRefResult3 (copy), p1 (copy)
		if not UseRefResult.current then
			local UseSignalStateResultEntry = UseSignalStateResult[tostring(Number)]
			local UniverseId = UseSignalStateResultEntry and UseSignalStateResultEntry.universeId ~= "" and UseSignalStateResultEntry.universeId or (UseSignalStateResultEntry and UseSignalStateResultEntry.gameId ~= "" and UseSignalStateResultEntry.gameId or nil)
			local RbxthumbWithTypeSizeAndOptions = if UniverseId == nil then nil else GetRbxthumbWithTypeSizeAndOptionsFunction(tostring(UniverseId), Constants.RbxthumbTypes.GameIcon, 128, false)
			UseRefResult3.current(UseSignalStateResult, Number, p1.currentSquadId, RbxthumbWithTypeSizeAndOptions)
		end
	end, { UseSignalStateResult, Number, p1.currentSquadId })
	
	return nil
end