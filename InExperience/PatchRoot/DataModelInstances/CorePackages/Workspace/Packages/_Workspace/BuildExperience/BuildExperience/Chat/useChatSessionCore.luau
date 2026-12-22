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
local FFlagBuildAdUpsellModule = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceLibrary = SharedFlagsModule.FFlagBuildExperienceLibrary
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlagsModule.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceNewGameChatDraftModule = require(BuildExperience.Flags.FFlagBuildExperienceNewGameChatDraft)
local FFlagBuildExperienceRestoreStoppedPromptModule = require(BuildExperience.Flags.FFlagBuildExperienceRestoreStoppedPrompt)
local FFlagBuildExperienceResumeAfterStopModule = require(BuildExperience.Flags.FFlagBuildExperienceResumeAfterStop)
local FFlagBuildExperienceOpenTurnResumeModule = require(BuildExperience.Flags.FFlagBuildExperienceOpenTurnResume)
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
local CancelledTurnResumeModule = require(script.Parent.cancelledTurnResume)
local HasPendingLocalToolResponseModule = require(script.Parent.hasPendingLocalToolResponse)
local _ = require(BuildExperience.PromptQueue.PromptQueueSenderTypes)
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

local config = {
	[CreatorAgentChatModule.ErrorCodes.OutOfCredits] = true,
	[CreatorAgentChatModule.ErrorCodes.InsufficientFunds] = true,
	[CreatorAgentChatModule.ErrorCodes.Forbidden] = true,
	[CreatorAgentChatModule.ErrorCodes.PayloadTooLarge] = true,
	[CreatorAgentChatModule.ErrorCodes.InvalidParams] = true
}
local Signal1 = SignalsModule.createSignal(nil)
local config1 = { current = nil }

local function ignoreHasComposerText(_) end

local function ignoreSentImages(_) end

local function buildPromptBlocks(Text, Current, Current1)
	-- upvalues: FFlagBuildChatPromptAttachmentTelemetryModule (copy), FFlagBuildChatAttachPhotosModule (copy)
	local List = {}
	
	if Text ~= "" then
		table.insert(List, { type = "text", text = Text })
	end
	for _, value in Current1 do
		if value.type == "resource_link" then
			table.insert(List, {
				type = value.type,
				uri = value.uri,
				name = value.name,
				mimeType = value.mimeType
			})
		else
			table.insert(List, {
				type = value.type,
				resource = {
					blob = nil,
					uri = value.resource.uri,
					text = value.resource.text,
					mimeType = value.resource.mimeType
				}
			})
		end
	end
	local List1 = {}
	
	for _, value1 in Current do
		local Uri = value1.uri
		table.insert(List, { type = "image", uri = Uri })
		table.insert(List1, {
			uploadStatus = "uploaded",
			capture = value1.capture,
			attachmentId = if FFlagBuildChatPromptAttachmentTelemetryModule then value1.id or value1.attachmentId else nil,
			uri = Uri,
			previewContent = if FFlagBuildChatAttachPhotosModule then value1.previewContent else nil,
			aspectRatio = if FFlagBuildChatAttachPhotosModule then value1.aspectRatio else nil
		})
	end
	return List, List1
end

