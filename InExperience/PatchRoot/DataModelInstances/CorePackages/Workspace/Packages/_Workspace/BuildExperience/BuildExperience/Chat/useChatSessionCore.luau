local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatCaptureUploadConsistencyModule = require(BuildExperience.Flags.FFlagBuildChatCaptureUploadConsistency)
local FFlagBuildChatKeepSentImagePreviewsModule = require(BuildExperience.Flags.FFlagBuildChatKeepSentImagePreviews)
local FIntBuildChatPhotoMaxFileBytesModule = require(BuildExperience.Flags.FIntBuildChatPhotoMaxFileBytes)
local FFlagBuildExperienceChatOpenIdModule = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperiencePaywallBlockTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry)
local FFlagBuildExperiencePromptIsInExperienceTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local BuildAppStorageKeyEngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local FFlagBuildExperiencePrefillSkipsDraftPersistModule = require(BuildExperience.Flags.FFlagBuildExperiencePrefillSkipsDraftPersist)
local MessageBusService = game:GetService("MessageBusService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local UniverseCreateModule = require(Parent.DataHydration.UniverseCreate)
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceChatAccordionScrollAnchorModule = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildAdUpsellModule = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceLibrary = SharedFlagsModule.FFlagBuildExperienceLibrary
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlagsModule.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceNewGameChatDraftModule = require(BuildExperience.Flags.FFlagBuildExperienceNewGameChatDraft)
local FFlagBuildExperienceRestoreStoppedPromptModule = require(BuildExperience.Flags.FFlagBuildExperienceRestoreStoppedPrompt)
local ChatConstantsModule = require(script.Parent.chatConstants)
local ChatTypesModule = require(script.Parent.chatTypes)
local PastedTextAttachmentModule = require(script.Parent.pastedTextAttachment)
local PickedImageAttachmentModule = require(script.Parent.pickedImageAttachment)
local PickedTextFileAttachmentModule = require(script.Parent.pickedTextFileAttachment)
local GetRemainingImageAttachmentsModule = require(script.Parent.getRemainingImageAttachments)
local UseAttachmentLoadErrorTextModule = require(script.Parent.useAttachmentLoadErrorText)
local GetRemainingResourceAttachmentsModule = require(script.Parent.getRemainingResourceAttachments)
local GetPhotoAttachmentFlowModule = require(BuildExperience.FilePicker.getPhotoAttachmentFlow)
local ReadTextFileAsyncModule = require(BuildExperience.FilePicker.readTextFileAsync)
local StartPickedImageUploadModule = require(BuildExperience.FilePicker.startPickedImageUpload)
local CreatorAgentChatModule1 = require(script.Parent.creatorAgentChat)
local GetNewGameChatDraftKeyModule = require(script.Parent.getNewGameChatDraftKey)
local ParseSessionStreamModule = require(script.Parent.parseSessionStream)
local FFlagBuildExperienceAnswerFormModule = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local FFlagBuildExperienceInGameShellComposer = SharedFlagsModule.FFlagBuildExperienceInGameShellComposer
local GetActiveAnswerFormModule = if FFlagBuildExperienceAnswerFormModule then require(script.Parent.getActiveAnswerForm) else nil
local SessionPromptMessageFilterModule = require(script.Parent.sessionPromptMessageFilter)
local UseAgentRollbackRequestModule = require(script.Parent.useAgentRollbackRequest)
local UseChatScrollModule = require(script.Parent.useChatScroll)
local BuildAgentRollbackPromptModule = require(BuildExperience.utils.buildAgentRollbackPrompt)
local BeginBuildModelSendModule = require(script.Parent.beginBuildModelSend)
local UseBuildModelSessionModule = require(script.Parent.useBuildModelSession)
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local GetBuildCreatorCreditRefreshStoreModule = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local CreatorCreditModule = require(Parent.DataHydration.CreatorCredit)
local GetBuildModelSelectionStoreModule = require(BuildExperience.Stores.GetBuildModelSelectionStore)
local GetAgentRollbackRequestStoreModule = require(BuildExperience.Stores.GetAgentRollbackRequestStore)
local GetPlaytestLoadingStoreModule = require(Parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local _ = require(Parent.BuildExperiencePlaytestLaunch.createPlaytestLoadingStore)
local GetDefaultTemplatePlaceIdModule = require(BuildExperience.utils.getDefaultTemplatePlaceId)
local LaunchPlaytestWithLoadingStateModule = require(Parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local IsEnabled = CreatorAgentChatModule.experimentOverride.isEnabled()
local UseBuildInternalTestingModule = if FFlagBuildExperienceModelPickerModule and IsEnabled then require(script.Parent.useBuildInternalTesting) else nil
local BuildAppStorageModule = if BuildAppStorageKeyEngineFeature then require(BuildExperience.Storage.BuildAppStorage) else nil
local UploadCaptureAsyncModule = require(BuildExperience.utils.uploadCaptureAsync)
local Debug = CreatorAgentChatModule.debug
local RequestFailureKind = CreatorAgentChatModule.RequestFailureKind
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local ReportPickedImageUploadFinishedModule = require(BuildExperience.Telemetry.reportPickedImageUploadFinished)
local Signal = SignalsModule.createSignal(false)

local function noopSetAgentSpecVersion(_) end

local GameMessageId = MessageBusService:GetMessageId("Game", "onGameLeave")
local Signal1 = SignalsModule.createSignal({
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {},
	devProductByToolCallId = {}
})
local Signal2 = SignalsModule.createSignal({
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onAnswerBackByToolCallId = if FFlagBuildExperienceAnswerFormModule then {} else nil,
	onPlanAcceptedByToolCallId = {},
	onDevProductApprovedByToolCallId = {},
	onDevProductRejectedByToolCallId = {}
})
local Signal3 = SignalsModule.createSignal(nil)
local Signal4 = SignalsModule.createSignal({ session = nil, sessionId = nil, events = {} })

local function _(p1, Session, CasSessionId): boolean
	return p1 ~= nil and p1.session == Session and (CasSessionId == nil or CasSessionId == "" or (p1.sessionId == CasSessionId or p1.sessionId == nil and p1.session.getCasSessionId() == CasSessionId))
end

local _ = function(p1, UniverseId, SessionId): boolean
	local NoSessionId: boolean = p1.sessionId == nil or (SessionId == nil or p1.sessionId == SessionId)
	
	return (p1.universeId == nil or (UniverseId == nil or p1.universeId == UniverseId)) and NoSessionId
end

local _ = function(p1)
	return if p1.kind == "assistant_turn" and p1.isDone and p1.isOptimisticallyCancelled ~= true and p1.turnState ~= nil then p1.endSequenceId or p1.startSequenceId else nil
end

local _ = function(p1)
	local TurnFeedbackIds = p1.turnFeedbackIds
	
	return if TurnFeedbackIds == nil or typeof(TurnFeedbackIds) == "function" then nil else TurnFeedbackIds.turnId
end

local function noteLiveAdUpsellTurns(Current, Messages)
	for _, message in Messages do
		if message.kind == "assistant_turn" and message.startSequenceId ~= nil then
			local TurnFeedbackIds = message.turnFeedbackIds
			local TurnId = if TurnFeedbackIds == nil or typeof(TurnFeedbackIds) == "function" then nil else TurnFeedbackIds.turnId
			local IsLiveTurnId: boolean = TurnId ~= nil and Current.liveTurnIds[TurnId] == true
			local HistoryWatermarkSequenceId = Current.historyWatermarkSequenceId
			local IsHistoryWatermarkSequenceIdBelow: boolean = not message.isDone and (HistoryWatermarkSequenceId ~= nil and HistoryWatermarkSequenceId < message.startSequenceId)
			
			if IsLiveTurnId or IsHistoryWatermarkSequenceIdBelow then
				Current.liveTurnStartSequenceIds[message.startSequenceId] = true
			end
		end
	end
end

local function hasPendingLocalToolResponse(UseSignalStateResult): boolean
	-- upvalues: FFlagBuildExperienceManageDevProductModule (copy)
	for i in UseSignalStateResult.askUserByToolCallId do
		if not UseSignalStateResult.submittedToolCallIds[i] then
			return true
		end
	end
	for i1 in UseSignalStateResult.planByToolCallId do
		if not UseSignalStateResult.submittedToolCallIds[i1] then
			return true
		end
	end
	if FFlagBuildExperienceManageDevProductModule then
		for i2 in UseSignalStateResult.devProductByToolCallId do
			if not UseSignalStateResult.submittedToolCallIds[i2] then
				return true
			end
		end
	end
	return false
end

local _ = function(Text: string): string
	return string.gsub(Text, "^%s*(.-)%s*$", "%1")
end

local _ = function(p1, p2)
	local v1 = 8
	
	local function tryFocus()
		-- upvalues: p2 (copy), p1 (copy), v1 (ref), tryFocus (copy)
		if p2() then return end
		local Current = p1.current
		
		if Current then
			Current.focus()
			
			return
		end
		v1 -= 1
		
		if v1 > 0 then
			task.delay(0, tryFocus)
		end
	end
	
	task.defer(tryFocus)
end

local _ = function(Current)
	local CasSessionId = Current.getCasSessionId()
	
	if typeof(CasSessionId) == "string" and CasSessionId ~= "" then
		return CasSessionId
	else
		local UniverseId = Current.universeId
		local PlaceId = Current.placeId
		
		return if UniverseId == nil or PlaceId == nil then nil else `{UniverseId}:{PlaceId}`
	end
end

local _ = function(p1, Enabled, p2, p3, SetupErrorText)
	local v1: boolean = Enabled == true and p2 == nil and p3 ~= nil
	
	return if p1 == nil and not v1 then nil else { setupErrorText = SetupErrorText }
end

return function(p1)
	-- upvalues: FFlagBuildExperienceModelPickerModule (copy), ReactModule (copy), GetBuildCreatorCreditRefreshStoreModule (copy), LocalizationRoactContext (copy), LocalizationStringsModule (copy), SignalsReactModule (copy), LocalUserIdStore (copy), FFlagBuildExperienceLibrary (copy), FFlagBuildAdUpsellModule (copy), CreatorAgentChatModule (copy), GetAgentRollbackRequestStoreModule (copy), UseBuildModelSessionModule (copy), Signal4 (copy), SignalsModule (copy), noopSetAgentSpecVersion (copy), IsEnabled (copy), UseBuildInternalTestingModule (copy), FFlagBuildChatKeepSentImagePreviewsModule (copy), Signal1 (copy), Signal2 (copy), Signal3 (copy), ParseSessionStreamModule (copy), SessionPromptMessageFilterModule (copy), Signal (copy), hasPendingLocalToolResponse (copy), noteLiveAdUpsellTurns (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (copy), BuildAppStorageKeyEngineFeature (copy), FFlagBuildExperienceNewGameChatDraftModule (copy), FFlagBuildExperienceRestoreStoppedPromptModule (copy), ReactUtilsModule (copy), UseChatScrollModule (copy), GetPlaytestLoadingStoreModule (copy), MessageBusService (copy), GameMessageId (copy), BuildAppStorageModule (copy), AppLifecycleObserverService (copy), GetNewGameChatDraftKeyModule (copy), FFlagBuildChatAttachTextFilesModule (copy), ChatTypesModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), ReadTextFileAsyncModule (copy), PickedTextFileAttachmentModule (copy), GetRemainingResourceAttachmentsModule (copy), FFlagBuildChatAttachPhotosModule (copy), ReportPickedImageUploadFinishedModule (copy), PickedImageAttachmentModule (copy), FFlagBuildChatCaptureUploadConsistencyModule (copy), UploadCaptureAsyncModule (copy), ChatConstantsModule (copy), GetPhotoAttachmentFlowModule (copy), GetRemainingImageAttachmentsModule (copy), StartPickedImageUploadModule (copy), FIntBuildChatPhotoMaxFileBytesModule (copy), UseAttachmentLoadErrorTextModule (copy), FFlagBuildExperienceAnswerFormModule (copy), CreatorAgentChatModule1 (copy), BeginBuildModelSendModule (copy), CreatorCreditModule (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (copy), FFlagBuildExperienceChatOpenIdModule (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), BuildAgentRollbackPromptModule (copy), UseAgentRollbackRequestModule (copy), GetBuildModelSelectionStoreModule (copy), UniverseCreateModule (copy), GetDefaultTemplatePlaceIdModule (copy), Debug (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), UniverseConfigurationModule (copy), RequestFailureKind (copy), PastedTextAttachmentModule (copy), LaunchPlaytestWithLoadingStateModule (copy), GetActiveAnswerFormModule (copy), FFlagBuildExperienceChatAccordionScrollAnchorModule (copy)
	if FFlagBuildExperienceModelPickerModule then
		ReactModule.useEffect(function()
			-- upvalues: GetBuildCreatorCreditRefreshStoreModule (upval)
			return GetBuildCreatorCreditRefreshStoreModule(false).acquire()
		end, {})
	end
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local FormatResult = UseContextResult:Format(LocalizationStringsModule.CHAT_CREATE_UNIVERSE_ERROR)
	local FormatResult1 = UseContextResult:Format(LocalizationStringsModule.CHAT_CAPTURE_UPLOAD_ERROR)
	local UseSignalStateResult = if FFlagBuildExperienceModelPickerModule then SignalsReactModule.useSignalState(LocalUserIdStore.getCurrentUserId) else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseStateResult3 = if FFlagBuildExperienceModelPickerModule and UseStateResult ~= nil and UseStateResult.accountId ~= UseSignalStateResult then nil else UseStateResult
	local UseStateResult4 = if FFlagBuildExperienceModelPickerModule and UseStateResult1 ~= nil and UseStateResult1.accountId ~= UseSignalStateResult then nil else UseStateResult1
	local UseRefResult = ReactModule.useRef(true)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		return UseRefResult.current
	end, { UseRefResult })
	local PlaceId = p1.placeId
	local UniverseId = p1.universeId
	local SessionId = p1.sessionId
	
	if UseStateResult3 ~= nil then
		PlaceId = UseStateResult3.placeId
		UniverseId = UseStateResult3.universeId
		SessionId = UseStateResult3.sessionId
	end
	if (SessionId == nil or SessionId == "") and (UseStateResult4 ~= nil and UseStateResult4.universeId == UniverseId and UseStateResult4.placeId == PlaceId) then
		SessionId = UseStateResult4.sessionId
	end
	local NoHydrateHistoryWhen = p1.hydrateHistoryWhen == nil or p1.hydrateHistoryWhen
	local NoSendMessageWhen = p1.sendMessageWhen == nil or p1.sendMessageWhen
	local IsIsLibraryChat: boolean = FFlagBuildExperienceLibrary and p1.isLibraryChat == true
	local Current = if FFlagBuildAdUpsellModule then ReactModule.useRef(p1.trackAdUpsellTurns == true).current else false
	local CreatorAgentChatStore = CreatorAgentChatModule.getCreatorAgentChatStore()
	local AgentRollbackRequestStoreModule = GetAgentRollbackRequestStoreModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UniverseId (ref), CreatorAgentChatStore (copy), PlaceId (ref), SessionId (ref)
		return if UniverseId == nil then nil else CreatorAgentChatStore.getSessionForProject(UniverseId, PlaceId, SessionId)
	end, {
		UniverseId,
		PlaceId,
		SessionId,
		CreatorAgentChatStore,
		UseSignalStateResult
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref)
		if UseMemoResult ~= nil and SessionId ~= nil and SessionId ~= "" then
			UseMemoResult.setCasSessionId(SessionId)
			
			return
		end
	end, { UseMemoResult, SessionId })
	local UseMemoResult1 = nil
	local v1 = nil
	local v2 = false
	local v3 = nil
	
	if FFlagBuildExperienceModelPickerModule then
		local UseRefResult1 = ReactModule.useRef(true)
		v1 = UseRefResult1
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult1 (copy)
			UseRefResult1.current = true
			
			return function()
				-- upvalues: UseRefResult1 (upval)
				UseRefResult1.current = false
			end
		end, { UseRefResult1 })
		UseMemoResult1 = ReactModule.useMemo(function()
			return { pending = false, mounted = true }
		end, {
			UseSignalStateResult,
			p1.modelSelectionDraftId,
			p1.universeId,
			p1.placeId,
			p1.sessionId
		})
		v2, v130 = ReactModule.useState(false)
		local UseMemoResult2 = UseMemoResult1
		local Callback = v3
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseMemoResult2 (copy), Callback (copy)
			UseMemoResult2.mounted = true
			Callback(false)
			
			return function()
				-- upvalues: UseMemoResult2 (upval)
				UseMemoResult2.mounted = false
			end
		end, { UseMemoResult2, Callback })
	end
	local UseBuildModelSessionModuleResult = if FFlagBuildExperienceModelPickerModule then UseBuildModelSessionModule(UniverseId, p1.modelSelectionDraftId, UseMemoResult) else nil
	local UseSignalStateResult1 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), Signal4 (upval), SignalsModule (upval)
		return if UseMemoResult == nil then Signal4 else SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			return {
				session = UseMemoResult,
				sessionId = UseMemoResult.getCasSessionId(),
				events = UseMemoResult.getMergedHistory(p2)
			}
		end)
	end, { UseMemoResult })))
	local CasSessionId = if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()
	local PreviewHash = nil
	local UseResult1: (any) -> () = noopSetAgentSpecVersion
	local v4 = nil
	local v5 = nil
	local InternalTesting = nil
	
	if FFlagBuildExperienceModelPickerModule and IsEnabled then
		InternalTesting, v138 = UseBuildInternalTestingModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, UseMemoResult, p1.sessionId)
		PreviewHash = if InternalTesting == nil then nil else InternalTesting.previewHash
		
		UseResult1 = function(p2)
			-- upvalues: InternalTesting (ref)
			if InternalTesting ~= nil then
				InternalTesting.onSelect()
				InternalTesting.onSaveSpec(p2, InternalTesting.previewSpecName)
			end
		end
	elseif IsEnabled then
		local UseRefResult20 = ReactModule.useRef(nil)
		
		if UseRefResult20.current == nil then
			UseRefResult20.current = CreatorAgentChatModule.experimentOverride.createPendingKey()
		end
		local Current1 = UseRefResult20.current
		v4 = Current1
		local UseRefResult21 = ReactModule.useRef(false)
		v5 = UseRefResult21
		local Key = CreatorAgentChatModule.experimentOverride.getKey(CasSessionId) or Current1
		PreviewHash = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: CreatorAgentChatModule (upval), Key (copy)
			return CreatorAgentChatModule.experimentOverride.getStateSignal(Key)
		end, { Key }))).specVersion
		UseResult1 = ReactModule.useCallback(function(p2)
			-- upvalues: UseMemoResult (copy), CreatorAgentChatModule (upval), Current1 (copy), UseRefResult21 (copy)
			local Key = CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId())
			
			if Key == nil then
				Key = Current1
				UseRefResult21.current = true
				
				if UseMemoResult ~= nil then
					UseMemoResult.setPendingExperimentKey(Current1)
				end
			end
			CreatorAgentChatModule.experimentOverride.set(Key, p2)
		end, { UseMemoResult, Current1 })
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), UseRefResult21 (copy), Current1 (copy)
			if UseMemoResult ~= nil and UseRefResult21.current then
				UseMemoResult.setPendingExperimentKey(Current1)
				
				return
			end
		end, { UseMemoResult, Current1 })
		ReactModule.useEffect(function()
			-- upvalues: CreatorAgentChatModule (upval), Current1 (copy)
			return function()
				-- upvalues: CreatorAgentChatModule (upval), Current1 (upval)
				CreatorAgentChatModule.experimentOverride.clear(Current1)
			end
		end, { Current1 })
	end
	local Events = if UseSignalStateResult1.session == UseMemoResult and UseSignalStateResult1.sessionId == CasSessionId then UseSignalStateResult1.events else {}
	local IsNotSessionIdMatch: boolean = SessionId ~= nil and SessionId ~= "" or UniverseId ~= nil and UniverseId ~= 0
	local Inverted: boolean = NoHydrateHistoryWhen and (UseMemoResult ~= nil and (IsNotSessionIdMatch and not (UseMemoResult.hasLoadedHistory() and #Events > 0)))
	local UseStateResult2_5 = nil
	local UseStateResult9
	UseStateResult9, UseStateResult2_5 = ReactModule.useState(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UniverseId (ref), NoHydrateHistoryWhen (copy), Inverted (copy)
		return {
			session = UseMemoResult,
			sessionId = SessionId,
			universeId = UniverseId,
			hydrateHistoryWhen = NoHydrateHistoryWhen,
			isLoading = Inverted
		}
	end)
	local IsHydrateHistoryWhenMatch: boolean = UseStateResult9 ~= nil and (UseStateResult9.session == UseMemoResult and (UseStateResult9.sessionId == SessionId and UseStateResult9.universeId == UniverseId) and UseStateResult9.hydrateHistoryWhen == NoHydrateHistoryWhen)
	local NoIsLoading: boolean = if IsHydrateHistoryWhenMatch then not UseStateResult9.isLoading else not Inverted
	local NoNoIsLoading: boolean = not NoIsLoading or UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local UseStateResult10, UseStateResult2_6 = ReactModule.useState(nil)
	local v6 = nil
	local Callback3 = nil
	
	if FFlagBuildChatKeepSentImagePreviewsModule then
		v6, Callback3 = ReactModule.useState({})
	end
	local UseStateResult11, UseStateResult2_7 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_7 (copy)
		UseStateResult2_7(nil)
	end, { UseMemoResult, SessionId })
	local SessionId1 = SessionId
	local NoSessionId: boolean = UseStateResult11 ~= nil and UseStateResult11.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (UseStateResult11.sessionId == SessionId1 or UseStateResult11.sessionId == nil and UseStateResult11.session.getCasSessionId() == SessionId1))
	local UseStateResult12 = if NoSessionId then UseStateResult11 else nil
	local UseStateResult13, UseStateResult2_8 = ReactModule.useState(nil)
	local UseRefResult22 = ReactModule.useRef(nil)
	local UseRefResult23 = ReactModule.useRef(nil)
	local UseRefResult24 = ReactModule.useRef(0)
	local UseRefResult25 = nil
	local v7 = false
	local Callback2 = nil
	
	if FFlagBuildExperienceModelPickerModule then
		UseRefResult25 = ReactModule.useRef(nil)
		v7, Callback2 = ReactModule.useState(false)
		local UseRefResult26 = UseRefResult25
		local Callback1 = Callback2
		ReactModule.useLayoutEffect(function()
			-- upvalues: IsEnabled (upval), UseRefResult26 (copy), UseRefResult23 (copy), p1 (copy), Callback1 (copy), UseStateResult2_6 (copy)
			if IsEnabled and UseRefResult26.current ~= nil and not UseRefResult26.current.started and UseRefResult23.current ~= nil and p1.sessionId ~= nil and p1.sessionId ~= "" and UseRefResult23.current.sessionId ~= p1.sessionId then
				UseRefResult26.current.attempt.release()
				UseRefResult26.current = nil
			end
			if UseRefResult26.current == nil then
				Callback1(false)
				UseStateResult2_6(nil)
			end
			return function()
				-- upvalues: UseRefResult26 (upval)
				local Current = UseRefResult26.current
				
				if Current ~= nil and (not Current.started or not Current.attempt.isCurrent()) then
					Current.attempt.release()
					UseRefResult26.current = nil
					
					if Current.onTerminal ~= nil then
						Current.onTerminal()
					end
				end
			end
		end, {
			if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry,
			p1.sessionId,
			Callback1,
			UseStateResult2_6
		})
	end
	local UseRefResult27 = ReactModule.useRef(nil)
	local UseResult21 = ReactModule.useCallback(function(Current, Session)
		-- upvalues: UseRefResult22 (copy), UseRefResult23 (copy), UseStateResult2_8 (copy)
		assert(Current == nil or Session ~= nil, "Active turns require an owning session")
		UseRefResult22.current = Current
		UseRefResult23.current = if Current == nil then nil else { session = Session, sessionId = Session.getCasSessionId() }
		UseStateResult2_8(Current)
	end, { UseStateResult2_8 })
	local Current2 = UseRefResult23.current
	local SessionId2 = SessionId
	local NoSessionId1: boolean = Current2 ~= nil and Current2.session == UseMemoResult and (SessionId2 == nil or SessionId2 == "" or (Current2.sessionId == SessionId2 or Current2.sessionId == nil and Current2.session.getCasSessionId() == SessionId2))
	local UseStateResult14 = if NoSessionId1 then UseStateResult13 else nil
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(if UseStateResult14 == nil then Signal1 else UseStateResult14.getOptimisticLocalTools)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(if UseStateResult14 == nil then Signal2 else UseStateResult14.getLocalToolActions)
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(if UseStateResult14 == nil then Signal3 else UseStateResult14.getSetupErrorText)
	local UseSignalStateResult5 = nil
	UseSignalStateResult5 = if UseSignalStateResult4 == nil then UseSignalStateResult4 else UseContextResult:Format(UseSignalStateResult4)
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult14 (copy), p1 (copy), UseMemoResult (copy), UseStateResult10 (copy), UseSignalStateResult5 (ref)
		local SetupErrorText = UseSignalStateResult5
		local HasUseStateResult: boolean = p1.createUniverseOnFirstPrompt == true and UseMemoResult == nil and UseStateResult10 ~= nil
		
		return if UseStateResult14 == nil and not HasUseStateResult then nil else { setupErrorText = SetupErrorText }
	end, {
		UseStateResult14,
		p1.createUniverseOnFirstPrompt,
		UseStateResult10,
		UseMemoResult,
		UseSignalStateResult5
	})
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: ParseSessionStreamModule (upval), Events (copy), UseMemoResult (copy), SessionId (ref), UniverseId (ref), PlaceId (ref), UseSignalStateResult2 (copy), UseStateResult10 (copy), SessionPromptMessageFilterModule (upval), UseMemoResult4 (copy), UseStateResult12 (copy), FFlagBuildChatKeepSentImagePreviewsModule (upval), v6 (ref)
		return ParseSessionStreamModule(Events, {
			sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
			universeId = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId,
			placeId = if UseMemoResult == nil then PlaceId else UseMemoResult.placeId,
			optimisticLocalTools = UseSignalStateResult2,
			pendingUserMessage = if UseStateResult10 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult10.text) then nil else UseStateResult10.text,
			pendingUserImages = if UseStateResult10 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult10.text) then nil else UseStateResult10.images,
			pendingUserResourceAttachments = if UseStateResult10 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult10.text) then nil else UseStateResult10.resourceAttachments,
			pendingUserMessageAfterSequenceId = if UseStateResult10 == nil then nil else UseStateResult10.afterSequenceId,
			liveAssistantMessage = UseMemoResult4,
			optimisticCancelledStartSequenceId = if UseStateResult12 == nil then nil else UseStateResult12.startSequenceId,
			sentImagesByUri = if FFlagBuildChatKeepSentImagePreviewsModule then v6 else nil
		})
	end, {
		Events, UseMemoResult, SessionId, UniverseId, PlaceId, UseSignalStateResult2,
		UseStateResult10, UseMemoResult4, UseStateResult12,
		if FFlagBuildChatKeepSentImagePreviewsModule then v6 else nil
	})
	local UseRefResult28 = if Current then ReactModule.useRef({
		isInitialized = false,
		lastProcessedSequenceId = nil,
		universeId = UniverseId,
		sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
		historyWatermarkSequenceId = UseMemoResult5.latestSequenceId,
		liveTurnIds = {},
		liveTurnStartSequenceIds = {}
	}) else nil
	local UseResult22 = if UseRefResult28 == nil then nil else ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult28 (ref)
		if p2 ~= nil then
			UseRefResult28.current.liveTurnIds[p2] = true
		end
	end, { UseRefResult28 })
	local Messages = UseMemoResult5.messages
	local HasNextHistoryPageToken: boolean = UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local NoUseMemoResult = UseMemoResult == nil or (not IsNotSessionIdMatch or UseMemoResult.hasLoadedHistory())
	local NoUseMemoResult1: boolean = NoIsLoading and (NoUseMemoResult and (UseMemoResult == nil or (#Messages > 0 or not HasNextHistoryPageToken)))
	local NoHasNextHistoryPageToken: boolean = NoUseMemoResult1 and not HasNextHistoryPageToken
	local SubagentTaskState = UseMemoResult5.subagentTaskState
	local IncludesPublishTool = UseMemoResult5.includesPublishTool
	local Message = Messages[#Messages]
	local UseSignalStateResult6 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: PlaceId (ref), AgentRollbackRequestStoreModule (copy), Signal (upval)
		return if PlaceId == nil then Signal else AgentRollbackRequestStoreModule.getIsPendingForPlaceId(PlaceId)
	end, { PlaceId, AgentRollbackRequestStoreModule })))
	local HasUseStateResult = UseStateResult14 ~= nil or (if Message == nil or Message.kind ~= "assistant_turn" then UseSignalStateResult6 else not Message.isDone or UseSignalStateResult6)
	local HasPendingLocalToolResponse = HasUseStateResult and (not UseSignalStateResult6 and hasPendingLocalToolResponse(UseSignalStateResult2))
	local ActiveTurnState = UseMemoResult5.activeTurnState
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult14 (copy), ActiveTurnState (copy)
		if UseStateResult14 ~= nil and ActiveTurnState ~= nil then
			UseStateResult14.syncFromTurnState(ActiveTurnState)
			
			return
		end
	end, { UseStateResult14, ActiveTurnState })
	
	if Current then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseRefResult28 (ref), UseMemoResult (copy), UniverseId (ref), SessionId (ref), UseMemoResult5 (copy), NoUseMemoResult1 (copy), noteLiveAdUpsellTurns (upval), Messages (copy)
			local OnAssistantTurnCompletedFunction: (any) -> () = p1.onAssistantTurnCompleted
			local UseRefResult = UseRefResult28
			local UniverseId1 = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId or UniverseId
			local SessionId1 = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId
			local Current = UseRefResult.current
			local NoSessionId: boolean = Current.sessionId == nil or (SessionId1 == nil or Current.sessionId == SessionId1)
			
			if (Current.universeId == nil or (UniverseId1 == nil or Current.universeId == UniverseId1)) and NoSessionId then
				Current.universeId = UniverseId1 or Current.universeId
				Current.sessionId = SessionId1 or Current.sessionId
			else
				Current = {
					isInitialized = false,
					lastProcessedSequenceId = nil,
					universeId = UniverseId1,
					sessionId = SessionId1,
					historyWatermarkSequenceId = UseMemoResult5.latestSequenceId,
					liveTurnIds = {},
					liveTurnStartSequenceIds = {}
				}
				UseRefResult.current = Current
			end
			if not NoUseMemoResult1 then
				Current.historyWatermarkSequenceId = Current.historyWatermarkSequenceId or UseMemoResult5.latestSequenceId
				noteLiveAdUpsellTurns(Current, Messages)
				
				return
			end
			if not Current.isInitialized then
				Current.isInitialized = true
				noteLiveAdUpsellTurns(Current, Messages)
				local v8: number? = nil
				
				for liveTurnStartSequenceId in Current.liveTurnStartSequenceIds do
					if v8 == nil or liveTurnStartSequenceId < v8 then
						v8 = liveTurnStartSequenceId
					end
				end
				if v8 == nil then
					Current.lastProcessedSequenceId = Current.historyWatermarkSequenceId or UseMemoResult5.latestSequenceId
				else
					Current.lastProcessedSequenceId = v8 - 1
				end
				Current.liveTurnIds = {}
				Current.liveTurnStartSequenceIds = {}
			end
			if UniverseId1 == nil or UniverseId1 == 0 then return end
			local LastProcessedSequenceId = Current.lastProcessedSequenceId or -1
			
			for _, message in Messages do
				local EndSequenceId = if message.kind == "assistant_turn" and message.isDone and message.isOptimisticallyCancelled ~= true and message.turnState ~= nil then message.endSequenceId or message.startSequenceId else nil
				
				if EndSequenceId ~= nil and EndSequenceId > LastProcessedSequenceId then
					if OnAssistantTurnCompletedFunction ~= nil then
						OnAssistantTurnCompletedFunction({
							universeId = UniverseId1,
							sessionId = message.sessionId or SessionId1,
							turnState = message.turnState,
							latestSequenceId = EndSequenceId
						})
					end
					Current.lastProcessedSequenceId = EndSequenceId
					LastProcessedSequenceId = EndSequenceId
				end
			end
		end, {
			p1.onAssistantTurnCompleted, UseMemoResult, UniverseId, SessionId,
			NoUseMemoResult1, Messages, UseMemoResult5.latestSequenceId
		})
	end
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding("")
	local UseStateResult15, UseStateResult2_9 = ReactModule.useState(nil)
	local UseStateResult16, UseStateResult2_10 = ReactModule.useState(false)
	local UseResult23 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_9 (copy), UseStateResult2_10 (copy)
		UseStateResult2_9(p2)
		UseStateResult2_10(false)
	end, {})
	local UseResult24 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_9 (copy), UseStateResult2_10 (copy)
		UseStateResult2_9(p2)
		UseStateResult2_10(true)
	end, {})
	local UseRefResult29 = ReactModule.useRef("")
	local UseRefResult3 = nil
	
	if FFlagBuildExperienceInGameShellComposer then
		local UseRefResult2 = ReactModule.useRef(p1.onComposerTextChanged)
		UseRefResult2.current = p1.onComposerTextChanged
		UseRefResult3 = UseRefResult2
	end
	local UseRefResult4 = ReactModule.useRef("")
	local UseRefResult5 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useRef(nil) else nil
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseRefResult7 = ReactModule.useRef(CasSessionId)
	local UseRefResult8 = ReactModule.useRef(nil)
	UseRefResult7.current = CasSessionId
	local NoUniverseId: boolean = p1.createUniverseOnFirstPrompt == true and UniverseId == nil
	local IsCreateUniverseOnFirstPrompt = p1.createUniverseOnFirstPrompt == true
	local UseRefResult9 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useRef(IsCreateUniverseOnFirstPrompt) else { current = IsCreateUniverseOnFirstPrompt }
	UseRefResult9.current = IsCreateUniverseOnFirstPrompt
	local UseRefResult10 = if FFlagBuildExperienceRestoreStoppedPromptModule then ReactModule.useRef(nil) else nil
	local UseRefResult11 = ReactModule.useRef({})
	local UseRefResult12 = ReactModule.useRef(0)
	local UseStateResult5, UseStateResult2_2 = ReactModule.useState({})
	local UseRefResult13 = ReactModule.useRef({})
	local UseStateResult6, UseStateResult2_3 = ReactModule.useState({})
	local UseRefResult14 = ReactModule.useRef({})
	local UseRefResult15 = ReactModule.useRef({ universeId = p1.universeId, placeId = p1.placeId })
	local UseRefResult16 = ReactModule.useRef(nil)
	local UseClockResult = ReactUtilsModule.useClock()
	local UseChatScrollModuleResult = UseChatScrollModule(IsIsLibraryChat)
	local UseResult2 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: GetPlaytestLoadingStoreModule (upval)
		GetPlaytestLoadingStoreModule().setAgentStatusForPlaceId(p2, p3)
	end, {})
	local UseResult3 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseChatScrollModuleResult (copy), UseMemoResult (copy)
		local function v304()
			-- upvalues: Callback (copy)
			return Callback ~= nil and Callback()
		end
		
		UseChatScrollModuleResult.captureDistanceFromBottom()
		
		if UseMemoResult ~= nil then
			UseMemoResult.requestOlderHistoryWhile(v304, function()
				-- upvalues: UseChatScrollModuleResult (upval)
				return UseChatScrollModuleResult.isNearTopRef.current
			end)
			
			return
		end
	end, { UseMemoResult, UseChatScrollModuleResult })
	local UseResult4 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseMemoResult (copy), UseChatScrollModuleResult (copy), UseResult3 (copy)
		task.delay(0.1, function()
			-- upvalues: Callback (copy), UseMemoResult (upval), UseChatScrollModuleResult (upval), UseResult3 (upval)
			if Callback() then return end
			if UseMemoResult == nil then return end
			if UseMemoResult.getNextHistoryPageToken() == nil then return end
			if UseChatScrollModuleResult.isNearTopRef.current then
				UseResult3(Callback)
				
				return
			end
		end)
	end, { UseResult3, UseChatScrollModuleResult, UseMemoResult })
	local UseResult5 = ReactModule.useCallback(function(p2)
		-- upvalues: UseMemoResult (copy), UseResult4 (copy)
		if UseMemoResult == nil then return end
		if UseMemoResult.getNextHistoryPageToken() ~= nil then
			UseResult4(p2)
			
			return
		end
	end, { UseResult4, UseMemoResult })
	local UseRefResult17 = ReactModule.useRef(UseResult5)
	UseRefResult17.current = UseResult5
	ReactModule.useEffect(function()
		-- upvalues: UseChatScrollModuleResult (copy), UseResult3 (copy)
		UseChatScrollModuleResult.setOnScrolledToTop(function()
			-- upvalues: UseResult3 (upval)
			UseResult3(nil)
		end)
		
		return function()
			-- upvalues: UseChatScrollModuleResult (upval)
			UseChatScrollModuleResult.setOnScrolledToTop(nil)
		end
	end, { UseChatScrollModuleResult.setOnScrolledToTop, UseResult3 })
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseMemoResult (copy), UseStateResult2_5 (ref), SessionId (ref), UniverseId (ref), UseRefResult17 (copy), IsIsLibraryChat (copy), UseRefResult22 (copy), FFlagBuildExperienceModelPickerModule (upval), CreatorAgentChatStore (copy), UseStateResult2_1 (copy), PlaceId (ref), UseSignalStateResult (ref)
		if NoHydrateHistoryWhen and UseMemoResult ~= nil then
			local Flag = false
			
			local function _(IsLoading)
				-- upvalues: UseStateResult2_5 (upval), Flag (ref), UseMemoResult (upval), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval)
				if UseStateResult2_5 ~= nil and not Flag then
					UseStateResult2_5({
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen,
						isLoading = IsLoading
					})
					
					return
				end
			end
			
			local Inverted = not (UseMemoResult.hasLoadedHistory() and #UseMemoResult.getMergedHistory(false) > 0)
			
			if UseStateResult2_5 ~= nil and not Flag then
				UseStateResult2_5({
					session = UseMemoResult,
					sessionId = SessionId,
					universeId = UniverseId,
					hydrateHistoryWhen = NoHydrateHistoryWhen,
					isLoading = Inverted
				})
			end
			local CasSessionId = SessionId
			
			local function isHydrateCancelled(): boolean
				-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval)
				return if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId
			end
			
			local _ = function()
				-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval), UseRefResult17 (upval), isHydrateCancelled (copy)
				if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
					UseRefResult17.current(isHydrateCancelled)
					
					return
				end
			end
			
			local function hydrateKnownSession(CasSessionId1)
				-- upvalues: UseMemoResult (upval), IsIsLibraryChat (upval), UseRefResult22 (upval), UseStateResult2_5 (upval), Flag (ref), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), FFlagBuildExperienceModelPickerModule (upval), CasSessionId (copy), UseRefResult17 (upval), isHydrateCancelled (copy)
				UseMemoResult.setCasSessionId(CasSessionId1)
				
				if not IsIsLibraryChat or UseRefResult22.current == nil then
					if IsIsLibraryChat or not UseMemoResult.hasLoadedHistory() or #UseMemoResult.getMergedHistory(false) <= 0 or FFlagBuildExperienceModelPickerModule and not UseMemoResult.hasObservedModels(false) then
						if UseMemoResult.refreshSession(isHydrateCancelled, true) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
							UseRefResult17.current(isHydrateCancelled)
						end
						if UseStateResult2_5 ~= nil then
							if Flag then return end
							UseStateResult2_5({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
						return
					else
						if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
							UseRefResult17.current(isHydrateCancelled)
						end
						if UseStateResult2_5 ~= nil then
							if Flag then return end
							UseStateResult2_5({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
						return
					end
				elseif UseStateResult2_5 ~= nil then
					if Flag then return end
					UseStateResult2_5({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
				end
			end
			
			task.spawn(function()
				-- upvalues: SessionId (upval), IsIsLibraryChat (upval), UseMemoResult (upval), hydrateKnownSession (copy), FFlagBuildExperienceModelPickerModule (upval), UniverseId (upval), UseStateResult2_5 (upval), Flag (ref), NoHydrateHistoryWhen (upval), CreatorAgentChatStore (upval), CasSessionId (copy), UseStateResult2_1 (upval), PlaceId (upval), UseSignalStateResult (upval)
				local CasSessionId1 = SessionId
				
				if IsIsLibraryChat and (CasSessionId1 == nil or CasSessionId1 == "") then
					CasSessionId1 = UseMemoResult.getCasSessionId()
				end
				if CasSessionId1 ~= nil and CasSessionId1 ~= "" then
					hydrateKnownSession(CasSessionId1)
					
					return
				end
				if FFlagBuildExperienceModelPickerModule then
					local CasSessionId2 = UseMemoResult.getCasSessionId()
					
					if CasSessionId2 ~= nil and UseMemoResult.hasLoadedHistory() and #UseMemoResult.getMergedHistory(false) > 0 and not UseMemoResult.hasObservedModels(false) then
						hydrateKnownSession(CasSessionId2)
						
						return
					end
				end
				if UniverseId ~= nil and UniverseId ~= 0 and (not UseMemoResult.hasLoadedHistory() or #UseMemoResult.getMergedHistory(false) <= 0) then
					local SessionFindByUniverseResult = CreatorAgentChatStore.sessionFindByUniverse({
						sort = "desc",
						application = "build",
						filterByPinForBuild = true,
						universeId = UniverseId
					})
					while SessionFindByUniverseResult.state(false).status == "pending" and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) do
						task.wait()
					end
					if IsIsLibraryChat then
						if if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId then return end
						local CasSessionId3 = UseMemoResult.getCasSessionId()
						
						if CasSessionId3 ~= nil and CasSessionId3 ~= "" then
							hydrateKnownSession(CasSessionId3)
							
							return
						end
					end
					if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and SessionFindByUniverseResult.state(false).status == "succeeded" then
						local Result = SessionFindByUniverseResult.state(false).result
						local Sessions = if Result == nil then nil else Result.sessions
						local Session = if typeof(Sessions) == "table" then Sessions[1] else nil
						local SessionId1 = if typeof(Session) == "table" then Session.sessionId else nil
						
						if typeof(SessionId1) == "string" and SessionId1 ~= "" then
							UseStateResult2_1({
								universeId = UniverseId,
								placeId = PlaceId,
								sessionId = SessionId1,
								accountId = if FFlagBuildExperienceModelPickerModule then UseSignalStateResult else nil
							})
							
							return
						end
						UseMemoResult.markHistoryLoaded()
						
						if UseStateResult2_5 ~= nil then
							if Flag then return end
							UseStateResult2_5({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
						return
					elseif UseStateResult2_5 ~= nil then
						if Flag then return end
						UseStateResult2_5({
							isLoading = false,
							session = UseMemoResult,
							sessionId = SessionId,
							universeId = UniverseId,
							hydrateHistoryWhen = NoHydrateHistoryWhen
						})
					end
					return
				elseif UseStateResult2_5 ~= nil then
					if Flag then return end
					UseStateResult2_5({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
				end
			end)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = true
			end
		elseif UseStateResult2_5 ~= nil then
			UseStateResult2_5({
				isLoading = false,
				session = UseMemoResult,
				sessionId = SessionId,
				universeId = UniverseId,
				hydrateHistoryWhen = NoHydrateHistoryWhen
			})
		end
	end, {
		UseMemoResult, SessionId, UniverseId, PlaceId, CreatorAgentChatStore,
		NoHydrateHistoryWhen, IsIsLibraryChat, UseSignalStateResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UseRefResult17 (copy), MessageBusService (upval), GameMessageId (upval), UseRefResult (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult29 (copy), UseRefResult5 (copy), BuildAppStorageModule (upval), UseRefResult4 (copy), UseBindingResult2 (copy), FFlagBuildExperienceInGameShellComposer (upval), UseRefResult3 (ref), UseResult23 (copy), AppLifecycleObserverService (upval)
		if UseMemoResult == nil then return end
		local Flag = false
		
		local function refreshKnownSession()
			-- upvalues: UseMemoResult (upval), SessionId (upval), Flag (ref), UseRefResult17 (upval)
			local CasSessionId = UseMemoResult.getCasSessionId()
			
			if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
				CasSessionId = SessionId
			end
			if CasSessionId ~= nil and CasSessionId ~= "" then
				task.spawn(function()
					-- upvalues: Flag (upval), UseMemoResult (upval), UseRefResult17 (upval)
					if UseMemoResult.refreshSession(function()
						-- upvalues: Flag (upval)
						return Flag
					end, true) and not Flag then
						UseRefResult17.current(function()
							-- upvalues: Flag (upval)
							return Flag
						end)
					end
				end)
				
				return
			end
		end
		
		local SubscribeResult = MessageBusService:Subscribe(GameMessageId, function(_)
			-- upvalues: UseRefResult (upval), BuildAppStorageKeyEngineFeature (upval), UseMemoResult (upval), SessionId (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult29 (upval), UseRefResult5 (upval), BuildAppStorageModule (upval), UseRefResult4 (upval), UseBindingResult2 (upval), FFlagBuildExperienceInGameShellComposer (upval), UseRefResult3 (upval), UseResult23 (upval), refreshKnownSession (copy)
			UseRefResult.current = true
			
			if BuildAppStorageKeyEngineFeature then
				local CasSessionId = UseMemoResult.getCasSessionId()
				
				if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
					CasSessionId = SessionId
				end
				local IsCurrentMatch: boolean = FFlagBuildExperiencePrefillSkipsDraftPersistModule and (UseRefResult29.current ~= "" and UseRefResult29.current == UseRefResult5.current)
				
				if CasSessionId ~= nil and CasSessionId ~= "" and not IsCurrentMatch then
					local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
					UseRefResult4.current = ChatDraft
					UseRefResult29.current = ChatDraft
					UseBindingResult2(ChatDraft)
					
					if FFlagBuildExperienceInGameShellComposer and UseRefResult3 ~= nil and UseRefResult3.current ~= nil then
						UseRefResult3.current(ChatDraft)
					end
					UseResult23(nil)
				end
			end
			refreshKnownSession()
		end, false, true)
		local OnUnhideConnection = AppLifecycleObserverService.OnUnhide:Connect(refreshKnownSession)
		
		return function()
			-- upvalues: Flag (ref), SubscribeResult (copy), OnUnhideConnection (copy)
			Flag = true
			SubscribeResult:Disconnect()
			OnUnhideConnection:Disconnect()
		end
	end, { UseMemoResult, SessionId, UseRefResult, UseRefResult3 })
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseChatScrollModuleResult (copy)
		if NoHydrateHistoryWhen then
			UseChatScrollModuleResult.lockToBottom()
			
			return
		end
	end, {
		NoHydrateHistoryWhen,
		IsIsLibraryChat,
		UseMemoResult,
		SessionId,
		UseChatScrollModuleResult
	})
	local UseResult6 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult29 (copy), UseBindingResult2 (copy), FFlagBuildExperienceInGameShellComposer (upval), UseRefResult3 (ref), UseResult23 (copy)
		UseRefResult29.current = Current
		UseBindingResult2(Current)
		
		if FFlagBuildExperienceInGameShellComposer and UseRefResult3 ~= nil and UseRefResult3.current ~= nil then
			UseRefResult3.current(Current)
		end
		UseResult23(nil)
	end, { UseBindingResult2, UseResult23 })
	local UseResult7 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function()
		-- upvalues: UseRefResult6 (copy)
		if UseRefResult6.current ~= nil then
			task.cancel(UseRefResult6.current)
			UseRefResult6.current = nil
		end
	end, {}) else nil
	local UseResult8 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useCallback(function()
		-- upvalues: UseRefResult7 (copy), UseRefResult9 (ref), GetNewGameChatDraftKeyModule (upval)
		local Current = UseRefResult7.current
		
		return if Current == nil or Current == "" then if UseRefResult9.current then GetNewGameChatDraftKeyModule() else nil else Current
	end, {}) else nil
	local UseResult9 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult4 (copy), UseResult7 (copy), FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult8 (copy), UseRefResult7 (copy), UseRefResult6 (copy), BuildAppStorageModule (upval)
		UseRefResult4.current = Current
		UseResult7()
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult8() else UseRefResult7.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult6.current = task.delay(0.5, function()
				-- upvalues: UseRefResult6 (upval), BuildAppStorageModule (upval), UseResultResult (copy), Current (copy)
				UseRefResult6.current = nil
				BuildAppStorageModule.setChatDraft(UseResultResult, Current)
			end)
			
			return
		end
	end, { UseResult7, UseResult8 }) else nil
	local UseResult10 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult8 (copy), UseRefResult7 (copy), UseRefResult4 (copy), UseResult7 (copy), BuildAppStorageModule (upval)
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult8() else UseRefResult7.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult4.current = Current
			UseResult7()
			BuildAppStorageModule.setChatDraft(UseResultResult, Current)
			
			return
		end
	end, { UseResult7, UseResult8 }) else nil
	local UseResult11 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current, p2)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseRefResult9 (ref), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), UseRefResult4 (copy), UseResult7 (copy)
		local NewGameChatDraftKeyModule = if FFlagBuildExperienceNewGameChatDraftModule and UseRefResult9.current then GetNewGameChatDraftKeyModule() else nil
		
		if NewGameChatDraftKeyModule ~= nil then
			BuildAppStorageModule.setChatDraft(NewGameChatDraftKeyModule, "")
		end
		if p2 ~= nil and p2 ~= "" and UseRefResult4.current == Current then
			UseRefResult4.current = ""
			UseResult7()
			BuildAppStorageModule.setChatDraft(p2, "")
			
			return
		end
	end, { UseResult7 }) else nil
	local UseResult12 = ReactModule.useCallback(function(Current)
		-- upvalues: UseResult6 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult5 (copy), UseResult9 (copy)
		UseResult6(Current)
		
		if BuildAppStorageKeyEngineFeature then
			if FFlagBuildExperiencePrefillSkipsDraftPersistModule then
				local Current1 = UseRefResult5.current
				
				if Current1 ~= nil and Current == Current1 then return end
				UseRefResult5.current = nil
			end
			UseResult9(Current)
		end
	end, { UseResult6, UseResult9 })
	local UseResult13 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult5 (copy), UseResult6 (copy)
		UseRefResult5.current = Current
		UseResult6(Current)
	end, { UseResult6 }) else UseResult12
	
	if FFlagBuildExperienceNewGameChatDraftModule and BuildAppStorageKeyEngineFeature then
		ReactModule.useEffect(function()
			-- upvalues: NoUniverseId (copy), CasSessionId (copy), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), UseRefResult29 (copy), UseRefResult4 (copy), UseResult6 (copy)
			if not NoUniverseId or CasSessionId ~= nil and CasSessionId ~= "" then return end
			local NewGameChatDraftKeyModule = GetNewGameChatDraftKeyModule()
			
			if NewGameChatDraftKeyModule == nil then return end
			local ChatDraft = BuildAppStorageModule.getChatDraft(NewGameChatDraftKeyModule) or ""
			
			if ChatDraft ~= "" and UseRefResult29.current == "" then
				UseRefResult4.current = ChatDraft
				UseResult6(ChatDraft)
			end
		end, { NoUniverseId, CasSessionId, UseResult6 })
	end
	ReactModule.useEffect(function()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), CasSessionId (copy), UseRefResult8 (copy), UseResult7 (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult29 (copy), UseRefResult5 (copy), UseRefResult4 (copy), BuildAppStorageModule (upval), UseResult6 (copy), UseRefResult6 (copy)
		if not BuildAppStorageKeyEngineFeature then return end
		if CasSessionId == nil or CasSessionId == "" then return end
		local Current = UseRefResult8.current
		UseRefResult8.current = CasSessionId
		UseResult7()
		
		if FFlagBuildExperiencePrefillSkipsDraftPersistModule and Current == nil and UseRefResult29.current ~= "" and UseRefResult29.current == UseRefResult5.current then
			UseRefResult4.current = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
		elseif Current == nil and UseRefResult29.current ~= "" then
			UseRefResult4.current = UseRefResult29.current
			BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult29.current)
		else
			local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
			UseRefResult4.current = ChatDraft
			UseResult6(ChatDraft)
		end
		return function()
			-- upvalues: UseRefResult6 (upval), UseResult7 (upval), BuildAppStorageModule (upval), CasSessionId (upval), UseRefResult4 (upval)
			local HasCurrent = UseRefResult6.current ~= nil
			UseResult7()
			
			if HasCurrent then
				BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult4.current)
			end
		end
	end, {
		CasSessionId,
		UseResult7,
		UseResult6,
		if FFlagBuildExperienceModelPickerModule then UseMemoResult else nil
	})
	local UseRefResult30 = if FFlagBuildChatAttachTextFilesModule then ReactModule.useRef({}) else nil
	
	if FFlagBuildChatAttachTextFilesModule then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult30 (copy)
			return function()
				-- upvalues: UseRefResult30 (upval)
				for _, value in UseRefResult30.current do
					value:Destroy()
				end
				table.clear(UseRefResult30.current)
			end
		end, {})
	end
	local function cancelRemovedTextFileLoads(Current)
		-- upvalues: UseRefResult30 (copy), ChatTypesModule (upval)
		local Current1 = UseRefResult30.current
		
		if next(Current1) == nil then return end
		local t = {}
		
		for i, value in Current do
			t[ChatTypesModule.getResourceAttachmentUri(value)] = true
		end
		for i, value1 in Current1 do
			if not t[i] then
				Current1[i] = nil
				value1:Destroy()
			end
		end
	end
	
	local function commitComposerResourceAttachments(Current, p2)
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseRefResult14 (copy), UseStateResult2_3 (copy), UseResult23 (copy)
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Current)
		end
		UseRefResult14.current = Current
		UseStateResult2_3(Current)
		
		if not FFlagBuildChatAttachTextFilesModule or not p2 then
			UseResult23(nil)
		end
	end
	
	local function findComposerResourceAttachmentIndexByUri(ResourceAttachmentUri)
		-- upvalues: UseRefResult14 (copy), ChatTypesModule (upval)
		for i, value in UseRefResult14.current do
			if ChatTypesModule.getResourceAttachmentUri(value) == ResourceAttachmentUri then
				return i
			end
		end
		return nil
	end
	
	local function addComposerResourceAttachment(p2)
		-- upvalues: UseRefResult14 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_3 (copy), UseResult23 (copy)
		local Copy = table.clone(UseRefResult14.current)
		table.insert(Copy, p2)
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult14.current = Copy
		UseStateResult2_3(Copy)
		UseResult23(nil)
	end
	
	local UseResult26 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(addComposerResourceAttachment, {}) else nil
	
	local function loadComposerTextFile(Uri, CurrentEntry)
		-- upvalues: ReadTextFileAsyncModule (upval), UseRefResult30 (copy), UseRefResult14 (copy), PickedTextFileAttachmentModule (upval), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_3 (copy), UseResult23 (copy)
		local TextFileAsyncModule = ReadTextFileAsyncModule(CurrentEntry)
		
		if UseRefResult30.current[Uri] ~= CurrentEntry then return end
		UseRefResult30.current[Uri] = nil
		local MimeType = CurrentEntry:GetMimeType()
		CurrentEntry:Destroy()
		local Copy = table.clone(UseRefResult14.current)
		
		for i, value in Copy do
			if value.type == "resource" and value.resource.uri == Uri then
				Copy[i] = PickedTextFileAttachmentModule.settle(value, TextFileAsyncModule, MimeType)
				
				if FFlagBuildChatAttachTextFilesModule then
					cancelRemovedTextFileLoads(Copy)
				end
				UseRefResult14.current = Copy
				UseStateResult2_3(Copy)
				
				if not FFlagBuildChatAttachTextFilesModule then
					UseResult23(nil)
					break
				end
				break
			end
		end
	end
	
	local function addComposerPickedTextFiles(List)
		-- upvalues: UseRefResult14 (copy), GetRemainingResourceAttachmentsModule (upval), PickedTextFileAttachmentModule (upval), UseRefResult30 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_3 (copy), UseResult23 (copy), loadComposerTextFile (copy)
		local Copy = table.clone(UseRefResult14.current)
		local RemainingResourceAttachmentsModule = GetRemainingResourceAttachmentsModule(Copy)
		local List1 = {}
		
		for i, value in List do
			if RemainingResourceAttachmentsModule < i then
				value:Destroy()
			else
				local Loading = PickedTextFileAttachmentModule.createLoading(value:GetName())
				UseRefResult30.current[Loading.resource.uri] = value
				table.insert(Copy, Loading)
				table.insert(List1, Loading.resource.uri)
			end
		end
		if #List1 == 0 then return end
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult14.current = Copy
		UseStateResult2_3(Copy)
		UseResult23(nil)
		
		for _, value1 in List1 do
			task.spawn(loadComposerTextFile, value1, UseRefResult30.current[value1])
		end
	end
	
	local UseResult27 = if FFlagBuildChatAttachTextFilesModule then ReactModule.useCallback(addComposerPickedTextFiles, {}) else nil
	
	local function removeComposerResourceAttachmentAtIndex(Index)
		-- upvalues: UseRefResult14 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_3 (copy), UseResult23 (copy)
		local Copy = table.clone(UseRefResult14.current)
		table.remove(Copy, Index)
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult14.current = Copy
		UseStateResult2_3(Copy)
		UseResult23(nil)
	end
	
	local function clearComposerResourceAttachments()
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseRefResult14 (copy), UseStateResult2_3 (copy), UseResult23 (copy)
		local Current = {}
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Current)
		end
		UseRefResult14.current = Current
		UseStateResult2_3(Current)
		UseResult23(nil)
	end
	
	local UseRefResult31 = ReactModule.useRef(commitComposerResourceAttachments)
	UseRefResult31.current = commitComposerResourceAttachments
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult15 (copy), p1 (copy), UseRefResult31 (copy)
		local Current = UseRefResult15.current
		
		if Current.universeId ~= p1.universeId or Current.placeId ~= p1.placeId then
			UseRefResult31.current({})
		end
		UseRefResult15.current = { universeId = p1.universeId, placeId = p1.placeId }
	end, { p1.universeId, p1.placeId })
	local UseRefResult32 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef({}) else nil
	local UseRefResult33 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef(UseMemoResult) else nil
	
	if FFlagBuildChatAttachPhotosModule then
		UseRefResult33.current = UseMemoResult
	end
	if FFlagBuildChatAttachPhotosModule then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult32 (copy)
			return function()
				-- upvalues: UseRefResult32 (upval)
				for _, value in UseRefResult32.current do
					value.cancel()
				end
				table.clear(UseRefResult32.current)
			end
		end, {})
	end
	local function cancelRemovedPickedImageUploads(Current)
		-- upvalues: UseRefResult32 (copy)
		local Current1 = UseRefResult32.current
		
		if next(Current1) == nil then return end
		local t = {}
		
		for i, value in Current do
			if value.id ~= nil then
				t[value.id] = true
			end
		end
		for i, value1 in Current1 do
			if not t[i] then
				Current1[i] = nil
				value1.cancel()
			end
		end
	end
	
	local function _(Current)
		-- upvalues: FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseRefResult13 (copy), UseStateResult2_2 (copy)
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Current)
		end
		UseRefResult13.current = Current
		UseStateResult2_2(Current)
	end
	
	local _ = function(List): boolean
		-- upvalues: FFlagBuildChatAttachPhotosModule (upval)
		for _, value in List do
			if (not FFlagBuildChatAttachPhotosModule or value.id == nil) and value.uploadStatus == "failed" then
				return true
			end
		end
		return false
	end
	
	local function updateComposerImage(Capture, Callback)
		-- upvalues: UseRefResult13 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_2 (copy)
		local Current = UseRefResult13.current
		local Copy = table.clone(Current)
		
		for i, value in Current do
			if value.capture == Capture then
				Copy[i] = Callback(value)
				
				if FFlagBuildChatAttachPhotosModule then
					cancelRemovedPickedImageUploads(Copy)
				end
				UseRefResult13.current = Copy
				UseStateResult2_2(Copy)
				
				return Copy
			end
		end
		return Current
	end
	
	local function updateComposerPickedImage(Id, Callback)
		-- upvalues: UseRefResult13 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_2 (copy)
		local Copy = table.clone(UseRefResult13.current)
		
		for i, value in Copy do
			if value.id == Id then
				Copy[i] = Callback(value)
				
				if FFlagBuildChatAttachPhotosModule then
					cancelRemovedPickedImageUploads(Copy)
				end
				UseRefResult13.current = Copy
				UseStateResult2_2(Copy)
				break
			end
		end
	end
	
	local function reportPickedImageUpload(Error1, Durations)
		-- upvalues: UseRefResult33 (copy), ReportPickedImageUploadFinishedModule (upval)
		local Current = UseRefResult33.current
		ReportPickedImageUploadFinishedModule({
			universeId = if Current == nil then nil else Current.universeId,
			placeId = if Current == nil then nil else Current.placeId,
			conversationId = if Current == nil then nil else Current.getCasSessionId()
		}, Error1, Durations)
	end
	
	local function onPickedImageUploadUpdate(Id, p2)
		-- upvalues: reportPickedImageUpload (copy), updateComposerPickedImage (copy), PickedImageAttachmentModule (upval)
		if p2.status == "Approved" then
			reportPickedImageUpload("Approved", p2.durations)
		elseif p2.status == "Failed" then
			reportPickedImageUpload(p2.error, p2.durations)
		end
		updateComposerPickedImage(Id, function(p3)
			-- upvalues: p2 (copy), PickedImageAttachmentModule (upval)
			return if p2.status == "Loaded" then PickedImageAttachmentModule.withPreview(p3, p2.content, p2.aspectRatio) elseif p2.status == "Approved" then PickedImageAttachmentModule.approve(p3, p2.assetId) else PickedImageAttachmentModule.fail(p3, p2.error)
		end)
	end
	
	local function beginComposerImageUpload(Capture)
		-- upvalues: UseRefResult12 (copy), UseRefResult11 (copy), updateComposerImage (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult23 (copy), UploadCaptureAsyncModule (upval), FormatResult1 (copy)
		UseRefResult12.current += 1
		local Current = UseRefResult12.current
		UseRefResult11.current[Capture] = Current
		local UpdateComposerImageResult = updateComposerImage(Capture, function(Tbl)
			local Copy = table.clone(Tbl)
			Copy.uri = nil
			Copy.uploadStatus = "uploading"
			Copy.uploadError = nil
			
			return Copy
		end)
		
		if not FFlagBuildChatCaptureUploadConsistencyModule then
			local Flag = false
			
			for _, value in UpdateComposerImageResult do
				if (not FFlagBuildChatAttachPhotosModule or value.id == nil) and value.uploadStatus == "failed" then
					Flag = true
					break
				end
			end
			if Flag then
				UploadCaptureAsyncModule(Capture):andThen(function(Result)
					-- upvalues: UseRefResult11 (upval), Capture (copy), Current (copy), updateComposerImage (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult23 (upval)
					if UseRefResult11.current[Capture] ~= Current then return end
					UseRefResult11.current[Capture] = nil
					local UpdateComposerImageResult = updateComposerImage(Capture, function(Tbl)
						-- upvalues: Result (copy)
						local Copy = table.clone(Tbl)
						Copy.uri = `rbxassetid://{Result.assetId}`
						Copy.uploadStatus = "uploaded"
						Copy.uploadError = nil
						
						return Copy
					end)
					
					if not FFlagBuildChatCaptureUploadConsistencyModule then
						local Flag = false
						
						for _, value in UpdateComposerImageResult do
							if (not FFlagBuildChatAttachPhotosModule or value.id == nil) and value.uploadStatus == "failed" then
								Flag = true
								break
							end
						end
						if not Flag then
							UseResult23(nil)
						end
					end
				end):catch(function(Err)
					-- upvalues: UseRefResult11 (upval), Capture (copy), Current (copy), updateComposerImage (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult23 (upval), FormatResult1 (upval)
					if UseRefResult11.current[Capture] ~= Current then return end
					UseRefResult11.current[Capture] = nil
					updateComposerImage(Capture, function(Tbl)
						-- upvalues: Err (copy)
						local Copy = table.clone(Tbl)
						Copy.uri = nil
						Copy.uploadStatus = "failed"
						Copy.uploadError = Err
						
						return Copy
					end)
					
					if not FFlagBuildChatCaptureUploadConsistencyModule then
						UseResult23(FormatResult1)
					end
				end)
				
				return
			end
		end
		UseResult23(nil)
	end
	
	local function setComposerImages(p2)
		-- upvalues: UseRefResult13 (copy), ChatConstantsModule (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseRefResult11 (copy), cancelRemovedPickedImageUploads (copy), UseStateResult2_2 (copy), UseResult23 (copy), beginComposerImageUpload (copy)
		local Current = UseRefResult13.current
		local Current1 = {}
		local Captures = {}
		local v9 = nil
		local Tbl = nil
		local v10 = nil
		
		for i = 1, math.min(#p2, ChatConstantsModule.MAX_IMAGE_ATTACHMENTS) do
			local v11 = p2[i]
			Tbl = v11
			
			if FFlagBuildChatCaptureUploadConsistencyModule then
				if v11.capture ~= nil then
					v10 = nil
					
					for _, value in Current do
						if value.capture == v11.capture then
							v10 = value
							break
						end
					end
					if v10 ~= nil then
						Tbl = v10
					elseif v11.uri == nil and v11.uploadStatus ~= nil then
						continue
					end
				end
			elseif v11.capture ~= nil and v11.uri == nil and v11.uploadStatus == nil then
				for _, value1 in Current do
					if value1.capture == v11.capture then
						Tbl = value1
						break
					end
				end
			end
			if FFlagBuildChatAttachPhotosModule and v11.id ~= nil then
				v9 = nil
				
				for _, value2 in Current do
					if value2.id == v11.id then
						v9 = value2
						break
					end
				end
				if v9 ~= nil then
					Tbl = v9
				elseif v11.uri == nil then
					continue
				end
			end
			if Tbl.uri == nil or Tbl.uploadStatus ~= nil then
				if Tbl.capture ~= nil and Tbl.uri == nil and Tbl.uploadStatus == nil then
					Tbl = table.clone(Tbl)
					Tbl.uploadStatus = "uploading"
					table.insert(Captures, Tbl.capture)
				end
			else
				Tbl = table.clone(Tbl)
				Tbl.uploadStatus = "uploaded"
			end
			table.insert(Current1, Tbl)
		end
		local Flag = nil
		for _, value3 in Current do
			Flag = false
			
			for _, value4 in Current1 do
				if value4.capture == value3.capture then
					Flag = true
					break
				end
			end
			if not Flag and value3.capture ~= nil then
				UseRefResult11.current[value3.capture] = nil
			end
		end
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Current1)
		end
		UseRefResult13.current = Current1
		UseStateResult2_2(Current1)
		
		if not FFlagBuildChatCaptureUploadConsistencyModule then
			local Flag1 = false
			
			for _, value5 in Current1 do
				if (not FFlagBuildChatAttachPhotosModule or value5.id == nil) and value5.uploadStatus == "failed" then
					Flag1 = true
					break
				end
			end
			if Flag1 then
				for _, capture in Captures do
					beginComposerImageUpload(capture)
				end
				return
			end
		end
		UseResult23(nil)
	end
	
	local UseRefResult34 = ReactModule.useRef(setComposerImages)
	UseRefResult34.current = setComposerImages
	
	local function addComposerPickedImages(List)
		-- upvalues: GetPhotoAttachmentFlowModule (upval), UseRefResult13 (copy), GetRemainingImageAttachmentsModule (upval), PickedImageAttachmentModule (upval), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_2 (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult23 (copy), UseRefResult32 (copy), StartPickedImageUploadModule (upval), onPickedImageUploadUpdate (copy)
		local PhotoAttachmentFlowModule = GetPhotoAttachmentFlowModule()
		
		if PhotoAttachmentFlowModule == nil then
			for _, value in List do
				value:Destroy()
			end
			error("addComposerPickedImages needs a photo attachment flow")
		end
		local Copy = table.clone(UseRefResult13.current)
		local RemainingImageAttachmentsModule = GetRemainingImageAttachmentsModule(Copy)
		local List1 = {}
		
		for i, File in List do
			if RemainingImageAttachmentsModule < i then
				File:Destroy()
			else
				local Loading, Loading2 = PickedImageAttachmentModule.createLoading()
				table.insert(Copy, Loading)
				table.insert(List1, { id = Loading2, file = File })
			end
		end
		if #List1 == 0 then return end
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Copy)
		end
		UseRefResult13.current = Copy
		UseStateResult2_2(Copy)
		
		if not FFlagBuildChatCaptureUploadConsistencyModule then
			local Flag = false
			
			for _, value1 in Copy do
				if (not FFlagBuildChatAttachPhotosModule or value1.id == nil) and value1.uploadStatus == "failed" then
					Flag = true
					break
				end
			end
			if Flag then
				for _, value2 in List1 do
					local Id = value2.id
					UseRefResult32.current[Id] = StartPickedImageUploadModule(value2.file, PhotoAttachmentFlowModule, function(p3)
						-- upvalues: onPickedImageUploadUpdate (upval), Id (copy)
						onPickedImageUploadUpdate(Id, p3)
					end)
				end
				return
			end
		end
		UseResult23(nil)
	end
	
	local UseResult28 = if FFlagBuildChatAttachPhotosModule then ReactModule.useCallback(addComposerPickedImages, {}) else nil
	
	local _ = function(p3, p4)
		-- upvalues: UseRefResult32 (copy), PickedImageAttachmentModule (upval), updateComposerPickedImage (copy)
		local CurrentEntry = UseRefResult32.current[p3]
		
		if CurrentEntry ~= nil and PickedImageAttachmentModule.canRetry(p4) then
			updateComposerPickedImage(p3, PickedImageAttachmentModule.retry)
			CurrentEntry.retry()
			
			return
		end
	end
	
	local function retryComposerImage(p3)
		-- upvalues: UseRefResult13 (copy), FFlagBuildChatAttachPhotosModule (upval), UseRefResult32 (copy), PickedImageAttachmentModule (upval), updateComposerPickedImage (copy), beginComposerImageUpload (copy)
		local CurrentEntry = UseRefResult13.current[p3]
		
		if FFlagBuildChatAttachPhotosModule and CurrentEntry ~= nil and CurrentEntry.id ~= nil then
			local Id = CurrentEntry.id
			local CurrentEntry1 = UseRefResult32.current[Id]
			
			if CurrentEntry1 ~= nil then
				if not PickedImageAttachmentModule.canRetry(CurrentEntry) then return end
				updateComposerPickedImage(Id, PickedImageAttachmentModule.retry)
				CurrentEntry1.retry()
			end
			return
		elseif CurrentEntry ~= nil and CurrentEntry.capture ~= nil and CurrentEntry.uploadStatus == "failed" then
			beginComposerImageUpload(CurrentEntry.capture)
			
			return
		else
		end
	end
	
	local HasPendingResourceAttachment = if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasPendingResourceAttachment(UseStateResult6) else false
	for _, value1 in UseStateResult5 do
		if value1.uri == nil or (value1.uploadStatus == "uploading" or value1.uploadStatus == "failed") then
			HasPendingResourceAttachment = true
			break
		end
	end
	local LoadError = nil
	local FIntBuildChatPhotoMaxFileBytesModule1 = nil
	
	if FFlagBuildChatAttachTextFilesModule then
		for _, value2 in UseStateResult6 do
			if value2.type == "resource" and value2.loadError ~= nil then
				LoadError = value2.loadError
			end
		end
	end
	if FFlagBuildChatAttachPhotosModule then
		for _, value in UseStateResult5 do
			if value.loadError ~= nil then
				LoadError = value.loadError
				FIntBuildChatPhotoMaxFileBytesModule1 = FIntBuildChatPhotoMaxFileBytesModule
			elseif FFlagBuildChatCaptureUploadConsistencyModule and value.capture ~= nil and value.uploadStatus == "failed" then
				LoadError = "UploadFailed"
			end
		end
	end
	local UseAttachmentLoadErrorTextModuleResult = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseAttachmentLoadErrorTextModule(LoadError, FIntBuildChatPhotoMaxFileBytesModule1) else nil
	local UseResult25 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult24 (copy), UseRefResult23 (copy), UseMemoResult (copy), SessionId (ref), FFlagBuildExperienceAnswerFormModule (upval), UseRefResult22 (copy), UseRefResult29 (copy), UseResult12 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult23 (copy)
		return function(p3, p4)
			-- upvalues: UseRefResult24 (upval), Current (copy), UseRefResult23 (upval), UseMemoResult (upval), SessionId (upval), FFlagBuildExperienceAnswerFormModule (upval), UseRefResult22 (upval), UseRefResult29 (upval), UseResult12 (upval), CreatorAgentChatModule1 (upval), UseContextResult (upval), UseResult23 (upval)
			if UseRefResult24.current == Current then
				local Current1 = UseRefResult23.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					local HasNextEntry = false
					
					if FFlagBuildExperienceAnswerFormModule then
						local Current2 = UseRefResult22.current
						
						if Current2 ~= nil then
							HasNextEntry = next(Current2.getLocalToolActions(false).onAnswerSelectedByToolCallId) ~= nil
						end
					end
					if p3 ~= nil and UseRefResult29.current == "" and not HasNextEntry then
						UseResult12(p3)
					end
					UseResult23((UseContextResult:Format((CreatorAgentChatModule1.getToolResultFailureComposerError(p4)))))
					
					return
				end
			end
		end
	end, {
		UseMemoResult,
		SessionId,
		UseResult12,
		UseResult23,
		UseContextResult
	})
	local UseStateResult8 = nil
	local UseResult14 = p1.onPromptFailure
	
	if FFlagBuildExperienceModelPickerModule then
		local UseStateResult7, UseStateResult2_4 = ReactModule.useState(nil)
		UseStateResult8 = if UseStateResult7 == nil or UseStateResult7.owner ~= UseMemoResult then nil else UseStateResult7
		UseResult14 = ReactModule.useCallback(function(OutOfCredits, Reason)
			-- upvalues: CreatorAgentChatModule (upval), UseStateResult2_4 (copy), UseMemoResult (copy), p1 (copy)
			if OutOfCredits == CreatorAgentChatModule.ErrorCodes.OutOfCredits then
				UseStateResult2_4(function(p3)
					-- upvalues: Reason (copy), UseMemoResult (upval)
					return {
						count = if p3 then p3.count + 1 else 1,
						reason = Reason,
						owner = UseMemoResult
					}
				end)
			end
			if p1.onPromptFailure ~= nil then
				p1.onPromptFailure(OutOfCredits, Reason)
			end
		end, { UseMemoResult, p1.onPromptFailure })
	end
	local UseResult15 = ReactModule.useCallback(function(Current, p3, p4, p5, p6, Current1)
		-- upvalues: UseRefResult24 (copy), FFlagBuildExperienceModelPickerModule (upval), v1 (ref), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult21 (copy), UseRefResult27 (copy), UseStateResult2_6 (copy), UseResult14 (ref), UseResult2 (copy), UseRefResult34 (copy), UseRefResult31 (copy), UseResult12 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult23 (copy), UseChatScrollModuleResult (copy), p1 (copy), SessionId (ref), UseSignalStateResult (ref), UseStateResult2 (copy)
		if UseRefResult24.current ~= Current then return end
		if FFlagBuildExperienceModelPickerModule and v1 ~= nil and not v1.current then
			GetBuildCreatorCreditRefreshStoreModule(false).settled()
			
			return
		end
		UseResult21(nil)
		UseRefResult27.current = nil
		UseStateResult2_6(nil)
		
		if FFlagBuildExperienceModelPickerModule then
			GetBuildCreatorCreditRefreshStoreModule(false).settled()
		end
		if p3 == nil then
			if Current1.placeId ~= nil then
				UseResult2(Current1.placeId, "Completed")
			end
			UseChatScrollModuleResult.scrollToBottomAfterSend()
			local CasSessionId = Current1.getCasSessionId()
			
			if CasSessionId ~= nil and CasSessionId ~= "" then
				if p1.createUniverseOnFirstPrompt and SessionId == nil and Current1.universeId ~= nil then
					local config = {
						universeId = Current1.universeId,
						placeId = Current1.placeId,
						sessionId = CasSessionId
					}
					
					if FFlagBuildExperienceModelPickerModule then
						local Copy = table.clone(config)
						Copy.accountId = UseSignalStateResult
						UseStateResult2(Copy)
					else
						UseStateResult2(config)
					end
					if p1.onProjectResolved ~= nil then
						p1.onProjectResolved(config)
					end
				end
				task.spawn(function()
					-- upvalues: Current1 (copy), UseRefResult24 (upval), Current (copy)
					Current1.refreshSession(function(): boolean
						-- upvalues: UseRefResult24 (upval), Current (upval)
						return UseRefResult24.current ~= Current
					end)
				end)
			end
			return
		else
			if UseResult14 ~= nil then
				UseResult14(p3.errorCode, p3.outOfCreditsReason)
			end
			if Current1.placeId ~= nil then
				UseResult2(Current1.placeId, "Idle")
			end
			if p5 ~= nil then
				UseRefResult34.current(p5)
			end
			if p6 ~= nil then
				UseRefResult31.current(p6)
			end
			if p4 ~= nil then
				UseResult12(p4)
				UseResult23((UseContextResult:Format((CreatorAgentChatModule1.getPromptFailureComposerError(p3)))))
			end
			task.spawn(function()
				-- upvalues: Current1 (copy), UseRefResult24 (upval), Current (copy)
				Current1.refreshSession(function(): boolean
					-- upvalues: UseRefResult24 (upval), Current (upval)
					return UseRefResult24.current ~= Current
				end)
			end)
		end
	end, {
		v1, p1.createUniverseOnFirstPrompt, UseResult14, p1.onProjectResolved,
		SessionId, UseResult2, UseStateResult2, UseSignalStateResult,
		UseChatScrollModuleResult, UseResult12, UseResult23, UseResult21,
		UseStateResult2_6, UseContextResult
	})
	local UseRefResult18 = ReactModule.useRef(NoHydrateHistoryWhen)
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseRefResult18 (copy), IsIsLibraryChat (copy), HasUseStateResult (copy), UseStateResult14 (copy), UseChatScrollModuleResult (copy)
		local NoCurrent: boolean = NoHydrateHistoryWhen and not UseRefResult18.current
		UseRefResult18.current = NoHydrateHistoryWhen
		
		if IsIsLibraryChat then return end
		if not NoHydrateHistoryWhen then return end
		if NoCurrent or HasUseStateResult or UseStateResult14 ~= nil then
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
			task.defer(UseChatScrollModuleResult.scrollToBottomUnconditionally)
			task.delay(0.15, UseChatScrollModuleResult.scrollToBottomUnconditionally)
			
			return
		end
	end, {
		NoHydrateHistoryWhen, IsIsLibraryChat, HasUseStateResult, UseStateResult14,
		#Messages, UseChatScrollModuleResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult22 (copy), UseRefResult23 (copy), UseMemoResult (copy), SessionId (ref), UseStateResult12 (copy), UseRefResult24 (copy), UseRefResult27 (copy), PlaceId (ref), UseResult2 (copy), CreatorAgentChatModule1 (upval), UseResult15 (copy), UseResult25 (copy), UseResult (copy), UseResult21 (copy), UseChatScrollModuleResult (copy), UseMemoResult5 (copy), UseStateResult14 (copy), CreatorAgentChatStore (copy), HasUseStateResult (copy)
		if UseRefResult22.current ~= nil then
			local Current = UseRefResult23.current
			local SessionId1 = SessionId
			
			if Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1)) then return end
		end
		if UseStateResult12 ~= nil then return end
		if UseMemoResult == nil then return end
		local CasSessionId = UseMemoResult.getCasSessionId()
		local Text = nil
		
		if typeof(CasSessionId) == "string" and CasSessionId ~= "" then
			Text = CasSessionId
		else
			local UniverseId = UseMemoResult.universeId
			local PlaceId1 = UseMemoResult.placeId
			Text = if UniverseId == nil or PlaceId1 == nil then nil else `{UniverseId}:{PlaceId1}`
		end
		if Text == nil then return end
		local function attachResumedTurn(ActiveTurnHandle, Current: number)
			-- upvalues: UseRefResult24 (upval), UseRefResult27 (upval), PlaceId (upval), UseResult2 (upval), CreatorAgentChatModule1 (upval), UseMemoResult (upval), UseResult15 (upval), UseResult25 (upval), UseResult (upval), UseResult21 (upval), UseChatScrollModuleResult (upval)
			UseRefResult24.current += 1
			local Current1 = UseRefResult24.current
			UseRefResult27.current = Current
			
			if PlaceId ~= nil then
				UseResult2(PlaceId, "Loading")
			end
			local ResumedAssistantTurn = CreatorAgentChatModule1.createResumedAssistantTurn(UseMemoResult, ActiveTurnHandle, function(p3)
				-- upvalues: UseResult15 (upval), Current1 (copy), UseMemoResult (upval)
				UseResult15(Current1, p3, nil, nil, nil, UseMemoResult)
			end, if Current == nil then nil else Current - 1, UseResult25(Current1), UseResult)
			UseResult21(ResumedAssistantTurn, UseMemoResult)
			ResumedAssistantTurn.start()
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
		end
		
		if UseMemoResult5.activeTurnState == nil or UseMemoResult5.activeTurnItemIndex == nil or UseMemoResult5.activeTurnState.isDone then
			UseRefResult27.current = nil
			local ActiveTurnHandle = CreatorAgentChatStore.getActiveTurnHandle(Text)
			local StateResult = if ActiveTurnHandle == nil then nil else ActiveTurnHandle.state(false)
			local NoIsDone: boolean = ActiveTurnHandle ~= nil and (StateResult ~= nil and not StateResult.isDone)
			
			if not HasUseStateResult and not NoIsDone then return end
			if NoIsDone then
				attachResumedTurn(ActiveTurnHandle, nil)
			end
			return
		else
			local ActiveTurnStartSequenceId = UseMemoResult5.activeTurnStartSequenceId
			
			if UseRefResult27.current == ActiveTurnStartSequenceId and UseStateResult14 ~= nil then return end
			local ResumeTurnFromHistoryResult = CreatorAgentChatStore.resumeTurnFromHistory(Text, UseMemoResult5.activeTurnState, UseMemoResult5.activeTurnSequenceIds)
			
			if ResumeTurnFromHistoryResult ~= nil then
				attachResumedTurn(ResumeTurnFromHistoryResult, ActiveTurnStartSequenceId)
			end
		end
	end, {
		UseMemoResult5, UseMemoResult, SessionId, CreatorAgentChatStore,
		HasUseStateResult, UseStateResult14, PlaceId, UseResult2, UseResult15,
		UseChatScrollModuleResult, UseResult21, UseStateResult12, UseResult25,
		UseResult
	})
	local UseResult16 = ReactModule.useCallback(function(Current, Text, p3, Images, ResourceAttachments, Current1, AfterSequenceId, p4, Callback4, Callback1: () -> (), Callback3, Attempt, Callback5)
		-- upvalues: UseStateResult2_6 (copy), UseResult22 (ref), BuildAppStorageKeyEngineFeature (upval), UseResult11 (copy), SessionId (ref), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult10 (ref), FFlagBuildExperienceLibrary (upval), FFlagBuildExperienceModelPickerModule (upval), CreatorAgentChatModule1 (upval), UseRefResult22 (copy), UseRefResult24 (copy), UseResult21 (copy), UseRefResult27 (copy), UseResult2 (copy), UseResult15 (copy), UseResult25 (copy), UseResult (copy), UseChatScrollModuleResult (copy), UseRefResult25 (ref), Callback2 (ref), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v4 (ref), IsEnabled (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), FFlagBuildExperienceChatOpenIdModule (upval), LocalizationStringsModule (upval), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult14 (ref), SendBuildExperienceEventModule (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), UseResult24 (copy), UseContextResult (copy)
		local function startAdmitted(p5)
			-- upvalues: UseStateResult2_6 (upval), Text (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), UseResult22 (upval), BuildAppStorageKeyEngineFeature (upval), p4 (copy), UseResult11 (upval), Current (copy), SessionId (upval), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult10 (upval), Current1 (copy), Callback4 (copy), FFlagBuildExperienceLibrary (upval), Callback3 (copy), FFlagBuildExperienceModelPickerModule (upval), Attempt (ref), CreatorAgentChatModule1 (upval), p3 (copy), UseRefResult22 (upval), UseRefResult24 (upval), UseResult21 (upval), UseRefResult27 (upval), UseResult2 (upval), Callback1 (copy), UseResult15 (upval), UseResult25 (upval), UseResult (upval), UseChatScrollModuleResult (upval)
			UseStateResult2_6({
				text = Text,
				images = Images,
				resourceAttachments = ResourceAttachments,
				afterSequenceId = AfterSequenceId
			})
			local UseResult1: (any) -> () = if BuildAppStorageKeyEngineFeature and p4 ~= nil then function(p6)
				-- upvalues: UseResult1 (copy), UseResult11 (upval), p4 (upval), Current (upval), SessionId (upval)
				if UseResult1 ~= nil then
					UseResult1(p6)
				end
				UseResult11(p4, Current.getCasSessionId() or SessionId)
			end else UseResult22
			
			if FFlagBuildExperienceRestoreStoppedPromptModule and UseRefResult10 ~= nil then
				local UseRefResult = UseRefResult10
				
				UseResult1 = function(p6)
					-- upvalues: UseRefResult (copy), Current1 (upval), UseResult1 (copy)
					UseRefResult.current = Current1
					
					if UseResult1 ~= nil then
						UseResult1(p6)
					end
				end
			end
			if Callback4 ~= nil then
				UseResult1 = function(p6)
					-- upvalues: UseResult1 (copy), Callback4 (upval), Current (upval)
					if UseResult1 ~= nil then
						UseResult1(p6)
					end
					Callback4(Current.getCasSessionId())
				end
			end
			local v12: () -> () = if FFlagBuildExperienceLibrary and Callback3 ~= nil then function()
				-- upvalues: BuildAppStorageKeyEngineFeature (upval), p4 (upval), UseResult11 (upval), Current (upval), SessionId (upval), Callback3 (upval)
				if BuildAppStorageKeyEngineFeature and p4 ~= nil then
					UseResult11(p4, Current.getCasSessionId() or SessionId)
				end
				Callback3(Current.getCasSessionId())
			end else nil
			
			if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
				local Attempt1 = Attempt
				local Callback = UseResult1
				
				if Callback ~= nil then
					UseResult1 = function(p6)
						-- upvalues: Attempt1 (copy), Callback (copy)
						if Attempt1.isCurrent() then
							Callback(p6)
						end
					end
				end
				local Callback2 = v12
				
				if Callback2 ~= nil then
					v12 = function()
						-- upvalues: Attempt1 (copy), Callback2 (copy)
						if Attempt1.isCurrent() then
							Callback2()
						end
					end
				end
			end
			local LiveAssistantTurn = nil
			LiveAssistantTurn = CreatorAgentChatModule1.createLiveAssistantTurn(Current, p3, function(p6)
				-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Attempt (upval), UseRefResult22 (upval), LiveAssistantTurn (ref), UseRefResult24 (upval), Current1 (upval), UseResult21 (upval), UseRefResult27 (upval), UseStateResult2_6 (upval), Current (upval), UseResult2 (upval), Callback1 (upval), UseResult15 (upval), p4 (upval), Images (upval), ResourceAttachments (upval)
				if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
					local IsCurrent = Attempt.isCurrent()
					Attempt.release()
					
					if not IsCurrent then
						if UseRefResult22.current == LiveAssistantTurn and UseRefResult24.current == Current1 then
							UseResult21(nil)
							UseRefResult27.current = nil
							UseStateResult2_6(nil)
							
							if Current.placeId ~= nil then
								UseResult2(Current.placeId, "Idle")
							end
						end
						if Callback1 ~= nil then
							Callback1()
						end
						return
					end
				end
				UseResult15(Current1, p6, p4, Images, ResourceAttachments, Current)
				
				if Callback1 ~= nil then
					Callback1()
				end
			end, UseResult25(Current1), UseResult, UseResult1, v12, if FFlagBuildExperienceModelPickerModule then p5 else nil, if FFlagBuildExperienceModelPickerModule and p5 ~= nil then p5.sessionId else nil, if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then function(): boolean
				-- upvalues: Attempt (upval)
				return not Attempt.isCurrent()
			end else nil)
			
			if Current.placeId ~= nil then
				UseResult2(Current.placeId, "Loading")
			end
			UseResult21(LiveAssistantTurn, Current)
			UseChatScrollModuleResult.scrollToBottomAfterSend()
			LiveAssistantTurn.start()
		end
		
		if not FFlagBuildExperienceModelPickerModule then
			startAdmitted(nil)
			
			return
		end
		local UseRefResult = UseRefResult25
		local Callback: (any) -> () = Callback2
		Attempt = Attempt or BeginBuildModelSendModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, CreatorCreditModule.getCreatorCreditStore(false), CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(Current.getCasSessionId()) or v4), if IsEnabled and v4 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(Current.getCasSessionId()) or v4, false) else nil)
		
		if Attempt ~= nil then
			local Attempt1 = Attempt
			local Current2 = {
				started = false,
				attempt = Attempt1,
				onTerminal = Callback1,
				restoreDraft = Callback5
			}
			UseRefResult.current = Current2
			Callback(true)
			local ClockTime = os.clock()
			local ChatOpenIdForUniverse = if FFlagBuildExperiencePaywallBlockTelemetryModule and FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(Current.universeId) else nil
			task.spawn(function()
				-- upvalues: Attempt1 (copy), Current (copy), UseRefResult24 (upval), Current1 (copy), UseRefResult (copy), Current2 (copy), Callback (copy), UseStateResult2_6 (upval), LocalizationStringsModule (upval), CreatorAgentChatModule1 (upval), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult14 (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), ClockTime (copy), Callback5 (copy), UseResult24 (upval), UseContextResult (upval), Callback1 (copy), startAdmitted (copy)
				local Success, Result, Result3 = pcall(Attempt1.prepare, Current)
				local Inverted: boolean = not Attempt1.isCurrent() or UseRefResult24.current ~= Current1
				
				if not Inverted and Success and Result ~= nil then
					Callback(false)
					Current2.started = true
					startAdmitted(Result)
					
					return
				end
				Attempt1.release()
				
				if UseRefResult.current == Current2 then
					UseRefResult.current = nil
					Callback(false)
					UseStateResult2_6(nil)
				end
				if Inverted then
					if UseRefResult24.current == Current1 and Callback5 ~= nil then
						Callback5(true)
					end
				else
					local CHATDEFAULTFAILURE = LocalizationStringsModule.CHAT_DEFAULT_FAILURE
					
					if Success and Result3 ~= nil then
						if Result3.kind == "setup" then
							CHATDEFAULTFAILURE = CreatorAgentChatModule1.getPromptFailureComposerError({
								isContentPolicy = false,
								errorCode = Result3.errorCode,
								setupStage = if Result3.setupError and Result3.setupError.stage ~= "session_load" then Result3.setupError.stage else nil
							})
						elseif Result3.kind == "unavailable" then
							CHATDEFAULTFAILURE = LocalizationStringsModule.MODEL_PICKER_UNAVAILABLE
						elseif Result3.kind == "denied" then
							CHATDEFAULTFAILURE = LocalizationStringsModule.CHAT_ERROR_OUT_OF_CREDITS
							GetBuildCreatorCreditRefreshStoreModule(false).refresh()
						end
						if UseResult14 ~= nil then
							UseResult14(Result3.errorCode, Result3.reason)
						end
					end
					if FFlagBuildExperiencePaywallBlockTelemetryModule then
						local config = {
							universeId = Current.universeId,
							placeId = Current.placeId,
							conversationId = Current.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse
						}
						SendBuildExperienceEventModule("SEND_PROMPT_START", config, if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
							isInExperience = if game.GameId == 0 then "false" else "true"
						} else nil)
						local AdmissionFailureTelemetryParameters = CreatorAgentChatModule1.getAdmissionFailureTelemetryParameters(if Success then Result3 else nil, CHATDEFAULTFAILURE, (math.round((os.clock() - ClockTime) * 1000)))
						
						if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
							AdmissionFailureTelemetryParameters.isInExperience = if game.GameId == 0 then "false" else "true"
						end
						SendBuildExperienceEventModule("SEND_PROMPT_FAILED", config, AdmissionFailureTelemetryParameters)
					end
					if Callback5 ~= nil then
						Callback5(false)
					end
					UseResult24(UseContextResult:Format(CHATDEFAULTFAILURE))
				end
				if Callback1 ~= nil then
					Callback1()
				end
			end)
			
			return
		elseif Callback1 ~= nil then
			Callback1()
		end
	end, {
		UseBuildModelSessionModuleResult, v4, UseRefResult25, UseMemoResult1,
		Callback2, UseResult24, UseContextResult, UseResult14, UseResult15, UseResult2,
		UseChatScrollModuleResult, UseResult21, UseStateResult2_6, UseResult25,
		UseResult, UseResult22, UseResult11, SessionId
	})
	local UseRefResult19 = ReactModule.useRef(UseMemoResult5.latestSequenceId)
	UseRefResult19.current = UseMemoResult5.latestSequenceId
	local UseAgentRollbackRequestModuleResult = UseAgentRollbackRequestModule({
		universeId = UniverseId,
		placeId = PlaceId,
		session = UseMemoResult,
		activeTurnHandleRef = UseRefResult22,
		startRollbackTurn = ReactModule.useCallback(function(p3, Callback1, Callback: () -> ())
			-- upvalues: UseMemoResult (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult25 (ref), UseChatScrollModuleResult (copy), UseRefResult24 (copy), UseStateResult2_7 (copy), BuildAgentRollbackPromptModule (upval), UseResult16 (copy), UseRefResult19 (copy)
			if UseMemoResult == nil then
				Callback()
				
				return
			end
			if FFlagBuildExperienceModelPickerModule then
				local Current = UseRefResult25.current
				
				if Current ~= nil and not Current.started and Current.attempt.isCurrent() then
					Callback()
					
					return
				end
			end
			UseChatScrollModuleResult.captureStickToBottomForSend()
			UseRefResult24.current += 1
			local Current = UseRefResult24.current
			UseStateResult2_7(nil)
			local AgentRollbackPromptModule = BuildAgentRollbackPromptModule(p3.versionNumber, p3.noteTitle, p3.noteDescription)
			UseResult16(UseMemoResult, AgentRollbackPromptModule, AgentRollbackPromptModule, nil, nil, Current, UseRefResult19.current, nil, function()
				-- upvalues: UseChatScrollModuleResult (upval), Callback1 (copy)
				UseChatScrollModuleResult.scrollToBottomUnconditionally()
				Callback1()
			end, Callback)
		end, {
			UseMemoResult,
			UseRefResult25,
			UseChatScrollModuleResult,
			UseStateResult2_7,
			UseResult16
		})
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult13 (copy), UseRefResult23 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult24 (copy), UseRefResult27 (copy), UseAgentRollbackRequestModuleResult (copy), UseResult2 (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult25 (ref), UseResult21 (copy), UseStateResult2_6 (copy), UseStateResult2_7 (copy)
		if UseStateResult13 ~= nil then
			local Current = UseRefResult23.current
			local SessionId1 = SessionId
			
			if Current == nil or Current.session ~= UseMemoResult or SessionId1 ~= nil and SessionId1 ~= "" and (Current.sessionId ~= SessionId1 and (Current.sessionId ~= nil or Current.session.getCasSessionId() ~= SessionId1)) then
				local Current1 = UseRefResult23.current
				UseRefResult24.current += 1
				UseRefResult27.current = nil
				
				if UseAgentRollbackRequestModuleResult.stopRequestBeforeReceipt(UseStateResult13) then
					if Current1 ~= nil and Current1.session.placeId ~= nil then
						UseResult2(Current1.session.placeId, "Idle")
					end
				else
					UseStateResult13.detach()
					
					if FFlagBuildExperienceModelPickerModule then
						local UseRefResult = UseRefResult25
						local Current2 = UseRefResult.current
						
						if Current2 ~= nil and Current2.started then
							Current2.attempt.unlockSelection()
							UseRefResult.current = nil
						end
					end
				end
				UseResult21(nil, nil)
				UseStateResult2_6(nil)
				UseStateResult2_7(nil)
				
				return
			end
		end
	end, {
		UseMemoResult, SessionId, UseStateResult13, UseResult21,
		UseAgentRollbackRequestModuleResult, UseResult2, UseRefResult25
	})
	local UseResult17 = ReactModule.useCallback(function(Text, p3, Images, ResourceAttachments, Current, AfterSequenceId, p4, p5)
		-- upvalues: UseStateResult2_6 (copy), FFlagBuildExperienceModelPickerModule (upval), p1 (copy), GetBuildModelSelectionStoreModule (upval), v3 (ref), UseMemoResult1 (ref), UseBuildModelSessionModuleResult (ref), FFlagBuildExperienceChatOpenIdModule (upval), CreatorAgentChatModule (upval), UniverseCreateModule (upval), GetDefaultTemplatePlaceIdModule (upval), Debug (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), UseRefResult24 (copy), UniverseConfigurationModule (upval), UseSignalStateResult (ref), UseStateResult2 (copy), CreatorAgentChatStore (copy), SessionId (ref), IsEnabled (upval), v4 (ref), v5 (ref), UseResult16 (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), UseResult21 (copy), UseResult12 (copy), UseRefResult34 (copy), UseRefResult31 (copy), Callback2 (ref), UseResult23 (copy), FormatResult (copy)
		UseStateResult2_6({
			text = Text,
			images = Images,
			resourceAttachments = ResourceAttachments,
			afterSequenceId = AfterSequenceId
		})
		local Callback1 = nil
		local UniverseId = nil
		
		if FFlagBuildExperienceModelPickerModule and p1.modelSelectionDraftId ~= nil then
			Callback1 = GetBuildModelSelectionStoreModule(false).retainDraftForCreation(p1.modelSelectionDraftId)
		end
		local Callback: (any) -> () = v3
		local UseMemoResult = UseMemoResult1
		local Entry = if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry
		
		local function _(): boolean
			-- upvalues: Entry (copy)
			return Entry ~= nil and Entry.getSelection(false) ~= nil
		end
		
		if UseMemoResult ~= nil then
			UseMemoResult.pending = true
			Callback(true)
		end
		local ClockTime = os.clock()
		local Config = nil
		local ChatOpenIdForUniverse = if FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(nil) else nil
		local Promise = UniverseCreateModule.getUniverseCreateStore().createUniverse({
			isPublish = true,
			templatePlaceId = GetDefaultTemplatePlaceIdModule()
		}):andThen(function(Result)
			-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UniverseId (ref), Debug (upval), ClockTime (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Config (ref), Entry (copy), UseRefResult24 (upval), Current (copy), UniverseConfigurationModule (upval), UseMemoResult (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p4 (copy), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v4 (upval), v5 (upval), UseResult16 (upval), Text (copy), p3 (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), p5 (copy)
			if FFlagBuildExperienceModelPickerModule then
				UniverseId = Result.universeId
			end
			Debug.log("info", "build_experience create_universe succeeded", {
				durationMs = math.floor((os.clock() - ClockTime) * 1000 + 0.5),
				universeId = Result.universeId,
				rootPlaceId = Result.rootPlaceId
			})
			
			if FFlagBuildExperiencePromptFailureTelemetry then
				Config = {
					universeId = Result.universeId,
					placeId = Result.rootPlaceId
				}
			end
			if if FFlagBuildExperienceModelPickerModule then not (Entry ~= nil and Entry.getSelection(false) ~= nil) else UseRefResult24.current ~= Current then
				return nil
			else
				local UniverseConfigurationStore = UniverseConfigurationModule.getUniverseConfigurationStore()
				
				return UniverseConfigurationStore.patchConfiguration(Result.universeId, { audiences = { 1 } }):andThen(function()
					-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Entry (upval), UniverseConfigurationStore (copy), Result (copy)
					if FFlagBuildExperienceModelPickerModule and (Entry == nil or Entry.getSelection(false) == nil) then
						return nil
					else
						return UniverseConfigurationStore.setTeamCreate(Result.universeId, true)
					end
				end):andThen(function()
					-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Entry (upval), UseMemoResult (upval), UseRefResult24 (upval), Current (upval), Result (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p4 (upval), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v4 (upval), v5 (upval), UseResult16 (upval), Text (upval), p3 (upval), Images (upval), ResourceAttachments (upval), AfterSequenceId (upval), p5 (upval)
					if if FFlagBuildExperienceModelPickerModule then not (Entry ~= nil and Entry.getSelection(false) ~= nil) or (UseMemoResult == nil or not UseMemoResult.mounted) else UseRefResult24.current ~= Current then
						return nil
					end
					local config = {
						universeId = Result.universeId,
						placeId = Result.rootPlaceId
					}
					
					if FFlagBuildExperienceModelPickerModule then
						local Copy = table.clone(config)
						Copy.accountId = UseSignalStateResult
						UseStateResult2(Copy)
					else
						UseStateResult2(config)
					end
					if p1.onProjectResolved ~= nil then
						p1.onProjectResolved(config)
					end
					if p4 ~= nil and not p4.isCurrent() then
						return nil
					end
					local SessionForProject = CreatorAgentChatStore.getSessionForProject(Result.universeId, Result.rootPlaceId, SessionId)
					
					if IsEnabled and (FFlagBuildExperienceModelPickerModule and CreatorAgentChatModule.experimentOverride.has(v4) or v5 ~= nil and v5.current) then
						SessionForProject.setPendingExperimentKey(v4)
					end
					UseResult16(SessionForProject, Text, p3, Images, ResourceAttachments, Current, AfterSequenceId, Text, nil, nil, nil, p4, p5)
					
					return nil
				end)
			end
		end):catch(function(Err)
			-- upvalues: Debug (upval), ClockTime (copy), UseRefResult24 (upval), Current (copy), p4 (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Config (ref), FFlagBuildExperienceChatOpenIdModule (upval), ChatOpenIdForUniverse (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), UseResult21 (upval), UseStateResult2_6 (upval), UseResult12 (upval), Text (copy), Images (copy), UseRefResult34 (upval), ResourceAttachments (copy), UseRefResult31 (upval), Callback2 (upval), UseResult23 (upval), FormatResult (upval)
			Debug.log("warn", "build_experience create_or_configure_universe failed", {
				durationMs = math.floor((os.clock() - ClockTime) * 1000 + 0.5),
				error = Err
			})
			
			if UseRefResult24.current ~= Current or p4 ~= nil and not p4.isCurrent() then return end
			if FFlagBuildExperiencePromptFailureTelemetry then
				local Rounded = math.round((os.clock() - ClockTime) * 1000)
				local T = if Config == nil then {} else { universeId = Config.universeId, placeId = Config.placeId }
				
				if FFlagBuildExperienceChatOpenIdModule then
					T = {
						universeId = T.universeId,
						placeId = T.placeId,
						chatOpenId = ChatOpenIdForUniverse
					}
				end
				local config = {
					isContentPolicy = "false",
					receivedResponse = "false",
					setupStage = if Config == nil then "create_universe" else "configure_universe",
					errorCopyKey = LocalizationStringsModule.CHAT_CREATE_UNIVERSE_ERROR,
					elapsedMs = tostring(Rounded),
					stalled = tostring(ChatConstantsModule.PROMPT_STALL_SECONDS * 1000 <= Rounded),
					failureKind = RequestFailureKind.Unknown
				}
				
				if typeof(Err) == "table" and typeof(Err.responseCode) == "number" then
					config.failureKind = RequestFailureKind.Http
					config.httpStatusCode = tostring(Err.responseCode)
				end
				if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
					config.isInExperience = if game.GameId == 0 then "false" else "true"
				end
				SendBuildExperienceEventModule("SEND_PROMPT_START", T, if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
					isInExperience = if game.GameId == 0 then "false" else "true"
				} else nil)
				SendBuildExperienceEventModule("SEND_PROMPT_FAILED", T, config)
			end
			UseResult21(nil)
			UseStateResult2_6(nil)
			UseResult12(Text)
			
			if Images ~= nil then
				UseRefResult34.current(Images)
			end
			if ResourceAttachments ~= nil then
				UseRefResult31.current(ResourceAttachments)
			end
			if p4 ~= nil then
				p4.release()
				Callback2(false)
			end
			UseResult23(FormatResult)
		end)
		
		if FFlagBuildExperienceModelPickerModule then
			Promise:finally(function()
				-- upvalues: Callback1 (ref), UniverseId (ref), UseMemoResult (copy), Callback (copy)
				if Callback1 ~= nil then
					Callback1(UniverseId)
				end
				if UseMemoResult ~= nil then
					UseMemoResult.pending = false
					
					if UseMemoResult.mounted then
						Callback(false)
					end
				end
			end)
		end
	end, {
		UseMemoResult1, UseBuildModelSessionModuleResult, v3, Callback2, SessionId,
		CreatorAgentChatStore, p1.onProjectResolved, p1.modelSelectionDraftId,
		UseResult21, UseResult12, UseResult23, UseStateResult2, UseSignalStateResult,
		UseStateResult2_6, UseResult16, FormatResult, v4, v5
	})
	local UseResult18 = ReactModule.useCallback(function(p3): boolean
		-- upvalues: NoSendMessageWhen (copy), UseMemoResult1 (ref), UseRefResult29 (copy), UseRefResult13 (copy), UseRefResult14 (copy), FFlagBuildChatAttachTextFilesModule (upval), ChatTypesModule (upval), FFlagBuildChatPasteAsAttachmentModule (upval), PastedTextAttachmentModule (upval), UseResult12 (copy), UseRefResult23 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult22 (copy), HasUseStateResult (copy), IsIsLibraryChat (copy), UseRefResult16 (copy), UseChatScrollModuleResult (copy), p1 (copy), UniverseId (ref), PlaceId (ref), AgentRollbackRequestStoreModule (copy), UseRefResult34 (copy), UseRefResult31 (copy), FFlagBuildExperienceModelPickerModule (upval), UseResult23 (copy), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v4 (ref), IsEnabled (upval), UseRefResult25 (ref), Callback2 (ref), UseRefResult24 (copy), UseStateResult2_7 (copy), BuildAppStorageKeyEngineFeature (upval), UseResult10 (copy), UseResult6 (copy), UseResult17 (copy), UseMemoResult5 (copy), UseResult16 (copy), FFlagBuildExperienceLibrary (upval), FFlagBuildChatAttachPhotosModule (upval), FFlagBuildChatKeepSentImagePreviewsModule (upval), Callback3 (ref)
		if not NoSendMessageWhen then
			return false
		end
		if UseMemoResult1 ~= nil and UseMemoResult1.pending then
			return false
		end
		local Replaced = string.gsub(UseRefResult29.current, "^%s*(.-)%s*$", "%1")
		local Current = UseRefResult13.current
		local Current1 = UseRefResult14.current
		
		if Replaced == "" and #Current == 0 and not (if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(Current1) else FFlagBuildChatPasteAsAttachmentModule and PastedTextAttachmentModule.hasPastedText(Current1)) then
			UseResult12("")
			
			return false
		end
		for _, value in Current do
			if value.uri == nil or value.uploadStatus == "uploading" or value.uploadStatus == "failed" then
				return false
			end
		end
		if FFlagBuildChatAttachTextFilesModule and ChatTypesModule.hasPendingResourceAttachment(Current1) then
			return false
		end
		local Current2 = UseRefResult23.current
		local SessionId1 = SessionId
		local NoSessionId: boolean = Current2 ~= nil and Current2.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current2.sessionId == SessionId1 or Current2.sessionId == nil and Current2.session.getCasSessionId() == SessionId1))
		local Current3 = if NoSessionId then UseRefResult22.current else nil
		
		if HasUseStateResult or IsIsLibraryChat and Current3 ~= nil then
			if #Current > 0 or #Current1 > 0 then
				return false
			end
			if Current3 == nil or not Current3.trySubmitComposerText(Replaced) then
				return false
			end
			UseResult12("")
			
			if UseRefResult16.current then
				UseRefResult16.current.releaseFocus()
			end
			UseChatScrollModuleResult.scrollToBottomAfterSend()
			
			return true
		else
			local NoUniverseId: boolean = p1.createUniverseOnFirstPrompt == true and UniverseId == nil
			
			if not NoUniverseId and UseMemoResult == nil then
				return false
			end
			if PlaceId ~= nil and AgentRollbackRequestStoreModule.getIsPendingForPlaceId(PlaceId)(false) then
				return false
			end
			local function restoreDraft(p4)
				-- upvalues: UseRefResult29 (upval), UseRefResult13 (upval), UseRefResult14 (upval), UseResult12 (upval), Replaced (copy), UseRefResult34 (upval), Current (copy), UseRefResult31 (upval), Current1 (copy)
				if not p4 or UseRefResult29.current == "" and #UseRefResult13.current <= 0 and #UseRefResult14.current <= 0 then
					UseResult12(Replaced)
					UseRefResult34.current(Current)
					UseRefResult31.current(Current1)
					
					return
				end
			end
			
			local Attempt = nil
			
			if FFlagBuildExperienceModelPickerModule then
				UseResult23(nil)
				Attempt = BeginBuildModelSendModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, CreatorCreditModule.getCreatorCreditStore(false), CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v4), if IsEnabled and v4 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v4, false) else nil)
				
				if Attempt == nil then
					return false
				end
				UseRefResult25.current = {
					started = false,
					attempt = Attempt,
					restoreDraft = restoreDraft
				}
				Callback2(true)
			end
			UseChatScrollModuleResult.captureStickToBottomForSend()
			UseRefResult24.current += 1
			local Current4 = UseRefResult24.current
			UseStateResult2_7(nil)
			
			if BuildAppStorageKeyEngineFeature then
				UseResult10(Replaced)
			end
			UseResult6("")
			UseRefResult34.current({})
			UseRefResult31.current({})
			
			if UseRefResult16.current then
				UseRefResult16.current.releaseFocus()
			end
			local function startPrompt(Replaced1, p4)
				-- upvalues: NoUniverseId (copy), UseResult17 (upval), Replaced (copy), Current1 (copy), Current4 (copy), UseMemoResult5 (upval), Attempt (ref), FFlagBuildExperienceModelPickerModule (upval), restoreDraft (copy), UseResult16 (upval), UseMemoResult (upval), FFlagBuildExperienceLibrary (upval), p3 (copy)
				if NoUniverseId then
					UseResult17(Replaced, Replaced1, p4, Current1, Current4, UseMemoResult5.latestSequenceId, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil)
					
					return
				else
					UseResult16(UseMemoResult, Replaced, Replaced1, p4, Current1, Current4, UseMemoResult5.latestSequenceId, Replaced, nil, nil, if FFlagBuildExperienceLibrary then p3 else nil, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil)
				end
			end
			
			if #Current == 0 and #Current1 == 0 then
				startPrompt(Replaced, nil)
				
				return true
			end
			local List = {}
			
			if Replaced ~= "" then
				table.insert(List, { type = "text", text = Replaced })
			end
			for _, value1 in Current1 do
				if value1.type == "resource_link" then
					table.insert(List, {
						type = value1.type,
						uri = value1.uri,
						name = value1.name,
						mimeType = value1.mimeType
					})
				else
					table.insert(List, {
						type = value1.type,
						resource = {
							blob = nil,
							uri = value1.resource.uri,
							text = value1.resource.text,
							mimeType = value1.resource.mimeType
						}
					})
				end
			end
			local List1 = {}
			
			for _, value2 in Current do
				local Uri = value2.uri
				table.insert(List, { type = "image", uri = Uri })
				table.insert(List1, {
					uploadStatus = "uploaded",
					capture = value2.capture,
					uri = Uri,
					previewContent = if FFlagBuildChatAttachPhotosModule then value2.previewContent else nil,
					aspectRatio = if FFlagBuildChatAttachPhotosModule then value2.aspectRatio else nil
				})
			end
			if FFlagBuildChatKeepSentImagePreviewsModule then
				local List2 = {}
				
				for _, value3 in List1 do
					if value3.capture ~= nil or value3.previewContent ~= nil then
						table.insert(List2, value3)
					end
				end
				if #List2 > 0 then
					Callback3(function(Tbl)
						-- upvalues: List2 (copy)
						local Copy = table.clone(Tbl)
						
						for _, value in List2 do
							Copy[value.uri] = value
						end
						return Copy
					end)
				end
			end
			startPrompt(List, List1)
			
			return true
		end
	end, {
		NoSendMessageWhen, UseMemoResult1, UseBuildModelSessionModuleResult, v4,
		UseRefResult25, Callback2, UseResult23, UseMemoResult, SessionId, UniverseId,
		PlaceId, HasUseStateResult, IsIsLibraryChat, UseChatScrollModuleResult,
		UseResult12, UseResult6, UseResult10, UseResult17, UseResult16,
		p1.createUniverseOnFirstPrompt, UseStateResult2_7, UseMemoResult5,
		AgentRollbackRequestStoreModule
	})
	local UseResult19 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UseRefResult25 (ref), Callback2 (ref), UseRefResult24 (copy), UseStateResult2_6 (copy), UseRefResult23 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult22 (copy), UseAgentRollbackRequestModuleResult (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), UseResult21 (copy), UseRefResult27 (copy), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult10 (ref), UseStateResult10 (copy), UseRefResult29 (copy), UseMemoResult5 (copy), UseResult12 (copy), UseRefResult13 (copy), UseRefResult34 (copy), UseRefResult14 (copy), UseRefResult31 (copy), UseStateResult2_7 (copy), PlaceId (ref), UseResult2 (copy)
		if FFlagBuildExperienceModelPickerModule then
			local UseRefResult = UseRefResult25
			local Current = UseRefResult.current
			
			if Current ~= nil and not Current.started then
				Current.attempt.release()
				UseRefResult.current = nil
				Callback2(false)
				
				if not Current.started then
					UseRefResult24.current += 1
					UseStateResult2_6(nil)
					
					if Current.restoreDraft ~= nil then
						Current.restoreDraft(true)
					end
					if Current.onTerminal ~= nil then
						Current.onTerminal()
					end
					return
				end
			end
		end
		local Current1 = UseRefResult23.current
		local SessionId1 = SessionId
		local NoSessionId: boolean = Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1))
		local Current2 = if NoSessionId then UseRefResult22.current else nil
		
		if Current2 == nil then
			UseAgentRollbackRequestModuleResult.cancelRequestBeforeTurnStarts()
			
			return
		end
		if FFlagBuildExperienceModelPickerModule then
			if FFlagBuildExperiencePromptFailureTelemetry and Current2.reportUserStop ~= nil then
				Current2.reportUserStop()
			end
			Current2.stop()
			
			return
		else
			local Current = UseRefResult24.current
			UseRefResult24.current += 1
			
			if FFlagBuildExperiencePromptFailureTelemetry and Current2.reportUserStop ~= nil then
				Current2.reportUserStop()
			end
			if not UseAgentRollbackRequestModuleResult.stopRequestBeforeReceipt(Current2) then
				Current2.stop()
			end
			UseResult21(nil)
			UseRefResult27.current = nil
			
			if FFlagBuildExperienceRestoreStoppedPromptModule and UseRefResult10 ~= nil and UseRefResult10.current ~= Current and UseStateResult10 ~= nil and UseRefResult29.current == "" and UseMemoResult5.isAwaitingUserMessageEcho then
				UseResult12(UseStateResult10.text)
				
				if UseStateResult10.images ~= nil and #UseRefResult13.current == 0 then
					UseRefResult34.current(UseStateResult10.images)
				end
				if UseStateResult10.resourceAttachments ~= nil and #UseRefResult14.current == 0 then
					UseRefResult31.current(UseStateResult10.resourceAttachments)
				end
			end
			UseStateResult2_6(nil)
			UseStateResult2_7({
				session = UseMemoResult,
				sessionId = UseMemoResult.getCasSessionId(),
				startSequenceId = UseMemoResult5.activeTurnStartSequenceId
			})
			
			if PlaceId ~= nil then
				UseResult2(PlaceId, "Idle")
			end
		end
	end, {
		UseRefResult25, Callback2, UseMemoResult, SessionId, PlaceId, UseResult2,
		UseResult21, UseStateResult2_6, UseStateResult2_7, UseMemoResult5,
		UseAgentRollbackRequestModuleResult,
		if FFlagBuildExperienceRestoreStoppedPromptModule then UseStateResult10 else nil,
		if FFlagBuildExperienceRestoreStoppedPromptModule then UseResult12 else nil
	})
	local NoAutoFocusComposer = p1.autoFocusComposer == nil or p1.autoFocusComposer
	local NoAutoFocusComposer1 = if p1.focusComposerWhen == nil then NoAutoFocusComposer else p1.focusComposerWhen
	ReactModule.useEffect(function()
		-- upvalues: NoAutoFocusComposer (copy), NoAutoFocusComposer1 (copy), UseRefResult16 (copy)
		if NoAutoFocusComposer and NoAutoFocusComposer1 then
			local Flag = false
			
			local function v474()
				-- upvalues: Flag (ref)
				return Flag
			end
			
			local v12 = 8
			
			local function tryFocus()
				-- upvalues: v474 (copy), UseRefResult16 (copy), v12 (ref), tryFocus (copy)
				if v474() then return end
				local Current = UseRefResult16.current
				
				if Current then
					Current.focus()
					
					return
				end
				v12 -= 1
				
				if v12 > 0 then
					task.delay(0, tryFocus)
				end
			end
			
			task.defer(tryFocus)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = true
			end
		else
			return function() end
		end
	end, { NoAutoFocusComposer, NoAutoFocusComposer1 })
	local UseResult20 = ReactModule.useCallback(function(p4)
		-- upvalues: PlaceId (ref), UseRefResult (copy), LaunchPlaytestWithLoadingStateModule (upval)
		if PlaceId == nil then return end
		local v12 = if game.GameId == 0 then function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = true
		end else nil
		
		if LaunchPlaytestWithLoadingStateModule(PlaceId, p4, true, v12) and v12 ~= nil then
			UseRefResult.current = false
		end
	end, { PlaceId, UseRefResult })
	local UseMemoResult3 = nil
	UseMemoResult3 = if FFlagBuildExperienceAnswerFormModule then ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult3 (copy), UseResult23 (copy)
		local OnAnswerSelectedByToolCallId = {}
		
		for i, value in UseSignalStateResult3.onAnswerSelectedByToolCallId do
			OnAnswerSelectedByToolCallId[i] = function(p4, p5, p6)
				-- upvalues: UseResult23 (upval), value (copy)
				UseResult23(nil)
				value(p4, p5, p6)
			end
		end
		local OnAnswerConfirmedByToolCallId = {}
		
		for i1, value1 in UseSignalStateResult3.onAnswerConfirmedByToolCallId do
			OnAnswerConfirmedByToolCallId[i1] = function()
				-- upvalues: UseResult23 (upval), value1 (copy)
				UseResult23(nil)
				value1()
			end
		end
		local OnAnswerBackByToolCallId = {}
		
		for i2, value2 in UseSignalStateResult3.onAnswerBackByToolCallId do
			OnAnswerBackByToolCallId[i2] = function()
				-- upvalues: UseResult23 (upval), value2 (copy)
				UseResult23(nil)
				value2()
			end
		end
		return {
			onAnswerSelectedByToolCallId = OnAnswerSelectedByToolCallId,
			onAnswerConfirmedByToolCallId = OnAnswerConfirmedByToolCallId,
			onAnswerBackByToolCallId = OnAnswerBackByToolCallId,
			onPlanAcceptedByToolCallId = UseSignalStateResult3.onPlanAcceptedByToolCallId,
			onDevProductApprovedByToolCallId = UseSignalStateResult3.onDevProductApprovedByToolCallId,
			onDevProductRejectedByToolCallId = UseSignalStateResult3.onDevProductRejectedByToolCallId
		}
	end, { UseSignalStateResult3, UseResult23 }) else UseSignalStateResult3
	
	return {
		currentSessionId = CasSessionId,
		internalTesting = InternalTesting,
		agentSpecVersion = PreviewHash,
		setAgentSpecVersion = UseResult1,
		messages = Messages,
		localToolActions = UseMemoResult3,
		answerForm = if FFlagBuildExperienceAnswerFormModule then ReactModule.useMemo(function()
			-- upvalues: GetActiveAnswerFormModule (upval), ActiveTurnState (copy), UseSignalStateResult2 (copy), UseMemoResult3 (ref)
			return GetActiveAnswerFormModule(ActiveTurnState, UseSignalStateResult2, UseMemoResult3)
		end, { ActiveTurnState, UseSignalStateResult2, UseMemoResult3 }) else nil,
		submitAnswerText = if FFlagBuildExperienceAnswerFormModule then ReactModule.useCallback(function(p4, p5, p6)
			-- upvalues: UseRefResult22 (copy), UseRefResult23 (copy), UseMemoResult (copy), SessionId (ref), UseResult23 (copy)
			local Current = UseRefResult22.current
			
			if Current ~= nil then
				local Current1 = UseRefResult23.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					UseResult23(nil)
					
					return Current.trySubmitAnswerText(p4, p5, p6)
				end
			end
			return false
		end, { UseMemoResult, SessionId, UseResult23 }) else nil,
		composerText = UseBindingResult,
		composerErrorText = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseStateResult15 or UseAttachmentLoadErrorTextModuleResult else UseStateResult15,
		fundingFailure = UseStateResult8,
		setComposerText = UseResult12,
		setPrefilledComposerText = UseResult13,
		composerImages = UseStateResult5,
		setComposerImages = setComposerImages,
		retryComposerImage = retryComposerImage,
		composerResourceAttachments = UseStateResult6,
		findComposerResourceAttachmentIndexByUri = findComposerResourceAttachmentIndexByUri,
		addComposerResourceAttachment = if FFlagBuildChatPasteAsAttachmentModule then UseResult26 else addComposerResourceAttachment,
		addComposerPickedTextFiles = if FFlagBuildChatAttachTextFilesModule then UseResult27 else nil,
		addComposerPickedImages = if FFlagBuildChatAttachPhotosModule then UseResult28 else nil,
		removeComposerResourceAttachmentAtIndex = removeComposerResourceAttachmentAtIndex,
		clearComposerResourceAttachments = clearComposerResourceAttachments,
		hasPreparedModelSession = if FFlagBuildExperienceModelPickerModule then UseBuildModelSessionModuleResult ~= nil and UseBuildModelSessionModuleResult.hasObservedModels else nil,
		modelSessionModels = if FFlagBuildExperienceModelPickerModule and UseBuildModelSessionModuleResult ~= nil then UseBuildModelSessionModuleResult.models else nil,
		isComposerSendBlocked = HasPendingResourceAttachment or FFlagBuildExperienceModelPickerModule and (v2 or (v7 or (if UseBuildModelSessionModuleResult == nil or not UseBuildModelSessionModuleResult.isBusy then UseStateResult15 ~= nil and not UseStateResult16 else not HasUseStateResult or UseStateResult15 ~= nil and not UseStateResult16))),
		isAssistantResponding = HasUseStateResult,
		canStopAssistantResponse = UseStateResult14 ~= nil or (UseSignalStateResult6 or FFlagBuildExperienceModelPickerModule and v7),
		canSendWhileResponding = HasPendingLocalToolResponse,
		sendMessage = UseResult18,
		stopAssistantResponse = UseResult19,
		setScrollingFrame = UseChatScrollModuleResult.setScrollingFrame,
		anchorScrollToInstance = if FFlagBuildExperienceChatAccordionScrollAnchorModule then UseChatScrollModuleResult.anchorToInstance else nil,
		textBoxRef = UseRefResult16,
		clockBinding = UseClockResult,
		playtestPlaceId = PlaceId,
		launchPlaytest = if PlaceId == nil then nil else UseResult20,
		hasPublishedTurn = IncludesPublishTool,
		subagentTaskState = SubagentTaskState,
		isHistoryHydrationComplete = NoIsLoading,
		isHistoryLoading = NoNoIsLoading,
		isHistoryExhausted = NoHasNextHistoryPageToken
	}
end