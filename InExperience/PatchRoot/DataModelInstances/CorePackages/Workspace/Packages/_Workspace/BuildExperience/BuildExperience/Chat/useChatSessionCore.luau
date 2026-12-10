local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatLimitAndroidComposerTextModule = require(BuildExperience.Flags.FFlagBuildChatLimitAndroidComposerText)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatPasteDetectedTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatPasteDetectedTelemetry)
local FIntBuildChatPasteDetectedMinCharactersModule = require(BuildExperience.Flags.FIntBuildChatPasteDetectedMinCharacters)
local FFlagBuildChatPromptAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry)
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
local GetPasteOutcomeModule = require(script.Parent.getPasteOutcome)
local GetPhotoAttachmentFlowModule = require(BuildExperience.FilePicker.getPhotoAttachmentFlow)
local ReadTextFileAsyncModule = require(BuildExperience.FilePicker.readTextFileAsync)
local StartPickedImageUploadModule = require(BuildExperience.FilePicker.startPickedImageUpload)
local CreatorAgentChatModule1 = require(script.Parent.creatorAgentChat)
local _ = require(script.Parent.ftuxChipSelection)
local FFlagSendTemplateContextWithPromptModule = require(BuildExperience.Flags.FFlagSendTemplateContextWithPrompt)
local GetNewGameChatDraftKeyModule = require(script.Parent.getNewGameChatDraftKey)
local LimitComposerTextModule = require(script.Parent.limitComposerText)
local ParseSessionStreamModule = require(script.Parent.parseSessionStream)
local FFlagBuildExperienceInGameShellComposer = SharedFlagsModule.FFlagBuildExperienceInGameShellComposer
local GetActiveAnswerFormModule = require(script.Parent.getActiveAnswerForm)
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
local AttachmentTelemetryModule = require(BuildExperience.Telemetry.attachmentTelemetry)
local GetAttachmentEventParametersModule = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local UseChatSessionTelemetryGranularityModule = require(BuildExperience.Telemetry.useChatSessionTelemetryGranularity)
local GetPromptStartParametersModule = require(BuildExperience.Telemetry.getPromptStartParameters)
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
	onAnswerBackByToolCallId = {},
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
	-- upvalues: FFlagBuildExperienceModelPickerModule (copy), ReactModule (copy), GetBuildCreatorCreditRefreshStoreModule (copy), LocalizationRoactContext (copy), LocalizationStringsModule (copy), SignalsReactModule (copy), LocalUserIdStore (copy), FFlagBuildExperienceLibrary (copy), FFlagSendTemplateContextWithPromptModule (copy), FFlagBuildAdUpsellModule (copy), CreatorAgentChatModule (copy), GetAgentRollbackRequestStoreModule (copy), UseBuildModelSessionModule (copy), Signal4 (copy), SignalsModule (copy), noopSetAgentSpecVersion (copy), IsEnabled (copy), UseBuildInternalTestingModule (copy), FFlagBuildChatKeepSentImagePreviewsModule (copy), Signal1 (copy), Signal2 (copy), Signal3 (copy), ParseSessionStreamModule (copy), SessionPromptMessageFilterModule (copy), Signal (copy), hasPendingLocalToolResponse (copy), noteLiveAdUpsellTurns (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (copy), BuildAppStorageKeyEngineFeature (copy), FFlagBuildExperienceNewGameChatDraftModule (copy), FFlagBuildExperienceRestoreStoppedPromptModule (copy), ReactUtilsModule (copy), UseChatScrollModule (copy), GetPlaytestLoadingStoreModule (copy), MessageBusService (copy), GameMessageId (copy), BuildAppStorageModule (copy), FFlagBuildChatLimitAndroidComposerTextModule (copy), LimitComposerTextModule (copy), AppLifecycleObserverService (copy), GetNewGameChatDraftKeyModule (copy), FFlagBuildChatAttachTextFilesModule (copy), ChatTypesModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), UseChatSessionTelemetryGranularityModule (copy), AttachmentTelemetryModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), PastedTextAttachmentModule (copy), FFlagBuildChatPasteDetectedTelemetryModule (copy), GetPasteOutcomeModule (copy), FIntBuildChatPasteDetectedMinCharactersModule (copy), GetRemainingResourceAttachmentsModule (copy), ReadTextFileAsyncModule (copy), PickedTextFileAttachmentModule (copy), FFlagBuildChatAttachPhotosModule (copy), ReportPickedImageUploadFinishedModule (copy), PickedImageAttachmentModule (copy), FFlagBuildChatCaptureUploadConsistencyModule (copy), UploadCaptureAsyncModule (copy), ChatConstantsModule (copy), GetPhotoAttachmentFlowModule (copy), GetRemainingImageAttachmentsModule (copy), StartPickedImageUploadModule (copy), GetAttachmentEventParametersModule (copy), FIntBuildChatPhotoMaxFileBytesModule (copy), UseAttachmentLoadErrorTextModule (copy), CreatorAgentChatModule1 (copy), FFlagBuildChatPromptAttachmentTelemetryModule (copy), BeginBuildModelSendModule (copy), CreatorCreditModule (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (copy), FFlagBuildExperienceChatOpenIdModule (copy), SendBuildExperienceEventModule (copy), GetPromptStartParametersModule (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), BuildAgentRollbackPromptModule (copy), UseAgentRollbackRequestModule (copy), GetBuildModelSelectionStoreModule (copy), UniverseCreateModule (copy), GetDefaultTemplatePlaceIdModule (copy), Debug (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), UniverseConfigurationModule (copy), RequestFailureKind (copy), LaunchPlaytestWithLoadingStateModule (copy), GetActiveAnswerFormModule (copy), FFlagBuildExperienceChatAccordionScrollAnchorModule (copy)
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
	local UseRefResult1 = if FFlagSendTemplateContextWithPromptModule then ReactModule.useRef(nil) else nil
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
	
	if FFlagSendTemplateContextWithPromptModule then
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult1 (copy), UseMemoResult (copy)
			local Current = UseRefResult1.current
			
			if Current ~= nil and Current.session ~= UseMemoResult then
				UseRefResult1.current = nil
			end
		end, { UseMemoResult })
	end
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
		local UseRefResult2 = ReactModule.useRef(true)
		v1 = UseRefResult2
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult2 (copy)
			UseRefResult2.current = true
			
			return function()
				-- upvalues: UseRefResult2 (upval)
				UseRefResult2.current = false
			end
		end, { UseRefResult2 })
		UseMemoResult1 = ReactModule.useMemo(function()
			return { pending = false, mounted = true }
		end, {
			UseSignalStateResult,
			p1.modelSelectionDraftId,
			p1.universeId,
			p1.placeId,
			p1.sessionId
		})
		v2, v145 = ReactModule.useState(false)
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
		InternalTesting, v153 = UseBuildInternalTestingModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, UseMemoResult, p1.sessionId)
		PreviewHash = if InternalTesting == nil then nil else InternalTesting.previewHash
		
		UseResult1 = function(p2)
			-- upvalues: InternalTesting (ref)
			if InternalTesting ~= nil then
				InternalTesting.onSelect()
				InternalTesting.onSaveSpec(p2, InternalTesting.previewSpecName)
			end
		end
	elseif IsEnabled then
		local UseRefResult8 = ReactModule.useRef(nil)
		
		if UseRefResult8.current == nil then
			UseRefResult8.current = CreatorAgentChatModule.experimentOverride.createPendingKey()
		end
		local Current1 = UseRefResult8.current
		v4 = Current1
		local UseRefResult9 = ReactModule.useRef(false)
		v5 = UseRefResult9
		local Key = CreatorAgentChatModule.experimentOverride.getKey(CasSessionId) or Current1
		PreviewHash = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: CreatorAgentChatModule (upval), Key (copy)
			return CreatorAgentChatModule.experimentOverride.getStateSignal(Key)
		end, { Key }))).specVersion
		UseResult1 = ReactModule.useCallback(function(p2)
			-- upvalues: UseMemoResult (copy), CreatorAgentChatModule (upval), Current1 (copy), UseRefResult9 (copy)
			local Key = CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId())
			
			if Key == nil then
				Key = Current1
				UseRefResult9.current = true
				
				if UseMemoResult ~= nil then
					UseMemoResult.setPendingExperimentKey(Current1)
				end
			end
			CreatorAgentChatModule.experimentOverride.set(Key, p2)
		end, { UseMemoResult, Current1 })
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), UseRefResult9 (copy), Current1 (copy)
			if UseMemoResult ~= nil and UseRefResult9.current then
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
	local UseStateResult2_4 = nil
	local UseStateResult8
	UseStateResult8, UseStateResult2_4 = ReactModule.useState(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UniverseId (ref), NoHydrateHistoryWhen (copy), Inverted (copy)
		return {
			session = UseMemoResult,
			sessionId = SessionId,
			universeId = UniverseId,
			hydrateHistoryWhen = NoHydrateHistoryWhen,
			isLoading = Inverted
		}
	end)
	local IsHydrateHistoryWhenMatch: boolean = UseStateResult8 ~= nil and (UseStateResult8.session == UseMemoResult and (UseStateResult8.sessionId == SessionId and UseStateResult8.universeId == UniverseId) and UseStateResult8.hydrateHistoryWhen == NoHydrateHistoryWhen)
	local NoIsLoading: boolean = if IsHydrateHistoryWhenMatch then not UseStateResult8.isLoading else not Inverted
	local NoNoIsLoading: boolean = not NoIsLoading or UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local UseStateResult9, UseStateResult2_5 = ReactModule.useState(nil)
	local v6 = nil
	local Callback3 = nil
	
	if FFlagBuildChatKeepSentImagePreviewsModule then
		v6, Callback3 = ReactModule.useState({})
	end
	local UseStateResult10, UseStateResult2_6 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_6 (copy)
		UseStateResult2_6(nil)
	end, { UseMemoResult, SessionId })
	local SessionId2 = SessionId
	local NoSessionId: boolean = UseStateResult10 ~= nil and UseStateResult10.session == UseMemoResult and (SessionId2 == nil or SessionId2 == "" or (UseStateResult10.sessionId == SessionId2 or UseStateResult10.sessionId == nil and UseStateResult10.session.getCasSessionId() == SessionId2))
	local UseStateResult11 = if NoSessionId then UseStateResult10 else nil
	local UseStateResult12, UseStateResult2_7 = ReactModule.useState(nil)
	local UseRefResult10 = ReactModule.useRef(nil)
	local UseRefResult11 = ReactModule.useRef(nil)
	local UseRefResult12 = ReactModule.useRef(0)
	local UseRefResult3 = nil
	local UseStateResult5 = false
	local Callback2 = nil
	
	if FFlagBuildExperienceModelPickerModule then
		UseRefResult3 = ReactModule.useRef(nil)
		UseStateResult5, Callback2 = ReactModule.useState(false)
		local UseRefResult4 = UseRefResult3
		local Callback1 = Callback2
		ReactModule.useLayoutEffect(function()
			-- upvalues: IsEnabled (upval), UseRefResult4 (copy), UseRefResult11 (copy), p1 (copy), Callback1 (copy), UseStateResult2_5 (copy)
			if IsEnabled and UseRefResult4.current ~= nil and not UseRefResult4.current.started and UseRefResult11.current ~= nil and p1.sessionId ~= nil and p1.sessionId ~= "" and UseRefResult11.current.sessionId ~= p1.sessionId then
				UseRefResult4.current.attempt.release()
				UseRefResult4.current = nil
			end
			if UseRefResult4.current == nil then
				Callback1(false)
				UseStateResult2_5(nil)
			end
			return function()
				-- upvalues: UseRefResult4 (upval)
				local Current = UseRefResult4.current
				
				if Current ~= nil and (not Current.started or not Current.attempt.isCurrent()) then
					Current.attempt.release()
					UseRefResult4.current = nil
					
					if Current.onTerminal ~= nil then
						Current.onTerminal()
					end
				end
			end
		end, {
			if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry,
			p1.sessionId,
			Callback1,
			UseStateResult2_5
		})
	end
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseResult2 = ReactModule.useCallback(function(Current, Session)
		-- upvalues: UseRefResult10 (copy), UseRefResult11 (copy), UseStateResult2_7 (copy)
		assert(Current == nil or Session ~= nil, "Active turns require an owning session")
		UseRefResult10.current = Current
		UseRefResult11.current = if Current == nil then nil else { session = Session, sessionId = Session.getCasSessionId() }
		UseStateResult2_7(Current)
	end, { UseStateResult2_7 })
	local Current1 = UseRefResult11.current
	local SessionId1 = SessionId
	local NoSessionId1: boolean = Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1))
	local v7 = if NoSessionId1 then UseStateResult12 else nil
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(if v7 == nil then Signal1 else v7.getOptimisticLocalTools)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(if v7 == nil then Signal2 else v7.getLocalToolActions)
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(if v7 == nil then Signal3 else v7.getSetupErrorText)
	local UseSignalStateResult5 = nil
	UseSignalStateResult5 = if UseSignalStateResult4 == nil then UseSignalStateResult4 else UseContextResult:Format(UseSignalStateResult4)
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: v7 (copy), p1 (copy), UseMemoResult (copy), UseStateResult9 (copy), UseSignalStateResult5 (ref)
		local SetupErrorText = UseSignalStateResult5
		local HasUseStateResult: boolean = p1.createUniverseOnFirstPrompt == true and UseMemoResult == nil and UseStateResult9 ~= nil
		
		return if v7 == nil and not HasUseStateResult then nil else { setupErrorText = SetupErrorText }
	end, {
		v7,
		p1.createUniverseOnFirstPrompt,
		UseStateResult9,
		UseMemoResult,
		UseSignalStateResult5
	})
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: ParseSessionStreamModule (upval), Events (copy), UseMemoResult (copy), SessionId (ref), UniverseId (ref), PlaceId (ref), UseSignalStateResult2 (copy), UseStateResult9 (copy), SessionPromptMessageFilterModule (upval), UseMemoResult3 (copy), UseStateResult11 (copy), FFlagBuildChatKeepSentImagePreviewsModule (upval), v6 (ref)
		return ParseSessionStreamModule(Events, {
			sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
			universeId = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId,
			placeId = if UseMemoResult == nil then PlaceId else UseMemoResult.placeId,
			optimisticLocalTools = UseSignalStateResult2,
			pendingUserMessage = if UseStateResult9 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult9.text) then nil else UseStateResult9.text,
			pendingUserImages = if UseStateResult9 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult9.text) then nil else UseStateResult9.images,
			pendingUserResourceAttachments = if UseStateResult9 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult9.text) then nil else UseStateResult9.resourceAttachments,
			pendingUserMessageAfterSequenceId = if UseStateResult9 == nil then nil else UseStateResult9.afterSequenceId,
			liveAssistantMessage = UseMemoResult3,
			optimisticCancelledStartSequenceId = if UseStateResult11 == nil then nil else UseStateResult11.startSequenceId,
			sentImagesByUri = if FFlagBuildChatKeepSentImagePreviewsModule then v6 else nil
		})
	end, {
		Events, UseMemoResult, SessionId, UniverseId, PlaceId, UseSignalStateResult2,
		UseStateResult9, UseMemoResult3, UseStateResult11,
		if FFlagBuildChatKeepSentImagePreviewsModule then v6 else nil
	})
	local UseRefResult6 = if Current then ReactModule.useRef({
		isInitialized = false,
		lastProcessedSequenceId = nil,
		universeId = UniverseId,
		sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
		historyWatermarkSequenceId = UseMemoResult4.latestSequenceId,
		liveTurnIds = {},
		liveTurnStartSequenceIds = {}
	}) else nil
	local UseResult3 = if UseRefResult6 == nil then nil else ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult6 (ref)
		if p2 ~= nil then
			UseRefResult6.current.liveTurnIds[p2] = true
		end
	end, { UseRefResult6 })
	local Messages = UseMemoResult4.messages
	local HasNextHistoryPageToken: boolean = UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local NoUseMemoResult = UseMemoResult == nil or (not IsNotSessionIdMatch or UseMemoResult.hasLoadedHistory())
	local NoUseMemoResult1: boolean = NoIsLoading and (NoUseMemoResult and (UseMemoResult == nil or (#Messages > 0 or not HasNextHistoryPageToken)))
	local NoHasNextHistoryPageToken: boolean = NoUseMemoResult1 and not HasNextHistoryPageToken
	local SubagentTaskState = UseMemoResult4.subagentTaskState
	local IncludesPublishTool = UseMemoResult4.includesPublishTool
	local Message = Messages[#Messages]
	local UseSignalStateResult6 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: PlaceId (ref), AgentRollbackRequestStoreModule (copy), Signal (upval)
		return if PlaceId == nil then Signal else AgentRollbackRequestStoreModule.getIsPendingForPlaceId(PlaceId)
	end, { PlaceId, AgentRollbackRequestStoreModule })))
	local IsAssistantResponding = v7 ~= nil or (if Message == nil or Message.kind ~= "assistant_turn" then UseSignalStateResult6 else not Message.isDone or UseSignalStateResult6)
	local HasPendingLocalToolResponse = IsAssistantResponding and (not UseSignalStateResult6 and hasPendingLocalToolResponse(UseSignalStateResult2))
	local ActiveTurnState = UseMemoResult4.activeTurnState
	ReactModule.useEffect(function()
		-- upvalues: v7 (copy), ActiveTurnState (copy)
		if v7 ~= nil and ActiveTurnState ~= nil then
			v7.syncFromTurnState(ActiveTurnState)
			
			return
		end
	end, { v7, ActiveTurnState })
	
	if Current then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseRefResult6 (ref), UseMemoResult (copy), UniverseId (ref), SessionId (ref), UseMemoResult4 (copy), NoUseMemoResult1 (copy), noteLiveAdUpsellTurns (upval), Messages (copy)
			local OnAssistantTurnCompletedFunction: (any) -> () = p1.onAssistantTurnCompleted
			local UseRefResult = UseRefResult6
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
					historyWatermarkSequenceId = UseMemoResult4.latestSequenceId,
					liveTurnIds = {},
					liveTurnStartSequenceIds = {}
				}
				UseRefResult.current = Current
			end
			if not NoUseMemoResult1 then
				Current.historyWatermarkSequenceId = Current.historyWatermarkSequenceId or UseMemoResult4.latestSequenceId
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
					Current.lastProcessedSequenceId = Current.historyWatermarkSequenceId or UseMemoResult4.latestSequenceId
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
			NoUseMemoResult1, Messages, UseMemoResult4.latestSequenceId
		})
	end
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding("")
	local UseStateResult6, UseStateResult2_2 = ReactModule.useState(nil)
	local UseStateResult7, UseStateResult2_3 = ReactModule.useState(false)
	local UseResult4 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_2 (copy), UseStateResult2_3 (copy)
		UseStateResult2_2(p2)
		UseStateResult2_3(false)
	end, {})
	local UseResult5 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_2 (copy), UseStateResult2_3 (copy)
		UseStateResult2_2(p2)
		UseStateResult2_3(true)
	end, {})
	local UseRefResult7 = ReactModule.useRef("")
	local v9 = nil
	
	if FFlagBuildExperienceInGameShellComposer then
		local UseRefResult15 = ReactModule.useRef(p1.onComposerTextChanged)
		UseRefResult15.current = p1.onComposerTextChanged
		v9 = UseRefResult15
	end
	local UseRefResult16 = ReactModule.useRef("")
	local UseRefResult17 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useRef(nil) else nil
	local UseRefResult18 = ReactModule.useRef(nil)
	local UseRefResult19 = ReactModule.useRef(CasSessionId)
	local UseRefResult20 = ReactModule.useRef(nil)
	UseRefResult19.current = CasSessionId
	local NoUniverseId: boolean = p1.createUniverseOnFirstPrompt == true and UniverseId == nil
	local IsCreateUniverseOnFirstPrompt = p1.createUniverseOnFirstPrompt == true
	local UseRefResult21 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useRef(IsCreateUniverseOnFirstPrompt) else { current = IsCreateUniverseOnFirstPrompt }
	UseRefResult21.current = IsCreateUniverseOnFirstPrompt
	local UseRefResult22 = if FFlagBuildExperienceRestoreStoppedPromptModule then ReactModule.useRef(nil) else nil
	local UseRefResult23 = ReactModule.useRef({})
	local UseRefResult24 = ReactModule.useRef(0)
	local UseStateResult15, UseStateResult2_9 = ReactModule.useState({})
	local UseRefResult25 = ReactModule.useRef({})
	local UseStateResult16, UseStateResult2_10 = ReactModule.useState({})
	local UseRefResult26 = ReactModule.useRef({})
	local UseRefResult27 = ReactModule.useRef({ universeId = p1.universeId, placeId = p1.placeId })
	local UseRefResult28 = ReactModule.useRef(nil)
	local UseClockResult = ReactUtilsModule.useClock()
	local UseChatScrollModuleResult = UseChatScrollModule(IsIsLibraryChat)
	local UseResult14 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: GetPlaytestLoadingStoreModule (upval)
		GetPlaytestLoadingStoreModule().setAgentStatusForPlaceId(p2, p3)
	end, {})
	local UseResult15 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseChatScrollModuleResult (copy), UseMemoResult (copy)
		local function v324()
			-- upvalues: Callback (copy)
			return Callback ~= nil and Callback()
		end
		
		UseChatScrollModuleResult.captureDistanceFromBottom()
		
		if UseMemoResult ~= nil then
			UseMemoResult.requestOlderHistoryWhile(v324, function()
				-- upvalues: UseChatScrollModuleResult (upval)
				return UseChatScrollModuleResult.isNearTopRef.current
			end)
			
			return
		end
	end, { UseMemoResult, UseChatScrollModuleResult })
	local UseResult16 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseMemoResult (copy), UseChatScrollModuleResult (copy), UseResult15 (copy)
		task.delay(0.1, function()
			-- upvalues: Callback (copy), UseMemoResult (upval), UseChatScrollModuleResult (upval), UseResult15 (upval)
			if Callback() then return end
			if UseMemoResult == nil then return end
			if UseMemoResult.getNextHistoryPageToken() == nil then return end
			if UseChatScrollModuleResult.isNearTopRef.current then
				UseResult15(Callback)
				
				return
			end
		end)
	end, { UseResult15, UseChatScrollModuleResult, UseMemoResult })
	local UseResult17 = ReactModule.useCallback(function(p2)
		-- upvalues: UseMemoResult (copy), UseResult16 (copy)
		if UseMemoResult == nil then return end
		if UseMemoResult.getNextHistoryPageToken() ~= nil then
			UseResult16(p2)
			
			return
		end
	end, { UseResult16, UseMemoResult })
	local UseRefResult29 = ReactModule.useRef(UseResult17)
	UseRefResult29.current = UseResult17
	ReactModule.useEffect(function()
		-- upvalues: UseChatScrollModuleResult (copy), UseResult15 (copy)
		UseChatScrollModuleResult.setOnScrolledToTop(function()
			-- upvalues: UseResult15 (upval)
			UseResult15(nil)
		end)
		
		return function()
			-- upvalues: UseChatScrollModuleResult (upval)
			UseChatScrollModuleResult.setOnScrolledToTop(nil)
		end
	end, {
		UseChatScrollModuleResult.setOnScrolledToTop,
		UseResult15
	})
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseMemoResult (copy), UseStateResult2_4 (ref), SessionId (ref), UniverseId (ref), UseRefResult29 (copy), IsIsLibraryChat (copy), UseRefResult10 (copy), FFlagBuildExperienceModelPickerModule (upval), CreatorAgentChatStore (copy), UseStateResult2_1 (copy), PlaceId (ref), UseSignalStateResult (ref)
		if NoHydrateHistoryWhen and UseMemoResult ~= nil then
			local Flag = false
			
			local function _(IsLoading)
				-- upvalues: UseStateResult2_4 (upval), Flag (ref), UseMemoResult (upval), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval)
				if UseStateResult2_4 ~= nil and not Flag then
					UseStateResult2_4({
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
			
			if UseStateResult2_4 ~= nil and not Flag then
				UseStateResult2_4({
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
				-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval), UseRefResult29 (upval), isHydrateCancelled (copy)
				if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
					UseRefResult29.current(isHydrateCancelled)
					
					return
				end
			end
			
			local function hydrateKnownSession(CasSessionId1)
				-- upvalues: UseMemoResult (upval), IsIsLibraryChat (upval), UseRefResult10 (upval), UseStateResult2_4 (upval), Flag (ref), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), FFlagBuildExperienceModelPickerModule (upval), CasSessionId (copy), UseRefResult29 (upval), isHydrateCancelled (copy)
				UseMemoResult.setCasSessionId(CasSessionId1)
				
				if not IsIsLibraryChat or UseRefResult10.current == nil then
					if IsIsLibraryChat or not UseMemoResult.hasLoadedHistory() or #UseMemoResult.getMergedHistory(false) <= 0 or FFlagBuildExperienceModelPickerModule and not UseMemoResult.hasObservedModels(false) then
						if UseMemoResult.refreshSession(isHydrateCancelled, true) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
							UseRefResult29.current(isHydrateCancelled)
						end
						if UseStateResult2_4 ~= nil then
							if Flag then return end
							UseStateResult2_4({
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
							UseRefResult29.current(isHydrateCancelled)
						end
						if UseStateResult2_4 ~= nil then
							if Flag then return end
							UseStateResult2_4({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
						return
					end
				elseif UseStateResult2_4 ~= nil then
					if Flag then return end
					UseStateResult2_4({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
				end
			end
			
			task.spawn(function()
				-- upvalues: SessionId (upval), IsIsLibraryChat (upval), UseMemoResult (upval), hydrateKnownSession (copy), FFlagBuildExperienceModelPickerModule (upval), UniverseId (upval), UseStateResult2_4 (upval), Flag (ref), NoHydrateHistoryWhen (upval), CreatorAgentChatStore (upval), CasSessionId (copy), UseStateResult2_1 (upval), PlaceId (upval), UseSignalStateResult (upval)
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
						
						if UseStateResult2_4 ~= nil then
							if Flag then return end
							UseStateResult2_4({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
						return
					elseif UseStateResult2_4 ~= nil then
						if Flag then return end
						UseStateResult2_4({
							isLoading = false,
							session = UseMemoResult,
							sessionId = SessionId,
							universeId = UniverseId,
							hydrateHistoryWhen = NoHydrateHistoryWhen
						})
					end
					return
				elseif UseStateResult2_4 ~= nil then
					if Flag then return end
					UseStateResult2_4({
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
		elseif UseStateResult2_4 ~= nil then
			UseStateResult2_4({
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
		-- upvalues: UseMemoResult (copy), SessionId (ref), UseRefResult29 (copy), MessageBusService (upval), GameMessageId (upval), UseRefResult (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult7 (copy), UseRefResult17 (copy), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult16 (copy), UseBindingResult2 (copy), FFlagBuildExperienceInGameShellComposer (upval), v9 (ref), UseResult4 (copy), AppLifecycleObserverService (upval)
		if UseMemoResult == nil then return end
		local Flag = false
		
		local function refreshKnownSession()
			-- upvalues: UseMemoResult (upval), SessionId (upval), Flag (ref), UseRefResult29 (upval)
			local CasSessionId = UseMemoResult.getCasSessionId()
			
			if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
				CasSessionId = SessionId
			end
			if CasSessionId ~= nil and CasSessionId ~= "" then
				task.spawn(function()
					-- upvalues: Flag (upval), UseMemoResult (upval), UseRefResult29 (upval)
					if UseMemoResult.refreshSession(function()
						-- upvalues: Flag (upval)
						return Flag
					end, true) and not Flag then
						UseRefResult29.current(function()
							-- upvalues: Flag (upval)
							return Flag
						end)
					end
				end)
				
				return
			end
		end
		
		local SubscribeResult = MessageBusService:Subscribe(GameMessageId, function(_)
			-- upvalues: UseRefResult (upval), BuildAppStorageKeyEngineFeature (upval), UseMemoResult (upval), SessionId (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult7 (upval), UseRefResult17 (upval), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult16 (upval), UseBindingResult2 (upval), FFlagBuildExperienceInGameShellComposer (upval), v9 (upval), UseResult4 (upval), refreshKnownSession (copy)
			UseRefResult.current = true
			
			if BuildAppStorageKeyEngineFeature then
				local CasSessionId = UseMemoResult.getCasSessionId()
				
				if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
					CasSessionId = SessionId
				end
				local IsCurrentMatch: boolean = FFlagBuildExperiencePrefillSkipsDraftPersistModule and (UseRefResult7.current ~= "" and UseRefResult7.current == UseRefResult17.current)
				
				if CasSessionId ~= nil and CasSessionId ~= "" and not IsCurrentMatch then
					local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
					local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
					UseRefResult16.current = LimitComposerTextModuleResult
					UseRefResult7.current = LimitComposerTextModuleResult
					UseBindingResult2(LimitComposerTextModuleResult)
					
					if FFlagBuildExperienceInGameShellComposer and v9 ~= nil and v9.current ~= nil then
						v9.current(LimitComposerTextModuleResult)
					end
					UseResult4(nil)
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
	end, { UseMemoResult, SessionId, UseRefResult, v9 })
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
	local UseResult18 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult7 (copy), UseBindingResult2 (copy), FFlagBuildExperienceInGameShellComposer (upval), v9 (ref), UseResult4 (copy)
		UseRefResult7.current = Current
		UseBindingResult2(Current)
		
		if FFlagBuildExperienceInGameShellComposer and v9 ~= nil and v9.current ~= nil then
			v9.current(Current)
		end
		UseResult4(nil)
	end, { UseBindingResult2, UseResult4 })
	local UseResult19 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function()
		-- upvalues: UseRefResult18 (copy)
		if UseRefResult18.current ~= nil then
			task.cancel(UseRefResult18.current)
			UseRefResult18.current = nil
		end
	end, {}) else nil
	local UseResult20 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useCallback(function()
		-- upvalues: UseRefResult19 (copy), UseRefResult21 (ref), GetNewGameChatDraftKeyModule (upval)
		local Current = UseRefResult19.current
		
		return if Current == nil or Current == "" then if UseRefResult21.current then GetNewGameChatDraftKeyModule() else nil else Current
	end, {}) else nil
	local UseResult21 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult16 (copy), UseResult19 (copy), FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult20 (copy), UseRefResult19 (copy), UseRefResult18 (copy), BuildAppStorageModule (upval)
		UseRefResult16.current = Current
		UseResult19()
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult20() else UseRefResult19.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult18.current = task.delay(0.5, function()
				-- upvalues: UseRefResult18 (upval), BuildAppStorageModule (upval), UseResultResult (copy), Current (copy)
				UseRefResult18.current = nil
				BuildAppStorageModule.setChatDraft(UseResultResult, Current)
			end)
			
			return
		end
	end, { UseResult19, UseResult20 }) else nil
	local UseResult22 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult20 (copy), UseRefResult19 (copy), UseRefResult16 (copy), UseResult19 (copy), BuildAppStorageModule (upval)
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult20() else UseRefResult19.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult16.current = Current
			UseResult19()
			BuildAppStorageModule.setChatDraft(UseResultResult, Current)
			
			return
		end
	end, { UseResult19, UseResult20 }) else nil
	local UseResult23 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current, p2)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseRefResult21 (ref), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), UseRefResult16 (copy), UseResult19 (copy)
		local NewGameChatDraftKeyModule = if FFlagBuildExperienceNewGameChatDraftModule and UseRefResult21.current then GetNewGameChatDraftKeyModule() else nil
		
		if NewGameChatDraftKeyModule ~= nil then
			BuildAppStorageModule.setChatDraft(NewGameChatDraftKeyModule, "")
		end
		if p2 ~= nil and p2 ~= "" and UseRefResult16.current == Current then
			UseRefResult16.current = ""
			UseResult19()
			BuildAppStorageModule.setChatDraft(p2, "")
			
			return
		end
	end, { UseResult19 }) else nil
	local UseResult24 = ReactModule.useCallback(function(p2)
		-- upvalues: FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseResult18 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult17 (copy), UseResult21 (copy)
		local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(p2) else p2
		UseResult18(LimitComposerTextModuleResult)
		
		if BuildAppStorageKeyEngineFeature then
			if FFlagBuildExperiencePrefillSkipsDraftPersistModule then
				local Current = UseRefResult17.current
				
				if Current ~= nil and LimitComposerTextModuleResult == Current then return end
				UseRefResult17.current = nil
			end
			UseResult21(LimitComposerTextModuleResult)
		end
	end, { UseResult18, UseResult21 })
	local UseResult25 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(p2)
		-- upvalues: FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult17 (copy), UseResult18 (copy)
		local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(p2) else p2
		UseRefResult17.current = LimitComposerTextModuleResult
		UseResult18(LimitComposerTextModuleResult)
	end, { UseResult18 }) else UseResult24
	
	if FFlagBuildExperienceNewGameChatDraftModule and BuildAppStorageKeyEngineFeature then
		ReactModule.useEffect(function()
			-- upvalues: NoUniverseId (copy), CasSessionId (copy), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult7 (copy), UseRefResult16 (copy), UseResult18 (copy)
			if not NoUniverseId or CasSessionId ~= nil and CasSessionId ~= "" then return end
			local NewGameChatDraftKeyModule = GetNewGameChatDraftKeyModule()
			
			if NewGameChatDraftKeyModule == nil then return end
			local ChatDraft = BuildAppStorageModule.getChatDraft(NewGameChatDraftKeyModule) or ""
			local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
			
			if LimitComposerTextModuleResult ~= "" and UseRefResult7.current == "" then
				UseRefResult16.current = LimitComposerTextModuleResult
				UseResult18(LimitComposerTextModuleResult)
			end
		end, { NoUniverseId, CasSessionId, UseResult18 })
	end
	ReactModule.useEffect(function()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), CasSessionId (copy), UseRefResult20 (copy), UseResult19 (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult7 (copy), UseRefResult17 (copy), UseRefResult16 (copy), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseResult18 (copy), UseRefResult18 (copy)
		if not BuildAppStorageKeyEngineFeature then return end
		if CasSessionId == nil or CasSessionId == "" then return end
		local Current = UseRefResult20.current
		UseRefResult20.current = CasSessionId
		UseResult19()
		
		if FFlagBuildExperiencePrefillSkipsDraftPersistModule and Current == nil and UseRefResult7.current ~= "" and UseRefResult7.current == UseRefResult17.current then
			UseRefResult16.current = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
		elseif Current == nil and UseRefResult7.current ~= "" then
			UseRefResult16.current = UseRefResult7.current
			BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult7.current)
		else
			local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
			local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
			UseRefResult16.current = LimitComposerTextModuleResult
			UseResult18(LimitComposerTextModuleResult)
		end
		return function()
			-- upvalues: UseRefResult18 (upval), UseResult19 (upval), BuildAppStorageModule (upval), CasSessionId (upval), UseRefResult16 (upval)
			local HasCurrent = UseRefResult18.current ~= nil
			UseResult19()
			
			if HasCurrent then
				BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult16.current)
			end
		end
	end, {
		CasSessionId,
		UseResult19,
		UseResult18,
		if FFlagBuildExperienceModelPickerModule then UseMemoResult else nil
	})
	local UseRefResult31 = if FFlagBuildChatAttachTextFilesModule then ReactModule.useRef({}) else nil
	
	if FFlagBuildChatAttachTextFilesModule then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult31 (copy)
			return function()
				-- upvalues: UseRefResult31 (upval)
				for _, value in UseRefResult31.current do
					value:Destroy()
				end
				table.clear(UseRefResult31.current)
			end
		end, {})
	end
	local function cancelRemovedTextFileLoads(Current)
		-- upvalues: UseRefResult31 (copy), ChatTypesModule (upval)
		local Current1 = UseRefResult31.current
		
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
	
	local UseChatSessionTelemetryGranularityModuleResult = if FFlagBuildChatAttachmentTelemetryModule then UseChatSessionTelemetryGranularityModule(UseMemoResult) else nil
	
	local function commitComposerResourceAttachments(Current, p2)
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseRefResult26 (copy), UseStateResult2_10 (copy), UseResult4 (copy)
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Current)
		end
		UseRefResult26.current = Current
		UseStateResult2_10(Current)
		
		if not FFlagBuildChatAttachTextFilesModule or not p2 then
			UseResult4(nil)
		end
	end
	
	local function findComposerResourceAttachmentIndexByUri(ResourceAttachmentUri)
		-- upvalues: UseRefResult26 (copy), ChatTypesModule (upval)
		for i, value in UseRefResult26.current do
			if ChatTypesModule.getResourceAttachmentUri(value) == ResourceAttachmentUri then
				return i
			end
		end
		return nil
	end
	
	local function addComposerResourceAttachment(CreateResult, p2, Enabled)
		-- upvalues: UseRefResult26 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult4 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy)
		local Copy = table.clone(UseRefResult26.current)
		table.insert(Copy, CreateResult)
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult26.current = Copy
		UseStateResult2_10(Copy)
		UseResult4(nil)
		
		if FFlagBuildChatAttachmentTelemetryModule and Enabled ~= true then
			AttachmentTelemetryModule.get().logResourceAdded(UseChatSessionTelemetryGranularityModuleResult(), CreateResult, p2)
		end
	end
	
	local UseResult27 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(addComposerResourceAttachment, {}) else nil
	
	local function addComposerPastedText(Text, p2): boolean
		-- upvalues: UseRefResult26 (copy), PastedTextAttachmentModule (upval), FFlagBuildChatPasteDetectedTelemetryModule (upval), GetPasteOutcomeModule (upval), FIntBuildChatPasteDetectedMinCharactersModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), GetRemainingResourceAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult4 (copy), addComposerResourceAttachment (copy)
		for _, value in UseRefResult26.current do
			if PastedTextAttachmentModule.getPastedText(value) == Text then
				return true
			end
		end
		if FFlagBuildChatPasteDetectedTelemetryModule then
			local PastedTextMustBeValidUTF8 = assert(utf8.len(Text), "Pasted text must be valid UTF-8")
			local PasteOutcomeModule = GetPasteOutcomeModule(Text)
			
			if FIntBuildChatPasteDetectedMinCharactersModule <= PastedTextMustBeValidUTF8 then
				AttachmentTelemetryModule.get().logPasteDetected(UseChatSessionTelemetryGranularityModuleResult(), PastedTextMustBeValidUTF8, PasteOutcomeModule, GetRemainingResourceAttachmentsModule(UseRefResult26.current) == 0, p2)
			end
			if PasteOutcomeModule ~= "WithinThreshold" then
				return false
			end
		end
		if GetRemainingResourceAttachmentsModule(UseRefResult26.current) == 0 then
			return false
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			local NewPastedTextAttachment = PastedTextAttachmentModule.create(Text)
			local Copy = table.clone(UseRefResult26.current)
			table.insert(Copy, NewPastedTextAttachment)
			
			if FFlagBuildChatAttachTextFilesModule then
				cancelRemovedTextFileLoads(Copy)
			end
			UseRefResult26.current = Copy
			UseStateResult2_10(Copy)
			UseResult4(nil)
			
			if FFlagBuildChatAttachmentTelemetryModule then
				AttachmentTelemetryModule.get().logResourceAdded(UseChatSessionTelemetryGranularityModuleResult(), NewPastedTextAttachment, p2)
			end
		else
			addComposerResourceAttachment(PastedTextAttachmentModule.create(Text))
		end
		return true
	end
	
	local UseResult28 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(addComposerPastedText, {}) else nil
	
	local function loadComposerTextFile(Uri, CurrentEntry)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), ReadTextFileAsyncModule (upval), UseRefResult31 (copy), UseRefResult26 (copy), PickedTextFileAttachmentModule (upval), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult4 (copy), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy)
		local v10 = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
		local Elapsed: number? = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
		local TextFileAsyncModule = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local ClockTime = os.clock()
			TextFileAsyncModule, v370 = ReadTextFileAsyncModule(CurrentEntry)
			Elapsed = os.clock() - ClockTime
		else
			TextFileAsyncModule = ReadTextFileAsyncModule(CurrentEntry)
		end
		if UseRefResult31.current[Uri] ~= CurrentEntry then return end
		UseRefResult31.current[Uri] = nil
		local MimeType = CurrentEntry:GetMimeType()
		CurrentEntry:Destroy()
		local Copy = table.clone(UseRefResult26.current)
		
		for i, value in Copy do
			if value.type == "resource" and value.resource.uri == Uri then
				Copy[i] = PickedTextFileAttachmentModule.settle(value, TextFileAsyncModule, MimeType)
				
				if FFlagBuildChatAttachTextFilesModule then
					cancelRemovedTextFileLoads(Copy)
				end
				UseRefResult26.current = Copy
				UseStateResult2_10(Copy)
				
				if not FFlagBuildChatAttachTextFilesModule then
					UseResult4(nil)
				end
				if FFlagBuildChatAttachmentTelemetryModule then
					AttachmentTelemetryModule.get().logTextFileSettled(UseChatSessionTelemetryGranularityModuleResult(), Copy[i], v10, Elapsed)
				end
				break
			end
		end
	end
	
	local function addComposerPickedTextFiles(Files, p3)
		-- upvalues: UseRefResult26 (copy), GetRemainingResourceAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), PickedTextFileAttachmentModule (upval), UseRefResult31 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult4 (copy), UseChatSessionTelemetryGranularityModuleResult (copy), AttachmentTelemetryModule (upval), loadComposerTextFile (copy)
		local Copy = table.clone(UseRefResult26.current)
		local RemainingResourceAttachmentsModule = GetRemainingResourceAttachmentsModule(Copy)
		local List = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		for i, file in Files do
			if RemainingResourceAttachmentsModule < i then
				file:Destroy()
			else
				local Loading = PickedTextFileAttachmentModule.createLoading(file:GetName())
				UseRefResult31.current[Loading.resource.uri] = file
				table.insert(Copy, Loading)
				table.insert(List, Loading.resource.uri)
				
				if FFlagBuildChatAttachmentTelemetryModule then
					table.insert(T, { attachment = Loading, file = file })
				end
			end
		end
		if #List == 0 then return end
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult26.current = Copy
		UseStateResult2_10(Copy)
		UseResult4(nil)
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local UseChatSessionTelemetryGranularityModuleResultResult = UseChatSessionTelemetryGranularityModuleResult()
			
			for _, value in T do
				AttachmentTelemetryModule.get().logResourceAdded(UseChatSessionTelemetryGranularityModuleResultResult, value.attachment, p3, value.file)
			end
		end
		for _, value1 in List do
			task.spawn(loadComposerTextFile, value1, UseRefResult31.current[value1])
		end
	end
	
	local UseResult29 = if FFlagBuildChatAttachTextFilesModule then ReactModule.useCallback(addComposerPickedTextFiles, {}) else nil
	
	local function removeComposerResourceAttachmentAtIndex(Index)
		-- upvalues: UseRefResult26 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult4 (copy)
		local Copy = table.clone(UseRefResult26.current)
		table.remove(Copy, Index)
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult26.current = Copy
		UseStateResult2_10(Copy)
		UseResult4(nil)
	end
	
	local function clearComposerResourceAttachments()
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseRefResult26 (copy), UseStateResult2_10 (copy), UseResult4 (copy)
		local Current = {}
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Current)
		end
		UseRefResult26.current = Current
		UseStateResult2_10(Current)
		UseResult4(nil)
	end
	
	local UseRefResult32 = ReactModule.useRef(commitComposerResourceAttachments)
	UseRefResult32.current = commitComposerResourceAttachments
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult27 (copy), p1 (copy), UseRefResult32 (copy)
		local Current = UseRefResult27.current
		
		if Current.universeId ~= p1.universeId or Current.placeId ~= p1.placeId then
			UseRefResult32.current({})
		end
		UseRefResult27.current = { universeId = p1.universeId, placeId = p1.placeId }
	end, { p1.universeId, p1.placeId })
	local UseRefResult33 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef({}) else nil
	local UseRefResult34 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef(UseMemoResult) else nil
	
	if FFlagBuildChatAttachPhotosModule then
		UseRefResult34.current = UseMemoResult
	end
	if FFlagBuildChatAttachPhotosModule then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult33 (copy)
			return function()
				-- upvalues: UseRefResult33 (upval)
				for _, value in UseRefResult33.current do
					value.cancel()
				end
				table.clear(UseRefResult33.current)
			end
		end, {})
	end
	local function cancelRemovedPickedImageUploads(Current)
		-- upvalues: UseRefResult33 (copy)
		local Current1 = UseRefResult33.current
		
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
		-- upvalues: FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseRefResult25 (copy), UseStateResult2_9 (copy)
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Current)
		end
		UseRefResult25.current = Current
		UseStateResult2_9(Current)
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
		-- upvalues: UseRefResult25 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy)
		local Current = UseRefResult25.current
		local Copy = table.clone(Current)
		
		for i, value in Current do
			if value.capture == Capture then
				Copy[i] = Callback(value)
				
				if FFlagBuildChatAttachPhotosModule then
					cancelRemovedPickedImageUploads(Copy)
				end
				UseRefResult25.current = Copy
				UseStateResult2_9(Copy)
				
				return Copy
			end
		end
		return Current
	end
	
	local function updateComposerPickedImage(Id, Callback)
		-- upvalues: UseRefResult25 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy)
		local Copy = table.clone(UseRefResult25.current)
		
		for i, value in Copy do
			if value.id == Id then
				Copy[i] = Callback(value)
				
				if FFlagBuildChatAttachPhotosModule then
					cancelRemovedPickedImageUploads(Copy)
				end
				UseRefResult25.current = Copy
				UseStateResult2_9(Copy)
				break
			end
		end
	end
	
	local function reportPickedImageUpload(Error1, Durations)
		-- upvalues: UseRefResult34 (copy), ReportPickedImageUploadFinishedModule (upval)
		local Current = UseRefResult34.current
		ReportPickedImageUploadFinishedModule({
			universeId = if Current == nil then nil else Current.universeId,
			placeId = if Current == nil then nil else Current.placeId,
			conversationId = if Current == nil then nil else Current.getCasSessionId()
		}, Error1, Durations)
	end
	
	local function onPickedImageUploadUpdate(Id, p4)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), reportPickedImageUpload (copy), updateComposerPickedImage (copy), PickedImageAttachmentModule (upval)
		if FFlagBuildChatAttachmentTelemetryModule then
			AttachmentTelemetryModule.get().logPickedImageUpdate(UseChatSessionTelemetryGranularityModuleResult(), Id, p4)
		elseif p4.status == "Approved" then
			reportPickedImageUpload("Approved", p4.durations)
		elseif p4.status == "Failed" then
			reportPickedImageUpload(p4.error, p4.durations)
		end
		updateComposerPickedImage(Id, function(p5)
			-- upvalues: p4 (copy), PickedImageAttachmentModule (upval)
			return if p4.status == "Loaded" then PickedImageAttachmentModule.withPreview(p5, p4.content, p4.aspectRatio) elseif p4.status == "Approved" then PickedImageAttachmentModule.approve(p5, p4.assetId) else PickedImageAttachmentModule.fail(p5, p4.error)
		end)
	end
	
	local function beginComposerImageUpload(Capture)
		-- upvalues: UseRefResult24 (copy), UseRefResult23 (copy), updateComposerImage (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult4 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), UploadCaptureAsyncModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), FormatResult1 (copy)
		UseRefResult24.current += 1
		local Current = UseRefResult24.current
		UseRefResult23.current[Capture] = Current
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
				local ClockTime = if FFlagBuildChatAttachmentTelemetryModule then os.clock() else nil
				UploadCaptureAsyncModule(Capture):andThen(function(Result)
					-- upvalues: UseRefResult23 (upval), Capture (copy), Current (copy), updateComposerImage (upval), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (upval), ClockTime (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult4 (upval)
					if UseRefResult23.current[Capture] ~= Current then return end
					UseRefResult23.current[Capture] = nil
					local UpdateComposerImageResult = updateComposerImage(Capture, function(Tbl)
						-- upvalues: Result (copy)
						local Copy = table.clone(Tbl)
						Copy.uri = `rbxassetid://{Result.assetId}`
						Copy.uploadStatus = "uploaded"
						Copy.uploadError = nil
						
						return Copy
					end)
					
					if FFlagBuildChatAttachmentTelemetryModule then
						AttachmentTelemetryModule.get().logCaptureUploaded(UseChatSessionTelemetryGranularityModuleResult(), UpdateComposerImageResult, Capture, tostring(Result.assetId), os.clock() - ClockTime)
					end
					if not FFlagBuildChatCaptureUploadConsistencyModule then
						local Flag = false
						
						for _, value in UpdateComposerImageResult do
							if (not FFlagBuildChatAttachPhotosModule or value.id == nil) and value.uploadStatus == "failed" then
								Flag = true
								break
							end
						end
						if not Flag then
							UseResult4(nil)
						end
					end
				end):catch(function(Err)
					-- upvalues: UseRefResult23 (upval), Capture (copy), Current (copy), FFlagBuildChatAttachmentTelemetryModule (upval), updateComposerImage (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (upval), ClockTime (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult4 (upval), FormatResult1 (upval)
					if UseRefResult23.current[Capture] ~= Current then return end
					UseRefResult23.current[Capture] = nil
					
					if FFlagBuildChatAttachmentTelemetryModule then
						AttachmentTelemetryModule.get().logCaptureUploadFailed(UseChatSessionTelemetryGranularityModuleResult(), updateComposerImage(Capture, function(Tbl)
							-- upvalues: Err (copy)
							local Copy = table.clone(Tbl)
							Copy.uri = nil
							Copy.uploadStatus = "failed"
							Copy.uploadError = Err
							
							return Copy
						end), Capture, Err, os.clock() - ClockTime)
					else
						updateComposerImage(Capture, function(Tbl)
							-- upvalues: Err (copy)
							local Copy = table.clone(Tbl)
							Copy.uri = nil
							Copy.uploadStatus = "failed"
							Copy.uploadError = Err
							
							return Copy
						end)
					end
					if not FFlagBuildChatCaptureUploadConsistencyModule then
						UseResult4(FormatResult1)
					end
				end)
				
				return
			end
		end
		UseResult4(nil)
	end
	
	local function setComposerImages(p4, p5)
		-- upvalues: UseRefResult25 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), ChatConstantsModule (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseRefResult23 (copy), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy), UseResult4 (copy), UseChatSessionTelemetryGranularityModuleResult (copy), AttachmentTelemetryModule (upval), beginComposerImageUpload (copy)
		local Current = UseRefResult25.current
		local Current1 = {}
		local Captures = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		local v11 = nil
		local Tbl = nil
		local v12 = nil
		for i = 1, math.min(#p4, ChatConstantsModule.MAX_IMAGE_ATTACHMENTS) do
			local v13 = p4[i]
			Tbl = v13
			
			if FFlagBuildChatCaptureUploadConsistencyModule then
				if v13.capture ~= nil then
					v11 = nil
					
					for _, value in Current do
						if value.capture == v13.capture then
							v11 = value
							break
						end
					end
					if v11 ~= nil then
						Tbl = v11
					elseif v13.uri == nil and v13.uploadStatus ~= nil then
						continue
					end
				end
			elseif v13.capture ~= nil and v13.uri == nil and v13.uploadStatus == nil then
				for _, value1 in Current do
					if value1.capture == v13.capture then
						Tbl = value1
						break
					end
				end
			end
			if FFlagBuildChatAttachPhotosModule and v13.id ~= nil then
				v12 = nil
				
				for _, value2 in Current do
					if value2.id == v13.id then
						v12 = value2
						break
					end
				end
				if v12 ~= nil then
					Tbl = v12
				elseif v13.uri == nil then
					continue
				end
			end
			if Tbl.uri == nil or Tbl.uploadStatus ~= nil then
				if Tbl.capture ~= nil and Tbl.uri == nil and Tbl.uploadStatus == nil then
					Tbl = table.clone(Tbl)
					Tbl.uploadStatus = "uploading"
					table.insert(Captures, Tbl.capture)
					
					if FFlagBuildChatAttachmentTelemetryModule and Tbl.attachmentId == nil then
						Tbl.attachmentId = game:GetService("HttpService"):GenerateGUID(false)
						
						if p5 ~= nil then
							table.insert(T, Tbl)
						end
					end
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
				UseRefResult23.current[value3.capture] = nil
			end
		end
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Current1)
		end
		UseRefResult25.current = Current1
		UseStateResult2_9(Current1)
		
		if not FFlagBuildChatCaptureUploadConsistencyModule then
			local Flag1 = false
			
			for _, value5 in Current1 do
				if (not FFlagBuildChatAttachPhotosModule or value5.id == nil) and value5.uploadStatus == "failed" then
					Flag1 = true
					break
				end
			end
			if Flag1 then
				if FFlagBuildChatAttachmentTelemetryModule and p5 ~= nil then
					local UseChatSessionTelemetryGranularityModuleResultResult = UseChatSessionTelemetryGranularityModuleResult()
					
					for _, value6 in T do
						AttachmentTelemetryModule.get().logImageAdded(UseChatSessionTelemetryGranularityModuleResultResult, value6, p5)
					end
				end
				for _, capture in Captures do
					beginComposerImageUpload(capture)
				end
				return
			end
		end
		UseResult4(nil)
	end
	
	local UseRefResult30 = ReactModule.useRef(setComposerImages)
	UseRefResult30.current = setComposerImages
	
	local function addComposerPickedImages(List, p6)
		-- upvalues: GetPhotoAttachmentFlowModule (upval), UseRefResult25 (copy), GetRemainingImageAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), PickedImageAttachmentModule (upval), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy), UseChatSessionTelemetryGranularityModuleResult (copy), AttachmentTelemetryModule (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult4 (copy), UseRefResult33 (copy), StartPickedImageUploadModule (upval), onPickedImageUploadUpdate (copy)
		local PhotoAttachmentFlowModule = GetPhotoAttachmentFlowModule()
		
		if PhotoAttachmentFlowModule == nil then
			for _, value in List do
				value:Destroy()
			end
			error("addComposerPickedImages needs a photo attachment flow")
		end
		local Copy = table.clone(UseRefResult25.current)
		local RemainingImageAttachmentsModule = GetRemainingImageAttachmentsModule(Copy)
		local List1 = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		for i, File in List do
			if RemainingImageAttachmentsModule < i then
				File:Destroy()
			else
				local Loading, Loading2 = PickedImageAttachmentModule.createLoading()
				table.insert(Copy, Loading)
				table.insert(List1, { id = Loading2, file = File })
				
				if FFlagBuildChatAttachmentTelemetryModule then
					table.insert(T, { image = Loading, file = File })
				end
			end
		end
		if #List1 == 0 then return end
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Copy)
		end
		UseRefResult25.current = Copy
		UseStateResult2_9(Copy)
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local UseChatSessionTelemetryGranularityModuleResultResult = UseChatSessionTelemetryGranularityModuleResult()
			
			for _, value1 in T do
				AttachmentTelemetryModule.get().logImageAdded(UseChatSessionTelemetryGranularityModuleResultResult, value1.image, p6, value1.file)
			end
		end
		if not FFlagBuildChatCaptureUploadConsistencyModule then
			local Flag = false
			
			for _, value2 in Copy do
				if (not FFlagBuildChatAttachPhotosModule or value2.id == nil) and value2.uploadStatus == "failed" then
					Flag = true
					break
				end
			end
			if Flag then
				for _, value3 in List1 do
					local Id = value3.id
					UseRefResult33.current[Id] = StartPickedImageUploadModule(value3.file, PhotoAttachmentFlowModule, function(p7)
						-- upvalues: onPickedImageUploadUpdate (upval), Id (copy)
						onPickedImageUploadUpdate(Id, p7)
					end)
					
					if FFlagBuildChatAttachmentTelemetryModule then
						AttachmentTelemetryModule.get().watchPickedImageUpload(Id, UseRefResult33.current[Id].getStep)
					end
				end
				return
			end
		end
		UseResult4(nil)
	end
	
	local UseResult26 = if FFlagBuildChatAttachPhotosModule then ReactModule.useCallback(addComposerPickedImages, {}) else nil
	
	local function retryComposerPickedImage(Id, CurrentEntry)
		-- upvalues: UseRefResult33 (copy), PickedImageAttachmentModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), GetAttachmentEventParametersModule (upval), updateComposerPickedImage (copy)
		local CurrentEntry1 = UseRefResult33.current[Id]
		
		if CurrentEntry1 == nil or not PickedImageAttachmentModule.canRetry(CurrentEntry) then return end
		if FFlagBuildChatAttachmentTelemetryModule then
			AttachmentTelemetryModule.get().logRetryClick(UseChatSessionTelemetryGranularityModuleResult(), GetAttachmentEventParametersModule.forImage(CurrentEntry))
		end
		updateComposerPickedImage(Id, PickedImageAttachmentModule.retry)
		CurrentEntry1.retry()
	end
	
	local function retryComposerImage(p7)
		-- upvalues: UseRefResult25 (copy), FFlagBuildChatAttachPhotosModule (upval), retryComposerPickedImage (copy), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), GetAttachmentEventParametersModule (upval), beginComposerImageUpload (copy)
		local CurrentEntry = UseRefResult25.current[p7]
		
		if FFlagBuildChatAttachPhotosModule and CurrentEntry ~= nil and CurrentEntry.id ~= nil then
			retryComposerPickedImage(CurrentEntry.id, CurrentEntry)
			
			return
		end
		if CurrentEntry == nil or CurrentEntry.capture == nil or CurrentEntry.uploadStatus ~= "failed" then return end
		if FFlagBuildChatAttachmentTelemetryModule then
			AttachmentTelemetryModule.get().logRetryClick(UseChatSessionTelemetryGranularityModuleResult(), GetAttachmentEventParametersModule.forImage(CurrentEntry))
		end
		beginComposerImageUpload(CurrentEntry.capture)
	end
	
	local HasPendingResourceAttachment = if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasPendingResourceAttachment(UseStateResult16) else false
	for _, value1 in UseStateResult15 do
		if value1.uri == nil or (value1.uploadStatus == "uploading" or value1.uploadStatus == "failed") then
			HasPendingResourceAttachment = true
			break
		end
	end
	local LoadError = nil
	local FIntBuildChatPhotoMaxFileBytesModule1 = nil
	
	if FFlagBuildChatAttachTextFilesModule then
		for _, value2 in UseStateResult16 do
			if value2.type == "resource" and value2.loadError ~= nil then
				LoadError = value2.loadError
			end
		end
	end
	if FFlagBuildChatAttachPhotosModule then
		for _, value in UseStateResult15 do
			if value.loadError ~= nil then
				LoadError = value.loadError
				FIntBuildChatPhotoMaxFileBytesModule1 = FIntBuildChatPhotoMaxFileBytesModule
			elseif FFlagBuildChatCaptureUploadConsistencyModule and value.capture ~= nil and value.uploadStatus == "failed" then
				LoadError = "UploadFailed"
			end
		end
	end
	local UseAttachmentLoadErrorTextModuleResult = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseAttachmentLoadErrorTextModule(LoadError, FIntBuildChatPhotoMaxFileBytesModule1) else nil
	local UseResult30 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult12 (copy), UseRefResult11 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult10 (copy), UseRefResult7 (copy), UseResult24 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult4 (copy)
		return function(p7, p8)
			-- upvalues: UseRefResult12 (upval), Current (copy), UseRefResult11 (upval), UseMemoResult (upval), SessionId (upval), UseRefResult10 (upval), UseRefResult7 (upval), UseResult24 (upval), CreatorAgentChatModule1 (upval), UseContextResult (upval), UseResult4 (upval)
			if UseRefResult12.current == Current then
				local Current1 = UseRefResult11.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					local HasNextEntry = false
					local Current2 = UseRefResult10.current
					
					if Current2 ~= nil then
						HasNextEntry = next(Current2.getLocalToolActions(false).onAnswerSelectedByToolCallId) ~= nil
					end
					if p7 ~= nil and UseRefResult7.current == "" and not HasNextEntry then
						UseResult24(p7)
					end
					UseResult4((UseContextResult:Format((CreatorAgentChatModule1.getToolResultFailureComposerError(p8)))))
					
					return
				end
			end
		end
	end, {
		UseMemoResult,
		SessionId,
		UseResult24,
		UseResult4,
		UseContextResult
	})
	local UseStateResult14 = nil
	local UseResult6 = p1.onPromptFailure
	
	if FFlagBuildExperienceModelPickerModule then
		local UseStateResult13, UseStateResult2_8 = ReactModule.useState(nil)
		UseStateResult14 = if UseStateResult13 == nil or UseStateResult13.owner ~= UseMemoResult then nil else UseStateResult13
		UseResult6 = ReactModule.useCallback(function(OutOfCredits, Reason)
			-- upvalues: CreatorAgentChatModule (upval), UseStateResult2_8 (copy), UseMemoResult (copy), p1 (copy)
			if OutOfCredits == CreatorAgentChatModule.ErrorCodes.OutOfCredits then
				UseStateResult2_8(function(p7)
					-- upvalues: Reason (copy), UseMemoResult (upval)
					return {
						count = if p7 then p7.count + 1 else 1,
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
	local UseResult7 = ReactModule.useCallback(function(Current, p7, p8, p9, p10, Current1)
		-- upvalues: UseRefResult12 (copy), FFlagBuildExperienceModelPickerModule (upval), v1 (ref), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult2 (copy), UseRefResult5 (copy), UseStateResult2_5 (copy), UseResult6 (ref), UseResult14 (copy), UseRefResult30 (copy), UseRefResult32 (copy), UseResult24 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult4 (copy), UseChatScrollModuleResult (copy), p1 (copy), SessionId (ref), UseSignalStateResult (ref), UseStateResult2 (copy)
		if UseRefResult12.current ~= Current then return end
		if FFlagBuildExperienceModelPickerModule and v1 ~= nil and not v1.current then
			GetBuildCreatorCreditRefreshStoreModule(false).settled()
			
			return
		end
		UseResult2(nil)
		UseRefResult5.current = nil
		UseStateResult2_5(nil)
		
		if FFlagBuildExperienceModelPickerModule then
			GetBuildCreatorCreditRefreshStoreModule(false).settled()
		end
		if p7 == nil then
			if Current1.placeId ~= nil then
				UseResult14(Current1.placeId, "Completed")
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
					-- upvalues: Current1 (copy), UseRefResult12 (upval), Current (copy)
					Current1.refreshSession(function(): boolean
						-- upvalues: UseRefResult12 (upval), Current (upval)
						return UseRefResult12.current ~= Current
					end)
				end)
			end
			return
		else
			if UseResult6 ~= nil then
				UseResult6(p7.errorCode, p7.outOfCreditsReason)
			end
			if Current1.placeId ~= nil then
				UseResult14(Current1.placeId, "Idle")
			end
			if p9 ~= nil then
				UseRefResult30.current(p9)
			end
			if p10 ~= nil then
				UseRefResult32.current(p10)
			end
			if p8 ~= nil then
				UseResult24(p8)
				UseResult4((UseContextResult:Format((CreatorAgentChatModule1.getPromptFailureComposerError(p7)))))
			end
			task.spawn(function()
				-- upvalues: Current1 (copy), UseRefResult12 (upval), Current (copy)
				Current1.refreshSession(function(): boolean
					-- upvalues: UseRefResult12 (upval), Current (upval)
					return UseRefResult12.current ~= Current
				end)
			end)
		end
	end, {
		v1, p1.createUniverseOnFirstPrompt, UseResult6, p1.onProjectResolved,
		SessionId, UseResult14, UseStateResult2, UseSignalStateResult,
		UseChatScrollModuleResult, UseResult24, UseResult4, UseResult2,
		UseStateResult2_5, UseContextResult
	})
	local UseRefResult13 = ReactModule.useRef(NoHydrateHistoryWhen)
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseRefResult13 (copy), IsIsLibraryChat (copy), IsAssistantResponding (copy), v7 (copy), UseChatScrollModuleResult (copy)
		local NoCurrent: boolean = NoHydrateHistoryWhen and not UseRefResult13.current
		UseRefResult13.current = NoHydrateHistoryWhen
		
		if IsIsLibraryChat then return end
		if not NoHydrateHistoryWhen then return end
		if NoCurrent or IsAssistantResponding or v7 ~= nil then
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
			task.defer(UseChatScrollModuleResult.scrollToBottomUnconditionally)
			task.delay(0.15, UseChatScrollModuleResult.scrollToBottomUnconditionally)
			
			return
		end
	end, {
		NoHydrateHistoryWhen, IsIsLibraryChat, IsAssistantResponding, v7, #Messages,
		UseChatScrollModuleResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult10 (copy), UseRefResult11 (copy), UseMemoResult (copy), SessionId (ref), UseStateResult11 (copy), UseRefResult12 (copy), UseRefResult5 (copy), PlaceId (ref), UseResult14 (copy), CreatorAgentChatModule1 (upval), UseResult7 (copy), UseResult30 (copy), UseResult (copy), UseResult2 (copy), UseChatScrollModuleResult (copy), UseMemoResult4 (copy), v7 (copy), CreatorAgentChatStore (copy), IsAssistantResponding (copy)
		if UseRefResult10.current ~= nil then
			local Current = UseRefResult11.current
			local SessionId1 = SessionId
			
			if Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1)) then return end
		end
		if UseStateResult11 ~= nil then return end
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
			-- upvalues: UseRefResult12 (upval), UseRefResult5 (upval), PlaceId (upval), UseResult14 (upval), CreatorAgentChatModule1 (upval), UseMemoResult (upval), UseResult7 (upval), UseResult30 (upval), UseResult (upval), UseResult2 (upval), UseChatScrollModuleResult (upval)
			UseRefResult12.current += 1
			local Current1 = UseRefResult12.current
			UseRefResult5.current = Current
			
			if PlaceId ~= nil then
				UseResult14(PlaceId, "Loading")
			end
			local ResumedAssistantTurn = CreatorAgentChatModule1.createResumedAssistantTurn(UseMemoResult, ActiveTurnHandle, function(p7)
				-- upvalues: UseResult7 (upval), Current1 (copy), UseMemoResult (upval)
				UseResult7(Current1, p7, nil, nil, nil, UseMemoResult)
			end, if Current == nil then nil else Current - 1, UseResult30(Current1), UseResult)
			UseResult2(ResumedAssistantTurn, UseMemoResult)
			ResumedAssistantTurn.start()
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
		end
		
		if UseMemoResult4.activeTurnState == nil or UseMemoResult4.activeTurnItemIndex == nil or UseMemoResult4.activeTurnState.isDone then
			UseRefResult5.current = nil
			local ActiveTurnHandle = CreatorAgentChatStore.getActiveTurnHandle(Text)
			local StateResult = if ActiveTurnHandle == nil then nil else ActiveTurnHandle.state(false)
			local NoIsDone: boolean = ActiveTurnHandle ~= nil and (StateResult ~= nil and not StateResult.isDone)
			
			if not IsAssistantResponding and not NoIsDone then return end
			if NoIsDone then
				attachResumedTurn(ActiveTurnHandle, nil)
			end
			return
		else
			local ActiveTurnStartSequenceId = UseMemoResult4.activeTurnStartSequenceId
			
			if UseRefResult5.current == ActiveTurnStartSequenceId and v7 ~= nil then return end
			local ResumeTurnFromHistoryResult = CreatorAgentChatStore.resumeTurnFromHistory(Text, UseMemoResult4.activeTurnState, UseMemoResult4.activeTurnSequenceIds)
			
			if ResumeTurnFromHistoryResult ~= nil then
				attachResumedTurn(ResumeTurnFromHistoryResult, ActiveTurnStartSequenceId)
			end
		end
	end, {
		UseMemoResult4, UseMemoResult, SessionId, CreatorAgentChatStore,
		IsAssistantResponding, v7, PlaceId, UseResult14, UseResult7,
		UseChatScrollModuleResult, UseResult2, UseStateResult11, UseResult30, UseResult
	})
	local UseResult8 = ReactModule.useCallback(function(Current, PromptText, p7, Images, ResourceAttachments, Current1, AfterSequenceId, p8, Callback4, Callback1: () -> (), Callback3, Attempt, Callback5, Selection)
		-- upvalues: FFlagSendTemplateContextWithPromptModule (upval), UseRefResult1 (copy), UseStateResult2_5 (copy), UseResult3 (ref), BuildAppStorageKeyEngineFeature (upval), UseResult23 (copy), SessionId (ref), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult22 (ref), FFlagBuildExperienceLibrary (upval), FFlagBuildExperienceModelPickerModule (upval), CreatorAgentChatModule1 (upval), UseRefResult10 (copy), UseRefResult12 (copy), UseResult2 (copy), UseRefResult5 (copy), UseResult14 (copy), UseResult7 (copy), UseResult30 (copy), UseResult (copy), FFlagBuildChatPromptAttachmentTelemetryModule (upval), UseChatScrollModuleResult (copy), UseRefResult3 (ref), Callback2 (ref), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v4 (ref), IsEnabled (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), FFlagBuildExperienceChatOpenIdModule (upval), LocalizationStringsModule (upval), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult6 (ref), SendBuildExperienceEventModule (upval), GetPromptStartParametersModule (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), UseResult5 (copy), UseContextResult (copy)
		if FFlagSendTemplateContextWithPromptModule and Selection ~= nil then
			UseRefResult1.current = {
				session = Current,
				promptText = PromptText,
				selection = Selection
			}
		end
		local function startAdmitted(p9)
			-- upvalues: UseStateResult2_5 (upval), PromptText (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), UseResult3 (upval), BuildAppStorageKeyEngineFeature (upval), p8 (copy), UseResult23 (upval), Current (copy), SessionId (upval), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult22 (upval), Current1 (copy), Callback4 (copy), FFlagBuildExperienceLibrary (upval), Callback3 (copy), FFlagBuildExperienceModelPickerModule (upval), Attempt (ref), CreatorAgentChatModule1 (upval), p7 (copy), UseRefResult10 (upval), UseRefResult12 (upval), UseResult2 (upval), UseRefResult5 (upval), UseResult14 (upval), Callback1 (copy), UseResult7 (upval), UseResult30 (upval), UseResult (upval), Selection (copy), FFlagBuildChatPromptAttachmentTelemetryModule (upval), UseChatScrollModuleResult (upval)
			UseStateResult2_5({
				text = PromptText,
				images = Images,
				resourceAttachments = ResourceAttachments,
				afterSequenceId = AfterSequenceId
			})
			local UseResult1: (any) -> () = if BuildAppStorageKeyEngineFeature and p8 ~= nil then function(p10)
				-- upvalues: UseResult1 (copy), UseResult23 (upval), p8 (upval), Current (upval), SessionId (upval)
				if UseResult1 ~= nil then
					UseResult1(p10)
				end
				UseResult23(p8, Current.getCasSessionId() or SessionId)
			end else UseResult3
			
			if FFlagBuildExperienceRestoreStoppedPromptModule and UseRefResult22 ~= nil then
				local UseRefResult = UseRefResult22
				
				UseResult1 = function(p10)
					-- upvalues: UseRefResult (copy), Current1 (upval), UseResult1 (copy)
					UseRefResult.current = Current1
					
					if UseResult1 ~= nil then
						UseResult1(p10)
					end
				end
			end
			if Callback4 ~= nil then
				UseResult1 = function(p10)
					-- upvalues: UseResult1 (copy), Callback4 (upval), Current (upval)
					if UseResult1 ~= nil then
						UseResult1(p10)
					end
					Callback4(Current.getCasSessionId())
				end
			end
			local v14: () -> () = if FFlagBuildExperienceLibrary and Callback3 ~= nil then function()
				-- upvalues: BuildAppStorageKeyEngineFeature (upval), p8 (upval), UseResult23 (upval), Current (upval), SessionId (upval), Callback3 (upval)
				if BuildAppStorageKeyEngineFeature and p8 ~= nil then
					UseResult23(p8, Current.getCasSessionId() or SessionId)
				end
				Callback3(Current.getCasSessionId())
			end else nil
			
			if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
				local Attempt1 = Attempt
				local Callback = UseResult1
				
				if Callback ~= nil then
					UseResult1 = function(p10)
						-- upvalues: Attempt1 (copy), Callback (copy)
						if Attempt1.isCurrent() then
							Callback(p10)
						end
					end
				end
				local Callback2 = v14
				
				if Callback2 ~= nil then
					v14 = function()
						-- upvalues: Attempt1 (copy), Callback2 (copy)
						if Attempt1.isCurrent() then
							Callback2()
						end
					end
				end
			end
			local LiveAssistantTurn = nil
			LiveAssistantTurn = CreatorAgentChatModule1.createLiveAssistantTurn(Current, p7, function(p10)
				-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Attempt (upval), UseRefResult10 (upval), LiveAssistantTurn (ref), UseRefResult12 (upval), Current1 (upval), UseResult2 (upval), UseRefResult5 (upval), UseStateResult2_5 (upval), Current (upval), UseResult14 (upval), Callback1 (upval), UseResult7 (upval), p8 (upval), Images (upval), ResourceAttachments (upval)
				if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
					local IsCurrent = Attempt.isCurrent()
					Attempt.release()
					
					if not IsCurrent then
						if UseRefResult10.current == LiveAssistantTurn and UseRefResult12.current == Current1 then
							UseResult2(nil)
							UseRefResult5.current = nil
							UseStateResult2_5(nil)
							
							if Current.placeId ~= nil then
								UseResult14(Current.placeId, "Idle")
							end
						end
						if Callback1 ~= nil then
							Callback1()
						end
						return
					end
				end
				UseResult7(Current1, p10, p8, Images, ResourceAttachments, Current)
				
				if Callback1 ~= nil then
					Callback1()
				end
			end, UseResult30(Current1), UseResult, UseResult1, v14, if FFlagBuildExperienceModelPickerModule then p9 else nil, if FFlagBuildExperienceModelPickerModule and p9 ~= nil then p9.sessionId else nil, if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then function(): boolean
				-- upvalues: Attempt (upval)
				return not Attempt.isCurrent()
			end else nil, Selection, if FFlagBuildChatPromptAttachmentTelemetryModule then {
				images = Images,
				resourceAttachments = ResourceAttachments
			} else nil)
			
			if Current.placeId ~= nil then
				UseResult14(Current.placeId, "Loading")
			end
			UseResult2(LiveAssistantTurn, Current)
			UseChatScrollModuleResult.scrollToBottomAfterSend()
			LiveAssistantTurn.start()
		end
		
		if not FFlagBuildExperienceModelPickerModule then
			startAdmitted(nil)
			
			return
		end
		local UseRefResult = UseRefResult3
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
				-- upvalues: Attempt1 (copy), Current (copy), UseRefResult12 (upval), Current1 (copy), UseRefResult (copy), Current2 (copy), Callback (copy), UseStateResult2_5 (upval), LocalizationStringsModule (upval), CreatorAgentChatModule1 (upval), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult6 (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), Images (copy), ResourceAttachments (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), ClockTime (copy), Callback5 (copy), UseResult5 (upval), UseContextResult (upval), Callback1 (copy), startAdmitted (copy)
				local Success, Result, Result3 = pcall(Attempt1.prepare, Current)
				local Inverted: boolean = not Attempt1.isCurrent() or UseRefResult12.current ~= Current1
				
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
					UseStateResult2_5(nil)
				end
				if Inverted then
					if UseRefResult12.current == Current1 and Callback5 ~= nil then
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
						if UseResult6 ~= nil then
							UseResult6(Result3.errorCode, Result3.reason)
						end
					end
					if FFlagBuildExperiencePaywallBlockTelemetryModule then
						local config = {
							universeId = Current.universeId,
							placeId = Current.placeId,
							conversationId = Current.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse
						}
						SendBuildExperienceEventModule("SEND_PROMPT_START", config, if FFlagBuildChatPromptAttachmentTelemetryModule then GetPromptStartParametersModule({
							images = Images,
							resourceAttachments = ResourceAttachments
						}, false) elseif FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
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
					UseResult5(UseContextResult:Format(CHATDEFAULTFAILURE))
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
		UseBuildModelSessionModuleResult, v4, UseRefResult3, UseMemoResult1,
		Callback2, UseResult5, UseContextResult, UseResult6, UseResult7, UseResult14,
		UseChatScrollModuleResult, UseResult2, UseStateResult2_5, UseResult30,
		UseResult, UseResult3, UseResult23, SessionId,
		if FFlagSendTemplateContextWithPromptModule then UseRefResult1 else nil
	})
	local UseRefResult14 = ReactModule.useRef(UseMemoResult4.latestSequenceId)
	UseRefResult14.current = UseMemoResult4.latestSequenceId
	local UseAgentRollbackRequestModuleResult = UseAgentRollbackRequestModule({
		universeId = UniverseId,
		placeId = PlaceId,
		session = UseMemoResult,
		activeTurnHandleRef = UseRefResult10,
		startRollbackTurn = ReactModule.useCallback(function(p7, Callback1, Callback: () -> ())
			-- upvalues: UseMemoResult (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult3 (ref), UseChatScrollModuleResult (copy), UseRefResult12 (copy), UseStateResult2_6 (copy), BuildAgentRollbackPromptModule (upval), UseResult8 (copy), UseRefResult14 (copy)
			if UseMemoResult == nil then
				Callback()
				
				return
			end
			if FFlagBuildExperienceModelPickerModule then
				local Current = UseRefResult3.current
				
				if Current ~= nil and not Current.started and Current.attempt.isCurrent() then
					Callback()
					
					return
				end
			end
			UseChatScrollModuleResult.captureStickToBottomForSend()
			UseRefResult12.current += 1
			local Current = UseRefResult12.current
			UseStateResult2_6(nil)
			local AgentRollbackPromptModule = BuildAgentRollbackPromptModule(p7.versionNumber, p7.noteTitle, p7.noteDescription)
			UseResult8(UseMemoResult, AgentRollbackPromptModule, AgentRollbackPromptModule, nil, nil, Current, UseRefResult14.current, nil, function()
				-- upvalues: UseChatScrollModuleResult (upval), Callback1 (copy)
				UseChatScrollModuleResult.scrollToBottomUnconditionally()
				Callback1()
			end, Callback)
		end, {
			UseMemoResult,
			UseRefResult3,
			UseChatScrollModuleResult,
			UseStateResult2_6,
			UseResult8
		})
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult12 (copy), UseRefResult11 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult12 (copy), UseRefResult5 (copy), UseAgentRollbackRequestModuleResult (copy), UseResult14 (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult3 (ref), UseResult2 (copy), UseStateResult2_5 (copy), UseStateResult2_6 (copy)
		if UseStateResult12 ~= nil then
			local Current = UseRefResult11.current
			local SessionId1 = SessionId
			
			if Current == nil or Current.session ~= UseMemoResult or SessionId1 ~= nil and SessionId1 ~= "" and (Current.sessionId ~= SessionId1 and (Current.sessionId ~= nil or Current.session.getCasSessionId() ~= SessionId1)) then
				local Current1 = UseRefResult11.current
				UseRefResult12.current += 1
				UseRefResult5.current = nil
				
				if UseAgentRollbackRequestModuleResult.stopRequestBeforeReceipt(UseStateResult12) then
					if Current1 ~= nil and Current1.session.placeId ~= nil then
						UseResult14(Current1.session.placeId, "Idle")
					end
				else
					UseStateResult12.detach()
					
					if FFlagBuildExperienceModelPickerModule then
						local UseRefResult = UseRefResult3
						local Current2 = UseRefResult.current
						
						if Current2 ~= nil and Current2.started then
							Current2.attempt.unlockSelection()
							UseRefResult.current = nil
						end
					end
				end
				UseResult2(nil, nil)
				UseStateResult2_5(nil)
				UseStateResult2_6(nil)
				
				return
			end
		end
	end, {
		UseMemoResult, SessionId, UseStateResult12, UseResult2,
		UseAgentRollbackRequestModuleResult, UseResult14, UseRefResult3
	})
	local UseResult9 = ReactModule.useCallback(function(Text, p7, Images, ResourceAttachments, Current, AfterSequenceId, p8, p9, p10)
		-- upvalues: UseStateResult2_5 (copy), FFlagBuildExperienceModelPickerModule (upval), p1 (copy), GetBuildModelSelectionStoreModule (upval), v3 (ref), UseMemoResult1 (ref), UseBuildModelSessionModuleResult (ref), FFlagBuildExperienceChatOpenIdModule (upval), CreatorAgentChatModule (upval), UniverseCreateModule (upval), GetDefaultTemplatePlaceIdModule (upval), Debug (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), UseRefResult12 (copy), UniverseConfigurationModule (upval), UseSignalStateResult (ref), UseStateResult2 (copy), CreatorAgentChatStore (copy), SessionId (ref), IsEnabled (upval), v4 (ref), v5 (ref), UseResult8 (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), UseResult2 (copy), UseResult24 (copy), UseRefResult30 (copy), UseRefResult32 (copy), Callback2 (ref), UseResult4 (copy), FormatResult (copy)
		UseStateResult2_5({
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
			-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UniverseId (ref), Debug (upval), ClockTime (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Config (ref), Entry (copy), UseRefResult12 (upval), Current (copy), UniverseConfigurationModule (upval), UseMemoResult (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p8 (copy), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v4 (upval), v5 (upval), UseResult8 (upval), Text (copy), p7 (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), p9 (copy), p10 (copy)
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
			if if FFlagBuildExperienceModelPickerModule then not (Entry ~= nil and Entry.getSelection(false) ~= nil) else UseRefResult12.current ~= Current then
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
					-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Entry (upval), UseMemoResult (upval), UseRefResult12 (upval), Current (upval), Result (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p8 (upval), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v4 (upval), v5 (upval), UseResult8 (upval), Text (upval), p7 (upval), Images (upval), ResourceAttachments (upval), AfterSequenceId (upval), p9 (upval), p10 (upval)
					if if FFlagBuildExperienceModelPickerModule then not (Entry ~= nil and Entry.getSelection(false) ~= nil) or (UseMemoResult == nil or not UseMemoResult.mounted) else UseRefResult12.current ~= Current then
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
					if p8 ~= nil and not p8.isCurrent() then
						return nil
					end
					local SessionForProject = CreatorAgentChatStore.getSessionForProject(Result.universeId, Result.rootPlaceId, SessionId)
					
					if IsEnabled and (FFlagBuildExperienceModelPickerModule and CreatorAgentChatModule.experimentOverride.has(v4) or v5 ~= nil and v5.current) then
						SessionForProject.setPendingExperimentKey(v4)
					end
					UseResult8(SessionForProject, Text, p7, Images, ResourceAttachments, Current, AfterSequenceId, Text, nil, nil, nil, p8, p9, p10)
					
					return nil
				end)
			end
		end):catch(function(Err)
			-- upvalues: Debug (upval), ClockTime (copy), UseRefResult12 (upval), Current (copy), p8 (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Config (ref), FFlagBuildExperienceChatOpenIdModule (upval), ChatOpenIdForUniverse (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), Images (copy), ResourceAttachments (copy), UseResult2 (upval), UseStateResult2_5 (upval), UseResult24 (upval), Text (copy), UseRefResult30 (upval), UseRefResult32 (upval), Callback2 (upval), UseResult4 (upval), FormatResult (upval)
			Debug.log("warn", "build_experience create_or_configure_universe failed", {
				durationMs = math.floor((os.clock() - ClockTime) * 1000 + 0.5),
				error = Err
			})
			
			if UseRefResult12.current ~= Current or p8 ~= nil and not p8.isCurrent() then return end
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
				SendBuildExperienceEventModule("SEND_PROMPT_START", T, if FFlagBuildChatPromptAttachmentTelemetryModule then GetPromptStartParametersModule({
					images = Images,
					resourceAttachments = ResourceAttachments
				}, false) elseif FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
					isInExperience = if game.GameId == 0 then "false" else "true"
				} else nil)
				SendBuildExperienceEventModule("SEND_PROMPT_FAILED", T, config)
			end
			UseResult2(nil)
			UseStateResult2_5(nil)
			UseResult24(Text)
			
			if Images ~= nil then
				UseRefResult30.current(Images)
			end
			if ResourceAttachments ~= nil then
				UseRefResult32.current(ResourceAttachments)
			end
			if p8 ~= nil then
				p8.release()
				Callback2(false)
			end
			UseResult4(FormatResult)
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
		UseResult2, UseResult24, UseResult4, UseStateResult2, UseSignalStateResult,
		UseStateResult2_5, UseResult8, FormatResult, v4, v5
	})
	local UseResult10 = ReactModule.useCallback(function(p7): boolean
		-- upvalues: NoSendMessageWhen (copy), UseMemoResult1 (ref), UseRefResult7 (copy), UseRefResult25 (copy), UseRefResult26 (copy), FFlagBuildChatAttachTextFilesModule (upval), ChatTypesModule (upval), FFlagBuildChatPasteAsAttachmentModule (upval), PastedTextAttachmentModule (upval), UseResult24 (copy), UseRefResult11 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult10 (copy), IsAssistantResponding (copy), IsIsLibraryChat (copy), UseRefResult28 (copy), UseChatScrollModuleResult (copy), p1 (copy), UniverseId (ref), PlaceId (ref), AgentRollbackRequestStoreModule (copy), UseRefResult30 (copy), UseRefResult32 (copy), FFlagBuildExperienceModelPickerModule (upval), UseResult4 (copy), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v4 (ref), IsEnabled (upval), UseRefResult3 (ref), Callback2 (ref), UseRefResult12 (copy), UseStateResult2_6 (copy), BuildAppStorageKeyEngineFeature (upval), UseResult22 (copy), FFlagSendTemplateContextWithPromptModule (upval), UseRefResult1 (copy), Messages (copy), UseResult18 (copy), UseResult9 (copy), UseMemoResult4 (copy), UseResult8 (copy), FFlagBuildExperienceLibrary (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), FFlagBuildChatAttachPhotosModule (upval), FFlagBuildChatKeepSentImagePreviewsModule (upval), Callback3 (ref)
		if not NoSendMessageWhen then
			return false
		end
		if UseMemoResult1 ~= nil and UseMemoResult1.pending then
			return false
		end
		local Replaced = string.gsub(UseRefResult7.current, "^%s*(.-)%s*$", "%1")
		local Current = UseRefResult25.current
		local Current1 = UseRefResult26.current
		
		if Replaced == "" and #Current == 0 and not (if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(Current1) else FFlagBuildChatPasteAsAttachmentModule and PastedTextAttachmentModule.hasPastedText(Current1)) then
			UseResult24("")
			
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
		local Current2 = UseRefResult11.current
		local SessionId1 = SessionId
		local NoSessionId: boolean = Current2 ~= nil and Current2.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current2.sessionId == SessionId1 or Current2.sessionId == nil and Current2.session.getCasSessionId() == SessionId1))
		local Current3 = if NoSessionId then UseRefResult10.current else nil
		
		if IsAssistantResponding or IsIsLibraryChat and Current3 ~= nil then
			if #Current > 0 or #Current1 > 0 then
				return false
			end
			if Current3 == nil or not Current3.trySubmitComposerText(Replaced) then
				return false
			end
			UseResult24("")
			
			if UseRefResult28.current then
				UseRefResult28.current.releaseFocus()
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
			local function restoreDraft(p8)
				-- upvalues: UseRefResult7 (upval), UseRefResult25 (upval), UseRefResult26 (upval), UseResult24 (upval), Replaced (copy), UseRefResult30 (upval), Current (copy), UseRefResult32 (upval), Current1 (copy)
				if not p8 or UseRefResult7.current == "" and #UseRefResult25.current <= 0 and #UseRefResult26.current <= 0 then
					UseResult24(Replaced)
					UseRefResult30.current(Current)
					UseRefResult32.current(Current1)
					
					return
				end
			end
			
			local Attempt = nil
			
			if FFlagBuildExperienceModelPickerModule then
				UseResult4(nil)
				Attempt = BeginBuildModelSendModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, CreatorCreditModule.getCreatorCreditStore(false), CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v4), if IsEnabled and v4 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v4, false) else nil)
				
				if Attempt == nil then
					return false
				end
				UseRefResult3.current = {
					started = false,
					attempt = Attempt,
					restoreDraft = restoreDraft
				}
				Callback2(true)
			end
			UseChatScrollModuleResult.captureStickToBottomForSend()
			UseRefResult12.current += 1
			local Current4 = UseRefResult12.current
			UseStateResult2_6(nil)
			
			if BuildAppStorageKeyEngineFeature then
				UseResult22(Replaced)
			end
			local SnapshotResult = nil
			
			if FFlagSendTemplateContextWithPromptModule and p1.ftuxChipSelection ~= nil then
				SnapshotResult = p1.ftuxChipSelection.snapshot(Replaced)
				local Current5 = UseRefResult1.current
				
				if SnapshotResult == nil and Current5 ~= nil and Current5.session == UseMemoResult and #Messages == 0 then
					local Copy = table.clone(Current5.selection)
					Copy.typedText = Current5.selection.typedText or Replaced ~= Current5.promptText
					SnapshotResult = Copy
				end
				if SnapshotResult == nil then
					UseRefResult1.current = nil
				else
					UseRefResult1.current = {
						session = UseMemoResult,
						promptText = Replaced,
						selection = SnapshotResult
					}
				end
			end
			UseResult18("")
			UseRefResult30.current({})
			UseRefResult32.current({})
			
			if UseRefResult28.current then
				UseRefResult28.current.releaseFocus()
			end
			local function startPrompt(Replaced1, p8)
				-- upvalues: NoUniverseId (copy), UseResult9 (upval), Replaced (copy), Current1 (copy), Current4 (copy), UseMemoResult4 (upval), Attempt (ref), FFlagBuildExperienceModelPickerModule (upval), restoreDraft (copy), SnapshotResult (ref), UseResult8 (upval), UseMemoResult (upval), FFlagBuildExperienceLibrary (upval), p7 (copy)
				if NoUniverseId then
					UseResult9(Replaced, Replaced1, p8, Current1, Current4, UseMemoResult4.latestSequenceId, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil, SnapshotResult)
					
					return
				else
					UseResult8(UseMemoResult, Replaced, Replaced1, p8, Current1, Current4, UseMemoResult4.latestSequenceId, Replaced, nil, nil, if FFlagBuildExperienceLibrary then p7 else nil, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil, SnapshotResult)
				end
			end
			
			if #Current == 0 and #Current1 == 0 then
				startPrompt(Replaced, nil)
				
				return true
			end
			local List1 = {}
			
			if Replaced ~= "" then
				table.insert(List1, { type = "text", text = Replaced })
			end
			for _, value2 in Current1 do
				if value2.type == "resource_link" then
					table.insert(List1, {
						type = value2.type,
						uri = value2.uri,
						name = value2.name,
						mimeType = value2.mimeType
					})
				else
					table.insert(List1, {
						type = value2.type,
						resource = {
							blob = nil,
							uri = value2.resource.uri,
							text = value2.resource.text,
							mimeType = value2.resource.mimeType
						}
					})
				end
			end
			local List = {}
			
			for _, value3 in Current do
				local Uri = value3.uri
				table.insert(List1, { type = "image", uri = Uri })
				table.insert(List, {
					uploadStatus = "uploaded",
					capture = value3.capture,
					attachmentId = if FFlagBuildChatPromptAttachmentTelemetryModule then value3.id or value3.attachmentId else nil,
					uri = Uri,
					previewContent = if FFlagBuildChatAttachPhotosModule then value3.previewContent else nil,
					aspectRatio = if FFlagBuildChatAttachPhotosModule then value3.aspectRatio else nil
				})
			end
			if FFlagBuildChatKeepSentImagePreviewsModule then
				local List2 = {}
				
				for _, value1 in List do
					if value1.capture ~= nil or value1.previewContent ~= nil then
						table.insert(List2, value1)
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
			startPrompt(List1, List)
			
			return true
		end
	end, {
		NoSendMessageWhen, UseMemoResult1, UseBuildModelSessionModuleResult, v4,
		UseRefResult3, Callback2, UseResult4, UseMemoResult, SessionId, UniverseId,
		PlaceId, IsAssistantResponding, IsIsLibraryChat, UseChatScrollModuleResult,
		UseResult24, UseResult18, UseResult22, UseResult9, UseResult8,
		p1.createUniverseOnFirstPrompt, p1.ftuxChipSelection,
		if FFlagSendTemplateContextWithPromptModule then UseRefResult1 else nil,
		if FFlagSendTemplateContextWithPromptModule then Messages else nil,
		UseStateResult2_6, UseMemoResult4, AgentRollbackRequestStoreModule
	})
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UseRefResult3 (ref), Callback2 (ref), UseRefResult12 (copy), UseStateResult2_5 (copy), UseRefResult11 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult10 (copy), UseAgentRollbackRequestModuleResult (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), UseResult2 (copy), UseRefResult5 (copy), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult22 (ref), UseStateResult9 (copy), UseRefResult7 (copy), UseMemoResult4 (copy), UseResult24 (copy), UseRefResult25 (copy), UseRefResult30 (copy), UseRefResult26 (copy), UseRefResult32 (copy), UseStateResult2_6 (copy), PlaceId (ref), UseResult14 (copy)
		if FFlagBuildExperienceModelPickerModule then
			local UseRefResult = UseRefResult3
			local Current = UseRefResult.current
			
			if Current ~= nil and not Current.started then
				Current.attempt.release()
				UseRefResult.current = nil
				Callback2(false)
				
				if not Current.started then
					UseRefResult12.current += 1
					UseStateResult2_5(nil)
					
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
		local Current1 = UseRefResult11.current
		local SessionId1 = SessionId
		local NoSessionId: boolean = Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1))
		local Current2 = if NoSessionId then UseRefResult10.current else nil
		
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
			local Current = UseRefResult12.current
			UseRefResult12.current += 1
			
			if FFlagBuildExperiencePromptFailureTelemetry and Current2.reportUserStop ~= nil then
				Current2.reportUserStop()
			end
			if not UseAgentRollbackRequestModuleResult.stopRequestBeforeReceipt(Current2) then
				Current2.stop()
			end
			UseResult2(nil)
			UseRefResult5.current = nil
			
			if FFlagBuildExperienceRestoreStoppedPromptModule and UseRefResult22 ~= nil and UseRefResult22.current ~= Current and UseStateResult9 ~= nil and UseRefResult7.current == "" and UseMemoResult4.isAwaitingUserMessageEcho then
				UseResult24(UseStateResult9.text)
				
				if UseStateResult9.images ~= nil and #UseRefResult25.current == 0 then
					UseRefResult30.current(UseStateResult9.images)
				end
				if UseStateResult9.resourceAttachments ~= nil and #UseRefResult26.current == 0 then
					UseRefResult32.current(UseStateResult9.resourceAttachments)
				end
			end
			UseStateResult2_5(nil)
			UseStateResult2_6({
				session = UseMemoResult,
				sessionId = UseMemoResult.getCasSessionId(),
				startSequenceId = UseMemoResult4.activeTurnStartSequenceId
			})
			
			if PlaceId ~= nil then
				UseResult14(PlaceId, "Idle")
			end
		end
	end, {
		UseRefResult3, Callback2, UseMemoResult, SessionId, PlaceId, UseResult14,
		UseResult2, UseStateResult2_5, UseStateResult2_6, UseMemoResult4,
		UseAgentRollbackRequestModuleResult,
		if FFlagBuildExperienceRestoreStoppedPromptModule then UseStateResult9 else nil,
		if FFlagBuildExperienceRestoreStoppedPromptModule then UseResult24 else nil
	})
	local NoAutoFocusComposer = p1.autoFocusComposer == nil or p1.autoFocusComposer
	local NoAutoFocusComposer1 = if p1.focusComposerWhen == nil then NoAutoFocusComposer else p1.focusComposerWhen
	ReactModule.useEffect(function()
		-- upvalues: NoAutoFocusComposer (copy), NoAutoFocusComposer1 (copy), UseRefResult28 (copy)
		if NoAutoFocusComposer and NoAutoFocusComposer1 then
			local Flag = false
			
			local function v515()
				-- upvalues: Flag (ref)
				return Flag
			end
			
			local v14 = 8
			
			local function tryFocus()
				-- upvalues: v515 (copy), UseRefResult28 (copy), v14 (ref), tryFocus (copy)
				if v515() then return end
				local Current = UseRefResult28.current
				
				if Current then
					Current.focus()
					
					return
				end
				v14 -= 1
				
				if v14 > 0 then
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
	local UseResult12 = ReactModule.useCallback(function(p8)
		-- upvalues: PlaceId (ref), UseRefResult (copy), LaunchPlaytestWithLoadingStateModule (upval)
		if PlaceId == nil then return end
		local v14 = if game.GameId == 0 then function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = true
		end else nil
		
		if LaunchPlaytestWithLoadingStateModule(PlaceId, p8, true, v14) and v14 ~= nil then
			UseRefResult.current = false
		end
	end, { PlaceId, UseRefResult })
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult3 (copy), UseResult4 (copy)
		local OnAnswerSelectedByToolCallId = {}
		
		for i, value in UseSignalStateResult3.onAnswerSelectedByToolCallId do
			OnAnswerSelectedByToolCallId[i] = function(p8, p9, p10)
				-- upvalues: UseResult4 (upval), value (copy)
				UseResult4(nil)
				value(p8, p9, p10)
			end
		end
		local OnAnswerConfirmedByToolCallId = {}
		
		for i1, value1 in UseSignalStateResult3.onAnswerConfirmedByToolCallId do
			OnAnswerConfirmedByToolCallId[i1] = function()
				-- upvalues: UseResult4 (upval), value1 (copy)
				UseResult4(nil)
				value1()
			end
		end
		local OnAnswerBackByToolCallId = {}
		
		for i2, value2 in UseSignalStateResult3.onAnswerBackByToolCallId do
			OnAnswerBackByToolCallId[i2] = function()
				-- upvalues: UseResult4 (upval), value2 (copy)
				UseResult4(nil)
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
	end, { UseSignalStateResult3, UseResult4 })
	local UseMemoResult6 = ReactModule.useMemo(function()
		-- upvalues: GetActiveAnswerFormModule (upval), ActiveTurnState (copy), UseSignalStateResult2 (copy), UseMemoResult5 (copy)
		return GetActiveAnswerFormModule(ActiveTurnState, UseSignalStateResult2, UseMemoResult5)
	end, { ActiveTurnState, UseSignalStateResult2, UseMemoResult5 })
	local UseResult13 = ReactModule.useCallback(function(p8, p9, p10)
		-- upvalues: UseRefResult10 (copy), UseRefResult11 (copy), UseMemoResult (copy), SessionId (ref), UseResult4 (copy)
		local Current = UseRefResult10.current
		
		if Current ~= nil then
			local Current1 = UseRefResult11.current
			local SessionId1 = SessionId
			
			if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
				UseResult4(nil)
				
				return Current.trySubmitAnswerText(p8, p9, p10)
			end
		end
		return false
	end, { UseMemoResult, SessionId, UseResult4 })
	local Selection = nil
	
	if FFlagSendTemplateContextWithPromptModule then
		local Current2 = UseRefResult1.current
		
		if Current2 ~= nil and (Current2.session == UseMemoResult and #Messages == 0) then
			Selection = Current2.selection
		end
	end
	return {
		currentSessionId = CasSessionId,
		internalTesting = InternalTesting,
		agentSpecVersion = PreviewHash,
		setAgentSpecVersion = UseResult1,
		messages = Messages,
		localToolActions = UseMemoResult5,
		ftuxRetrySelection = Selection,
		answerForm = UseMemoResult6,
		submitAnswerText = UseResult13,
		composerText = UseBindingResult,
		composerErrorText = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseStateResult6 or UseAttachmentLoadErrorTextModuleResult else UseStateResult6,
		fundingFailure = UseStateResult14,
		setComposerText = UseResult24,
		setPrefilledComposerText = UseResult25,
		composerImages = UseStateResult15,
		setComposerImages = setComposerImages,
		retryComposerImage = retryComposerImage,
		composerResourceAttachments = UseStateResult16,
		findComposerResourceAttachmentIndexByUri = findComposerResourceAttachmentIndexByUri,
		addComposerResourceAttachment = if FFlagBuildChatPasteAsAttachmentModule then UseResult27 else addComposerResourceAttachment,
		addComposerPastedText = if FFlagBuildChatPasteAsAttachmentModule then UseResult28 else nil,
		addComposerPickedTextFiles = if FFlagBuildChatAttachTextFilesModule then UseResult29 else nil,
		addComposerPickedImages = if FFlagBuildChatAttachPhotosModule then UseResult26 else nil,
		removeComposerResourceAttachmentAtIndex = removeComposerResourceAttachmentAtIndex,
		clearComposerResourceAttachments = clearComposerResourceAttachments,
		hasPreparedModelSession = if FFlagBuildExperienceModelPickerModule then UseBuildModelSessionModuleResult ~= nil and UseBuildModelSessionModuleResult.hasObservedModels else nil,
		modelSessionModels = if FFlagBuildExperienceModelPickerModule and UseBuildModelSessionModuleResult ~= nil then UseBuildModelSessionModuleResult.models else nil,
		isComposerSendBlocked = HasPendingResourceAttachment or FFlagBuildExperienceModelPickerModule and (v2 or (UseStateResult5 or (if UseBuildModelSessionModuleResult == nil or not UseBuildModelSessionModuleResult.isBusy then UseStateResult6 ~= nil and not UseStateResult7 else not IsAssistantResponding or UseStateResult6 ~= nil and not UseStateResult7))),
		isAssistantResponding = IsAssistantResponding,
		canStopAssistantResponse = v7 ~= nil or (UseSignalStateResult6 or FFlagBuildExperienceModelPickerModule and UseStateResult5),
		canSendWhileResponding = HasPendingLocalToolResponse,
		sendMessage = UseResult10,
		stopAssistantResponse = UseResult11,
		setScrollingFrame = UseChatScrollModuleResult.setScrollingFrame,
		anchorScrollToInstance = if FFlagBuildExperienceChatAccordionScrollAnchorModule then UseChatScrollModuleResult.anchorToInstance else nil,
		textBoxRef = UseRefResult28,
		clockBinding = UseClockResult,
		playtestPlaceId = PlaceId,
		launchPlaytest = if PlaceId == nil then nil else UseResult12,
		hasPublishedTurn = IncludesPublishTool,
		subagentTaskState = SubagentTaskState,
		isHistoryHydrationComplete = NoIsLoading,
		isHistoryLoading = NoNoIsLoading,
		isHistoryExhausted = NoHasNextHistoryPageToken
	}
end