local GameMessageId = MessageBusService:GetMessageId("Game", "onGameLeave")
local Signal2 = SignalsModule.createSignal({
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {},
	devProductByToolCallId = {}
})
local Signal3 = SignalsModule.createSignal({
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onAnswerBackByToolCallId = {},
	onPlanAcceptedByToolCallId = {},
	onDevProductApprovedByToolCallId = {},
	onDevProductRejectedByToolCallId = {}
})
local Signal4 = SignalsModule.createSignal(nil)
local Signal5 = SignalsModule.createSignal({ session = nil, sessionId = nil, events = {} })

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
	-- upvalues: FFlagBuildExperienceModelPickerModule (copy), ReactModule (copy), GetBuildCreatorCreditRefreshStoreModule (copy), LocalizationRoactContext (copy), LocalizationStringsModule (copy), SignalsReactModule (copy), LocalUserIdStore (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildExperienceLibrary (copy), FFlagSendTemplateContextWithPromptModule (copy), FFlagBuildAdUpsellModule (copy), CreatorAgentChatModule (copy), GetAgentRollbackRequestStoreModule (copy), UseBuildModelSessionModule (copy), Signal5 (copy), SignalsModule (copy), Signal1 (copy), noopSetAgentSpecVersion (copy), IsEnabled (copy), UseBuildInternalTestingModule (copy), ignoreSentImages (copy), FFlagBuildChatKeepSentImagePreviewsModule (copy), Signal2 (copy), Signal3 (copy), Signal4 (copy), ParseSessionStreamModule (copy), SessionPromptMessageFilterModule (copy), Signal (copy), FFlagBuildExperienceOpenTurnResumeModule (copy), HasPendingLocalToolResponseModule (copy), noteLiveAdUpsellTurns (copy), ignoreHasComposerText (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (copy), BuildAppStorageKeyEngineFeature (copy), FFlagBuildExperienceNewGameChatDraftModule (copy), FFlagBuildExperienceRestoreStoppedPromptModule (copy), ReactUtilsModule (copy), UseChatScrollModule (copy), GetPlaytestLoadingStoreModule (copy), MessageBusService (copy), GameMessageId (copy), BuildAppStorageModule (copy), FFlagBuildChatLimitAndroidComposerTextModule (copy), LimitComposerTextModule (copy), AppLifecycleObserverService (copy), GetNewGameChatDraftKeyModule (copy), FFlagBuildChatAttachTextFilesModule (copy), ChatTypesModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), UseChatSessionTelemetryGranularityModule (copy), AttachmentTelemetryModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), PastedTextAttachmentModule (copy), FFlagBuildChatPasteDetectedTelemetryModule (copy), GetPasteOutcomeModule (copy), FIntBuildChatPasteDetectedMinCharactersModule (copy), GetRemainingResourceAttachmentsModule (copy), ReadTextFileAsyncModule (copy), PickedTextFileAttachmentModule (copy), FFlagBuildChatAttachPhotosModule (copy), ReportPickedImageUploadFinishedModule (copy), PickedImageAttachmentModule (copy), FFlagBuildChatCaptureUploadConsistencyModule (copy), UploadCaptureAsyncModule (copy), ChatConstantsModule (copy), GetPhotoAttachmentFlowModule (copy), GetRemainingImageAttachmentsModule (copy), StartPickedImageUploadModule (copy), GetAttachmentEventParametersModule (copy), FIntBuildChatPhotoMaxFileBytesModule (copy), UseAttachmentLoadErrorTextModule (copy), CreatorAgentChatModule1 (copy), FFlagBuildExperienceResumeAfterStopModule (copy), CancelledTurnResumeModule (copy), FFlagBuildChatPromptAttachmentTelemetryModule (copy), BeginBuildModelSendModule (copy), CreatorCreditModule (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (copy), FFlagBuildExperienceChatOpenIdModule (copy), SendBuildExperienceEventModule (copy), GetPromptStartParametersModule (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), BuildAgentRollbackPromptModule (copy), UseAgentRollbackRequestModule (copy), GetBuildModelSelectionStoreModule (copy), UniverseCreateModule (copy), GetDefaultTemplatePlaceIdModule (copy), Debug (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), UniverseConfigurationModule (copy), RequestFailureKind (copy), buildPromptBlocks (copy), config1 (copy), config (copy), LaunchPlaytestWithLoadingStateModule (copy), GetActiveAnswerFormModule (copy), FFlagBuildExperienceChatAccordionScrollAnchorModule (copy)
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
	local Current = if FFlagBuildExperiencePromptQueueModule then ReactModule.useRef(p1.enablesPromptQueue == true).current else false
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
	local Current1 = if FFlagBuildAdUpsellModule then ReactModule.useRef(p1.trackAdUpsellTurns == true).current else false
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
		v2, v157 = ReactModule.useState(false)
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
		-- upvalues: UseMemoResult (copy), Signal5 (upval), SignalsModule (upval)
		return if UseMemoResult == nil then Signal5 else SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			return {
				session = UseMemoResult,
				sessionId = UseMemoResult.getCasSessionId(),
				events = UseMemoResult.getMergedHistory(p2)
			}
		end)
	end, { UseMemoResult })))
	local CasSessionId = if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()
	local UseSignalStateResult2 = nil
	local v4 = nil
	local UseResult1 = nil
	
	if FFlagBuildExperiencePromptQueueModule then
		UseSignalStateResult2 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: UseMemoResult (copy), Signal1 (upval)
			return if UseMemoResult == nil then Signal1 else UseMemoResult.getQueueCapability
		end, { UseMemoResult })))
		local UseRefResult3 = ReactModule.useRef(nil)
		v4 = UseRefResult3
		UseResult1 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult3 (copy)
			UseRefResult3.current = Current
		end, {})
	end
	local PreviewHash = nil
	local UseResult2: (any) -> () = noopSetAgentSpecVersion
	local v5 = nil
	local v6 = nil
	local InternalTesting = nil
	
	if FFlagBuildExperienceModelPickerModule and IsEnabled then
		InternalTesting, v170 = UseBuildInternalTestingModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, UseMemoResult, p1.sessionId)
		PreviewHash = if InternalTesting == nil then nil else InternalTesting.previewHash
		
		UseResult2 = function(p2)
			-- upvalues: InternalTesting (ref)
			if InternalTesting ~= nil then
				InternalTesting.onSelect()
				InternalTesting.onSaveSpec(p2, InternalTesting.previewSpecName)
			end
		end
	elseif IsEnabled then
		local UseRefResult4 = ReactModule.useRef(nil)
		
		if UseRefResult4.current == nil then
			UseRefResult4.current = CreatorAgentChatModule.experimentOverride.createPendingKey()
		end
		local Current3 = UseRefResult4.current
		v5 = Current3
		local UseRefResult5 = ReactModule.useRef(false)
		v6 = UseRefResult5
		local Key = CreatorAgentChatModule.experimentOverride.getKey(CasSessionId) or Current3
		PreviewHash = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: CreatorAgentChatModule (upval), Key (copy)
			return CreatorAgentChatModule.experimentOverride.getStateSignal(Key)
		end, { Key }))).specVersion
		UseResult2 = ReactModule.useCallback(function(p2)
			-- upvalues: UseMemoResult (copy), CreatorAgentChatModule (upval), Current3 (copy), UseRefResult5 (copy)
			local Key = CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId())
			
			if Key == nil then
				Key = Current3
				UseRefResult5.current = true
				
				if UseMemoResult ~= nil then
					UseMemoResult.setPendingExperimentKey(Current3)
				end
			end
			CreatorAgentChatModule.experimentOverride.set(Key, p2)
		end, { UseMemoResult, Current3 })
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), UseRefResult5 (copy), Current3 (copy)
			if UseMemoResult ~= nil and UseRefResult5.current then
				UseMemoResult.setPendingExperimentKey(Current3)
				
				return
			end
		end, { UseMemoResult, Current3 })
		ReactModule.useEffect(function()
			-- upvalues: CreatorAgentChatModule (upval), Current3 (copy)
			return function()
				-- upvalues: CreatorAgentChatModule (upval), Current3 (upval)
				CreatorAgentChatModule.experimentOverride.clear(Current3)
			end
		end, { Current3 })
	end
	local Events = if UseSignalStateResult1.session == UseMemoResult and UseSignalStateResult1.sessionId == CasSessionId then UseSignalStateResult1.events else {}
	local IsNotSessionIdMatch: boolean = SessionId ~= nil and SessionId ~= "" or UniverseId ~= nil and UniverseId ~= 0
	local Inverted: boolean = NoHydrateHistoryWhen and (UseMemoResult ~= nil and (IsNotSessionIdMatch and not (UseMemoResult.hasLoadedHistory() and #Events > 0)))
	local UseStateResult2_2 = nil
	local UseStateResult5
	UseStateResult5, UseStateResult2_2 = ReactModule.useState(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UniverseId (ref), NoHydrateHistoryWhen (copy), Inverted (copy)
		return {
			session = UseMemoResult,
			sessionId = SessionId,
			universeId = UniverseId,
			hydrateHistoryWhen = NoHydrateHistoryWhen,
			isLoading = Inverted
		}
	end)
	local IsHydrateHistoryWhenMatch: boolean = UseStateResult5 ~= nil and (UseStateResult5.session == UseMemoResult and (UseStateResult5.sessionId == SessionId and UseStateResult5.universeId == UniverseId) and UseStateResult5.hydrateHistoryWhen == NoHydrateHistoryWhen)
	local NoIsLoading: boolean = if IsHydrateHistoryWhenMatch then not UseStateResult5.isLoading else not Inverted
	local NoNoIsLoading: boolean = not NoIsLoading or UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local UseStateResult6, UseStateResult2_3 = ReactModule.useState(nil)
	local v7 = nil
	local UseStateResult2_4 = nil
	local Callback4 = ignoreSentImages
	
	if FFlagBuildChatKeepSentImagePreviewsModule then
		v7, UseStateResult2_4 = ReactModule.useState({})
		Callback4 = ReactModule.useCallback(function(List)
			-- upvalues: UseStateResult2_4 (ref)
			local List1 = {}
			
			for _, value in List do
				if value.capture ~= nil or value.previewContent ~= nil then
					table.insert(List1, value)
				end
			end
			if #List1 > 0 then
				UseStateResult2_4(function(Tbl)
					-- upvalues: List1 (copy)
					local Copy = table.clone(Tbl)
					
					for _, value in List1 do
						Copy[value.uri] = value
					end
					return Copy
				end)
			end
		end, {})
	end
	local UseStateResult7, UseStateResult2_5 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_5 (copy)
		UseStateResult2_5(nil)
	end, { UseMemoResult, SessionId })
	local SessionId1 = SessionId
	local NoSessionId: boolean = UseStateResult7 ~= nil and UseStateResult7.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (UseStateResult7.sessionId == SessionId1 or UseStateResult7.sessionId == nil and UseStateResult7.session.getCasSessionId() == SessionId1))
	local UseStateResult8 = if NoSessionId then UseStateResult7 else nil
	local UseStateResult9, UseStateResult2_6 = ReactModule.useState(nil)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseRefResult7 = ReactModule.useRef(nil)
	local UseRefResult8 = ReactModule.useRef(0)
	local UseRefResult9 = nil
	local v8 = false
	local Callback3 = nil
	
	if FFlagBuildExperienceModelPickerModule then
		UseRefResult9 = ReactModule.useRef(nil)
		v8, Callback3 = ReactModule.useState(false)
		local UseRefResult10 = UseRefResult9
		local Callback2 = Callback3
		ReactModule.useLayoutEffect(function()
			-- upvalues: IsEnabled (upval), UseRefResult10 (copy), UseRefResult7 (copy), p1 (copy), Callback2 (copy), UseStateResult2_3 (copy)
			if IsEnabled and UseRefResult10.current ~= nil and not UseRefResult10.current.started and UseRefResult7.current ~= nil and p1.sessionId ~= nil and p1.sessionId ~= "" and UseRefResult7.current.sessionId ~= p1.sessionId then
				UseRefResult10.current.attempt.release()
				UseRefResult10.current = nil
			end
			if UseRefResult10.current == nil then
				Callback2(false)
				UseStateResult2_3(nil)
			end
			return function()
				-- upvalues: UseRefResult10 (upval)
				local Current = UseRefResult10.current
				
				if Current ~= nil and (not Current.started or not Current.attempt.isCurrent()) then
					Current.attempt.release()
					UseRefResult10.current = nil
					
					if Current.onTerminal ~= nil then
						Current.onTerminal()
					end
				end
			end
		end, {
			if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry,
			p1.sessionId,
			Callback2,
			UseStateResult2_3
		})
	end
	local UseRefResult11 = ReactModule.useRef(nil)
	local UseResult3 = ReactModule.useCallback(function(Current, Session)
		-- upvalues: UseRefResult6 (copy), UseRefResult7 (copy), UseStateResult2_6 (copy)
		assert(Current == nil or Session ~= nil, "Active turns require an owning session")
		UseRefResult6.current = Current
		UseRefResult7.current = if Current == nil then nil else { session = Session, sessionId = Session.getCasSessionId() }
		UseStateResult2_6(Current)
	end, { UseStateResult2_6 })
	local Current4 = UseRefResult7.current
	local SessionId2 = SessionId
	local NoSessionId1: boolean = Current4 ~= nil and Current4.session == UseMemoResult and (SessionId2 == nil or SessionId2 == "" or (Current4.sessionId == SessionId2 or Current4.sessionId == nil and Current4.session.getCasSessionId() == SessionId2))
	local UseStateResult10 = if NoSessionId1 then UseStateResult9 else nil
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(if UseStateResult10 == nil then Signal2 else UseStateResult10.getOptimisticLocalTools)
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(if UseStateResult10 == nil then Signal3 else UseStateResult10.getLocalToolActions)
	local UseSignalStateResult5 = SignalsReactModule.useSignalState(if UseStateResult10 == nil then Signal4 else UseStateResult10.getSetupErrorText)
	local UseSignalStateResult6 = nil
	UseSignalStateResult6 = if UseSignalStateResult5 == nil then UseSignalStateResult5 else UseContextResult:Format(UseSignalStateResult5)
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult10 (copy), p1 (copy), UseMemoResult (copy), UseStateResult6 (copy), UseSignalStateResult6 (ref)
		local SetupErrorText = UseSignalStateResult6
		local HasUseStateResult: boolean = p1.createUniverseOnFirstPrompt == true and UseMemoResult == nil and UseStateResult6 ~= nil
		
		return if UseStateResult10 == nil and not HasUseStateResult then nil else { setupErrorText = SetupErrorText }
	end, {
		UseStateResult10,
		p1.createUniverseOnFirstPrompt,
		UseStateResult6,
		UseMemoResult,
		UseSignalStateResult6
	})
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: ParseSessionStreamModule (upval), Events (copy), UseMemoResult (copy), SessionId (ref), UniverseId (ref), PlaceId (ref), UseSignalStateResult3 (copy), UseStateResult6 (copy), SessionPromptMessageFilterModule (upval), UseMemoResult3 (copy), UseStateResult8 (copy), FFlagBuildChatKeepSentImagePreviewsModule (upval), v7 (ref)
		return ParseSessionStreamModule(Events, {
			sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
			universeId = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId,
			placeId = if UseMemoResult == nil then PlaceId else UseMemoResult.placeId,
			optimisticLocalTools = UseSignalStateResult3,
			pendingUserMessage = if UseStateResult6 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult6.text) then nil else UseStateResult6.text,
			pendingUserImages = if UseStateResult6 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult6.text) then nil else UseStateResult6.images,
			pendingUserResourceAttachments = if UseStateResult6 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult6.text) then nil else UseStateResult6.resourceAttachments,
			pendingUserMessageAfterSequenceId = if UseStateResult6 == nil then nil else UseStateResult6.afterSequenceId,
			liveAssistantMessage = UseMemoResult3,
			optimisticCancelledStartSequenceId = if UseStateResult8 == nil then nil else UseStateResult8.startSequenceId,
			sentImagesByUri = if FFlagBuildChatKeepSentImagePreviewsModule then v7 else nil
		})
	end, {
		Events, UseMemoResult, SessionId, UniverseId, PlaceId, UseSignalStateResult3,
		UseStateResult6, UseMemoResult3, UseStateResult8,
		if FFlagBuildChatKeepSentImagePreviewsModule then v7 else nil
	})
	local UseRefResult12 = if Current1 then ReactModule.useRef({
		isInitialized = false,
		lastProcessedSequenceId = nil,
		universeId = UniverseId,
		sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
		historyWatermarkSequenceId = UseMemoResult4.latestSequenceId,
		liveTurnIds = {},
		liveTurnStartSequenceIds = {}
	}) else nil
	local UseResult4 = if UseRefResult12 == nil then nil else ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult12 (ref)
		if p2 ~= nil then
			UseRefResult12.current.liveTurnIds[p2] = true
		end
	end, { UseRefResult12 })
	local Messages = UseMemoResult4.messages
	local HasNextHistoryPageToken: boolean = UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local NoUseMemoResult = UseMemoResult == nil or (not IsNotSessionIdMatch or UseMemoResult.hasLoadedHistory())
	local NoUseMemoResult1: boolean = NoIsLoading and (NoUseMemoResult and (UseMemoResult == nil or (#Messages > 0 or not HasNextHistoryPageToken)))
	local NoHasNextHistoryPageToken: boolean = NoUseMemoResult1 and not HasNextHistoryPageToken
	local SubagentTaskState = UseMemoResult4.subagentTaskState
	local IncludesPublishTool = UseMemoResult4.includesPublishTool
	local Message = Messages[#Messages]
	local UseSignalStateResult7 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: PlaceId (ref), AgentRollbackRequestStoreModule (copy), Signal (upval)
		return if PlaceId == nil then Signal else AgentRollbackRequestStoreModule.getIsPendingForPlaceId(PlaceId)
	end, { PlaceId, AgentRollbackRequestStoreModule })))
	local HasUseStateResult = UseStateResult10 ~= nil or ((if Message == nil or Message.kind ~= "assistant_turn" then FFlagBuildExperienceOpenTurnResumeModule and UseMemoResult4.hasOpenTurn else not Message.isDone or FFlagBuildExperienceOpenTurnResumeModule and UseMemoResult4.hasOpenTurn) or UseSignalStateResult7)
	local HasPendingLocalToolResponseModule1 = HasUseStateResult and (not UseSignalStateResult7 and HasPendingLocalToolResponseModule(UseSignalStateResult3))
	local ActiveTurnState = UseMemoResult4.activeTurnState
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult10 (copy), ActiveTurnState (copy)
		if UseStateResult10 ~= nil and ActiveTurnState ~= nil then
			UseStateResult10.syncFromTurnState(ActiveTurnState)
			
			return
		end
	end, { UseStateResult10, ActiveTurnState })
	
	if Current1 then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseRefResult12 (ref), UseMemoResult (copy), UniverseId (ref), SessionId (ref), UseMemoResult4 (copy), NoUseMemoResult1 (copy), noteLiveAdUpsellTurns (upval), Messages (copy)
			local OnAssistantTurnCompletedFunction: (any) -> () = p1.onAssistantTurnCompleted
			local UseRefResult = UseRefResult12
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
				local v9: number? = nil
				
				for liveTurnStartSequenceId in Current.liveTurnStartSequenceIds do
					if v9 == nil or liveTurnStartSequenceId < v9 then
						v9 = liveTurnStartSequenceId
					end
				end
				if v9 == nil then
					Current.lastProcessedSequenceId = Current.historyWatermarkSequenceId or UseMemoResult4.latestSequenceId
				else
					Current.lastProcessedSequenceId = v9 - 1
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
	local HasComposerText = false
	local Callback1 = ignoreHasComposerText
	
	if FFlagBuildExperiencePromptQueueModule then
		HasComposerText, Callback1 = ReactModule.useState(false)
	end
	local UseStateResult11, UseStateResult2_7 = ReactModule.useState(nil)
	local UseStateResult12, UseStateResult2_8 = ReactModule.useState(false)
	local UseResult5 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_7 (copy), UseStateResult2_8 (copy)
		UseStateResult2_7(p2)
		UseStateResult2_8(false)
	end, {})
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_7 (copy), UseStateResult2_8 (copy)
		UseStateResult2_7(p2)
		UseStateResult2_8(true)
	end, {})
	local UseRefResult13 = ReactModule.useRef("")
	local v10 = nil
	
	if FFlagBuildExperienceInGameShellComposer then
		local UseRefResult14 = ReactModule.useRef(p1.onComposerTextChanged)
		UseRefResult14.current = p1.onComposerTextChanged
		v10 = UseRefResult14
	end
	local UseRefResult15 = ReactModule.useRef("")
	local UseRefResult16 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useRef(nil) else nil
	local UseRefResult17 = ReactModule.useRef(nil)
	local UseRefResult18 = ReactModule.useRef(CasSessionId)
	local UseRefResult19 = ReactModule.useRef(nil)
	UseRefResult18.current = CasSessionId
	local NoUniverseId: boolean = p1.createUniverseOnFirstPrompt == true and UniverseId == nil
	local IsCreateUniverseOnFirstPrompt = p1.createUniverseOnFirstPrompt == true
	local UseRefResult20 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useRef(IsCreateUniverseOnFirstPrompt) else { current = IsCreateUniverseOnFirstPrompt }
	UseRefResult20.current = IsCreateUniverseOnFirstPrompt
	local UseRefResult21 = if FFlagBuildExperienceRestoreStoppedPromptModule then ReactModule.useRef(nil) else nil
	local UseRefResult22 = ReactModule.useRef({})
	local UseRefResult23 = ReactModule.useRef(0)
	local UseStateResult13, UseStateResult2_9 = ReactModule.useState({})
	local UseRefResult24 = ReactModule.useRef({})
	local UseStateResult14, UseStateResult2_10 = ReactModule.useState({})
	local UseRefResult25 = ReactModule.useRef({})
	local UseRefResult26 = ReactModule.useRef({ universeId = p1.universeId, placeId = p1.placeId })
	local UseRefResult27 = ReactModule.useRef(nil)
	local UseClockResult = ReactUtilsModule.useClock()
	local UseChatScrollModuleResult = UseChatScrollModule(IsIsLibraryChat)
	local UseResult7 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: GetPlaytestLoadingStoreModule (upval)
		GetPlaytestLoadingStoreModule().setAgentStatusForPlaceId(p2, p3)
	end, {})
	do
		local UseResult8 = ReactModule.useCallback(function(Callback)
			-- upvalues: UseChatScrollModuleResult (copy), UseMemoResult (copy)
			local function v356()
				-- upvalues: Callback (copy)
				return Callback ~= nil and Callback()
			end
			
			UseChatScrollModuleResult.captureDistanceFromBottom()
			
			if UseMemoResult ~= nil then
				UseMemoResult.requestOlderHistoryWhile(v356, function()
					-- upvalues: UseChatScrollModuleResult (upval)
					return UseChatScrollModuleResult.isNearTopRef.current
				end)
				
				return
			end
		end, { UseMemoResult, UseChatScrollModuleResult })
		local UseResult9 = ReactModule.useCallback(function(Callback)
			-- upvalues: UseMemoResult (copy), UseChatScrollModuleResult (copy), UseResult8 (copy)
			task.delay(0.1, function()
				-- upvalues: Callback (copy), UseMemoResult (upval), UseChatScrollModuleResult (upval), UseResult8 (upval)
				if Callback() then return end
				if UseMemoResult == nil then return end
				if UseMemoResult.getNextHistoryPageToken() == nil then return end
				if UseChatScrollModuleResult.isNearTopRef.current then
					UseResult8(Callback)
					
					return
				end
			end)
		end, { UseResult8, UseChatScrollModuleResult, UseMemoResult })
		local UseResult10 = ReactModule.useCallback(function(p2)
			-- upvalues: UseMemoResult (copy), UseResult9 (copy)
			if UseMemoResult == nil then return end
			if UseMemoResult.getNextHistoryPageToken() ~= nil then
				UseResult9(p2)
				
				return
			end
		end, { UseResult9, UseMemoResult })
		local UseRefResult28 = ReactModule.useRef(UseResult10)
		UseRefResult28.current = UseResult10
		ReactModule.useEffect(function()
			-- upvalues: UseChatScrollModuleResult (copy), UseResult8 (copy)
			UseChatScrollModuleResult.setOnScrolledToTop(function()
				-- upvalues: UseResult8 (upval)
				UseResult8(nil)
			end)
			
			return function()
				-- upvalues: UseChatScrollModuleResult (upval)
				UseChatScrollModuleResult.setOnScrolledToTop(nil)
			end
		end, { UseChatScrollModuleResult.setOnScrolledToTop, UseResult8 })
		ReactModule.useEffect(function()
			-- upvalues: NoHydrateHistoryWhen (copy), UseMemoResult (copy), UseStateResult2_2 (ref), SessionId (ref), UniverseId (ref), UseRefResult28 (copy), IsIsLibraryChat (copy), UseRefResult6 (copy), FFlagBuildExperienceModelPickerModule (upval), CreatorAgentChatStore (copy), UseStateResult2_1 (copy), PlaceId (ref), UseSignalStateResult (ref)
			if NoHydrateHistoryWhen and UseMemoResult ~= nil then
				local Flag = false
				
				local function _(IsLoading)
					-- upvalues: UseStateResult2_2 (upval), Flag (ref), UseMemoResult (upval), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval)
					if UseStateResult2_2 ~= nil and not Flag then
						UseStateResult2_2({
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
				
				if UseStateResult2_2 ~= nil and not Flag then
					UseStateResult2_2({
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
					-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval), UseRefResult28 (upval), isHydrateCancelled (copy)
					if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
						UseRefResult28.current(isHydrateCancelled)
						
						return
					end
				end
				
				local function hydrateKnownSession(CasSessionId1)
					-- upvalues: UseMemoResult (upval), IsIsLibraryChat (upval), UseRefResult6 (upval), UseStateResult2_2 (upval), Flag (ref), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), FFlagBuildExperienceModelPickerModule (upval), CasSessionId (copy), UseRefResult28 (upval), isHydrateCancelled (copy)
					UseMemoResult.setCasSessionId(CasSessionId1)
					
					if not IsIsLibraryChat or UseRefResult6.current == nil then
						if IsIsLibraryChat or not UseMemoResult.hasLoadedHistory() or #UseMemoResult.getMergedHistory(false) <= 0 or FFlagBuildExperienceModelPickerModule and not UseMemoResult.hasObservedModels(false) then
							if UseMemoResult.refreshSession(isHydrateCancelled, true) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
								UseRefResult28.current(isHydrateCancelled)
							end
							if UseStateResult2_2 ~= nil then
								if Flag then return end
								UseStateResult2_2({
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
								UseRefResult28.current(isHydrateCancelled)
							end
							if UseStateResult2_2 ~= nil then
								if Flag then return end
								UseStateResult2_2({
									isLoading = false,
									session = UseMemoResult,
									sessionId = SessionId,
									universeId = UniverseId,
									hydrateHistoryWhen = NoHydrateHistoryWhen
								})
							end
							return
						end
					elseif UseStateResult2_2 ~= nil then
						if Flag then return end
						UseStateResult2_2({
							isLoading = false,
							session = UseMemoResult,
							sessionId = SessionId,
							universeId = UniverseId,
							hydrateHistoryWhen = NoHydrateHistoryWhen
						})
					end
				end
				
				task.spawn(function()
					-- upvalues: SessionId (upval), IsIsLibraryChat (upval), UseMemoResult (upval), hydrateKnownSession (copy), FFlagBuildExperienceModelPickerModule (upval), UniverseId (upval), UseStateResult2_2 (upval), Flag (ref), NoHydrateHistoryWhen (upval), CreatorAgentChatStore (upval), CasSessionId (copy), UseStateResult2_1 (upval), PlaceId (upval), UseSignalStateResult (upval)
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
							
							if UseStateResult2_2 ~= nil then
								if Flag then return end
								UseStateResult2_2({
									isLoading = false,
									session = UseMemoResult,
									sessionId = SessionId,
									universeId = UniverseId,
									hydrateHistoryWhen = NoHydrateHistoryWhen
								})
							end
							return
						elseif UseStateResult2_2 ~= nil then
							if Flag then return end
							UseStateResult2_2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
						return
					elseif UseStateResult2_2 ~= nil then
						if Flag then return end
						UseStateResult2_2({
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
			elseif UseStateResult2_2 ~= nil then
				UseStateResult2_2({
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
			-- upvalues: UseMemoResult (copy), SessionId (ref), UseRefResult28 (copy), MessageBusService (upval), GameMessageId (upval), UseRefResult (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult13 (copy), UseRefResult16 (copy), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult15 (copy), UseBindingResult2 (copy), FFlagBuildExperiencePromptQueueModule (upval), Callback1 (ref), FFlagBuildExperienceInGameShellComposer (upval), v10 (ref), UseResult5 (copy), AppLifecycleObserverService (upval)
			if UseMemoResult == nil then return end
			local Flag = false
			
			local function refreshKnownSession()
				-- upvalues: UseMemoResult (upval), SessionId (upval), Flag (ref), UseRefResult28 (upval)
				local CasSessionId = UseMemoResult.getCasSessionId()
				
				if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
					CasSessionId = SessionId
				end
				if CasSessionId ~= nil and CasSessionId ~= "" then
					task.spawn(function()
						-- upvalues: Flag (upval), UseMemoResult (upval), UseRefResult28 (upval)
						if UseMemoResult.refreshSession(function()
							-- upvalues: Flag (upval)
							return Flag
						end, true) and not Flag then
							UseRefResult28.current(function()
								-- upvalues: Flag (upval)
								return Flag
							end)
						end
					end)
					
					return
				end
			end
			
			local SubscribeResult = MessageBusService:Subscribe(GameMessageId, function(_)
				-- upvalues: UseRefResult (upval), BuildAppStorageKeyEngineFeature (upval), UseMemoResult (upval), SessionId (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult13 (upval), UseRefResult16 (upval), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult15 (upval), UseBindingResult2 (upval), FFlagBuildExperiencePromptQueueModule (upval), Callback1 (upval), FFlagBuildExperienceInGameShellComposer (upval), v10 (upval), UseResult5 (upval), refreshKnownSession (copy)
				UseRefResult.current = true
				
				if BuildAppStorageKeyEngineFeature then
					local CasSessionId = UseMemoResult.getCasSessionId()
					
					if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
						CasSessionId = SessionId
					end
					local IsCurrentMatch: boolean = FFlagBuildExperiencePrefillSkipsDraftPersistModule and (UseRefResult13.current ~= "" and UseRefResult13.current == UseRefResult16.current)
					
					if CasSessionId ~= nil and CasSessionId ~= "" and not IsCurrentMatch then
						local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
						local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
						UseRefResult15.current = LimitComposerTextModuleResult
						UseRefResult13.current = LimitComposerTextModuleResult
						UseBindingResult2(LimitComposerTextModuleResult)
						
						if FFlagBuildExperiencePromptQueueModule then
							Callback1(string.gsub(LimitComposerTextModuleResult, "^%s*(.-)%s*$", "%1") ~= "")
						end
						if FFlagBuildExperienceInGameShellComposer and v10 ~= nil and v10.current ~= nil then
							v10.current(LimitComposerTextModuleResult)
						end
						UseResult5(nil)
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
		end, { UseMemoResult, SessionId, UseRefResult, v10 })
	end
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
	local UseResult11 = ReactModule.useCallback(function(Text: string)
		-- upvalues: UseRefResult13 (copy), UseBindingResult2 (copy), FFlagBuildExperiencePromptQueueModule (upval), Callback1 (ref), FFlagBuildExperienceInGameShellComposer (upval), v10 (ref), UseResult5 (copy)
		UseRefResult13.current = Text
		UseBindingResult2(Text)
		
		if FFlagBuildExperiencePromptQueueModule then
			Callback1(string.gsub(Text, "^%s*(.-)%s*$", "%1") ~= "")
		end
		if FFlagBuildExperienceInGameShellComposer and v10 ~= nil and v10.current ~= nil then
			v10.current(Text)
		end
		UseResult5(nil)
	end, { UseBindingResult2, Callback1, UseResult5 })
	local UseResult12 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function()
		-- upvalues: UseRefResult17 (copy)
		if UseRefResult17.current ~= nil then
			task.cancel(UseRefResult17.current)
			UseRefResult17.current = nil
		end
	end, {}) else nil
	local UseResult13 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useCallback(function()
		-- upvalues: UseRefResult18 (copy), UseRefResult20 (ref), GetNewGameChatDraftKeyModule (upval)
		local Current = UseRefResult18.current
		
		return if Current == nil or Current == "" then if UseRefResult20.current then GetNewGameChatDraftKeyModule() else nil else Current
	end, {}) else nil
	local UseResult14 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult15 (copy), UseResult12 (copy), FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult13 (copy), UseRefResult18 (copy), UseRefResult17 (copy), BuildAppStorageModule (upval)
		UseRefResult15.current = Current
		UseResult12()
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult13() else UseRefResult18.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult17.current = task.delay(0.5, function()
				-- upvalues: UseRefResult17 (upval), BuildAppStorageModule (upval), UseResultResult (copy), Current (copy)
				UseRefResult17.current = nil
				BuildAppStorageModule.setChatDraft(UseResultResult, Current)
			end)
			
			return
		end
	end, { UseResult12, UseResult13 }) else nil
	local UseResult15 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult13 (copy), UseRefResult18 (copy), UseRefResult15 (copy), UseResult12 (copy), BuildAppStorageModule (upval)
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult13() else UseRefResult18.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult15.current = Current
			UseResult12()
			BuildAppStorageModule.setChatDraft(UseResultResult, Current)
			
			return
		end
	end, { UseResult12, UseResult13 }) else nil
	local UseResult16 = if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then ReactModule.useCallback(function(p2)
		-- upvalues: UseResult15 (copy), FFlagBuildExperienceNewGameChatDraftModule (upval), UseRefResult20 (ref), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval)
		UseResult15(p2)
		
		if FFlagBuildExperienceNewGameChatDraftModule and UseRefResult20.current then
			local NewGameChatDraftKeyModule = GetNewGameChatDraftKeyModule()
			
			if NewGameChatDraftKeyModule ~= nil then
				BuildAppStorageModule.setChatDraft(NewGameChatDraftKeyModule, p2)
			end
		end
	end, { UseResult15 }) else nil
	local UseResult17 = if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then ReactModule.useCallback(function(p2, p3)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval)
		local CasSessionId = p3.getCasSessionId()
		
		if (CasSessionId == nil or CasSessionId == "") and FFlagBuildExperienceNewGameChatDraftModule then
			CasSessionId = GetNewGameChatDraftKeyModule()
		end
		if CasSessionId == nil or CasSessionId == "" then return end
		local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId)
		
		if ChatDraft == nil or ChatDraft == "" then
			BuildAppStorageModule.setChatDraft(CasSessionId, p2)
		end
	end, {}) else nil
	local UseResult18 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current, p2)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseRefResult20 (ref), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), UseRefResult15 (copy), UseResult12 (copy)
		local NewGameChatDraftKeyModule = if FFlagBuildExperienceNewGameChatDraftModule and UseRefResult20.current then GetNewGameChatDraftKeyModule() else nil
		
		if NewGameChatDraftKeyModule ~= nil then
			BuildAppStorageModule.setChatDraft(NewGameChatDraftKeyModule, "")
		end
		if p2 ~= nil and p2 ~= "" and UseRefResult15.current == Current then
			UseRefResult15.current = ""
			UseResult12()
			BuildAppStorageModule.setChatDraft(p2, "")
			
			return
		end
	end, { UseResult12 }) else nil
	local UseResult19 = ReactModule.useCallback(function(p2)
		-- upvalues: FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseResult11 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult16 (copy), FFlagBuildExperiencePromptQueueModule (upval), UseResult15 (copy), UseResult14 (copy)
		local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(p2) else p2
		UseResult11(LimitComposerTextModuleResult)
		
		if BuildAppStorageKeyEngineFeature then
			if FFlagBuildExperiencePrefillSkipsDraftPersistModule then
				local Current = UseRefResult16.current
				
				if Current ~= nil and LimitComposerTextModuleResult == Current then return end
				UseRefResult16.current = nil
			end
			if FFlagBuildExperiencePromptQueueModule and LimitComposerTextModuleResult == "" then
				UseResult15(LimitComposerTextModuleResult)
				
				return
			end
			UseResult14(LimitComposerTextModuleResult)
		end
	end, { UseResult11, UseResult14, UseResult15 })
	local UseResult20 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(p2)
		-- upvalues: FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult16 (copy), UseResult11 (copy)
		local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(p2) else p2
		UseRefResult16.current = LimitComposerTextModuleResult
		UseResult11(LimitComposerTextModuleResult)
	end, { UseResult11 }) else UseResult19
	
	if FFlagBuildExperienceNewGameChatDraftModule and BuildAppStorageKeyEngineFeature then
		ReactModule.useEffect(function()
			-- upvalues: NoUniverseId (copy), CasSessionId (copy), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult13 (copy), UseRefResult15 (copy), UseResult11 (copy)
			if not NoUniverseId or CasSessionId ~= nil and CasSessionId ~= "" then return end
			local NewGameChatDraftKeyModule = GetNewGameChatDraftKeyModule()
			
			if NewGameChatDraftKeyModule == nil then return end
			local ChatDraft = BuildAppStorageModule.getChatDraft(NewGameChatDraftKeyModule) or ""
			local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
			
			if LimitComposerTextModuleResult ~= "" and UseRefResult13.current == "" then
				UseRefResult15.current = LimitComposerTextModuleResult
				UseResult11(LimitComposerTextModuleResult)
			end
		end, { NoUniverseId, CasSessionId, UseResult11 })
	end
	ReactModule.useEffect(function()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), CasSessionId (copy), UseRefResult19 (copy), UseResult12 (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult13 (copy), UseRefResult16 (copy), UseRefResult15 (copy), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseResult11 (copy), UseRefResult17 (copy)
		if not BuildAppStorageKeyEngineFeature then return end
		if CasSessionId == nil or CasSessionId == "" then return end
		local Current = UseRefResult19.current
		UseRefResult19.current = CasSessionId
		UseResult12()
		
		if FFlagBuildExperiencePrefillSkipsDraftPersistModule and Current == nil and UseRefResult13.current ~= "" and UseRefResult13.current == UseRefResult16.current then
			UseRefResult15.current = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
		elseif Current == nil and UseRefResult13.current ~= "" then
			UseRefResult15.current = UseRefResult13.current
			BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult13.current)
		else
			local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
			local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
			UseRefResult15.current = LimitComposerTextModuleResult
			UseResult11(LimitComposerTextModuleResult)
		end
		return function()
			-- upvalues: UseRefResult17 (upval), UseResult12 (upval), BuildAppStorageModule (upval), CasSessionId (upval), UseRefResult15 (upval)
			local HasCurrent = UseRefResult17.current ~= nil
			UseResult12()
			
			if HasCurrent then
				BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult15.current)
			end
		end
	end, {
		CasSessionId,
		UseResult12,
		UseResult11,
		if FFlagBuildExperienceModelPickerModule then UseMemoResult else nil
	})
	local UseRefResult29 = if FFlagBuildChatAttachTextFilesModule then ReactModule.useRef({}) else nil
	
	if FFlagBuildChatAttachTextFilesModule then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult29 (copy)
			return function()
				-- upvalues: UseRefResult29 (upval)
				for _, value in UseRefResult29.current do
					value:Destroy()
				end
				table.clear(UseRefResult29.current)
			end
		end, {})
	end
	local function cancelRemovedTextFileLoads(Current)
		-- upvalues: UseRefResult29 (copy), ChatTypesModule (upval)
		local Current1 = UseRefResult29.current
		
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
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseRefResult25 (copy), UseStateResult2_10 (copy), UseResult5 (copy)
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Current)
		end
		UseRefResult25.current = Current
		UseStateResult2_10(Current)
		
		if not FFlagBuildChatAttachTextFilesModule or not p2 then
			UseResult5(nil)
		end
	end
	
	local function findComposerResourceAttachmentIndexByUri(ResourceAttachmentUri)
		-- upvalues: UseRefResult25 (copy), ChatTypesModule (upval)
		for i, value in UseRefResult25.current do
			if ChatTypesModule.getResourceAttachmentUri(value) == ResourceAttachmentUri then
				return i
			end
		end
		return nil
	end
	
	local function addComposerResourceAttachment(CreateResult, p2, Enabled)
		-- upvalues: UseRefResult25 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult5 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy)
		local Copy = table.clone(UseRefResult25.current)
		table.insert(Copy, CreateResult)
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult25.current = Copy
		UseStateResult2_10(Copy)
		UseResult5(nil)
		
		if FFlagBuildChatAttachmentTelemetryModule and Enabled ~= true then
			AttachmentTelemetryModule.get().logResourceAdded(UseChatSessionTelemetryGranularityModuleResult(), CreateResult, p2)
		end
	end
	
	local UseResult23 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(addComposerResourceAttachment, {}) else nil
	
	local function addComposerPastedText(Text, p2): boolean
		-- upvalues: UseRefResult25 (copy), PastedTextAttachmentModule (upval), FFlagBuildChatPasteDetectedTelemetryModule (upval), GetPasteOutcomeModule (upval), FIntBuildChatPasteDetectedMinCharactersModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), GetRemainingResourceAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult5 (copy), addComposerResourceAttachment (copy)
		for _, value in UseRefResult25.current do
			if PastedTextAttachmentModule.getPastedText(value) == Text then
				return true
			end
		end
		if FFlagBuildChatPasteDetectedTelemetryModule then
			local PastedTextMustBeValidUTF8 = assert(utf8.len(Text), "Pasted text must be valid UTF-8")
			local PasteOutcomeModule = GetPasteOutcomeModule(Text)
			
			if FIntBuildChatPasteDetectedMinCharactersModule <= PastedTextMustBeValidUTF8 then
				AttachmentTelemetryModule.get().logPasteDetected(UseChatSessionTelemetryGranularityModuleResult(), PastedTextMustBeValidUTF8, PasteOutcomeModule, GetRemainingResourceAttachmentsModule(UseRefResult25.current) == 0, p2)
			end
			if PasteOutcomeModule ~= "WithinThreshold" then
				return false
			end
		end
		if GetRemainingResourceAttachmentsModule(UseRefResult25.current) == 0 then
			return false
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			local NewPastedTextAttachment = PastedTextAttachmentModule.create(Text)
			local Copy = table.clone(UseRefResult25.current)
			table.insert(Copy, NewPastedTextAttachment)
			
			if FFlagBuildChatAttachTextFilesModule then
				cancelRemovedTextFileLoads(Copy)
			end
			UseRefResult25.current = Copy
			UseStateResult2_10(Copy)
			UseResult5(nil)
			
			if FFlagBuildChatAttachmentTelemetryModule then
				AttachmentTelemetryModule.get().logResourceAdded(UseChatSessionTelemetryGranularityModuleResult(), NewPastedTextAttachment, p2)
			end
		else
			addComposerResourceAttachment(PastedTextAttachmentModule.create(Text))
		end
		return true
	end
	
	local UseResult24 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(addComposerPastedText, {}) else nil
	
	local function loadComposerTextFile(Uri, CurrentEntry)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), ReadTextFileAsyncModule (upval), UseRefResult29 (copy), UseRefResult25 (copy), PickedTextFileAttachmentModule (upval), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult5 (copy), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy)
		local v11 = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
		local Elapsed: number? = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
		local TextFileAsyncModule = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local ClockTime = os.clock()
			TextFileAsyncModule, v405 = ReadTextFileAsyncModule(CurrentEntry)
			Elapsed = os.clock() - ClockTime
		else
			TextFileAsyncModule = ReadTextFileAsyncModule(CurrentEntry)
		end
		if UseRefResult29.current[Uri] ~= CurrentEntry then return end
		UseRefResult29.current[Uri] = nil
		local MimeType = CurrentEntry:GetMimeType()
		CurrentEntry:Destroy()
		local Copy = table.clone(UseRefResult25.current)
		
		for i, value in Copy do
			if value.type == "resource" and value.resource.uri == Uri then
				Copy[i] = PickedTextFileAttachmentModule.settle(value, TextFileAsyncModule, MimeType)
				
				if FFlagBuildChatAttachTextFilesModule then
					cancelRemovedTextFileLoads(Copy)
				end
				UseRefResult25.current = Copy
				UseStateResult2_10(Copy)
				
				if not FFlagBuildChatAttachTextFilesModule then
					UseResult5(nil)
				end
				if FFlagBuildChatAttachmentTelemetryModule then
					AttachmentTelemetryModule.get().logTextFileSettled(UseChatSessionTelemetryGranularityModuleResult(), Copy[i], v11, Elapsed)
				end
				break
			end
		end
	end
	
	local function addComposerPickedTextFiles(Files, p3)
		-- upvalues: UseRefResult25 (copy), GetRemainingResourceAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), PickedTextFileAttachmentModule (upval), UseRefResult29 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult5 (copy), UseChatSessionTelemetryGranularityModuleResult (copy), AttachmentTelemetryModule (upval), loadComposerTextFile (copy)
		local Copy = table.clone(UseRefResult25.current)
		local RemainingResourceAttachmentsModule = GetRemainingResourceAttachmentsModule(Copy)
		local List = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		for i, file in Files do
			if RemainingResourceAttachmentsModule < i then
				file:Destroy()
			else
				local Loading = PickedTextFileAttachmentModule.createLoading(file:GetName())
				UseRefResult29.current[Loading.resource.uri] = file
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
		UseRefResult25.current = Copy
		UseStateResult2_10(Copy)
		UseResult5(nil)
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local UseChatSessionTelemetryGranularityModuleResultResult = UseChatSessionTelemetryGranularityModuleResult()
			
			for _, value in T do
				AttachmentTelemetryModule.get().logResourceAdded(UseChatSessionTelemetryGranularityModuleResultResult, value.attachment, p3, value.file)
			end
		end
		for _, value1 in List do
			task.spawn(loadComposerTextFile, value1, UseRefResult29.current[value1])
		end
	end
	
	local UseResult25 = if FFlagBuildChatAttachTextFilesModule then ReactModule.useCallback(addComposerPickedTextFiles, {}) else nil
	
	local function removeComposerResourceAttachmentAtIndex(Index)
		-- upvalues: UseRefResult25 (copy), FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseStateResult2_10 (copy), UseResult5 (copy)
		local Copy = table.clone(UseRefResult25.current)
		table.remove(Copy, Index)
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Copy)
		end
		UseRefResult25.current = Copy
		UseStateResult2_10(Copy)
		UseResult5(nil)
	end
	
	local function clearComposerResourceAttachments()
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), cancelRemovedTextFileLoads (copy), UseRefResult25 (copy), UseStateResult2_10 (copy), UseResult5 (copy)
		local Current = {}
		
		if FFlagBuildChatAttachTextFilesModule then
			cancelRemovedTextFileLoads(Current)
		end
		UseRefResult25.current = Current
		UseStateResult2_10(Current)
		UseResult5(nil)
	end
	
	local UseRefResult30 = ReactModule.useRef(commitComposerResourceAttachments)
	UseRefResult30.current = commitComposerResourceAttachments
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult26 (copy), p1 (copy), UseRefResult30 (copy)
		local Current = UseRefResult26.current
		
		if Current.universeId ~= p1.universeId or Current.placeId ~= p1.placeId then
			UseRefResult30.current({})
		end
		UseRefResult26.current = { universeId = p1.universeId, placeId = p1.placeId }
	end, { p1.universeId, p1.placeId })
	local UseRefResult31 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef({}) else nil
	local UseRefResult32 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef(UseMemoResult) else nil
	
	if FFlagBuildChatAttachPhotosModule then
		UseRefResult32.current = UseMemoResult
	end
	if FFlagBuildChatAttachPhotosModule then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult31 (copy)
			return function()
				-- upvalues: UseRefResult31 (upval)
				for _, value in UseRefResult31.current do
					value.cancel()
				end
				table.clear(UseRefResult31.current)
			end
		end, {})
	end
	local function cancelRemovedPickedImageUploads(Current)
		-- upvalues: UseRefResult31 (copy)
		local Current1 = UseRefResult31.current
		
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
		-- upvalues: FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseRefResult24 (copy), UseStateResult2_9 (copy)
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Current)
		end
		UseRefResult24.current = Current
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
		-- upvalues: UseRefResult24 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy)
		local Current = UseRefResult24.current
		local Copy = table.clone(Current)
		
		for i, value in Current do
			if value.capture == Capture then
				Copy[i] = Callback(value)
				
				if FFlagBuildChatAttachPhotosModule then
					cancelRemovedPickedImageUploads(Copy)
				end
				UseRefResult24.current = Copy
				UseStateResult2_9(Copy)
				
				return Copy
			end
		end
		return Current
	end
	
	local function updateComposerPickedImage(Id, Callback)
		-- upvalues: UseRefResult24 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy)
		local Copy = table.clone(UseRefResult24.current)
		
		for i, value in Copy do
			if value.id == Id then
				Copy[i] = Callback(value)
				
				if FFlagBuildChatAttachPhotosModule then
					cancelRemovedPickedImageUploads(Copy)
				end
				UseRefResult24.current = Copy
				UseStateResult2_9(Copy)
				break
			end
		end
	end
	
	local function reportPickedImageUpload(Error1, Durations)
		-- upvalues: UseRefResult32 (copy), ReportPickedImageUploadFinishedModule (upval)
		local Current = UseRefResult32.current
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
		-- upvalues: UseRefResult23 (copy), UseRefResult22 (copy), updateComposerImage (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult5 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), UploadCaptureAsyncModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), FormatResult1 (copy)
		UseRefResult23.current += 1
		local Current = UseRefResult23.current
		UseRefResult22.current[Capture] = Current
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
					-- upvalues: UseRefResult22 (upval), Capture (copy), Current (copy), updateComposerImage (upval), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (upval), ClockTime (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult5 (upval)
					if UseRefResult22.current[Capture] ~= Current then return end
					UseRefResult22.current[Capture] = nil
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
							UseResult5(nil)
						end
					end
				end):catch(function(Err)
					-- upvalues: UseRefResult22 (upval), Capture (copy), Current (copy), FFlagBuildChatAttachmentTelemetryModule (upval), updateComposerImage (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (upval), ClockTime (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult5 (upval), FormatResult1 (upval)
					if UseRefResult22.current[Capture] ~= Current then return end
					UseRefResult22.current[Capture] = nil
					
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
						UseResult5(FormatResult1)
					end
				end)
				
				return
			end
		end
		UseResult5(nil)
	end
	
	local function setComposerImages(p4, p5)
		-- upvalues: UseRefResult24 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), ChatConstantsModule (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseRefResult22 (copy), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy), UseResult5 (copy), UseChatSessionTelemetryGranularityModuleResult (copy), AttachmentTelemetryModule (upval), beginComposerImageUpload (copy)
		local Current = UseRefResult24.current
		local Current1 = {}
		local Captures = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		local Tbl = nil
		local v12 = nil
		local v13 = nil
		for i = 1, math.min(#p4, ChatConstantsModule.MAX_IMAGE_ATTACHMENTS) do
			local v14 = p4[i]
			Tbl = v14
			
			if FFlagBuildChatCaptureUploadConsistencyModule then
				if v14.capture ~= nil then
					v12 = nil
					
					for _, value in Current do
						if value.capture == v14.capture then
							v12 = value
							break
						end
					end
					if v12 ~= nil then
						Tbl = v12
					elseif v14.uri == nil and v14.uploadStatus ~= nil then
						continue
					end
				end
			elseif v14.capture ~= nil and v14.uri == nil and v14.uploadStatus == nil then
				for _, value1 in Current do
					if value1.capture == v14.capture then
						Tbl = value1
						break
					end
				end
			end
			if FFlagBuildChatAttachPhotosModule and v14.id ~= nil then
				v13 = nil
				
				for _, value2 in Current do
					if value2.id == v14.id then
						v13 = value2
						break
					end
				end
				if v13 ~= nil then
					Tbl = v13
				elseif v14.uri == nil then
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
				UseRefResult22.current[value3.capture] = nil
			end
		end
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Current1)
		end
		UseRefResult24.current = Current1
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
		UseResult5(nil)
	end
	
	local UseRefResult33 = ReactModule.useRef(setComposerImages)
	UseRefResult33.current = setComposerImages
	
	local function addComposerPickedImages(List, p6)
		-- upvalues: GetPhotoAttachmentFlowModule (upval), UseRefResult24 (copy), GetRemainingImageAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), PickedImageAttachmentModule (upval), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_9 (copy), UseChatSessionTelemetryGranularityModuleResult (copy), AttachmentTelemetryModule (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult5 (copy), UseRefResult31 (copy), StartPickedImageUploadModule (upval), onPickedImageUploadUpdate (copy)
		local PhotoAttachmentFlowModule = GetPhotoAttachmentFlowModule()
		
		if PhotoAttachmentFlowModule == nil then
			for _, value in List do
				value:Destroy()
			end
			error("addComposerPickedImages needs a photo attachment flow")
		end
		local Copy = table.clone(UseRefResult24.current)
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
		UseRefResult24.current = Copy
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
					UseRefResult31.current[Id] = StartPickedImageUploadModule(value3.file, PhotoAttachmentFlowModule, function(p7)
						-- upvalues: onPickedImageUploadUpdate (upval), Id (copy)
						onPickedImageUploadUpdate(Id, p7)
					end)
					
					if FFlagBuildChatAttachmentTelemetryModule then
						AttachmentTelemetryModule.get().watchPickedImageUpload(Id, UseRefResult31.current[Id].getStep)
					end
				end
				return
			end
		end
		UseResult5(nil)
	end
	
	local UseResult26 = if FFlagBuildChatAttachPhotosModule then ReactModule.useCallback(addComposerPickedImages, {}) else nil
	
	do
		local function retryComposerPickedImage(Id, CurrentEntry)
			-- upvalues: UseRefResult31 (copy), PickedImageAttachmentModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), GetAttachmentEventParametersModule (upval), updateComposerPickedImage (copy)
			local CurrentEntry1 = UseRefResult31.current[Id]
			
			if CurrentEntry1 == nil or not PickedImageAttachmentModule.canRetry(CurrentEntry) then return end
			if FFlagBuildChatAttachmentTelemetryModule then
				AttachmentTelemetryModule.get().logRetryClick(UseChatSessionTelemetryGranularityModuleResult(), GetAttachmentEventParametersModule.forImage(CurrentEntry))
			end
			updateComposerPickedImage(Id, PickedImageAttachmentModule.retry)
			CurrentEntry1.retry()
		end
	
		local function retryComposerImage(p7)
			-- upvalues: UseRefResult24 (copy), FFlagBuildChatAttachPhotosModule (upval), retryComposerPickedImage (copy), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), UseChatSessionTelemetryGranularityModuleResult (copy), GetAttachmentEventParametersModule (upval), beginComposerImageUpload (copy)
			local CurrentEntry = UseRefResult24.current[p7]
			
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
	
		local HasPendingResourceAttachment = if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasPendingResourceAttachment(UseStateResult14) else false
		for _, value2 in UseStateResult13 do
			if value2.uri == nil or value2.uploadStatus == "uploading" or value2.uploadStatus == "failed" then
				HasPendingResourceAttachment = true
				break
			end
		end
		local LoadError = nil
		local v15 = nil
	
		if FFlagBuildChatAttachTextFilesModule then
			for _, value in UseStateResult14 do
				if value.type == "resource" and value.loadError ~= nil then
					LoadError = value.loadError
				end
			end
		end
		if FFlagBuildChatAttachPhotosModule then
			for _, value1 in UseStateResult13 do
				if value1.loadError ~= nil then
					LoadError = value1.loadError
					v15 = FIntBuildChatPhotoMaxFileBytesModule
				elseif FFlagBuildChatCaptureUploadConsistencyModule and value1.capture ~= nil and value1.uploadStatus == "failed" then
					LoadError = "UploadFailed"
				end
			end
		end
		local UseAttachmentLoadErrorTextModuleResult = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseAttachmentLoadErrorTextModule(LoadError, v15) else nil
		local UseResult27 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult8 (copy), UseRefResult7 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult6 (copy), UseRefResult13 (copy), UseResult19 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult5 (copy)
			return function(p7, p8)
				-- upvalues: UseRefResult8 (upval), Current (copy), UseRefResult7 (upval), UseMemoResult (upval), SessionId (upval), UseRefResult6 (upval), UseRefResult13 (upval), UseResult19 (upval), CreatorAgentChatModule1 (upval), UseContextResult (upval), UseResult5 (upval)
				if UseRefResult8.current == Current then
					local Current1 = UseRefResult7.current
					local SessionId1 = SessionId
					
					if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
						local HasNextEntry = false
						local Current2 = UseRefResult6.current
						
						if Current2 ~= nil then
							HasNextEntry = next(Current2.getLocalToolActions(false).onAnswerSelectedByToolCallId) ~= nil
						end
						if p7 ~= nil and UseRefResult13.current == "" and not HasNextEntry then
							UseResult19(p7)
						end
						UseResult5((UseContextResult:Format((CreatorAgentChatModule1.getToolResultFailureComposerError(p8)))))
						
						return
					end
				end
			end
		end, {
			UseMemoResult,
			SessionId,
			UseResult19,
			UseResult5,
			UseContextResult
		})
		local FundingFailure = nil
		local OnPromptFailure = p1.onPromptFailure
	
		if FFlagBuildExperienceModelPickerModule then
			local UseStateResult15, UseStateResult2_11 = ReactModule.useState(nil)
			FundingFailure = if UseStateResult15 == nil or UseStateResult15.owner ~= UseMemoResult then nil else UseStateResult15
			OnPromptFailure = ReactModule.useCallback(function(OutOfCredits, Reason)
				-- upvalues: CreatorAgentChatModule (upval), UseStateResult2_11 (copy), UseMemoResult (copy), p1 (copy)
				if OutOfCredits == CreatorAgentChatModule.ErrorCodes.OutOfCredits then
					UseStateResult2_11(function(p7)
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
		local UseResult28 = ReactModule.useCallback(function(Current, p7, p8, p9, p10, Current1)
			-- upvalues: UseRefResult8 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseRefResult18 (copy), UseResult17 (copy), FFlagBuildExperienceModelPickerModule (upval), v1 (ref), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult3 (copy), UseRefResult11 (copy), UseStateResult2_3 (copy), OnPromptFailure (ref), UseResult7 (copy), UseRefResult33 (copy), UseRefResult30 (copy), v4 (ref), UseResult19 (copy), UseResult16 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult5 (copy), UseChatScrollModuleResult (copy), p1 (copy), SessionId (ref), UseSignalStateResult (ref), UseStateResult2 (copy)
			if UseRefResult8.current == Current then
				if FFlagBuildExperienceModelPickerModule and v1 ~= nil and not v1.current then
					GetBuildCreatorCreditRefreshStoreModule(false).settled()
					
					if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule and p7 ~= nil and p8 ~= nil then
						UseResult17(p8, Current1)
					end
					return
				else
					UseResult3(nil)
					UseRefResult11.current = nil
					UseStateResult2_3(nil)
					
					if FFlagBuildExperienceModelPickerModule then
						GetBuildCreatorCreditRefreshStoreModule(false).settled()
					end
					if p7 == nil then
						if Current1.placeId ~= nil then
							UseResult7(Current1.placeId, "Completed")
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
								-- upvalues: Current1 (copy), UseRefResult8 (upval), Current (copy)
								Current1.refreshSession(function(): boolean
									-- upvalues: UseRefResult8 (upval), Current (upval)
									return UseRefResult8.current ~= Current
								end)
							end)
						end
						return
					else
						if OnPromptFailure ~= nil then
							OnPromptFailure(p7.errorCode, p7.outOfCreditsReason)
						end
						if Current1.placeId ~= nil then
							UseResult7(Current1.placeId, "Idle")
						end
						if p9 ~= nil then
							UseRefResult33.current(p9)
						end
						if p10 ~= nil then
							UseRefResult30.current(p10)
						end
						local Current2 = if FFlagBuildExperiencePromptQueueModule and v4 ~= nil and p7.queueConflictReason == "queue_nonempty" and p8 ~= nil then v4.current else nil
						
						if p8 ~= nil then
							UseResult19(p8)
							
							if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then
								UseResult16(p8)
							end
							if Current2 == nil then
								UseResult5((UseContextResult:Format((CreatorAgentChatModule1.getPromptFailureComposerError(p7)))))
							end
						end
						if Current2 ~= nil then
							task.defer(function()
								-- upvalues: Current2 (copy)
								Current2()
							end)
						end
						task.spawn(function()
							-- upvalues: Current1 (copy), UseRefResult8 (upval), Current (copy)
							Current1.refreshSession(function(): boolean
								-- upvalues: UseRefResult8 (upval), Current (upval)
								return UseRefResult8.current ~= Current
							end)
						end)
						
						return
					end
				end
			elseif BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule and p7 ~= nil and p8 ~= nil and UseRefResult18.current ~= Current1.getCasSessionId() then
				UseResult17(p8, Current1)
			end
		end, {
			v1, p1.createUniverseOnFirstPrompt, OnPromptFailure, p1.onProjectResolved,
			SessionId, UseResult7, UseStateResult2, UseSignalStateResult,
			UseChatScrollModuleResult, UseResult19, UseResult5, UseResult3,
			UseStateResult2_3, UseContextResult, UseResult16, UseResult17, v4
		})
		local UseRefResult34 = ReactModule.useRef(NoHydrateHistoryWhen)
		ReactModule.useEffect(function()
			-- upvalues: NoHydrateHistoryWhen (copy), UseRefResult34 (copy), IsIsLibraryChat (copy), HasUseStateResult (copy), UseStateResult10 (copy), UseChatScrollModuleResult (copy)
			local NoCurrent: boolean = NoHydrateHistoryWhen and not UseRefResult34.current
			UseRefResult34.current = NoHydrateHistoryWhen
			
			if IsIsLibraryChat then return end
			if not NoHydrateHistoryWhen then return end
			if NoCurrent or HasUseStateResult or UseStateResult10 ~= nil then
				UseChatScrollModuleResult.scrollToBottomUnconditionally()
				task.defer(UseChatScrollModuleResult.scrollToBottomUnconditionally)
				task.delay(0.15, UseChatScrollModuleResult.scrollToBottomUnconditionally)
				
				return
			end
		end, {
			NoHydrateHistoryWhen, IsIsLibraryChat, HasUseStateResult, UseStateResult10,
			#Messages, UseChatScrollModuleResult
		})
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult6 (copy), UseRefResult7 (copy), UseMemoResult (copy), SessionId (ref), UseStateResult8 (copy), UseRefResult8 (copy), UseRefResult11 (copy), PlaceId (ref), UseResult7 (copy), CreatorAgentChatModule1 (upval), UseResult28 (copy), UseResult27 (copy), UseResult (copy), UseResult3 (copy), UseChatScrollModuleResult (copy), UseMemoResult4 (copy), FFlagBuildExperienceOpenTurnResumeModule (upval), UseStateResult10 (copy), CreatorAgentChatStore (copy), HasUseStateResult (copy)
			if UseRefResult6.current ~= nil then
				local Current = UseRefResult7.current
				local SessionId1 = SessionId
				
				if Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1)) then return end
			end
			if UseStateResult8 ~= nil then return end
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
				-- upvalues: UseRefResult8 (upval), UseRefResult11 (upval), PlaceId (upval), UseResult7 (upval), CreatorAgentChatModule1 (upval), UseMemoResult (upval), UseResult28 (upval), UseResult27 (upval), UseResult (upval), UseResult3 (upval), UseChatScrollModuleResult (upval)
				UseRefResult8.current += 1
				local Current1 = UseRefResult8.current
				UseRefResult11.current = Current
				
				if PlaceId ~= nil then
					UseResult7(PlaceId, "Loading")
				end
				local ResumedAssistantTurn = CreatorAgentChatModule1.createResumedAssistantTurn(UseMemoResult, ActiveTurnHandle, function(p7)
					-- upvalues: UseResult28 (upval), Current1 (copy), UseMemoResult (upval)
					UseResult28(Current1, p7, nil, nil, nil, UseMemoResult)
				end, if Current == nil then nil else Current - 1, UseResult27(Current1), UseResult)
				UseResult3(ResumedAssistantTurn, UseMemoResult)
				ResumedAssistantTurn.start()
				UseChatScrollModuleResult.scrollToBottomUnconditionally()
			end
			
			local ActiveTurnState = if UseMemoResult4.activeTurnItemIndex == nil then nil else UseMemoResult4.activeTurnState
			local ActiveTurnStartSequenceId = UseMemoResult4.activeTurnStartSequenceId
			local ActiveTurnSequenceIds = UseMemoResult4.activeTurnSequenceIds
			
			if FFlagBuildExperienceOpenTurnResumeModule and ActiveTurnState == nil then
				ActiveTurnState = UseMemoResult4.openTurnState
				ActiveTurnStartSequenceId = UseMemoResult4.openTurnStartSequenceId
				ActiveTurnSequenceIds = UseMemoResult4.openTurnSequenceIds
			end
			if ActiveTurnState == nil or ActiveTurnState.isDone then
				UseRefResult11.current = nil
				local ActiveTurnHandle = CreatorAgentChatStore.getActiveTurnHandle(Text)
				local StateResult = if ActiveTurnHandle == nil then nil else ActiveTurnHandle.state(false)
				local NoIsDone: boolean = ActiveTurnHandle ~= nil and (StateResult ~= nil and not StateResult.isDone)
				
				if not HasUseStateResult and not NoIsDone then return end
				if NoIsDone then
					attachResumedTurn(ActiveTurnHandle, nil)
				end
				return
			else
				local Current = ActiveTurnStartSequenceId
				
				if UseRefResult11.current == Current and UseStateResult10 ~= nil then return end
				local ResumeTurnFromHistoryResult = CreatorAgentChatStore.resumeTurnFromHistory(Text, ActiveTurnState, ActiveTurnSequenceIds)
				
				if ResumeTurnFromHistoryResult ~= nil then
					attachResumedTurn(ResumeTurnFromHistoryResult, Current)
				end
			end
		end, {
			UseMemoResult4, UseMemoResult, SessionId, CreatorAgentChatStore,
			HasUseStateResult, UseStateResult10, PlaceId, UseResult7, UseResult28,
			UseChatScrollModuleResult, UseResult3, UseStateResult8, UseResult27, UseResult
		})
	
		if FFlagBuildExperienceResumeAfterStopModule then
			ReactModule.useEffect(function()
				-- upvalues: UseStateResult8 (copy), CancelledTurnResumeModule (upval), UseMemoResult4 (copy), UseStateResult2_5 (copy)
				if UseStateResult8 ~= nil and CancelledTurnResumeModule.isCancelConfirmed(UseStateResult8, UseMemoResult4) then
					UseStateResult2_5(nil)
				end
			end, { UseMemoResult4, UseStateResult8 })
		end
		local UseResult33 = ReactModule.useCallback(function(Current1, PromptText, p7, Images, ResourceAttachments, Current2, AfterSequenceId, p8, Callback2, Callback1: () -> (), Callback4, Attempt, Callback5, p9, Selection)
			-- upvalues: FFlagSendTemplateContextWithPromptModule (upval), UseRefResult1 (copy), UseStateResult2_3 (copy), UseResult4 (ref), BuildAppStorageKeyEngineFeature (upval), UseResult18 (copy), SessionId (ref), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult21 (ref), FFlagBuildExperienceLibrary (upval), FFlagBuildExperiencePromptQueueModule (upval), FFlagBuildExperienceModelPickerModule (upval), Current (ref), CreatorAgentChatModule1 (upval), UseRefResult6 (copy), UseRefResult8 (copy), UseResult3 (copy), UseRefResult11 (copy), UseResult7 (copy), UseResult28 (copy), UseResult27 (copy), UseResult (copy), FFlagBuildChatPromptAttachmentTelemetryModule (upval), UseChatScrollModuleResult (copy), UseRefResult9 (ref), Callback3 (ref), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v5 (ref), IsEnabled (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), FFlagBuildExperienceChatOpenIdModule (upval), LocalizationStringsModule (upval), GetBuildCreatorCreditRefreshStoreModule (upval), OnPromptFailure (ref), SendBuildExperienceEventModule (upval), GetPromptStartParametersModule (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), UseResult6 (copy), UseContextResult (copy)
			if FFlagSendTemplateContextWithPromptModule and Selection ~= nil then
				UseRefResult1.current = {
					session = Current1,
					promptText = PromptText,
					selection = Selection
				}
			end
			local function startAdmitted(p10)
				-- upvalues: UseStateResult2_3 (upval), PromptText (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), UseResult4 (upval), BuildAppStorageKeyEngineFeature (upval), p8 (copy), UseResult18 (upval), Current1 (copy), SessionId (upval), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult21 (upval), Current2 (copy), Callback2 (copy), FFlagBuildExperienceLibrary (upval), Callback4 (copy), FFlagBuildExperiencePromptQueueModule (upval), p9 (copy), FFlagBuildExperienceModelPickerModule (upval), Attempt (ref), Current (upval), CreatorAgentChatModule1 (upval), p7 (copy), UseRefResult6 (upval), UseRefResult8 (upval), UseResult3 (upval), UseRefResult11 (upval), UseResult7 (upval), Callback1 (copy), UseResult28 (upval), UseResult27 (upval), UseResult (upval), Selection (copy), FFlagBuildChatPromptAttachmentTelemetryModule (upval), UseChatScrollModuleResult (upval)
				UseStateResult2_3({
					text = PromptText,
					images = Images,
					resourceAttachments = ResourceAttachments,
					afterSequenceId = AfterSequenceId
				})
				local UseResult1: (any) -> () = if BuildAppStorageKeyEngineFeature and p8 ~= nil then function(p11)
					-- upvalues: UseResult1 (copy), UseResult18 (upval), p8 (upval), Current1 (upval), SessionId (upval)
					if UseResult1 ~= nil then
						UseResult1(p11)
					end
					UseResult18(p8, Current1.getCasSessionId() or SessionId)
				end else UseResult4
				
				if FFlagBuildExperienceRestoreStoppedPromptModule and UseRefResult21 ~= nil then
					local UseRefResult = UseRefResult21
					
					UseResult1 = function(p11)
						-- upvalues: UseRefResult (copy), Current2 (upval), UseResult1 (copy)
						UseRefResult.current = Current2
						
						if UseResult1 ~= nil then
							UseResult1(p11)
						end
					end
				end
				if Callback2 ~= nil then
					UseResult1 = function(p11)
						-- upvalues: UseResult1 (copy), Callback2 (upval), Current1 (upval)
						if UseResult1 ~= nil then
							UseResult1(p11)
						end
						Callback2(Current1.getCasSessionId())
					end
				end
				local v16: () -> () = if FFlagBuildExperienceLibrary and Callback4 ~= nil then function()
					-- upvalues: BuildAppStorageKeyEngineFeature (upval), p8 (upval), UseResult18 (upval), Current1 (upval), SessionId (upval), Callback4 (upval)
					if BuildAppStorageKeyEngineFeature and p8 ~= nil then
						UseResult18(p8, Current1.getCasSessionId() or SessionId)
					end
					Callback4(Current1.getCasSessionId())
				end else nil
				
				if FFlagBuildExperiencePromptQueueModule and p9 ~= nil and p9.onReceived ~= nil then
					local OnReceivedFunction = p9.onReceived
					
					UseResult1 = function(p11)
						-- upvalues: UseResult1 (copy), OnReceivedFunction (copy)
						if UseResult1 ~= nil then
							UseResult1(p11)
						end
						OnReceivedFunction(p11)
					end
				end
				if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
					local Attempt1 = Attempt
					local Callback3 = UseResult1
					
					if Callback3 ~= nil then
						UseResult1 = function(p11)
							-- upvalues: Attempt1 (copy), Callback3 (copy)
							if Attempt1.isCurrent() then
								Callback3(p11)
							end
						end
					end
					local Callback = v16
					
					if Callback ~= nil then
						v16 = function()
							-- upvalues: Attempt1 (copy), Callback (copy)
							if Attempt1.isCurrent() then
								Callback()
							end
						end
					end
				end
				local Config = if FFlagBuildExperiencePromptQueueModule and p9 ~= nil then {
					onCompleted = p9.onCompleted,
					queueClaimId = if FFlagBuildExperiencePromptQueueModule then p9.queueClaimId else nil
				} else nil
				
				if FFlagBuildExperiencePromptQueueModule and Current then
					local Config1 = Config or {}
					Config1.queueMarker = true
					Config = Config1
				end
				local LiveAssistantTurn = nil
				LiveAssistantTurn = CreatorAgentChatModule1.createLiveAssistantTurn(Current1, p7, function(p11)
					-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Attempt (upval), UseRefResult6 (upval), LiveAssistantTurn (ref), UseRefResult8 (upval), Current2 (upval), UseResult3 (upval), UseRefResult11 (upval), UseStateResult2_3 (upval), Current1 (upval), UseResult7 (upval), Callback1 (upval), UseResult28 (upval), p8 (upval), FFlagBuildExperiencePromptQueueModule (upval), Images (upval), ResourceAttachments (upval)
					if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
						local IsCurrent = Attempt.isCurrent()
						Attempt.release()
						
						if not IsCurrent then
							if UseRefResult6.current == LiveAssistantTurn and UseRefResult8.current == Current2 then
								UseResult3(nil)
								UseRefResult11.current = nil
								UseStateResult2_3(nil)
								
								if Current1.placeId ~= nil then
									UseResult7(Current1.placeId, "Idle")
								end
							end
							if Callback1 ~= nil then
								Callback1()
							end
							return
						end
					end
					UseResult28(Current2, p11, p8, if FFlagBuildExperiencePromptQueueModule and p8 == nil then nil else Images, if FFlagBuildExperiencePromptQueueModule and p8 == nil then nil else ResourceAttachments, Current1)
					
					if Callback1 ~= nil then
						Callback1()
					end
				end, UseResult27(Current2), UseResult, UseResult1, v16, if FFlagBuildExperienceModelPickerModule then p10 else nil, if FFlagBuildExperienceModelPickerModule and p10 ~= nil then p10.sessionId else nil, if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then function(): boolean
					-- upvalues: Attempt (upval)
					return not Attempt.isCurrent()
				end else nil, Selection, Config, if FFlagBuildChatPromptAttachmentTelemetryModule then {
					images = Images,
					resourceAttachments = ResourceAttachments
				} else nil)
				
				if Current1.placeId ~= nil then
					UseResult7(Current1.placeId, "Loading")
				end
				UseResult3(LiveAssistantTurn, Current1)
				UseChatScrollModuleResult.scrollToBottomAfterSend()
				LiveAssistantTurn.start()
			end
			
			if not FFlagBuildExperienceModelPickerModule then
				startAdmitted(nil)
				
				return
			end
			local UseRefResult = UseRefResult9
			local Callback: (any) -> () = Callback3
			Attempt = Attempt or BeginBuildModelSendModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, CreatorCreditModule.getCreatorCreditStore(false), CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(Current1.getCasSessionId()) or v5), if IsEnabled and v5 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(Current1.getCasSessionId()) or v5, false) else nil)
			
			if Attempt ~= nil then
				local Attempt1 = Attempt
				local Current3 = {
					started = false,
					attempt = Attempt1,
					onTerminal = Callback1,
					restoreDraft = Callback5
				}
				UseRefResult.current = Current3
				Callback(true)
				local ClockTime = os.clock()
				local ChatOpenIdForUniverse = if FFlagBuildExperiencePaywallBlockTelemetryModule and FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(Current1.universeId) else nil
				task.spawn(function()
					-- upvalues: Attempt1 (copy), Current1 (copy), UseRefResult8 (upval), Current2 (copy), UseRefResult (copy), Current3 (copy), Callback (copy), UseStateResult2_3 (upval), LocalizationStringsModule (upval), CreatorAgentChatModule1 (upval), GetBuildCreatorCreditRefreshStoreModule (upval), OnPromptFailure (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), Images (copy), ResourceAttachments (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), ClockTime (copy), Callback5 (copy), UseResult6 (upval), UseContextResult (upval), Callback1 (copy), startAdmitted (copy)
					local Success, Result, Result3 = pcall(Attempt1.prepare, Current1)
					local Inverted: boolean = not Attempt1.isCurrent() or UseRefResult8.current ~= Current2
					
					if not Inverted and Success and Result ~= nil then
						Callback(false)
						Current3.started = true
						startAdmitted(Result)
						
						return
					end
					Attempt1.release()
					
					if UseRefResult.current == Current3 then
						UseRefResult.current = nil
						Callback(false)
						UseStateResult2_3(nil)
					end
					if Inverted then
						if UseRefResult8.current == Current2 and Callback5 ~= nil then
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
							if OnPromptFailure ~= nil then
								OnPromptFailure(Result3.errorCode, Result3.reason)
							end
						end
						if FFlagBuildExperiencePaywallBlockTelemetryModule then
							local config = {
								universeId = Current1.universeId,
								placeId = Current1.placeId,
								conversationId = Current1.getCasSessionId(),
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
						UseResult6(UseContextResult:Format(CHATDEFAULTFAILURE))
					end
					if Callback1 ~= nil then
						Callback1(if Inverted or not Success or Result3 == nil or Result3.kind ~= "denied" then nil else "denied")
					end
				end)
				
				return
			elseif Callback1 ~= nil then
				Callback1()
			end
		end, {
			UseBuildModelSessionModuleResult, v5, UseRefResult9, UseMemoResult1,
			Callback3, UseResult6, UseContextResult, OnPromptFailure, UseResult28,
			UseResult7, UseChatScrollModuleResult, UseResult3, UseStateResult2_3,
			UseResult27, UseResult, UseResult4, UseResult18, SessionId,
			if FFlagSendTemplateContextWithPromptModule then UseRefResult1 else nil
		})
		local UseRefResult35 = ReactModule.useRef(UseMemoResult4.latestSequenceId)
		UseRefResult35.current = UseMemoResult4.latestSequenceId
		local UseAgentRollbackRequestModuleResult = UseAgentRollbackRequestModule({
			universeId = UniverseId,
			placeId = PlaceId,
			session = UseMemoResult,
			activeTurnHandleRef = UseRefResult6,
			startRollbackTurn = ReactModule.useCallback(function(p7, Callback1, Callback: () -> ())
				-- upvalues: UseMemoResult (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult9 (ref), UseChatScrollModuleResult (copy), UseRefResult8 (copy), UseStateResult2_5 (copy), BuildAgentRollbackPromptModule (upval), UseResult33 (copy), UseRefResult35 (copy)
				if UseMemoResult == nil then
					Callback()
					
					return
				end
				if FFlagBuildExperienceModelPickerModule then
					local Current = UseRefResult9.current
					
					if Current ~= nil and not Current.started and Current.attempt.isCurrent() then
						Callback()
						
						return
					end
				end
				UseChatScrollModuleResult.captureStickToBottomForSend()
				UseRefResult8.current += 1
				local Current = UseRefResult8.current
				UseStateResult2_5(nil)
				local AgentRollbackPromptModule = BuildAgentRollbackPromptModule(p7.versionNumber, p7.noteTitle, p7.noteDescription)
				UseResult33(UseMemoResult, AgentRollbackPromptModule, AgentRollbackPromptModule, nil, nil, Current, UseRefResult35.current, nil, function()
					-- upvalues: UseChatScrollModuleResult (upval), Callback1 (copy)
					UseChatScrollModuleResult.scrollToBottomUnconditionally()
					Callback1()
				end, Callback)
			end, {
				UseMemoResult,
				UseRefResult9,
				UseChatScrollModuleResult,
				UseStateResult2_5,
				UseResult33
			})
		})
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseStateResult9 (copy), UseRefResult7 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult8 (copy), UseRefResult11 (copy), UseAgentRollbackRequestModuleResult (copy), UseResult7 (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult9 (ref), UseResult3 (copy), UseStateResult2_3 (copy), UseStateResult2_5 (copy)
			if UseStateResult9 ~= nil then
				local Current = UseRefResult7.current
				local SessionId1 = SessionId
				
				if Current == nil or Current.session ~= UseMemoResult or SessionId1 ~= nil and SessionId1 ~= "" and (Current.sessionId ~= SessionId1 and (Current.sessionId ~= nil or Current.session.getCasSessionId() ~= SessionId1)) then
					local Current1 = UseRefResult7.current
					UseRefResult8.current += 1
					UseRefResult11.current = nil
					
					if UseAgentRollbackRequestModuleResult.stopRequestBeforeReceipt(UseStateResult9) then
						if Current1 ~= nil and Current1.session.placeId ~= nil then
							UseResult7(Current1.session.placeId, "Idle")
						end
					else
						UseStateResult9.detach()
						
						if FFlagBuildExperienceModelPickerModule then
							local UseRefResult = UseRefResult9
							local Current2 = UseRefResult.current
							
							if Current2 ~= nil and Current2.started then
								Current2.attempt.unlockSelection()
								UseRefResult.current = nil
							end
						end
					end
					UseResult3(nil, nil)
					UseStateResult2_3(nil)
					UseStateResult2_5(nil)
					
					return
				end
			end
		end, {
			UseMemoResult, SessionId, UseStateResult9, UseResult3,
			UseAgentRollbackRequestModuleResult, UseResult7, UseRefResult9
		})
		local UseResult34 = ReactModule.useCallback(function(Text, p7, Images, ResourceAttachments, Current, AfterSequenceId, p8, p9, p10)
			-- upvalues: UseStateResult2_3 (copy), FFlagBuildExperienceModelPickerModule (upval), p1 (copy), GetBuildModelSelectionStoreModule (upval), v3 (ref), UseMemoResult1 (ref), UseBuildModelSessionModuleResult (ref), FFlagBuildExperienceChatOpenIdModule (upval), CreatorAgentChatModule (upval), UniverseCreateModule (upval), GetDefaultTemplatePlaceIdModule (upval), Debug (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), UseRefResult8 (copy), UniverseConfigurationModule (upval), UseSignalStateResult (ref), UseStateResult2 (copy), CreatorAgentChatStore (copy), SessionId (ref), IsEnabled (upval), v5 (ref), v6 (ref), UseResult33 (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), UseResult3 (copy), UseResult19 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult16 (copy), UseRefResult33 (copy), UseRefResult30 (copy), Callback3 (ref), UseResult5 (copy), FormatResult (copy)
			UseStateResult2_3({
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
				-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UniverseId (ref), Debug (upval), ClockTime (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Config (ref), Entry (copy), UseRefResult8 (upval), Current (copy), UniverseConfigurationModule (upval), UseMemoResult (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p8 (copy), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v5 (upval), v6 (upval), UseResult33 (upval), Text (copy), p7 (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), p9 (copy), p10 (copy)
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
				if if FFlagBuildExperienceModelPickerModule then not (Entry ~= nil and Entry.getSelection(false) ~= nil) else UseRefResult8.current ~= Current then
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
						-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Entry (upval), UseMemoResult (upval), UseRefResult8 (upval), Current (upval), Result (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p8 (upval), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v5 (upval), v6 (upval), UseResult33 (upval), Text (upval), p7 (upval), Images (upval), ResourceAttachments (upval), AfterSequenceId (upval), p9 (upval), p10 (upval)
						if if FFlagBuildExperienceModelPickerModule then not (Entry ~= nil and Entry.getSelection(false) ~= nil) or (UseMemoResult == nil or not UseMemoResult.mounted) else UseRefResult8.current ~= Current then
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
						
						if IsEnabled and (FFlagBuildExperienceModelPickerModule and CreatorAgentChatModule.experimentOverride.has(v5) or v6 ~= nil and v6.current) then
							SessionForProject.setPendingExperimentKey(v5)
						end
						UseResult33(SessionForProject, Text, p7, Images, ResourceAttachments, Current, AfterSequenceId, Text, nil, nil, nil, p8, p9, nil, p10)
						
						return nil
					end)
				end
			end):catch(function(Err)
				-- upvalues: Debug (upval), ClockTime (copy), UseRefResult8 (upval), Current (copy), p8 (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Config (ref), FFlagBuildExperienceChatOpenIdModule (upval), ChatOpenIdForUniverse (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), Images (copy), ResourceAttachments (copy), UseResult3 (upval), UseStateResult2_3 (upval), UseResult19 (upval), Text (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult16 (upval), UseRefResult33 (upval), UseRefResult30 (upval), Callback3 (upval), UseResult5 (upval), FormatResult (upval)
				Debug.log("warn", "build_experience create_or_configure_universe failed", {
					durationMs = math.floor((os.clock() - ClockTime) * 1000 + 0.5),
					error = Err
				})
				
				if UseRefResult8.current ~= Current or p8 ~= nil and not p8.isCurrent() then return end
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
				UseResult3(nil)
				UseStateResult2_3(nil)
				UseResult19(Text)
				
				if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then
					UseResult16(Text)
				end
				if Images ~= nil then
					UseRefResult33.current(Images)
				end
				if ResourceAttachments ~= nil then
					UseRefResult30.current(ResourceAttachments)
				end
				if p8 ~= nil then
					p8.release()
					Callback3(false)
				end
				UseResult5(FormatResult)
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
			UseMemoResult1, UseBuildModelSessionModuleResult, v3, Callback3, SessionId,
			CreatorAgentChatStore, p1.onProjectResolved, p1.modelSelectionDraftId,
			UseResult3, UseResult19, UseResult5, UseStateResult2, UseSignalStateResult,
			UseStateResult2_3, UseResult33, FormatResult, v5, v6, UseResult16
		})
		local UseResult35 = ReactModule.useCallback(function(p7): boolean
			-- upvalues: NoSendMessageWhen (copy), UseMemoResult1 (ref), UseRefResult13 (copy), UseRefResult24 (copy), UseRefResult25 (copy), FFlagBuildChatAttachTextFilesModule (upval), ChatTypesModule (upval), FFlagBuildChatPasteAsAttachmentModule (upval), PastedTextAttachmentModule (upval), UseResult19 (copy), UseRefResult7 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult6 (copy), HasUseStateResult (copy), IsIsLibraryChat (copy), UseRefResult27 (copy), UseChatScrollModuleResult (copy), p1 (copy), UniverseId (ref), PlaceId (ref), AgentRollbackRequestStoreModule (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult16 (copy), UseRefResult33 (copy), UseRefResult30 (copy), FFlagBuildExperienceModelPickerModule (upval), UseResult5 (copy), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v5 (ref), IsEnabled (upval), UseRefResult9 (ref), Callback3 (ref), UseRefResult8 (copy), UseStateResult2_5 (copy), UseResult15 (copy), FFlagSendTemplateContextWithPromptModule (upval), UseRefResult1 (copy), Messages (copy), UseResult11 (copy), UseResult34 (copy), UseMemoResult4 (copy), UseResult33 (copy), FFlagBuildExperienceLibrary (upval), buildPromptBlocks (upval), Callback4 (ref)
			if not NoSendMessageWhen then
				return false
			end
			if UseMemoResult1 ~= nil and UseMemoResult1.pending then
				return false
			end
			local Replaced = string.gsub(UseRefResult13.current, "^%s*(.-)%s*$", "%1")
			local Current = UseRefResult24.current
			local Current1 = UseRefResult25.current
			
			if Replaced == "" and #Current == 0 and not (if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(Current1) else FFlagBuildChatPasteAsAttachmentModule and PastedTextAttachmentModule.hasPastedText(Current1)) then
				UseResult19("")
				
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
			local Current2 = UseRefResult7.current
			local SessionId1 = SessionId
			local NoSessionId: boolean = Current2 ~= nil and Current2.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current2.sessionId == SessionId1 or Current2.sessionId == nil and Current2.session.getCasSessionId() == SessionId1))
			local Current3 = if NoSessionId then UseRefResult6.current else nil
			
			if HasUseStateResult or IsIsLibraryChat and Current3 ~= nil then
				if #Current > 0 or #Current1 > 0 then
					return false
				end
				if Current3 == nil or not Current3.trySubmitComposerText(Replaced) then
					return false
				end
				UseResult19("")
				
				if UseRefResult27.current then
					UseRefResult27.current.releaseFocus()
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
					-- upvalues: UseRefResult13 (upval), UseRefResult24 (upval), UseRefResult25 (upval), UseResult19 (upval), Replaced (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult16 (upval), UseRefResult33 (upval), Current (copy), UseRefResult30 (upval), Current1 (copy)
					if p8 and (UseRefResult13.current ~= "" or #UseRefResult24.current > 0 or #UseRefResult25.current > 0) then return end
					UseResult19(Replaced)
					
					if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then
						UseResult16(Replaced)
					end
					UseRefResult33.current(Current)
					UseRefResult30.current(Current1)
				end
				
				local Attempt = nil
				
				if FFlagBuildExperienceModelPickerModule then
					UseResult5(nil)
					Attempt = BeginBuildModelSendModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, CreatorCreditModule.getCreatorCreditStore(false), CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v5), if IsEnabled and v5 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v5, false) else nil)
					
					if Attempt == nil then
						return false
					end
					UseRefResult9.current = {
						started = false,
						attempt = Attempt,
						restoreDraft = restoreDraft
					}
					Callback3(true)
				end
				UseChatScrollModuleResult.captureStickToBottomForSend()
				UseRefResult8.current += 1
				local Current4 = UseRefResult8.current
				UseStateResult2_5(nil)
				
				if BuildAppStorageKeyEngineFeature then
					UseResult15(if FFlagBuildExperiencePromptQueueModule then "" else Replaced)
				end
				local SnapshotResult = nil
				
				if FFlagSendTemplateContextWithPromptModule and p1.ftuxChipSelection ~= nil then
					SnapshotResult = p1.ftuxChipSelection.snapshot(Replaced)
					local Current5 = UseRefResult1.current
					
					if SnapshotResult == nil and (Current5 ~= nil and Current5.session == UseMemoResult and #Messages == 0) then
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
				UseResult11("")
				UseRefResult33.current({})
				UseRefResult30.current({})
				
				if UseRefResult27.current then
					UseRefResult27.current.releaseFocus()
				end
				local function startPrompt(Replaced1, p8)
					-- upvalues: NoUniverseId (copy), UseResult34 (upval), Replaced (copy), Current1 (copy), Current4 (copy), UseMemoResult4 (upval), Attempt (ref), FFlagBuildExperienceModelPickerModule (upval), restoreDraft (copy), SnapshotResult (ref), UseResult33 (upval), UseMemoResult (upval), FFlagBuildExperienceLibrary (upval), p7 (copy)
					if NoUniverseId then
						UseResult34(Replaced, Replaced1, p8, Current1, Current4, UseMemoResult4.latestSequenceId, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil, SnapshotResult)
						
						return
					else
						UseResult33(UseMemoResult, Replaced, Replaced1, p8, Current1, Current4, UseMemoResult4.latestSequenceId, Replaced, nil, nil, if FFlagBuildExperienceLibrary then p7 else nil, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil, nil, SnapshotResult)
					end
				end
				
				if #Current == 0 and #Current1 == 0 then
					startPrompt(Replaced, nil)
					
					return true
				else
					local PromptBlocks, PromptBlocks2 = buildPromptBlocks(Replaced, Current, Current1)
					Callback4(PromptBlocks2)
					startPrompt(PromptBlocks, PromptBlocks2)
					
					return true
				end
			end
		end, {
			NoSendMessageWhen, UseMemoResult1, UseBuildModelSessionModuleResult, v5,
			UseRefResult9, Callback3, UseResult5, UseMemoResult, SessionId, UniverseId,
			PlaceId, HasUseStateResult, IsIsLibraryChat, UseChatScrollModuleResult,
			UseResult19, UseResult11, UseResult15, UseResult16, UseResult34, UseResult33,
			p1.createUniverseOnFirstPrompt, p1.ftuxChipSelection,
			if FFlagSendTemplateContextWithPromptModule then UseRefResult1 else nil,
			if FFlagSendTemplateContextWithPromptModule then Messages else nil,
			UseStateResult2_5, UseMemoResult4, AgentRollbackRequestStoreModule
		})
		local HasUseStateResult1 = UseStateResult10 ~= nil or (UseSignalStateResult7 or FFlagBuildExperienceModelPickerModule and v8)
		local UseRefResult36 = if FFlagBuildExperiencePromptQueueModule then ReactModule.useRef(nil) else config1
		local UseMemoResult7 = nil
	
		if Current then
			local UseResult29 = ReactModule.useCallback(function(Callback)
				-- upvalues: UseMemoResult (copy)
				if UseMemoResult ~= nil then
					task.spawn(function()
						-- upvalues: UseMemoResult (copy), Callback (copy)
						local RefreshSessionResult = UseMemoResult.refreshSession(function(): boolean
							return false
						end)
						
						if Callback ~= nil then
							Callback(RefreshSessionResult)
						end
					end)
					
					return
				end
			end, { UseMemoResult })
			
			local function getQueuedSendBlocker(): string?
				-- upvalues: NoSendMessageWhen (copy), UseMemoResult (copy), UseMemoResult1 (ref), HasUseStateResult (copy), UseRefResult6 (copy), UseRefResult7 (copy), SessionId (ref), PlaceId (ref), AgentRollbackRequestStoreModule (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult9 (ref)
				if not NoSendMessageWhen then
					return "read_only"
				end
				if UseMemoResult == nil then
					return "no_session"
				end
				if UseMemoResult1 ~= nil and UseMemoResult1.pending then
					return "project_creation"
				end
				if HasUseStateResult then
					return "busy"
				end
				if UseRefResult6.current ~= nil then
					local Current = UseRefResult7.current
					local SessionId1 = SessionId
					
					if Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1)) then
						return "busy"
					end
				end
				if PlaceId ~= nil and AgentRollbackRequestStoreModule.getIsPendingForPlaceId(PlaceId)(false) then
					return "rollback"
				end
				if FFlagBuildExperienceModelPickerModule then
					local Current = UseRefResult9.current
					
					if Current ~= nil and not Current.started and Current.attempt.isCurrent() then
						return "model_preparing"
					end
				end
				return nil
			end
			
			local UseResult30 = ReactModule.useCallback(function(p8)
				-- upvalues: getQueuedSendBlocker (copy), buildPromptBlocks (upval), Callback4 (ref), UseMemoResult (copy), FFlagBuildExperienceModelPickerModule (upval), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v5 (ref), IsEnabled (upval), UseRefResult9 (ref), Callback3 (ref), UseChatScrollModuleResult (copy), UseRefResult8 (copy), UseStateResult2_5 (copy), UseResult33 (copy), UseMemoResult4 (copy), FFlagBuildExperiencePromptQueueModule (upval), config (upval)
				local QueuedSendBlocker = getQueuedSendBlocker()
				
				if QueuedSendBlocker ~= nil then
					return false, QueuedSendBlocker
				end
				local Text = p8.text
				local List = {}
				
				if p8.images ~= nil then
					for _, image in p8.images do
						table.insert(List, {
							uploadStatus = "uploaded",
							capture = image.capture,
							uri = image.uri,
							previewContent = image.previewContent,
							aspectRatio = image.aspectRatio
						})
					end
				end
				local ResourceAttachments = p8.resourceAttachments or {}
				local Text1 = Text
				local v16 = nil
				local v17 = nil
				
				if #List > 0 or #ResourceAttachments > 0 then
					Text1, v554 = buildPromptBlocks(Text, List, ResourceAttachments)
					Callback4(v16)
					v17 = ResourceAttachments
				end
				local Attempt = nil
				
				if FFlagBuildExperienceModelPickerModule then
					Attempt = BeginBuildModelSendModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, CreatorCreditModule.getCreatorCreditStore(false), CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(UseMemoResult.getCasSessionId()) or v5), if IsEnabled and v5 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(UseMemoResult.getCasSessionId()) or v5, false) else nil)
					
					if Attempt == nil then
						return false, "model_unavailable"
					end
					UseRefResult9.current = { started = false, attempt = Attempt }
					Callback3(true)
				end
				UseChatScrollModuleResult.captureStickToBottomForSend()
				UseRefResult8.current += 1
				local Current = UseRefResult8.current
				UseStateResult2_5(nil)
				local Flag = false
				
				local function _(p9, p10)
					-- upvalues: Flag (ref), p8 (copy)
					if not Flag then
						Flag = true
						p8.onFinished(p9, p10)
						
						return
					end
				end
				
				UseResult33(UseMemoResult, Text, Text1, v16, v17, Current, UseMemoResult4.latestSequenceId, nil, nil, function(p9)
					-- upvalues: Flag (ref), p8 (copy)
					local Denied: string = if p9 == "denied" then "denied" else "not_started"
					
					if not Flag then
						Flag = true
						p8.onFinished(nil, Denied)
						
						return
					end
				end, nil, Attempt, nil, {
					onReceived = p8.onReceived,
					queueClaimId = if p8.queueClaim == nil then nil else p8.queueClaim.claimId,
					onCompleted = function(p9, p10)
						-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), p8 (copy), config (upval), Flag (ref)
						local Ambiguous = if p10 ~= nil then if FFlagBuildExperiencePromptQueueModule and p8.queueClaim ~= nil then if p10.setupStage == nil then if p10.queueConflictReason == nil then if p10.errorCode == nil or config[p10.errorCode] ~= true then "ambiguous" else `rpc_{p10.errorCode}` else `conflict_{p10.queueConflictReason}` else p10.setupStage else p10.setupStage or ((if p10.isContentPolicy then "content_policy" else nil) or ((if p10.errorCode == nil then nil else `rpc_{p10.errorCode}`) or "prompt_failed")) else nil
						
						if not Flag then
							Flag = true
							p8.onFinished(p9, Ambiguous)
							
							return
						end
					end
				})
				
				return true, nil
			end, {
				NoSendMessageWhen, UseMemoResult, SessionId, UseMemoResult1, HasUseStateResult,
				PlaceId, AgentRollbackRequestStoreModule, UseBuildModelSessionModuleResult,
				UseRefResult9, Callback3, v5, UseChatScrollModuleResult, UseStateResult2_5,
				UseResult33, UseMemoResult4
			})
			local UseResult31 = ReactModule.useCallback(function()
				-- upvalues: UseRefResult36 (ref)
				local CurrentFunction: () -> () = UseRefResult36.current
				
				if CurrentFunction ~= nil then
					CurrentFunction()
				end
			end, {})
			UseMemoResult7 = ReactModule.useMemo(function()
				-- upvalues: CasSessionId (copy), UseResult30 (copy), HasPendingLocalToolResponseModule1 (copy), HasUseStateResult1 (copy), UseResult31 (copy), UseResult29 (copy)
				return {
					casSessionId = CasSessionId,
					send = UseResult30,
					isAwaitingUser = HasPendingLocalToolResponseModule1,
					canStop = HasUseStateResult1,
					stop = UseResult31,
					refreshHistory = UseResult29
				}
			end, {
				UseResult29, CasSessionId, UseResult30, HasPendingLocalToolResponseModule1,
				HasUseStateResult1, UseResult31, NoSendMessageWhen, HasUseStateResult,
				UseMemoResult1
			})
		end
		local UseResult32 = ReactModule.useCallback(function()
			-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UseRefResult9 (ref), Callback3 (ref), UseRefResult8 (copy), UseStateResult2_3 (copy), UseRefResult7 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult6 (copy), UseAgentRollbackRequestModuleResult (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult3 (copy), UseRefResult11 (copy), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult21 (ref), UseStateResult6 (copy), UseRefResult13 (copy), UseMemoResult4 (copy), UseResult19 (copy), UseRefResult24 (copy), UseRefResult33 (copy), UseRefResult25 (copy), UseRefResult30 (copy), UseStateResult2_5 (copy), FFlagBuildExperienceResumeAfterStopModule (upval), FFlagBuildExperienceOpenTurnResumeModule (upval), PlaceId (ref), UseResult7 (copy)
			if FFlagBuildExperienceModelPickerModule then
				local UseRefResult = UseRefResult9
				local Current = UseRefResult.current
				
				if Current ~= nil and not Current.started then
					Current.attempt.release()
					UseRefResult.current = nil
					Callback3(false)
					
					if not Current.started then
						UseRefResult8.current += 1
						UseStateResult2_3(nil)
						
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
			local Current1 = UseRefResult7.current
			local SessionId1 = SessionId
			local NoSessionId: boolean = Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1))
			local Current2 = if NoSessionId then UseRefResult6.current else nil
			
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
				local Current = UseRefResult8.current
				UseRefResult8.current += 1
				
				if FFlagBuildExperiencePromptFailureTelemetry and Current2.reportUserStop ~= nil then
					Current2.reportUserStop()
				end
				local HasPromptGoneOut = FFlagBuildExperiencePromptQueueModule and (Current2.hasPromptGoneOut ~= nil and Current2.hasPromptGoneOut())
				
				if not UseAgentRollbackRequestModuleResult.stopRequestBeforeReceipt(Current2) then
					Current2.stop()
				end
				UseResult3(nil)
				UseRefResult11.current = nil
				
				if FFlagBuildExperienceRestoreStoppedPromptModule and not HasPromptGoneOut and UseRefResult21 ~= nil and UseRefResult21.current ~= Current and UseStateResult6 ~= nil and UseRefResult13.current == "" and UseMemoResult4.isAwaitingUserMessageEcho then
					UseResult19(UseStateResult6.text)
					
					if UseStateResult6.images ~= nil and #UseRefResult24.current == 0 then
						UseRefResult33.current(UseStateResult6.images)
					end
					if UseStateResult6.resourceAttachments ~= nil and #UseRefResult25.current == 0 then
						UseRefResult30.current(UseStateResult6.resourceAttachments)
					end
				end
				UseStateResult2_3(nil)
				UseStateResult2_5({
					session = UseMemoResult,
					sessionId = UseMemoResult.getCasSessionId(),
					startSequenceId = if FFlagBuildExperienceResumeAfterStopModule or FFlagBuildExperienceOpenTurnResumeModule then UseMemoResult4.activeTurnStartSequenceId or UseMemoResult4.openTurnStartSequenceId else UseMemoResult4.activeTurnStartSequenceId,
					baselineSequenceId = if FFlagBuildExperienceResumeAfterStopModule then UseMemoResult4.latestSequenceId else nil
				})
				
				if PlaceId ~= nil then
					UseResult7(PlaceId, "Idle")
				end
			end
		end, {
			UseRefResult9, Callback3, UseMemoResult, SessionId, PlaceId, UseResult7,
			UseResult3, UseStateResult2_3, UseStateResult2_5, UseMemoResult4,
			UseAgentRollbackRequestModuleResult,
			if FFlagBuildExperienceRestoreStoppedPromptModule then UseStateResult6 else nil,
			if FFlagBuildExperienceRestoreStoppedPromptModule then UseResult19 else nil
		})
	
		if FFlagBuildExperiencePromptQueueModule then
			UseRefResult36.current = UseResult32
		end
		local NoAutoFocusComposer = p1.autoFocusComposer == nil or p1.autoFocusComposer
		local NoAutoFocusComposer1 = if p1.focusComposerWhen == nil then NoAutoFocusComposer else p1.focusComposerWhen
		ReactModule.useEffect(function()
			-- upvalues: NoAutoFocusComposer (copy), NoAutoFocusComposer1 (copy), UseRefResult27 (copy)
			if NoAutoFocusComposer and NoAutoFocusComposer1 then
				local Flag = false
				
				local function v571()
					-- upvalues: Flag (ref)
					return Flag
				end
				
				local v16 = 8
				
				local function tryFocus()
					-- upvalues: v571 (copy), UseRefResult27 (copy), v16 (ref), tryFocus (copy)
					if v571() then return end
					local Current = UseRefResult27.current
					
					if Current then
						Current.focus()
						
						return
					end
					v16 -= 1
					
					if v16 > 0 then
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
		local UseResult21 = ReactModule.useCallback(function(p8)
			-- upvalues: PlaceId (ref), UseRefResult (copy), LaunchPlaytestWithLoadingStateModule (upval)
			if PlaceId == nil then return end
			local v16 = if game.GameId == 0 then function()
				-- upvalues: UseRefResult (upval)
				UseRefResult.current = true
			end else nil
			
			if LaunchPlaytestWithLoadingStateModule(PlaceId, p8, true, v16) and v16 ~= nil then
				UseRefResult.current = false
			end
		end, { PlaceId, UseRefResult })
		local UseMemoResult5 = ReactModule.useMemo(function()
			-- upvalues: UseSignalStateResult4 (copy), UseResult5 (copy)
			local OnAnswerSelectedByToolCallId = {}
			
			for i, value in UseSignalStateResult4.onAnswerSelectedByToolCallId do
				OnAnswerSelectedByToolCallId[i] = function(p8, p9, p10)
					-- upvalues: UseResult5 (upval), value (copy)
					UseResult5(nil)
					value(p8, p9, p10)
				end
			end
			local OnAnswerConfirmedByToolCallId = {}
			
			for i1, value1 in UseSignalStateResult4.onAnswerConfirmedByToolCallId do
				OnAnswerConfirmedByToolCallId[i1] = function()
					-- upvalues: UseResult5 (upval), value1 (copy)
					UseResult5(nil)
					value1()
				end
			end
			local OnAnswerBackByToolCallId = {}
			
			for i2, value2 in UseSignalStateResult4.onAnswerBackByToolCallId do
				OnAnswerBackByToolCallId[i2] = function()
					-- upvalues: UseResult5 (upval), value2 (copy)
					UseResult5(nil)
					value2()
				end
			end
			return {
				onAnswerSelectedByToolCallId = OnAnswerSelectedByToolCallId,
				onAnswerConfirmedByToolCallId = OnAnswerConfirmedByToolCallId,
				onAnswerBackByToolCallId = OnAnswerBackByToolCallId,
				onPlanAcceptedByToolCallId = UseSignalStateResult4.onPlanAcceptedByToolCallId,
				onDevProductApprovedByToolCallId = UseSignalStateResult4.onDevProductApprovedByToolCallId,
				onDevProductRejectedByToolCallId = UseSignalStateResult4.onDevProductRejectedByToolCallId
			}
		end, { UseSignalStateResult4, UseResult5 })
		local UseMemoResult6 = ReactModule.useMemo(function()
			-- upvalues: GetActiveAnswerFormModule (upval), ActiveTurnState (copy), UseSignalStateResult3 (copy), UseMemoResult5 (copy)
			return GetActiveAnswerFormModule(ActiveTurnState, UseSignalStateResult3, UseMemoResult5)
		end, { ActiveTurnState, UseSignalStateResult3, UseMemoResult5 })
		local UseResult22 = ReactModule.useCallback(function(p8, p9, p10)
			-- upvalues: UseRefResult6 (copy), UseRefResult7 (copy), UseMemoResult (copy), SessionId (ref), UseResult5 (copy)
			local Current = UseRefResult6.current
			
			if Current ~= nil then
				local Current1 = UseRefResult7.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					UseResult5(nil)
					
					return Current.trySubmitAnswerText(p8, p9, p10)
				end
			end
			return false
		end, { UseMemoResult, SessionId, UseResult5 })
		local Selection = nil
	
		if FFlagSendTemplateContextWithPromptModule then
			local Current2 = UseRefResult1.current
			
			if Current2 ~= nil and Current2.session == UseMemoResult and #Messages == 0 then
				Selection = Current2.selection
			end
		end
		return {
			currentSessionId = CasSessionId,
			internalTesting = InternalTesting,
			agentSpecVersion = PreviewHash,
			setAgentSpecVersion = UseResult2,
			messages = Messages,
			localToolActions = UseMemoResult5,
			ftuxRetrySelection = Selection,
			answerForm = UseMemoResult6,
			submitAnswerText = UseResult22,
			composerText = UseBindingResult,
			hasComposerText = HasComposerText,
			composerErrorText = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseStateResult11 or UseAttachmentLoadErrorTextModuleResult else UseStateResult11,
			fundingFailure = FundingFailure,
			setComposerText = UseResult19,
			setPrefilledComposerText = UseResult20,
			composerImages = UseStateResult13,
			setComposerImages = setComposerImages,
			retryComposerImage = retryComposerImage,
			composerResourceAttachments = UseStateResult14,
			findComposerResourceAttachmentIndexByUri = findComposerResourceAttachmentIndexByUri,
			addComposerResourceAttachment = if FFlagBuildChatPasteAsAttachmentModule then UseResult23 else addComposerResourceAttachment,
			addComposerPastedText = if FFlagBuildChatPasteAsAttachmentModule then UseResult24 else nil,
			addComposerPickedTextFiles = if FFlagBuildChatAttachTextFilesModule then UseResult25 else nil,
			addComposerPickedImages = if FFlagBuildChatAttachPhotosModule then UseResult26 else nil,
			removeComposerResourceAttachmentAtIndex = removeComposerResourceAttachmentAtIndex,
			clearComposerResourceAttachments = clearComposerResourceAttachments,
			hasPreparedModelSession = if FFlagBuildExperienceModelPickerModule then UseBuildModelSessionModuleResult ~= nil and UseBuildModelSessionModuleResult.hasObservedModels else nil,
			modelSessionModels = if FFlagBuildExperienceModelPickerModule and UseBuildModelSessionModuleResult ~= nil then UseBuildModelSessionModuleResult.models else nil,
			isComposerSendBlocked = HasPendingResourceAttachment or FFlagBuildExperienceModelPickerModule and (v2 or (v8 or (if UseBuildModelSessionModuleResult == nil or not UseBuildModelSessionModuleResult.isBusy then UseStateResult11 ~= nil and not UseStateResult12 else not HasUseStateResult or UseStateResult11 ~= nil and not UseStateResult12))),
			isAssistantResponding = HasUseStateResult,
			canStopAssistantResponse = HasUseStateResult1,
			canSendWhileResponding = HasPendingLocalToolResponseModule1,
			sendMessage = UseResult35,
			stopAssistantResponse = UseResult32,
			setScrollingFrame = UseChatScrollModuleResult.setScrollingFrame,
			anchorScrollToInstance = if FFlagBuildExperienceChatAccordionScrollAnchorModule then UseChatScrollModuleResult.anchorToInstance else nil,
			textBoxRef = UseRefResult27,
			clockBinding = UseClockResult,
			playtestPlaceId = PlaceId,
			launchPlaytest = if PlaceId == nil then nil else UseResult21,
			hasPublishedTurn = IncludesPublishTool,
			subagentTaskState = SubagentTaskState,
			isHistoryHydrationComplete = NoIsLoading,
			isHistoryLoading = NoNoIsLoading,
			isHistoryExhausted = NoHasNextHistoryPageToken,
			promptQueueSender = UseMemoResult7,
			serverQueueCapability = UseSignalStateResult2,
			setQueueRefusalHandler = if Current then UseResult1 else nil
		}
	end
end