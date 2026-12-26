-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 183.7ms ]]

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

local Set = {
	[CreatorAgentChatModule.ErrorCodes.OutOfCredits] = true,
	[CreatorAgentChatModule.ErrorCodes.InsufficientFunds] = true,
	[CreatorAgentChatModule.ErrorCodes.Forbidden] = true,
	[CreatorAgentChatModule.ErrorCodes.PayloadTooLarge] = true,
	[CreatorAgentChatModule.ErrorCodes.InvalidParams] = true
}
local Signal1 = SignalsModule.createSignal(nil)
local Config = { current = nil }

local function ignoreHasComposerText(_) end

local function ignoreSentImages(_) end

local function buildPromptBlocks(Text, Current, Current1)
	-- upvalues: FFlagBuildChatPromptAttachmentTelemetryModule (copy), FFlagBuildChatAttachPhotosModule (copy)
	local List = {}
	
	if Text ~= "" then
		table.insert(List, { type = "text", text = Text })
	end
	for _, Value in Current1 do
		if Value.type == "resource_link" then
			table.insert(List, {
				type = Value.type,
				uri = Value.uri,
				name = Value.name,
				mimeType = Value.mimeType
			})
		else
			table.insert(List, {
				type = Value.type,
				resource = {
					blob = nil,
					uri = Value.resource.uri,
					text = Value.resource.text,
					mimeType = Value.resource.mimeType
				}
			})
		end
	end
	local List1 = {}
	
	for _, Value in Current do
		local Uri = Value.uri
		table.insert(List, { type = "image", uri = Uri })
		table.insert(List1, {
			uploadStatus = "uploaded",
			capture = Value.capture,
			attachmentId = if FFlagBuildChatPromptAttachmentTelemetryModule then Value.id or Value.attachmentId else nil,
			uri = Uri,
			previewContent = if FFlagBuildChatAttachPhotosModule then Value.previewContent else nil,
			aspectRatio = if FFlagBuildChatAttachPhotosModule then Value.aspectRatio else nil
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

local function sessionOwnerMatches(Current, UseMemoResult, SessionId): boolean --[[ Line: 400 | Recovered 8 calls inlined by the compiler ]]
	return Current ~= nil and Current.session == UseMemoResult and (SessionId == nil or SessionId == "" or (Current.sessionId == SessionId or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId))
end

local function isEvolvingAdUpsellScope(Current, UniverseId, CasSessionId): boolean --[[ Line: 410 | Recovered 1 call inlined by the compiler ]]
	local NoSessionId: boolean = Current.sessionId == nil or (CasSessionId == nil or Current.sessionId == CasSessionId)
	
	return (Current.universeId == nil or (UniverseId == nil or Current.universeId == UniverseId)) and NoSessionId
end

local function getCompletedTurnSequenceId(p1) --[[ Line: 425 | Recovered 1 call inlined by the compiler ]]
	return if p1.kind == "assistant_turn" and p1.isDone and p1.isOptimisticallyCancelled ~= true and p1.turnState ~= nil then p1.endSequenceId or p1.startSequenceId else nil
end

local function getTurnId(p1) --[[ Line: 437 | Recovered 1 call inlined by the compiler ]]
	local TurnFeedbackIds = p1.turnFeedbackIds
	
	return if TurnFeedbackIds == nil or typeof(TurnFeedbackIds) == "function" then nil else TurnFeedbackIds.turnId
end

local function noteLiveAdUpsellTurns(Current, Messages)
	-- upvalues: getTurnId (copy)
	for _, Message in Messages do
		if Message.kind == "assistant_turn" and Message.startSequenceId ~= nil then
			local TurnId = getTurnId(Message)
			local IsLiveTurnId: boolean = TurnId ~= nil and Current.liveTurnIds[TurnId] == true
			local HistoryWatermarkSequenceId = Current.historyWatermarkSequenceId
			local IsHistoryWatermarkSequenceIdBelow: boolean = not Message.isDone and (HistoryWatermarkSequenceId ~= nil and HistoryWatermarkSequenceId < Message.startSequenceId)
			
			if IsLiveTurnId or IsHistoryWatermarkSequenceIdBelow then
				Current.liveTurnStartSequenceIds[Message.startSequenceId] = true
			end
		end
	end
end

local function trimMessage(Text: string): string
	return string.gsub(Text, "^%s*(.-)%s*$", "%1")
end

local function scheduleComposerAutoFocus(p1, p2)
	local Count = 8
	
	local function tryFocus()
		-- upvalues: p2 (copy), p1 (copy), Count (ref), tryFocus (copy)
		if p2() then return end
		local Current = p1.current
		
		if Current then
			Current.focus()
			
			return
		end
		Count -= 1
		
		if Count > 0 then
			task.delay(0, tryFocus)
		end
	end
	
	task.defer(tryFocus)
end

local function getResumeSessionKey(Current) --[[ Line: 485 | Recovered 1 call inlined by the compiler ]]
	local CasSessionId = Current.getCasSessionId()
	
	if typeof(CasSessionId) == "string" and CasSessionId ~= "" then
		return CasSessionId
	else
		local UniverseId = Current.universeId
		local PlaceId = Current.placeId
		
		return if UniverseId == nil or PlaceId == nil then nil else `{UniverseId}:{PlaceId}`
	end
end

local function getLiveAssistantMessage(p1, Enabled, UseMemoResult, p2, SetupErrorText) --[[ Line: 498 | Recovered 1 call inlined by the compiler ]]
	local Enabled1: boolean = Enabled == true and UseMemoResult == nil and p2 ~= nil
	
	return if p1 == nil and not Enabled1 then nil else { setupErrorText = SetupErrorText }
end

return function(p1)
	-- upvalues: FFlagBuildExperienceModelPickerModule (copy), ReactModule (copy), GetBuildCreatorCreditRefreshStoreModule (copy), LocalizationRoactContext (copy), LocalizationStringsModule (copy), SignalsReactModule (copy), LocalUserIdStore (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildExperienceLibrary (copy), FFlagSendTemplateContextWithPromptModule (copy), FFlagBuildAdUpsellModule (copy), CreatorAgentChatModule (copy), GetAgentRollbackRequestStoreModule (copy), UseBuildModelSessionModule (copy), Signal5 (copy), SignalsModule (copy), Signal1 (copy), noopSetAgentSpecVersion (copy), IsEnabled (copy), UseBuildInternalTestingModule (copy), ignoreSentImages (copy), FFlagBuildChatKeepSentImagePreviewsModule (copy), Signal2 (copy), Signal3 (copy), Signal4 (copy), ParseSessionStreamModule (copy), SessionPromptMessageFilterModule (copy), Signal (copy), FFlagBuildExperienceOpenTurnResumeModule (copy), HasPendingLocalToolResponseModule (copy), noteLiveAdUpsellTurns (copy), ignoreHasComposerText (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (copy), BuildAppStorageKeyEngineFeature (copy), FFlagBuildExperienceNewGameChatDraftModule (copy), FFlagBuildExperienceRestoreStoppedPromptModule (copy), ReactUtilsModule (copy), UseChatScrollModule (copy), GetPlaytestLoadingStoreModule (copy), MessageBusService (copy), GameMessageId (copy), BuildAppStorageModule (copy), FFlagBuildChatLimitAndroidComposerTextModule (copy), LimitComposerTextModule (copy), AppLifecycleObserverService (copy), GetNewGameChatDraftKeyModule (copy), FFlagBuildChatAttachTextFilesModule (copy), ChatTypesModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), UseChatSessionTelemetryGranularityModule (copy), AttachmentTelemetryModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), PastedTextAttachmentModule (copy), FFlagBuildChatPasteDetectedTelemetryModule (copy), GetPasteOutcomeModule (copy), FIntBuildChatPasteDetectedMinCharactersModule (copy), GetRemainingResourceAttachmentsModule (copy), ReadTextFileAsyncModule (copy), PickedTextFileAttachmentModule (copy), FFlagBuildChatAttachPhotosModule (copy), ReportPickedImageUploadFinishedModule (copy), PickedImageAttachmentModule (copy), FFlagBuildChatCaptureUploadConsistencyModule (copy), UploadCaptureAsyncModule (copy), ChatConstantsModule (copy), GetPhotoAttachmentFlowModule (copy), GetRemainingImageAttachmentsModule (copy), StartPickedImageUploadModule (copy), GetAttachmentEventParametersModule (copy), FIntBuildChatPhotoMaxFileBytesModule (copy), UseAttachmentLoadErrorTextModule (copy), CreatorAgentChatModule1 (copy), FFlagBuildExperienceResumeAfterStopModule (copy), CancelledTurnResumeModule (copy), FFlagBuildChatPromptAttachmentTelemetryModule (copy), BeginBuildModelSendModule (copy), CreatorCreditModule (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (copy), FFlagBuildExperienceChatOpenIdModule (copy), SendBuildExperienceEventModule (copy), GetPromptStartParametersModule (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), BuildAgentRollbackPromptModule (copy), UseAgentRollbackRequestModule (copy), GetBuildModelSelectionStoreModule (copy), UniverseCreateModule (copy), GetDefaultTemplatePlaceIdModule (copy), Debug (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), UniverseConfigurationModule (copy), RequestFailureKind (copy), buildPromptBlocks (copy), Config (copy), Set (copy), LaunchPlaytestWithLoadingStateModule (copy), GetActiveAnswerFormModule (copy), FFlagBuildExperienceChatAccordionScrollAnchorModule (copy), sessionOwnerMatches (copy), isEvolvingAdUpsellScope (copy), getCompletedTurnSequenceId (copy), getLiveAssistantMessage (copy), getResumeSessionKey (copy)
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
	UseStateResult = if FFlagBuildExperienceModelPickerModule and UseStateResult1 ~= nil and UseStateResult1.accountId ~= UseSignalStateResult then nil else UseStateResult1
	UseStateResult1 = ReactModule.useRef(true)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult1 (copy)
		return UseStateResult1.current
	end, { UseStateResult1 })
	local Current = if FFlagBuildExperiencePromptQueueModule then ReactModule.useRef(p1.enablesPromptQueue == true).current else false
	local PlaceId = p1.placeId
	local UniverseId = p1.universeId
	local SessionId = p1.sessionId
	
	if UseStateResult3 ~= nil then
		PlaceId = UseStateResult3.placeId
		UniverseId = UseStateResult3.universeId
		SessionId = UseStateResult3.sessionId
	end
	if (SessionId == nil or SessionId == "") and (UseStateResult ~= nil and UseStateResult.universeId == UniverseId and UseStateResult.placeId == PlaceId) then
		SessionId = UseStateResult.sessionId
	end
	local NoHydrateHistoryWhen = p1.hydrateHistoryWhen == nil or p1.hydrateHistoryWhen
	UseStateResult = p1.sendMessageWhen == nil or p1.sendMessageWhen
	local IsIsLibraryChat: boolean = FFlagBuildExperienceLibrary and p1.isLibraryChat == true
	local UseRefResult = if FFlagSendTemplateContextWithPromptModule then ReactModule.useRef(nil) else nil
	local Current1 = if FFlagBuildAdUpsellModule then ReactModule.useRef(p1.trackAdUpsellTurns == true).current else false
	local CreatorAgentChatStore = CreatorAgentChatModule.getCreatorAgentChatStore()
	local AgentRollbackRequestStoreModule = GetAgentRollbackRequestStoreModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UniverseId (ref), CreatorAgentChatStore (copy), PlaceId (ref), SessionId (ref)
		if UniverseId == nil then
			return nil
		else
			return CreatorAgentChatStore.getSessionForProject(UniverseId, PlaceId, SessionId)
		end
	end, {
		UniverseId,
		PlaceId,
		SessionId,
		CreatorAgentChatStore,
		UseSignalStateResult
	})
	
	if FFlagSendTemplateContextWithPromptModule then
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult (copy), UseMemoResult (copy)
			local Current = UseRefResult.current
			
			if Current ~= nil and Current.session ~= UseMemoResult then
				UseRefResult.current = nil
			end
		end, { UseMemoResult })
	end
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref)
		if UseMemoResult ~= nil and SessionId ~= nil and SessionId ~= "" then
			UseMemoResult.setCasSessionId(SessionId)
		end
	end, { UseMemoResult, SessionId })
	local UseMemoResult1 = nil
	local v1 = nil
	local Enabled = false
	local v2 = nil
	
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
		Enabled, v153 = ReactModule.useState(false)
		local UseMemoResult2 = UseMemoResult1
		local Callback3 = v2
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseMemoResult2 (copy), Callback3 (copy)
			UseMemoResult2.mounted = true
			Callback3(false)
			
			return function()
				-- upvalues: UseMemoResult2 (upval)
				UseMemoResult2.mounted = false
			end
		end, { UseMemoResult2, Callback3 })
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
	local v3 = nil
	local UseResult1 = nil
	
	if FFlagBuildExperiencePromptQueueModule then
		UseSignalStateResult2 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: UseMemoResult (copy), Signal1 (upval)
			return if UseMemoResult == nil then Signal1 else UseMemoResult.getQueueCapability
		end, { UseMemoResult })))
		local UseRefResult2 = ReactModule.useRef(nil)
		v3 = UseRefResult2
		UseResult1 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult2 (copy)
			UseRefResult2.current = Current
		end, {})
	end
	local PreviewHash = nil
	local UseResult2: (any) -> () = noopSetAgentSpecVersion
	local v4 = nil
	local v5 = nil
	local InternalTesting = nil
	
	if FFlagBuildExperienceModelPickerModule and IsEnabled then
		InternalTesting, v167 = UseBuildInternalTestingModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, UseMemoResult, p1.sessionId)
		PreviewHash = if InternalTesting == nil then nil else InternalTesting.previewHash
		
		UseResult2 = function(p2)
			-- upvalues: InternalTesting (ref)
			if InternalTesting ~= nil then
				InternalTesting.onSelect()
				InternalTesting.onSaveSpec(p2, InternalTesting.previewSpecName)
			end
		end
	elseif IsEnabled then
		local UseRefResult3 = ReactModule.useRef(nil)
		
		if UseRefResult3.current == nil then
			UseRefResult3.current = CreatorAgentChatModule.experimentOverride.createPendingKey()
		end
		local Current3 = UseRefResult3.current
		v4 = Current3
		UseRefResult3 = ReactModule.useRef(false)
		v5 = UseRefResult3
		local Key = CreatorAgentChatModule.experimentOverride.getKey(CasSessionId) or Current3
		PreviewHash = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: CreatorAgentChatModule (upval), Key (copy)
			return CreatorAgentChatModule.experimentOverride.getStateSignal(Key)
		end, { Key }))).specVersion
		UseResult2 = ReactModule.useCallback(function(p2)
			-- upvalues: UseMemoResult (copy), CreatorAgentChatModule (upval), Current3 (copy), UseRefResult3 (copy)
			local CasSessionId = if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()
			local Key = CreatorAgentChatModule.experimentOverride.getKey(CasSessionId)
			
			if Key == nil then
				Key = Current3
				UseRefResult3.current = true
				
				if UseMemoResult ~= nil then
					UseMemoResult.setPendingExperimentKey(Current3)
				end
			end
			CreatorAgentChatModule.experimentOverride.set(Key, p2)
		end, { UseMemoResult, Current3 })
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), UseRefResult3 (copy), Current3 (copy)
			if UseMemoResult ~= nil and UseRefResult3.current then
				UseMemoResult.setPendingExperimentKey(Current3)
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
	UseSignalStateResult1 = SessionId ~= nil and SessionId ~= ""
	local UseSignalStateResult1_1: boolean = UseSignalStateResult1 or UniverseId ~= nil and UniverseId ~= 0
	UseSignalStateResult1 = NoHydrateHistoryWhen and (UseMemoResult ~= nil and (UseSignalStateResult1_1 and not (UseMemoResult.hasLoadedHistory() and #Events > 0)))
	local Callback2 = nil
	local UseStateResult4
	UseStateResult4, Callback2 = ReactModule.useState(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UniverseId (ref), NoHydrateHistoryWhen (copy), UseSignalStateResult1 (copy)
		return {
			session = UseMemoResult,
			sessionId = SessionId,
			universeId = UniverseId,
			hydrateHistoryWhen = NoHydrateHistoryWhen,
			isLoading = UseSignalStateResult1
		}
	end)
	local IsHydrateHistoryWhenMatch: boolean = UseStateResult4 ~= nil and (UseStateResult4.session == UseMemoResult and (UseStateResult4.sessionId == SessionId and UseStateResult4.universeId == UniverseId) and UseStateResult4.hydrateHistoryWhen == NoHydrateHistoryWhen)
	local NoIsLoading: boolean = if IsHydrateHistoryWhenMatch then not UseStateResult4.isLoading else not UseSignalStateResult1
	IsHydrateHistoryWhenMatch = not NoIsLoading or UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local UseStateResult5, UseStateResult2_2 = ReactModule.useState(nil)
	local v6 = nil
	local Callback4 = nil
	local Callback9 = ignoreSentImages
	
	if FFlagBuildChatKeepSentImagePreviewsModule then
		v6, Callback4 = ReactModule.useState({})
		Callback9 = ReactModule.useCallback(function(List)
			-- upvalues: Callback4 (ref)
			local List1 = {}
			
			for _, Value in List do
				if Value.capture ~= nil or Value.previewContent ~= nil then
					table.insert(List1, Value)
				end
			end
			if #List1 > 0 then
				Callback4(function(Tbl)
					-- upvalues: List1 (copy)
					local Copy = table.clone(Tbl)
					
					for _, Value in List1 do
						Copy[Value.uri] = Value
					end
					return Copy
				end)
			end
		end, {})
	end
	local UseStateResult6, UseStateResult2_3 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_3 (copy)
		UseStateResult2_3(nil)
	end, { UseMemoResult, SessionId })
	local Callback5 = SessionId
	local SessionOwnerMatchesResult: boolean = sessionOwnerMatches(UseStateResult6, UseMemoResult, Callback5)
	UseStateResult4 = if SessionOwnerMatchesResult then UseStateResult6 else nil
	local UseStateResult7
	UseStateResult7, Callback5 = ReactModule.useState(nil)
	UseStateResult6 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef(0)
	local UseRefResult6 = nil
	local Enabled1 = false
	local Callback1 = nil
	
	if FFlagBuildExperienceModelPickerModule then
		UseRefResult6 = ReactModule.useRef(nil)
		Enabled1, Callback1 = ReactModule.useState(false)
		local UseRefResult7 = UseRefResult6
		local Callback = Callback1
		ReactModule.useLayoutEffect(function()
			-- upvalues: IsEnabled (upval), UseRefResult7 (copy), UseRefResult4 (copy), p1 (copy), Callback (copy), UseStateResult2_2 (copy)
			if IsEnabled and UseRefResult7.current ~= nil and not UseRefResult7.current.started and UseRefResult4.current ~= nil and p1.sessionId ~= nil and p1.sessionId ~= "" and UseRefResult4.current.sessionId ~= p1.sessionId then
				UseRefResult7.current.attempt.release()
				UseRefResult7.current = nil
			end
			if UseRefResult7.current == nil then
				Callback(false)
				UseStateResult2_2(nil)
			end
			return function()
				-- upvalues: UseRefResult7 (upval)
				local Current = UseRefResult7.current
				
				if Current ~= nil and (not Current.started or not Current.attempt.isCurrent()) then
					Current.attempt.release()
					UseRefResult7.current = nil
					
					if Current.onTerminal ~= nil then
						Current.onTerminal()
					end
				end
			end
		end, {
			if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry,
			p1.sessionId,
			Callback,
			UseStateResult2_2
		})
	end
	local UseRefResult8 = ReactModule.useRef(nil)
	local UseResult3 = ReactModule.useCallback(function(Current, Session)
		-- upvalues: UseStateResult6 (copy), UseRefResult4 (copy), Callback5 (copy)
		assert(Current == nil or Session ~= nil, "Active turns require an owning session")
		UseStateResult6.current = Current
		UseRefResult4.current = if Current == nil then nil else { session = Session, sessionId = Session.getCasSessionId() }
		Callback5(Current)
	end, { Callback5 })
	local Current4 = UseRefResult4.current
	local GetSetupErrorText = SessionId
	local SessionOwnerMatchesResult1: boolean = sessionOwnerMatches(Current4, UseMemoResult, GetSetupErrorText)
	local UseStateResult8 = if SessionOwnerMatchesResult1 then UseStateResult7 else nil
	Current4 = if UseStateResult8 == nil then Signal3 else UseStateResult8.getLocalToolActions
	GetSetupErrorText = if UseStateResult8 == nil then Signal4 else UseStateResult8.getSetupErrorText
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(if UseStateResult8 == nil then Signal2 else UseStateResult8.getOptimisticLocalTools)
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(Current4)
	Current4 = SignalsReactModule.useSignalState(GetSetupErrorText)
	local Current5 = if Current4 == nil then Current4 else UseContextResult:Format(Current4)
	GetSetupErrorText = ReactModule.useMemo(function()
		-- upvalues: UseStateResult8 (copy), p1 (copy), UseMemoResult (copy), UseStateResult5 (copy), Current5 (ref), getLiveAssistantMessage (upval)
		local SetupErrorText = Current5
		
		return getLiveAssistantMessage(UseStateResult8, p1.createUniverseOnFirstPrompt, UseMemoResult, UseStateResult5, SetupErrorText)
	end, {
		UseStateResult8,
		p1.createUniverseOnFirstPrompt,
		UseStateResult5,
		UseMemoResult,
		Current5
	})
	local UseMemoFunction = ReactModule.useMemo
	
	local function UseRef()
		-- upvalues: ParseSessionStreamModule (upval), Events (copy), UseMemoResult (copy), SessionId (ref), UniverseId (ref), PlaceId (ref), UseSignalStateResult3 (copy), UseStateResult5 (copy), SessionPromptMessageFilterModule (upval), GetSetupErrorText (copy), UseStateResult4 (copy), FFlagBuildChatKeepSentImagePreviewsModule (upval), v6 (ref)
		return ParseSessionStreamModule(Events, {
			sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
			universeId = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId,
			placeId = if UseMemoResult == nil then PlaceId else UseMemoResult.placeId,
			optimisticLocalTools = UseSignalStateResult3,
			pendingUserMessage = if UseStateResult5 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult5.text) then nil else UseStateResult5.text,
			pendingUserImages = if UseStateResult5 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult5.text) then nil else UseStateResult5.images,
			pendingUserResourceAttachments = if UseStateResult5 == nil or not SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult5.text) then nil else UseStateResult5.resourceAttachments,
			pendingUserMessageAfterSequenceId = if UseStateResult5 == nil then nil else UseStateResult5.afterSequenceId,
			liveAssistantMessage = GetSetupErrorText,
			optimisticCancelledStartSequenceId = if UseStateResult4 == nil then nil else UseStateResult4.startSequenceId,
			sentImagesByUri = if FFlagBuildChatKeepSentImagePreviewsModule then v6 else nil
		})
	end
	
	local SubagentTaskState = Events
	local IsHistoryExhausted = UseMemoResult
	local IncludesPublishTool = SessionId
	local CanSendWhileResponding = UniverseId
	local IsAssistantResponding = PlaceId
	local UseSignalStateResult5 = UseSignalStateResult3
	local ActiveTurnState = UseStateResult5
	local UseBindingResult = GetSetupErrorText
	local Callback6 = UseStateResult4
	local Messages = {
		SubagentTaskState, IsHistoryExhausted, IncludesPublishTool,
		CanSendWhileResponding, IsAssistantResponding, UseSignalStateResult5,
		ActiveTurnState, UseBindingResult, Callback6,
		if FFlagBuildChatKeepSentImagePreviewsModule then v6 else nil
	}
	Current4 = UseMemoFunction(UseRef, Messages)
	UseMemoFunction = nil
	
	if Current1 then
		UseRef = ReactModule.useRef
		SubagentTaskState = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId
		Messages = {
			isInitialized = false,
			lastProcessedSequenceId = nil,
			universeId = UniverseId,
			sessionId = SubagentTaskState,
			historyWatermarkSequenceId = Current4.latestSequenceId,
			liveTurnIds = {},
			liveTurnStartSequenceIds = {}
		}
		UseMemoFunction = UseRef(Messages)
	end
	UseRef = if UseMemoFunction == nil then nil else ReactModule.useCallback(function(p2)
		-- upvalues: UseMemoFunction (ref)
		if p2 ~= nil then
			UseMemoFunction.current.liveTurnIds[p2] = true
		end
	end, { UseMemoFunction })
	Messages = Current4.messages
	SubagentTaskState = UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	IsHistoryExhausted = UseMemoResult == nil or (not UseSignalStateResult1_1 or UseMemoResult.hasLoadedHistory())
	UseSignalStateResult1_1 = NoIsLoading and (IsHistoryExhausted and (UseMemoResult == nil or (#Messages > 0 or not SubagentTaskState)))
	IsHistoryExhausted = UseSignalStateResult1_1 and not SubagentTaskState
	SubagentTaskState = Current4.subagentTaskState
	IncludesPublishTool = Current4.includesPublishTool
	CanSendWhileResponding = Messages[#Messages]
	UseSignalStateResult5 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: PlaceId (ref), AgentRollbackRequestStoreModule (copy), Signal (upval)
		if PlaceId == nil then
			return Signal
		else
			return AgentRollbackRequestStoreModule.getIsPendingForPlaceId(PlaceId)
		end
	end, { PlaceId, AgentRollbackRequestStoreModule })))
	IsAssistantResponding = UseStateResult8 ~= nil or ((if CanSendWhileResponding == nil or CanSendWhileResponding.kind ~= "assistant_turn" then FFlagBuildExperienceOpenTurnResumeModule and Current4.hasOpenTurn else not CanSendWhileResponding.isDone or FFlagBuildExperienceOpenTurnResumeModule and Current4.hasOpenTurn) or UseSignalStateResult5)
	CanSendWhileResponding = IsAssistantResponding and (not UseSignalStateResult5 and HasPendingLocalToolResponseModule(UseSignalStateResult3))
	ActiveTurnState = Current4.activeTurnState
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult8 (copy), ActiveTurnState (copy)
		if UseStateResult8 ~= nil and ActiveTurnState ~= nil then
			UseStateResult8.syncFromTurnState(ActiveTurnState)
		end
	end, { UseStateResult8, ActiveTurnState })
	
	if Current1 then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseMemoFunction (ref), UseMemoResult (copy), UniverseId (ref), SessionId (ref), Current4 (copy), UseSignalStateResult1_1 (copy), noteLiveAdUpsellTurns (upval), Messages (copy), isEvolvingAdUpsellScope (upval), getCompletedTurnSequenceId (upval)
			local OnAssistantTurnCompletedFunction: (any) -> () = p1.onAssistantTurnCompleted
			local UseMemo = UseMemoFunction
			local UniverseId1 = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId or UniverseId
			local SessionId1 = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId
			local Current = UseMemo.current
			
			if isEvolvingAdUpsellScope(Current, UniverseId1, SessionId1) then
				Current.universeId = UniverseId1 or Current.universeId
				Current.sessionId = SessionId1 or Current.sessionId
			else
				Current = {
					isInitialized = false,
					lastProcessedSequenceId = nil,
					universeId = UniverseId1,
					sessionId = SessionId1,
					historyWatermarkSequenceId = Current4.latestSequenceId,
					liveTurnIds = {},
					liveTurnStartSequenceIds = {}
				}
				UseMemo.current = Current
			end
			if not UseSignalStateResult1_1 then
				Current.historyWatermarkSequenceId = Current.historyWatermarkSequenceId or Current4.latestSequenceId
				noteLiveAdUpsellTurns(Current, Messages)
				
				return
			end
			if not Current.isInitialized then
				Current.isInitialized = true
				noteLiveAdUpsellTurns(Current, Messages)
				local v7: number? = nil
				
				for LiveTurnStartSequenceId in Current.liveTurnStartSequenceIds do
					if v7 == nil or LiveTurnStartSequenceId < v7 then
						v7 = LiveTurnStartSequenceId
					end
				end
				if v7 == nil then
					Current.lastProcessedSequenceId = Current.historyWatermarkSequenceId or Current4.latestSequenceId
				else
					Current.lastProcessedSequenceId = v7 - 1
				end
				Current.liveTurnIds = {}
				Current.liveTurnStartSequenceIds = {}
			end
			if UniverseId1 == nil or UniverseId1 == 0 then return end
			local LastProcessedSequenceId = Current.lastProcessedSequenceId or -1
			
			for _, Message in Messages do
				local CompletedTurnSequenceId = getCompletedTurnSequenceId(Message)
				
				if not (CompletedTurnSequenceId == nil or CompletedTurnSequenceId <= LastProcessedSequenceId) then
					if OnAssistantTurnCompletedFunction ~= nil then
						OnAssistantTurnCompletedFunction({
							universeId = UniverseId1,
							sessionId = Message.sessionId or SessionId1,
							turnState = Message.turnState,
							latestSequenceId = CompletedTurnSequenceId
						})
					end
					Current.lastProcessedSequenceId = CompletedTurnSequenceId
					LastProcessedSequenceId = CompletedTurnSequenceId
				end
			end
		end, {
			p1.onAssistantTurnCompleted, UseMemoResult, UniverseId, SessionId,
			UseSignalStateResult1_1, Messages, Current4.latestSequenceId
		})
	end
	UseBindingResult, Callback6 = ReactModule.useBinding("")
	Current1 = false
	local Callback7 = ignoreHasComposerText
	
	if FFlagBuildExperiencePromptQueueModule then
		Current1, Callback7 = ReactModule.useState(false)
	end
	local UseStateResult9, UseStateResult2_4 = ReactModule.useState(nil)
	local UseStateResult10, UseStateResult2_5 = ReactModule.useState(false)
	local UseResult4 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_4 (copy), UseStateResult2_5 (copy)
		UseStateResult2_4(p2)
		UseStateResult2_5(false)
	end, {})
	local UseResult5 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_4 (copy), UseStateResult2_5 (copy)
		UseStateResult2_4(p2)
		UseStateResult2_5(true)
	end, {})
	local UseRefResult9 = ReactModule.useRef("")
	local v8 = nil
	
	if FFlagBuildExperienceInGameShellComposer then
		local UseRefResult10 = ReactModule.useRef(p1.onComposerTextChanged)
		UseRefResult10.current = p1.onComposerTextChanged
		v8 = UseRefResult10
	end
	local UseRefResult11 = ReactModule.useRef("")
	local UseRefResult12 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useRef(nil) else nil
	local UseRefResult13 = ReactModule.useRef(nil)
	local UseRefResult14 = ReactModule.useRef(CasSessionId)
	local UseRefResult15 = ReactModule.useRef(nil)
	UseRefResult14.current = CasSessionId
	local NoUniverseId: boolean = p1.createUniverseOnFirstPrompt == true and UniverseId == nil
	local IsCreateUniverseOnFirstPrompt = p1.createUniverseOnFirstPrompt == true
	local UseRefResult16 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useRef(IsCreateUniverseOnFirstPrompt) else { current = IsCreateUniverseOnFirstPrompt }
	UseRefResult16.current = IsCreateUniverseOnFirstPrompt
	local UseRefResult17 = if FFlagBuildExperienceRestoreStoppedPromptModule then ReactModule.useRef(nil) else nil
	local UseRefResult18 = ReactModule.useRef({})
	local UseRefResult19 = ReactModule.useRef(0)
	local UseStateResult11, UseStateResult2_6 = ReactModule.useState({})
	local UseRefResult20 = ReactModule.useRef({})
	local UseStateResult12, UseStateResult2_7 = ReactModule.useState({})
	local UseRefResult21 = ReactModule.useRef({})
	local UseRefResult22 = ReactModule.useRef({ universeId = p1.universeId, placeId = p1.placeId })
	local UseRefResult23 = ReactModule.useRef(nil)
	local UseClockResult = ReactUtilsModule.useClock()
	local UseChatScrollModuleResult = UseChatScrollModule(IsIsLibraryChat)
	local UseResult6 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: GetPlaytestLoadingStoreModule (upval)
		GetPlaytestLoadingStoreModule().setAgentStatusForPlaceId(p2, p3)
	end, {})
	local UseResult7 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseChatScrollModuleResult (copy), UseMemoResult (copy)
		local function v316()
			-- upvalues: Callback (copy)
			if Callback == nil then
				return false
			else
				return Callback()
			end
		end
		
		UseChatScrollModuleResult.captureDistanceFromBottom()
		
		if UseMemoResult ~= nil then
			UseMemoResult.requestOlderHistoryWhile(v316, function()
				-- upvalues: UseChatScrollModuleResult (upval)
				return UseChatScrollModuleResult.isNearTopRef.current
			end)
		end
	end, { UseMemoResult, UseChatScrollModuleResult })
	local UseResult8 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseMemoResult (copy), UseChatScrollModuleResult (copy), UseResult7 (copy)
		task.delay(0.1, function()
			-- upvalues: Callback (copy), UseMemoResult (upval), UseChatScrollModuleResult (upval), UseResult7 (upval)
			if Callback() then return end
			if UseMemoResult == nil then return end
			if UseMemoResult.getNextHistoryPageToken() == nil then return end
			if UseChatScrollModuleResult.isNearTopRef.current then
				UseResult7(Callback)
			end
		end)
	end, { UseResult7, UseChatScrollModuleResult, UseMemoResult })
	local UseResult9 = ReactModule.useCallback(function(p2)
		-- upvalues: UseMemoResult (copy), UseResult8 (copy)
		if UseMemoResult == nil then return end
		if UseMemoResult.getNextHistoryPageToken() ~= nil then
			UseResult8(p2)
		end
	end, { UseResult8, UseMemoResult })
	local UseRefResult24 = ReactModule.useRef(UseResult9)
	UseRefResult24.current = UseResult9
	ReactModule.useEffect(function()
		-- upvalues: UseChatScrollModuleResult (copy), UseResult7 (copy)
		UseChatScrollModuleResult.setOnScrolledToTop(function()
			-- upvalues: UseResult7 (upval)
			UseResult7(nil)
		end)
		
		return function()
			-- upvalues: UseChatScrollModuleResult (upval)
			UseChatScrollModuleResult.setOnScrolledToTop(nil)
		end
	end, { UseChatScrollModuleResult.setOnScrolledToTop, UseResult7 })
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseMemoResult (copy), Callback2 (ref), SessionId (ref), UniverseId (ref), UseRefResult24 (copy), IsIsLibraryChat (copy), UseStateResult6 (copy), FFlagBuildExperienceModelPickerModule (upval), CreatorAgentChatStore (copy), UseStateResult2_1 (copy), PlaceId (ref), UseSignalStateResult (ref)
		if NoHydrateHistoryWhen and UseMemoResult ~= nil then
			local Flag = false
			
			local function setHistoryLoading(IsLoading) --[[ Line: 1296 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Callback2 (upval), Flag (ref), UseMemoResult (upval), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval)
				if Callback2 ~= nil and not Flag then
					Callback2({
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen,
						isLoading = IsLoading
					})
				end
			end
			
			local Inverted = not (UseMemoResult.hasLoadedHistory() and #UseMemoResult.getMergedHistory(false) > 0)
			setHistoryLoading(Inverted)
			local CasSessionId = SessionId
			
			local function isHydrateCancelled(): boolean --[[ Line: 1311 | Recovered 6 calls inlined by the compiler ]]
				-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval)
				return if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId
			end
			
			local function continueAfterSessionReady() --[[ Line: 1320 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval), UseRefResult24 (upval), isHydrateCancelled (copy)
				if not isHydrateCancelled() then
					UseRefResult24.current(isHydrateCancelled)
				end
			end
			
			local function hydrateKnownSession(CasSessionId1)
				-- upvalues: UseMemoResult (upval), IsIsLibraryChat (upval), UseStateResult6 (upval), Callback2 (upval), Flag (ref), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), FFlagBuildExperienceModelPickerModule (upval), CasSessionId (copy), UseRefResult24 (upval), isHydrateCancelled (copy), continueAfterSessionReady (copy)
				UseMemoResult.setCasSessionId(CasSessionId1)
				
				if not IsIsLibraryChat or UseStateResult6.current == nil then
					if IsIsLibraryChat or not UseMemoResult.hasLoadedHistory() or #UseMemoResult.getMergedHistory(false) <= 0 or FFlagBuildExperienceModelPickerModule and not UseMemoResult.hasObservedModels(false) then
						if UseMemoResult.refreshSession(isHydrateCancelled, true) and not isHydrateCancelled() and not isHydrateCancelled() then
							UseRefResult24.current(isHydrateCancelled)
						end
						if Callback2 ~= nil then
							if Flag then return end
							Callback2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
					else
						continueAfterSessionReady()
						if Callback2 ~= nil then
							if Flag then return end
							Callback2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
					end
				elseif Callback2 ~= nil then
					if Flag then return end
					Callback2({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
				end
			end
			
			task.spawn(function()
				-- upvalues: SessionId (upval), IsIsLibraryChat (upval), UseMemoResult (upval), hydrateKnownSession (copy), FFlagBuildExperienceModelPickerModule (upval), UniverseId (upval), Callback2 (upval), Flag (ref), NoHydrateHistoryWhen (upval), CreatorAgentChatStore (upval), CasSessionId (copy), UseStateResult2_1 (upval), PlaceId (upval), UseSignalStateResult (upval), isHydrateCancelled (copy)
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
						if isHydrateCancelled() then return end
						local CasSessionId3 = UseMemoResult.getCasSessionId()
						
						if CasSessionId3 ~= nil and CasSessionId3 ~= "" then
							hydrateKnownSession(CasSessionId3)
							
							return
						end
					end
					if not isHydrateCancelled() and SessionFindByUniverseResult.state(false).status == "succeeded" then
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
						
						if Callback2 ~= nil then
							if Flag then return end
							Callback2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
						end
						return
					elseif Callback2 ~= nil then
						if Flag then return end
						Callback2({
							isLoading = false,
							session = UseMemoResult,
							sessionId = SessionId,
							universeId = UniverseId,
							hydrateHistoryWhen = NoHydrateHistoryWhen
						})
					end
				elseif Callback2 ~= nil then
					if Flag then return end
					Callback2({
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
		elseif Callback2 ~= nil then
			Callback2({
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
		-- upvalues: UseMemoResult (copy), SessionId (ref), UseRefResult24 (copy), MessageBusService (upval), GameMessageId (upval), UseStateResult1 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult9 (copy), UseRefResult12 (copy), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult11 (copy), Callback6 (copy), FFlagBuildExperiencePromptQueueModule (upval), Callback7 (ref), FFlagBuildExperienceInGameShellComposer (upval), v8 (ref), UseResult4 (copy), AppLifecycleObserverService (upval)
		if UseMemoResult == nil then return end
		local Flag = false
		
		local function refreshKnownSession()
			-- upvalues: UseMemoResult (upval), SessionId (upval), Flag (ref), UseRefResult24 (upval)
			local CasSessionId = UseMemoResult.getCasSessionId()
			
			if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
				CasSessionId = SessionId
			end
			if CasSessionId ~= nil and CasSessionId ~= "" then
				task.spawn(function()
					-- upvalues: Flag (upval), UseMemoResult (upval), UseRefResult24 (upval)
					if UseMemoResult.refreshSession(function()
						-- upvalues: Flag (upval)
						return Flag
					end, true) and not Flag then
						UseRefResult24.current(function()
							-- upvalues: Flag (upval)
							return Flag
						end)
					end
				end)
			end
		end
		
		local SubscribeResult = MessageBusService:Subscribe(GameMessageId, function(_)
			-- upvalues: UseStateResult1 (upval), BuildAppStorageKeyEngineFeature (upval), UseMemoResult (upval), SessionId (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult9 (upval), UseRefResult12 (upval), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult11 (upval), Callback6 (upval), FFlagBuildExperiencePromptQueueModule (upval), Callback7 (upval), FFlagBuildExperienceInGameShellComposer (upval), v8 (upval), UseResult4 (upval), refreshKnownSession (copy)
			UseStateResult1.current = true
			
			if BuildAppStorageKeyEngineFeature then
				local CasSessionId = UseMemoResult.getCasSessionId()
				
				if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
					CasSessionId = SessionId
				end
				local IsCurrentMatch: boolean = FFlagBuildExperiencePrefillSkipsDraftPersistModule and (UseRefResult9.current ~= "" and UseRefResult9.current == UseRefResult12.current)
				
				if CasSessionId ~= nil and CasSessionId ~= "" and not IsCurrentMatch then
					local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
					local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
					UseRefResult11.current = LimitComposerTextModuleResult
					UseRefResult9.current = LimitComposerTextModuleResult
					Callback6(LimitComposerTextModuleResult)
					
					if FFlagBuildExperiencePromptQueueModule then
						Callback7(string.gsub(LimitComposerTextModuleResult, "^%s*(.-)%s*$", "%1") ~= "")
					end
					if FFlagBuildExperienceInGameShellComposer and v8 ~= nil and v8.current ~= nil then
						v8.current(LimitComposerTextModuleResult)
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
	end, { UseMemoResult, SessionId, UseStateResult1, v8 })
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseChatScrollModuleResult (copy)
		if NoHydrateHistoryWhen then
			UseChatScrollModuleResult.lockToBottom()
		end
	end, {
		NoHydrateHistoryWhen,
		IsIsLibraryChat,
		UseMemoResult,
		SessionId,
		UseChatScrollModuleResult
	})
	UseResult9 = ReactModule.useCallback(function(Text: string)
		-- upvalues: UseRefResult9 (copy), Callback6 (copy), FFlagBuildExperiencePromptQueueModule (upval), Callback7 (ref), FFlagBuildExperienceInGameShellComposer (upval), v8 (ref), UseResult4 (copy)
		UseRefResult9.current = Text
		Callback6(Text)
		
		if FFlagBuildExperiencePromptQueueModule then
			Callback7(string.gsub(Text, "^%s*(.-)%s*$", "%1") ~= "")
		end
		if FFlagBuildExperienceInGameShellComposer and v8 ~= nil and v8.current ~= nil then
			v8.current(Text)
		end
		UseResult4(nil)
	end, { Callback6, Callback7, UseResult4 })
	local UseResult10 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function()
		-- upvalues: UseRefResult13 (copy)
		if UseRefResult13.current ~= nil then
			task.cancel(UseRefResult13.current)
			UseRefResult13.current = nil
		end
	end, {}) else nil
	local UseResult11 = if FFlagBuildExperienceNewGameChatDraftModule then ReactModule.useCallback(function()
		-- upvalues: UseRefResult14 (copy), UseRefResult16 (ref), GetNewGameChatDraftKeyModule (upval)
		local Current = UseRefResult14.current
		
		if Current ~= nil and Current ~= "" then
			return Current
		elseif UseRefResult16.current then
			return GetNewGameChatDraftKeyModule()
		else
			return nil
		end
	end, {}) else nil
	local UseResult12 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult11 (copy), UseResult10 (copy), FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult11 (copy), UseRefResult14 (copy), UseRefResult13 (copy), BuildAppStorageModule (upval)
		UseRefResult11.current = Current
		UseResult10()
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult11() else UseRefResult14.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult13.current = task.delay(0.5, function()
				-- upvalues: UseRefResult13 (upval), BuildAppStorageModule (upval), UseResultResult (copy), Current (copy)
				UseRefResult13.current = nil
				BuildAppStorageModule.setChatDraft(UseResultResult, Current)
			end)
		end
	end, { UseResult10, UseResult11 }) else nil
	local UseResult13 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseResult11 (copy), UseRefResult14 (copy), UseRefResult11 (copy), UseResult10 (copy), BuildAppStorageModule (upval)
		local UseResultResult = if FFlagBuildExperienceNewGameChatDraftModule then UseResult11() else UseRefResult14.current
		
		if UseResultResult ~= nil and UseResultResult ~= "" then
			UseRefResult11.current = Current
			UseResult10()
			BuildAppStorageModule.setChatDraft(UseResultResult, Current)
		end
	end, { UseResult10, UseResult11 }) else nil
	local UseResult14 = if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then ReactModule.useCallback(function(p2)
		-- upvalues: UseResult13 (copy), FFlagBuildExperienceNewGameChatDraftModule (upval), UseRefResult16 (ref), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval)
		UseResult13(p2)
		
		if FFlagBuildExperienceNewGameChatDraftModule and UseRefResult16.current then
			local NewGameChatDraftKeyModule = GetNewGameChatDraftKeyModule()
			
			if NewGameChatDraftKeyModule ~= nil then
				BuildAppStorageModule.setChatDraft(NewGameChatDraftKeyModule, p2)
			end
		end
	end, { UseResult13 }) else nil
	local UseResult15 = if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then ReactModule.useCallback(function(p2, p3)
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
	local UseResult16 = if BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(Current, p2)
		-- upvalues: FFlagBuildExperienceNewGameChatDraftModule (upval), UseRefResult16 (ref), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), UseRefResult11 (copy), UseResult10 (copy)
		local NewGameChatDraftKeyModule = if FFlagBuildExperienceNewGameChatDraftModule and UseRefResult16.current then GetNewGameChatDraftKeyModule() else nil
		
		if NewGameChatDraftKeyModule ~= nil then
			BuildAppStorageModule.setChatDraft(NewGameChatDraftKeyModule, "")
		end
		if p2 ~= nil and p2 ~= "" and UseRefResult11.current == Current then
			UseRefResult11.current = ""
			UseResult10()
			BuildAppStorageModule.setChatDraft(p2, "")
		end
	end, { UseResult10 }) else nil
	local UseResult17 = ReactModule.useCallback(function(p2)
		-- upvalues: FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseResult9 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult12 (copy), FFlagBuildExperiencePromptQueueModule (upval), UseResult13 (copy), UseResult12 (copy)
		local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(p2) else p2
		UseResult9(LimitComposerTextModuleResult)
		
		if BuildAppStorageKeyEngineFeature then
			if FFlagBuildExperiencePrefillSkipsDraftPersistModule then
				local Current = UseRefResult12.current
				
				if Current ~= nil and LimitComposerTextModuleResult == Current then return end
				UseRefResult12.current = nil
			end
			if FFlagBuildExperiencePromptQueueModule and LimitComposerTextModuleResult == "" then
				UseResult13(LimitComposerTextModuleResult)
				
				return
			end
			UseResult12(LimitComposerTextModuleResult)
		end
	end, { UseResult9, UseResult12, UseResult13 })
	local UseResult18 = if FFlagBuildExperiencePrefillSkipsDraftPersistModule and BuildAppStorageKeyEngineFeature then ReactModule.useCallback(function(p2)
		-- upvalues: FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult12 (copy), UseResult9 (copy)
		local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(p2) else p2
		UseRefResult12.current = LimitComposerTextModuleResult
		UseResult9(LimitComposerTextModuleResult)
	end, { UseResult9 }) else UseResult17
	
	if FFlagBuildExperienceNewGameChatDraftModule and BuildAppStorageKeyEngineFeature then
		ReactModule.useEffect(function()
			-- upvalues: NoUniverseId (copy), CasSessionId (copy), GetNewGameChatDraftKeyModule (upval), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseRefResult9 (copy), UseRefResult11 (copy), UseResult9 (copy)
			if not NoUniverseId or CasSessionId ~= nil and CasSessionId ~= "" then return end
			local NewGameChatDraftKeyModule = GetNewGameChatDraftKeyModule()
			
			if NewGameChatDraftKeyModule == nil then return end
			local ChatDraft = BuildAppStorageModule.getChatDraft(NewGameChatDraftKeyModule) or ""
			local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
			
			if LimitComposerTextModuleResult ~= "" and UseRefResult9.current == "" then
				UseRefResult11.current = LimitComposerTextModuleResult
				UseResult9(LimitComposerTextModuleResult)
			end
		end, { NoUniverseId, CasSessionId, UseResult9 })
	end
	local UseEffectFunction: (any, any) -> () = ReactModule.useEffect
	
	local function v262()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), CasSessionId (copy), UseRefResult15 (copy), UseResult10 (copy), FFlagBuildExperiencePrefillSkipsDraftPersistModule (upval), UseRefResult9 (copy), UseRefResult12 (copy), UseRefResult11 (copy), BuildAppStorageModule (upval), FFlagBuildChatLimitAndroidComposerTextModule (upval), LimitComposerTextModule (upval), UseResult9 (copy), UseRefResult13 (copy)
		if not BuildAppStorageKeyEngineFeature then return end
		if CasSessionId == nil or CasSessionId == "" then return end
		local Current = UseRefResult15.current
		UseRefResult15.current = CasSessionId
		UseResult10()
		
		if FFlagBuildExperiencePrefillSkipsDraftPersistModule and Current == nil and UseRefResult9.current ~= "" and UseRefResult9.current == UseRefResult12.current then
			UseRefResult11.current = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
		elseif Current == nil and UseRefResult9.current ~= "" then
			UseRefResult11.current = UseRefResult9.current
			BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult9.current)
		else
			local ChatDraft = BuildAppStorageModule.getChatDraft(CasSessionId) or ""
			local LimitComposerTextModuleResult = if FFlagBuildChatLimitAndroidComposerTextModule then LimitComposerTextModule(ChatDraft) else ChatDraft
			UseRefResult11.current = LimitComposerTextModuleResult
			UseResult9(LimitComposerTextModuleResult)
		end
		return function()
			-- upvalues: UseRefResult13 (upval), UseResult10 (upval), BuildAppStorageModule (upval), CasSessionId (upval), UseRefResult11 (upval)
			local HasCurrent = UseRefResult13.current ~= nil
			UseResult10()
			
			if HasCurrent then
				BuildAppStorageModule.setChatDraft(CasSessionId, UseRefResult11.current)
			end
		end
	end
	
	local Current6: (any, any) -> () = CasSessionId
	local FindComposerResourceAttachmentIndexByUri: (any) -> any = UseResult10
	local UseResult21: (any, any, any) -> () = UseResult9
	local List = {
		Current6,
		FindComposerResourceAttachmentIndexByUri,
		UseResult21,
		if FFlagBuildExperienceModelPickerModule then UseMemoResult else nil
	}
	UseEffectFunction(v262, List)
	UseEffectFunction = if FFlagBuildChatAttachTextFilesModule then ReactModule.useRef({}) else nil
	
	if FFlagBuildChatAttachTextFilesModule then
		ReactModule.useEffect(function()
			-- upvalues: UseEffectFunction (copy)
			return function()
				-- upvalues: UseEffectFunction (upval)
				for _, Value in UseEffectFunction.current do
					Value:Destroy()
				end
				table.clear(UseEffectFunction.current)
			end
		end, {})
	end
	v262 = function(Current)
		-- upvalues: UseEffectFunction (copy), ChatTypesModule (upval)
		local Current1 = UseEffectFunction.current
		
		if next(Current1) == nil then return end
		local T = {}
		
		for i, Value in Current do
			T[ChatTypesModule.getResourceAttachmentUri(Value)] = true
		end
		for i, Value1 in Current1 do
			if not T[i] then
				Current1[i] = nil
				Value1:Destroy()
			end
		end
	end
	
	List = if FFlagBuildChatAttachmentTelemetryModule then UseChatSessionTelemetryGranularityModule(UseMemoResult) else nil
	
	Current6 = function(Current, p2)
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), v262 (copy), UseRefResult21 (copy), UseStateResult2_7 (copy), UseResult4 (copy)
		if FFlagBuildChatAttachTextFilesModule then
			v262(Current)
		end
		UseRefResult21.current = Current
		UseStateResult2_7(Current)
		
		if not FFlagBuildChatAttachTextFilesModule or not p2 then
			UseResult4(nil)
		end
	end
	
	FindComposerResourceAttachmentIndexByUri = function(ResourceAttachmentUri)
		-- upvalues: UseRefResult21 (copy), ChatTypesModule (upval)
		for i, Value in UseRefResult21.current do
			if ChatTypesModule.getResourceAttachmentUri(Value) == ResourceAttachmentUri then
				return i
			end
		end
		return nil
	end
	
	UseResult21 = function(CreateResult, p2, Enabled)
		-- upvalues: UseRefResult21 (copy), FFlagBuildChatAttachTextFilesModule (upval), v262 (copy), UseStateResult2_7 (copy), UseResult4 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), List (copy)
		local Copy = table.clone(UseRefResult21.current)
		table.insert(Copy, CreateResult)
		
		if FFlagBuildChatAttachTextFilesModule then
			v262(Copy)
		end
		UseRefResult21.current = Copy
		UseStateResult2_7(Copy)
		UseResult4(nil)
		
		if FFlagBuildChatAttachmentTelemetryModule and Enabled ~= true then
			AttachmentTelemetryModule.get().logResourceAdded(List(), CreateResult, p2)
		end
	end
	
	local UseResult22 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(UseResult21, {}) else nil
	
	local function addComposerPastedText(Text, p2): boolean
		-- upvalues: UseRefResult21 (copy), PastedTextAttachmentModule (upval), FFlagBuildChatPasteDetectedTelemetryModule (upval), GetPasteOutcomeModule (upval), FIntBuildChatPasteDetectedMinCharactersModule (upval), AttachmentTelemetryModule (upval), List (copy), GetRemainingResourceAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), FFlagBuildChatAttachTextFilesModule (upval), v262 (copy), UseStateResult2_7 (copy), UseResult4 (copy), UseResult21 (copy)
		for _, Value in UseRefResult21.current do
			if PastedTextAttachmentModule.getPastedText(Value) == Text then
				return true
			end
		end
		if FFlagBuildChatPasteDetectedTelemetryModule then
			local PastedTextMustBeValidUtf8 = assert(utf8.len(Text), "Pasted text must be valid UTF-8")
			local PasteOutcomeModule = GetPasteOutcomeModule(Text)
			
			if FIntBuildChatPasteDetectedMinCharactersModule <= PastedTextMustBeValidUtf8 then
				AttachmentTelemetryModule.get().logPasteDetected(List(), PastedTextMustBeValidUtf8, PasteOutcomeModule, GetRemainingResourceAttachmentsModule(UseRefResult21.current) == 0, p2)
			end
			if PasteOutcomeModule ~= "WithinThreshold" then
				return false
			end
		end
		if GetRemainingResourceAttachmentsModule(UseRefResult21.current) == 0 then
			return false
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			local NewPastedTextAttachment = PastedTextAttachmentModule.create(Text)
			local Copy = table.clone(UseRefResult21.current)
			table.insert(Copy, NewPastedTextAttachment)
			
			if FFlagBuildChatAttachTextFilesModule then
				v262(Copy)
			end
			UseRefResult21.current = Copy
			UseStateResult2_7(Copy)
			UseResult4(nil)
			
			if FFlagBuildChatAttachmentTelemetryModule then
				AttachmentTelemetryModule.get().logResourceAdded(List(), NewPastedTextAttachment, p2)
			end
		else
			UseResult21(PastedTextAttachmentModule.create(Text))
		end
		return true
	end
	
	local UseResult23 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(addComposerPastedText, {}) else nil
	
	addComposerPastedText = function(Uri, CurrentEntry)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), ReadTextFileAsyncModule (upval), UseEffectFunction (copy), UseRefResult21 (copy), PickedTextFileAttachmentModule (upval), FFlagBuildChatAttachTextFilesModule (upval), v262 (copy), UseStateResult2_7 (copy), UseResult4 (copy), AttachmentTelemetryModule (upval), List (copy)
		local v9 = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
		local Elapsed: number? = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
		local TextFileAsyncModule = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local ClockTime = os.clock()
			TextFileAsyncModule, v365 = ReadTextFileAsyncModule(CurrentEntry)
			Elapsed = os.clock() - ClockTime
		else
			TextFileAsyncModule = ReadTextFileAsyncModule(CurrentEntry)
		end
		if UseEffectFunction.current[Uri] ~= CurrentEntry then return end
		UseEffectFunction.current[Uri] = nil
		local MimeType = CurrentEntry:GetMimeType()
		CurrentEntry:Destroy()
		local Copy = table.clone(UseRefResult21.current)
		
		for i, Value in Copy do
			if Value.type == "resource" and Value.resource.uri == Uri then
				Copy[i] = PickedTextFileAttachmentModule.settle(Value, TextFileAsyncModule, MimeType)
				
				if FFlagBuildChatAttachTextFilesModule then
					v262(Copy)
				end
				UseRefResult21.current = Copy
				UseStateResult2_7(Copy)
				
				if not FFlagBuildChatAttachTextFilesModule then
					UseResult4(nil)
				end
				if FFlagBuildChatAttachmentTelemetryModule then
					AttachmentTelemetryModule.get().logTextFileSettled(List(), Copy[i], v9, Elapsed)
				end
				break
			end
		end
	end
	
	local function addComposerPickedTextFiles(Files, p3)
		-- upvalues: UseRefResult21 (copy), GetRemainingResourceAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), PickedTextFileAttachmentModule (upval), UseEffectFunction (copy), FFlagBuildChatAttachTextFilesModule (upval), v262 (copy), UseStateResult2_7 (copy), UseResult4 (copy), List (copy), AttachmentTelemetryModule (upval), addComposerPastedText (copy)
		local Copy = table.clone(UseRefResult21.current)
		local RemainingResourceAttachmentsModule = GetRemainingResourceAttachmentsModule(Copy)
		local Uris = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		
		for i, File in Files do
			if RemainingResourceAttachmentsModule < i then
				File:Destroy()
			else
				local Loading = PickedTextFileAttachmentModule.createLoading(File:GetName())
				UseEffectFunction.current[Loading.resource.uri] = File
				table.insert(Copy, Loading)
				table.insert(Uris, Loading.resource.uri)
				
				if FFlagBuildChatAttachmentTelemetryModule then
					table.insert(T, { attachment = Loading, file = File })
				end
			end
		end
		if #Uris == 0 then return end
		if FFlagBuildChatAttachTextFilesModule then
			v262(Copy)
		end
		UseRefResult21.current = Copy
		UseStateResult2_7(Copy)
		UseResult4(nil)
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local ListResult = List()
			
			for _, Value in T do
				AttachmentTelemetryModule.get().logResourceAdded(ListResult, Value.attachment, p3, Value.file)
			end
		end
		for _, Uri in Uris do
			task.spawn(addComposerPastedText, Uri, UseEffectFunction.current[Uri])
		end
	end
	
	local UseResult24 = if FFlagBuildChatAttachTextFilesModule then ReactModule.useCallback(addComposerPickedTextFiles, {}) else nil
	
	addComposerPickedTextFiles = function(Index)
		-- upvalues: UseRefResult21 (copy), FFlagBuildChatAttachTextFilesModule (upval), v262 (copy), UseStateResult2_7 (copy), UseResult4 (copy)
		local Copy = table.clone(UseRefResult21.current)
		table.remove(Copy, Index)
		
		if FFlagBuildChatAttachTextFilesModule then
			v262(Copy)
		end
		UseRefResult21.current = Copy
		UseStateResult2_7(Copy)
		UseResult4(nil)
	end
	
	local function clearComposerResourceAttachments()
		-- upvalues: FFlagBuildChatAttachTextFilesModule (upval), v262 (copy), UseRefResult21 (copy), UseStateResult2_7 (copy), UseResult4 (copy)
		local Current = {}
		
		if FFlagBuildChatAttachTextFilesModule then
			v262(Current)
		end
		UseRefResult21.current = Current
		UseStateResult2_7(Current)
		UseResult4(nil)
	end
	
	local UseRefResult25 = ReactModule.useRef(Current6)
	UseRefResult25.current = Current6
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult22 (copy), p1 (copy), UseRefResult25 (copy)
		local Current = UseRefResult22.current
		
		if Current.universeId ~= p1.universeId or Current.placeId ~= p1.placeId then
			UseRefResult25.current({})
		end
		UseRefResult22.current = { universeId = p1.universeId, placeId = p1.placeId }
	end, { p1.universeId, p1.placeId })
	local UseRefResult26 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef({}) else nil
	local UseRefResult27 = if FFlagBuildChatAttachPhotosModule then ReactModule.useRef(UseMemoResult) else nil
	
	if FFlagBuildChatAttachPhotosModule then
		UseRefResult27.current = UseMemoResult
	end
	if FFlagBuildChatAttachPhotosModule then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult26 (copy)
			return function()
				-- upvalues: UseRefResult26 (upval)
				for _, Value in UseRefResult26.current do
					Value.cancel()
				end
				table.clear(UseRefResult26.current)
			end
		end, {})
	end
	local function cancelRemovedPickedImageUploads(Current)
		-- upvalues: UseRefResult26 (copy)
		local Current1 = UseRefResult26.current
		
		if next(Current1) == nil then return end
		local T = {}
		
		for i, Value in Current do
			if Value.id ~= nil then
				T[Value.id] = true
			end
		end
		for i, Value in Current1 do
			if not T[i] then
				Current1[i] = nil
				Value.cancel()
			end
		end
	end
	
	local function commitComposerImages(Current) --[[ Line: 1991 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseRefResult20 (copy), UseStateResult2_6 (copy)
		if FFlagBuildChatAttachPhotosModule then
			cancelRemovedPickedImageUploads(Current)
		end
		UseRefResult20.current = Current
		UseStateResult2_6(Current)
	end
	
	local function hasFailedComposerImage(List): boolean
		-- upvalues: FFlagBuildChatAttachPhotosModule (upval)
		for _, Value in List do
			if (not FFlagBuildChatAttachPhotosModule or Value.id == nil) and Value.uploadStatus == "failed" then
				return true
			end
		end
		return false
	end
	
	local function updateComposerImage(Capture, Callback)
		-- upvalues: UseRefResult20 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_6 (copy), commitComposerImages (copy)
		local Current = UseRefResult20.current
		local Copy = table.clone(Current)
		
		for i, Value in Current do
			if Value.capture == Capture then
				Copy[i] = Callback(Value)
				commitComposerImages(Copy)
				return Copy
			end
		end
		return Current
	end
	
	local function updateComposerPickedImage(Id, Callback)
		-- upvalues: UseRefResult20 (copy), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_6 (copy), commitComposerImages (copy)
		local Copy = table.clone(UseRefResult20.current)
		
		for i, Value in Copy do
			if Value.id == Id then
				Copy[i] = Callback(Value)
				commitComposerImages(Copy)
				break
			end
		end
	end
	
	local function reportPickedImageUpload(Error1, Durations)
		-- upvalues: UseRefResult27 (copy), ReportPickedImageUploadFinishedModule (upval)
		local Current = UseRefResult27.current
		ReportPickedImageUploadFinishedModule({
			universeId = if Current == nil then nil else Current.universeId,
			placeId = if Current == nil then nil else Current.placeId,
			conversationId = if Current == nil then nil else Current.getCasSessionId()
		}, Error1, Durations)
	end
	
	local function onPickedImageUploadUpdate(Id, p4)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), List (copy), reportPickedImageUpload (copy), updateComposerPickedImage (copy), PickedImageAttachmentModule (upval)
		if FFlagBuildChatAttachmentTelemetryModule then
			AttachmentTelemetryModule.get().logPickedImageUpdate(List(), Id, p4)
		elseif p4.status == "Approved" then
			reportPickedImageUpload("Approved", p4.durations)
		elseif p4.status == "Failed" then
			reportPickedImageUpload(p4.error, p4.durations)
		end
		updateComposerPickedImage(Id, function(p5)
			-- upvalues: p4 (copy), PickedImageAttachmentModule (upval)
			if p4.status == "Loaded" then
				return PickedImageAttachmentModule.withPreview(p5, p4.content, p4.aspectRatio)
			elseif p4.status == "Approved" then
				return PickedImageAttachmentModule.approve(p5, p4.assetId)
			else
				return PickedImageAttachmentModule.fail(p5, p4.error)
			end
		end)
	end
	
	local function beginComposerImageUpload(Capture)
		-- upvalues: UseRefResult19 (copy), UseRefResult18 (copy), updateComposerImage (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult4 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), UploadCaptureAsyncModule (upval), AttachmentTelemetryModule (upval), List (copy), FormatResult1 (copy)
		UseRefResult19.current += 1
		local Current = UseRefResult19.current
		UseRefResult18.current[Capture] = Current
		local UpdateComposerImageResult = updateComposerImage(Capture, function(Tbl)
			local Copy = table.clone(Tbl)
			Copy.uri = nil
			Copy.uploadStatus = "uploading"
			Copy.uploadError = nil
			
			return Copy
		end)
		local Flag = false
		
		if FFlagBuildChatCaptureUploadConsistencyModule then
			Flag = true
		else
			local Flag1 = false
			
			for _, Value in UpdateComposerImageResult do
				if (not FFlagBuildChatAttachPhotosModule or Value.id == nil) and Value.uploadStatus == "failed" then
					Flag1 = true
					break
				end
			end
			if not Flag1 then
				Flag = true
			end
		end
		if Flag then
			UseResult4(nil)
		end
		local ClockTime = if FFlagBuildChatAttachmentTelemetryModule then os.clock() else nil
		UploadCaptureAsyncModule(Capture):andThen(function(Result)
			-- upvalues: UseRefResult18 (upval), Capture (copy), Current (copy), updateComposerImage (upval), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), List (upval), ClockTime (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult4 (upval)
			if UseRefResult18.current[Capture] ~= Current then return end
			UseRefResult18.current[Capture] = nil
			local UpdateComposerImageResult = updateComposerImage(Capture, function(Tbl)
				-- upvalues: Result (copy)
				local Copy = table.clone(Tbl)
				Copy.uri = `rbxassetid://{Result.assetId}`
				Copy.uploadStatus = "uploaded"
				Copy.uploadError = nil
				
				return Copy
			end)
			
			if FFlagBuildChatAttachmentTelemetryModule then
				AttachmentTelemetryModule.get().logCaptureUploaded(List(), UpdateComposerImageResult, Capture, tostring(Result.assetId), os.clock() - ClockTime)
			end
			if not FFlagBuildChatCaptureUploadConsistencyModule then
				local Flag = false
				
				for _, Value in UpdateComposerImageResult do
					if (not FFlagBuildChatAttachPhotosModule or Value.id == nil) and Value.uploadStatus == "failed" then
						Flag = true
						break
					end
				end
				if not Flag then
					UseResult4(nil)
				end
			end
		end):catch(function(Err)
			-- upvalues: UseRefResult18 (upval), Capture (copy), Current (copy), FFlagBuildChatAttachmentTelemetryModule (upval), updateComposerImage (upval), AttachmentTelemetryModule (upval), List (upval), ClockTime (copy), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult4 (upval), FormatResult1 (upval)
			if UseRefResult18.current[Capture] ~= Current then return end
			UseRefResult18.current[Capture] = nil
			
			if FFlagBuildChatAttachmentTelemetryModule then
				local UpdateComposerImageResult = updateComposerImage(Capture, function(Tbl)
					-- upvalues: Err (copy)
					local Copy = table.clone(Tbl)
					Copy.uri = nil
					Copy.uploadStatus = "failed"
					Copy.uploadError = Err
					
					return Copy
				end)
				AttachmentTelemetryModule.get().logCaptureUploadFailed(List(), UpdateComposerImageResult, Capture, Err, os.clock() - ClockTime)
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
	end
	
	local function setComposerImages(p4, p5)
		-- upvalues: UseRefResult20 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), ChatConstantsModule (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseRefResult18 (copy), cancelRemovedPickedImageUploads (copy), UseStateResult2_6 (copy), UseResult4 (copy), List (copy), AttachmentTelemetryModule (upval), beginComposerImageUpload (copy), commitComposerImages (copy)
		local Current = UseRefResult20.current
		local Current1 = {}
		local Captures = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		local v10 = nil
		local v11 = nil
		for i = 1, math.min(#p4, ChatConstantsModule.MAX_IMAGE_ATTACHMENTS) do
			local v12 = p4[i]
			local Tbl = v12
			
			if FFlagBuildChatCaptureUploadConsistencyModule then
				if v12.capture ~= nil then
					v10 = nil
					
					for _, Value in Current do
						if Value.capture == v12.capture then
							v10 = Value
							break
						end
					end
					if v10 ~= nil then
						Tbl = v10
					elseif v12.uri == nil and v12.uploadStatus ~= nil then
						continue
					end
				end
			elseif v12.capture ~= nil and v12.uri == nil and v12.uploadStatus == nil then
				repeat
					for _, Value in Current do
						if Value.capture == v12.capture then
							Tbl = Value
						end
					end
					break
				until not false
			end
			if FFlagBuildChatAttachPhotosModule and v12.id ~= nil then
				v11 = nil
				
				for _, Value in Current do
					if Value.id == v12.id then
						v11 = Value
						break
					end
				end
				if v11 == nil then
					if v12.uri == nil then
						continue
					end
				else
					Tbl = v11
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
		for _, Value in Current do
			Flag = false
			
			for _, Value1 in Current1 do
				if Value1.capture == Value.capture then
					Flag = true
					break
				end
			end
			if not Flag and Value.capture ~= nil then
				UseRefResult18.current[Value.capture] = nil
			end
		end
		commitComposerImages(Current1)
		local Flag1 = false
		
		if FFlagBuildChatCaptureUploadConsistencyModule then
			Flag1 = true
		else
			local Flag11 = false
			
			for _, Value in Current1 do
				if (not FFlagBuildChatAttachPhotosModule or Value.id == nil) and Value.uploadStatus == "failed" then
					Flag11 = true
					break
				end
			end
			if not Flag11 then
				Flag1 = true
			end
		end
		if Flag1 then
			UseResult4(nil)
		end
		if FFlagBuildChatAttachmentTelemetryModule and p5 ~= nil then
			local ListResult = List()
			
			for _, Value2 in T do
				AttachmentTelemetryModule.get().logImageAdded(ListResult, Value2, p5)
			end
		end
		for _, Capture in Captures do
			beginComposerImageUpload(Capture)
		end
	end
	
	local UseRefResult28 = ReactModule.useRef(setComposerImages)
	UseRefResult28.current = setComposerImages
	
	local function addComposerPickedImages(List1, CurrentEntry)
		-- upvalues: GetPhotoAttachmentFlowModule (upval), UseRefResult20 (copy), GetRemainingImageAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), PickedImageAttachmentModule (upval), FFlagBuildChatAttachPhotosModule (upval), cancelRemovedPickedImageUploads (copy), UseStateResult2_6 (copy), List (copy), AttachmentTelemetryModule (upval), FFlagBuildChatCaptureUploadConsistencyModule (upval), UseResult4 (copy), UseRefResult26 (copy), StartPickedImageUploadModule (upval), onPickedImageUploadUpdate (copy), commitComposerImages (copy)
		local PhotoAttachmentFlowModule = GetPhotoAttachmentFlowModule()
		
		if PhotoAttachmentFlowModule == nil then
			for _, Value in List1 do
				Value:Destroy()
			end
			error("addComposerPickedImages needs a photo attachment flow")
		end
		local Copy = table.clone(UseRefResult20.current)
		local RemainingImageAttachmentsModule = GetRemainingImageAttachmentsModule(Copy)
		local List2 = {}
		local T = if FFlagBuildChatAttachmentTelemetryModule then {} else nil
		
		for i, File in List1 do
			if RemainingImageAttachmentsModule < i then
				File:Destroy()
			else
				local Loading, Loading2 = PickedImageAttachmentModule.createLoading()
				table.insert(Copy, Loading)
				table.insert(List2, { id = Loading2, file = File })
				
				if FFlagBuildChatAttachmentTelemetryModule then
					table.insert(T, { image = Loading, file = File })
				end
			end
		end
		if #List2 == 0 then return end
		commitComposerImages(Copy)
		if FFlagBuildChatAttachmentTelemetryModule then
			local ListResult = List()
			
			for _, Value1 in T do
				AttachmentTelemetryModule.get().logImageAdded(ListResult, Value1.image, CurrentEntry, Value1.file)
			end
		end
		local Flag = false
		
		if FFlagBuildChatCaptureUploadConsistencyModule then
			Flag = true
		else
			local Flag1 = false
			
			for _, Value2 in Copy do
				if (not FFlagBuildChatAttachPhotosModule or Value2.id == nil) and Value2.uploadStatus == "failed" then
					Flag1 = true
					break
				end
			end
			if not Flag1 then
				Flag = true
			end
		end
		if Flag then
			UseResult4(nil)
		end
		for _, Value3 in List2 do
			local Id = Value3.id
			UseRefResult26.current[Id] = StartPickedImageUploadModule(Value3.file, PhotoAttachmentFlowModule, function(p6)
				-- upvalues: onPickedImageUploadUpdate (upval), Id (copy)
				onPickedImageUploadUpdate(Id, p6)
			end)
			
			if FFlagBuildChatAttachmentTelemetryModule then
				AttachmentTelemetryModule.get().watchPickedImageUpload(Id, UseRefResult26.current[Id].getStep)
			end
		end
	end
	
	local UseResult25 = if FFlagBuildChatAttachPhotosModule then ReactModule.useCallback(addComposerPickedImages, {}) else nil
	
	addComposerPickedImages = function(p6, p7)
		-- upvalues: UseRefResult26 (copy), PickedImageAttachmentModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), List (copy), GetAttachmentEventParametersModule (upval), updateComposerPickedImage (copy)
		local CurrentEntry = UseRefResult26.current[p6]
		
		if CurrentEntry == nil or not PickedImageAttachmentModule.canRetry(p7) then return end
		if FFlagBuildChatAttachmentTelemetryModule then
			AttachmentTelemetryModule.get().logRetryClick(List(), GetAttachmentEventParametersModule.forImage(p7))
		end
		updateComposerPickedImage(p6, PickedImageAttachmentModule.retry)
		CurrentEntry.retry()
	end
	
	local function retryComposerImage(p6)
		-- upvalues: UseRefResult20 (copy), FFlagBuildChatAttachPhotosModule (upval), addComposerPickedImages (copy), FFlagBuildChatAttachmentTelemetryModule (upval), AttachmentTelemetryModule (upval), List (copy), GetAttachmentEventParametersModule (upval), beginComposerImageUpload (copy)
		local CurrentEntry = UseRefResult20.current[p6]
		
		if FFlagBuildChatAttachPhotosModule and CurrentEntry ~= nil and CurrentEntry.id ~= nil then
			addComposerPickedImages(CurrentEntry.id, CurrentEntry)
			
			return
		end
		if CurrentEntry == nil or CurrentEntry.capture == nil or CurrentEntry.uploadStatus ~= "failed" then return end
		if FFlagBuildChatAttachmentTelemetryModule then
			AttachmentTelemetryModule.get().logRetryClick(List(), GetAttachmentEventParametersModule.forImage(CurrentEntry))
		end
		beginComposerImageUpload(CurrentEntry.capture)
	end
	
	local HasPendingResourceAttachment = if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasPendingResourceAttachment(UseStateResult12) else false
	
	for _, Value2 in UseStateResult11 do
		if Value2.uri == nil or Value2.uploadStatus == "uploading" or Value2.uploadStatus == "failed" then
			HasPendingResourceAttachment = true
			break
		end
	end
	local LoadError = nil
	local Callback8 = nil
	
	if FFlagBuildChatAttachTextFilesModule then
		for _, Value in UseStateResult12 do
			if Value.type == "resource" and Value.loadError ~= nil then
				LoadError = Value.loadError
			end
		end
	end
	if FFlagBuildChatAttachPhotosModule then
		for _, Value1 in UseStateResult11 do
			if Value1.loadError ~= nil then
				LoadError = Value1.loadError
				Callback8 = FIntBuildChatPhotoMaxFileBytesModule
			elseif FFlagBuildChatCaptureUploadConsistencyModule and Value1.capture ~= nil and Value1.uploadStatus == "failed" then
				LoadError = "UploadFailed"
			end
		end
	end
	local UseAttachmentLoadErrorTextModuleResult = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseAttachmentLoadErrorTextModule(LoadError, Callback8) else nil
	Callback8 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult5 (copy), UseRefResult4 (copy), UseMemoResult (copy), SessionId (ref), UseStateResult6 (copy), UseRefResult9 (copy), UseResult17 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult4 (copy), sessionOwnerMatches (upval)
		return function(p6, p7)
			-- upvalues: UseRefResult5 (upval), Current (copy), UseRefResult4 (upval), UseMemoResult (upval), SessionId (upval), UseStateResult6 (upval), UseRefResult9 (upval), UseResult17 (upval), CreatorAgentChatModule1 (upval), UseContextResult (upval), UseResult4 (upval), sessionOwnerMatches (upval)
			if UseRefResult5.current == Current then
				local Current1 = UseRefResult4.current
				local SessionId1 = SessionId
				
				if sessionOwnerMatches(Current1, UseMemoResult, SessionId1) then
					local HasNextEntry = false
					local Current2 = UseStateResult6.current
					
					if Current2 ~= nil then
						HasNextEntry = next(Current2.getLocalToolActions(false).onAnswerSelectedByToolCallId) ~= nil
					end
					if p6 ~= nil and UseRefResult9.current == "" and not HasNextEntry then
						UseResult17(p6)
					end
					UseResult4((UseContextResult:Format((CreatorAgentChatModule1.getToolResultFailureComposerError(p7)))))
				end
			end
		end
	end, {
		UseMemoResult,
		SessionId,
		UseResult17,
		UseResult4,
		UseContextResult
	})
	LoadError = nil
	local OnPromptFailure = p1.onPromptFailure
	
	if FFlagBuildExperienceModelPickerModule then
		local UseStateResult13, UseStateResult2_8 = ReactModule.useState(nil)
		LoadError = if UseStateResult13 == nil or UseStateResult13.owner ~= UseMemoResult then nil else UseStateResult13
		OnPromptFailure = ReactModule.useCallback(function(OutOfCredits, Reason)
			-- upvalues: CreatorAgentChatModule (upval), UseStateResult2_8 (copy), UseMemoResult (copy), p1 (copy)
			if OutOfCredits == CreatorAgentChatModule.ErrorCodes.OutOfCredits then
				UseStateResult2_8(function(p6)
					-- upvalues: Reason (copy), UseMemoResult (upval)
					return {
						count = if p6 then p6.count + 1 else 1,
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
	local UseResult26 = ReactModule.useCallback(function(Current, p6, p7, p8, p9, Current1)
		-- upvalues: UseRefResult5 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseRefResult14 (copy), UseResult15 (copy), FFlagBuildExperienceModelPickerModule (upval), v1 (ref), GetBuildCreatorCreditRefreshStoreModule (upval), UseResult3 (copy), UseRefResult8 (copy), UseStateResult2_2 (copy), OnPromptFailure (ref), UseResult6 (copy), UseRefResult28 (copy), UseRefResult25 (copy), v3 (ref), UseResult17 (copy), UseResult14 (copy), CreatorAgentChatModule1 (upval), UseContextResult (copy), UseResult4 (copy), UseChatScrollModuleResult (copy), p1 (copy), SessionId (ref), UseSignalStateResult (ref), UseStateResult2 (copy)
		if UseRefResult5.current == Current then
			if FFlagBuildExperienceModelPickerModule and v1 ~= nil and not v1.current then
				GetBuildCreatorCreditRefreshStoreModule(false).settled()
				
				if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule and p6 ~= nil and p7 ~= nil then
					UseResult15(p7, Current1)
				end
			else
				UseResult3(nil)
				UseRefResult8.current = nil
				UseStateResult2_2(nil)
				
				if FFlagBuildExperienceModelPickerModule then
					GetBuildCreatorCreditRefreshStoreModule(false).settled()
				end
				if p6 == nil then
					if Current1.placeId ~= nil then
						UseResult6(Current1.placeId, "Completed")
					end
					UseChatScrollModuleResult.scrollToBottomAfterSend()
					local CasSessionId = Current1.getCasSessionId()
					
					if CasSessionId ~= nil and CasSessionId ~= "" then
						if p1.createUniverseOnFirstPrompt and SessionId == nil and Current1.universeId ~= nil then
							local Data = {
								universeId = Current1.universeId,
								placeId = Current1.placeId,
								sessionId = CasSessionId
							}
							
							if FFlagBuildExperienceModelPickerModule then
								local Copy = table.clone(Data)
								Copy.accountId = UseSignalStateResult
								UseStateResult2(Copy)
							else
								UseStateResult2(Data)
							end
							if p1.onProjectResolved ~= nil then
								p1.onProjectResolved(Data)
							end
						end
						task.spawn(function()
							-- upvalues: Current1 (copy), UseRefResult5 (upval), Current (copy)
							Current1.refreshSession(function(): boolean
								-- upvalues: UseRefResult5 (upval), Current (upval)
								return UseRefResult5.current ~= Current
							end)
						end)
					end
				else
					if OnPromptFailure ~= nil then
						OnPromptFailure(p6.errorCode, p6.outOfCreditsReason)
					end
					if Current1.placeId ~= nil then
						UseResult6(Current1.placeId, "Idle")
					end
					if p8 ~= nil then
						UseRefResult28.current(p8)
					end
					if p9 ~= nil then
						UseRefResult25.current(p9)
					end
					local Current2 = if FFlagBuildExperiencePromptQueueModule and v3 ~= nil and p6.queueConflictReason == "queue_nonempty" and p7 ~= nil then v3.current else nil
					
					if p7 ~= nil then
						UseResult17(p7)
						
						if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then
							UseResult14(p7)
						end
						if Current2 == nil then
							UseResult4((UseContextResult:Format((CreatorAgentChatModule1.getPromptFailureComposerError(p6)))))
						end
					end
					if Current2 ~= nil then
						task.defer(function()
							-- upvalues: Current2 (copy)
							Current2()
						end)
					end
					task.spawn(function()
						-- upvalues: Current1 (copy), UseRefResult5 (upval), Current (copy)
						Current1.refreshSession(function(): boolean
							-- upvalues: UseRefResult5 (upval), Current (upval)
							return UseRefResult5.current ~= Current
						end)
					end)
				end
			end
		elseif BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule and p6 ~= nil and p7 ~= nil and UseRefResult14.current ~= Current1.getCasSessionId() then
			UseResult15(p7, Current1)
		end
	end, {
		v1, p1.createUniverseOnFirstPrompt, OnPromptFailure, p1.onProjectResolved,
		SessionId, UseResult6, UseStateResult2, UseSignalStateResult,
		UseChatScrollModuleResult, UseResult17, UseResult4, UseResult3,
		UseStateResult2_2, UseContextResult, UseResult14, UseResult15, v3
	})
	local UseRefResult29 = ReactModule.useRef(NoHydrateHistoryWhen)
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseRefResult29 (copy), IsIsLibraryChat (copy), IsAssistantResponding (copy), UseStateResult8 (copy), UseChatScrollModuleResult (copy)
		local NoCurrent: boolean = NoHydrateHistoryWhen and not UseRefResult29.current
		UseRefResult29.current = NoHydrateHistoryWhen
		
		if IsIsLibraryChat then return end
		if not NoHydrateHistoryWhen then return end
		if NoCurrent or IsAssistantResponding or UseStateResult8 ~= nil then
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
			task.defer(UseChatScrollModuleResult.scrollToBottomUnconditionally)
			task.delay(0.15, UseChatScrollModuleResult.scrollToBottomUnconditionally)
		end
	end, {
		NoHydrateHistoryWhen, IsIsLibraryChat, IsAssistantResponding, UseStateResult8,
		#Messages, UseChatScrollModuleResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult6 (copy), UseRefResult4 (copy), UseMemoResult (copy), SessionId (ref), UseStateResult4 (copy), UseRefResult5 (copy), UseRefResult8 (copy), PlaceId (ref), UseResult6 (copy), CreatorAgentChatModule1 (upval), UseResult26 (copy), Callback8 (copy), UseResult (copy), UseResult3 (copy), UseChatScrollModuleResult (copy), Current4 (copy), FFlagBuildExperienceOpenTurnResumeModule (upval), UseStateResult8 (copy), CreatorAgentChatStore (copy), IsAssistantResponding (copy), getResumeSessionKey (upval), sessionOwnerMatches (upval)
		if UseStateResult6.current ~= nil then
			local Current = UseRefResult4.current
			local SessionId1 = SessionId
			
			if sessionOwnerMatches(Current, UseMemoResult, SessionId1) then return end
		end
		if UseStateResult4 ~= nil then return end
		if UseMemoResult == nil then return end
		local ResumeSessionKey = getResumeSessionKey(UseMemoResult)
		if ResumeSessionKey == nil then return end
		local function attachResumedTurn(ActiveTurnHandle, Current: number)
			-- upvalues: UseRefResult5 (upval), UseRefResult8 (upval), PlaceId (upval), UseResult6 (upval), CreatorAgentChatModule1 (upval), UseMemoResult (upval), UseResult26 (upval), Callback8 (upval), UseResult (upval), UseResult3 (upval), UseChatScrollModuleResult (upval)
			UseRefResult5.current += 1
			local Current1 = UseRefResult5.current
			UseRefResult8.current = Current
			
			if PlaceId ~= nil then
				UseResult6(PlaceId, "Loading")
			end
			local ResumedAssistantTurn = CreatorAgentChatModule1.createResumedAssistantTurn(UseMemoResult, ActiveTurnHandle, function(p6)
				-- upvalues: UseResult26 (upval), Current1 (copy), UseMemoResult (upval)
				UseResult26(Current1, p6, nil, nil, nil, UseMemoResult)
			end, if Current == nil then nil else Current - 1, Callback8(Current1), UseResult)
			UseResult3(ResumedAssistantTurn, UseMemoResult)
			ResumedAssistantTurn.start()
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
		end
		
		local ActiveTurnState = if Current4.activeTurnItemIndex == nil then nil else Current4.activeTurnState
		local ActiveTurnStartSequenceId = Current4.activeTurnStartSequenceId
		local ActiveTurnSequenceIds = Current4.activeTurnSequenceIds
		
		if FFlagBuildExperienceOpenTurnResumeModule and ActiveTurnState == nil then
			ActiveTurnState = Current4.openTurnState
			ActiveTurnStartSequenceId = Current4.openTurnStartSequenceId
			ActiveTurnSequenceIds = Current4.openTurnSequenceIds
		end
		if ActiveTurnState == nil or ActiveTurnState.isDone then
			UseRefResult8.current = nil
			local ActiveTurnHandle = CreatorAgentChatStore.getActiveTurnHandle(ResumeSessionKey)
			local StateResult = if ActiveTurnHandle == nil then nil else ActiveTurnHandle.state(false)
			local NoIsDone: boolean = ActiveTurnHandle ~= nil and (StateResult ~= nil and not StateResult.isDone)
			
			if not IsAssistantResponding and not NoIsDone then return end
			if NoIsDone then
				attachResumedTurn(ActiveTurnHandle, nil)
			end
		else
			local Current = ActiveTurnStartSequenceId
			
			if UseRefResult8.current == Current and UseStateResult8 ~= nil then return end
			local ResumeTurnFromHistoryResult = CreatorAgentChatStore.resumeTurnFromHistory(ResumeSessionKey, ActiveTurnState, ActiveTurnSequenceIds)
			
			if ResumeTurnFromHistoryResult ~= nil then
				attachResumedTurn(ResumeTurnFromHistoryResult, Current)
			end
		end
	end, {
		Current4, UseMemoResult, SessionId, CreatorAgentChatStore,
		IsAssistantResponding, UseStateResult8, PlaceId, UseResult6, UseResult26,
		UseChatScrollModuleResult, UseResult3, UseStateResult4, Callback8, UseResult
	})
	
	if FFlagBuildExperienceResumeAfterStopModule then
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult4 (copy), CancelledTurnResumeModule (upval), Current4 (copy), UseStateResult2_3 (copy)
			if UseStateResult4 ~= nil and CancelledTurnResumeModule.isCancelConfirmed(UseStateResult4, Current4) then
				UseStateResult2_3(nil)
			end
		end, { Current4, UseStateResult4 })
	end
	local UseCallbackFunction = ReactModule.useCallback
	
	local function UseRefResult30(Current1, PromptText, p6, Images, ResourceAttachments, Current2, AfterSequenceId, p7, Callback3, Callback2: () -> (), Callback4, Attempt, Callback5, p8, Selection)
		-- upvalues: FFlagSendTemplateContextWithPromptModule (upval), UseRefResult (copy), UseStateResult2_2 (copy), UseRef (ref), BuildAppStorageKeyEngineFeature (upval), UseResult16 (copy), SessionId (ref), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult17 (ref), FFlagBuildExperienceLibrary (upval), FFlagBuildExperiencePromptQueueModule (upval), FFlagBuildExperienceModelPickerModule (upval), Current (ref), CreatorAgentChatModule1 (upval), UseStateResult6 (copy), UseRefResult5 (copy), UseResult3 (copy), UseRefResult8 (copy), UseResult6 (copy), UseResult26 (copy), Callback8 (copy), UseResult (copy), FFlagBuildChatPromptAttachmentTelemetryModule (upval), UseChatScrollModuleResult (copy), UseRefResult6 (ref), Callback1 (ref), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v4 (ref), IsEnabled (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), FFlagBuildExperienceChatOpenIdModule (upval), LocalizationStringsModule (upval), GetBuildCreatorCreditRefreshStoreModule (upval), OnPromptFailure (ref), SendBuildExperienceEventModule (upval), GetPromptStartParametersModule (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), UseResult5 (copy), UseContextResult (copy)
		if FFlagSendTemplateContextWithPromptModule and Selection ~= nil then
			UseRefResult.current = {
				session = Current1,
				promptText = PromptText,
				selection = Selection
			}
		end
		local function startAdmitted(p9)
			-- upvalues: UseStateResult2_2 (upval), PromptText (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), UseRef (upval), BuildAppStorageKeyEngineFeature (upval), p7 (copy), UseResult16 (upval), Current1 (copy), SessionId (upval), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult17 (upval), Current2 (copy), Callback3 (copy), FFlagBuildExperienceLibrary (upval), Callback4 (copy), FFlagBuildExperiencePromptQueueModule (upval), p8 (copy), FFlagBuildExperienceModelPickerModule (upval), Attempt (ref), Current (upval), CreatorAgentChatModule1 (upval), p6 (copy), UseStateResult6 (upval), UseRefResult5 (upval), UseResult3 (upval), UseRefResult8 (upval), UseResult6 (upval), Callback2 (copy), UseResult26 (upval), Callback8 (upval), UseResult (upval), Selection (copy), FFlagBuildChatPromptAttachmentTelemetryModule (upval), UseChatScrollModuleResult (upval)
			UseStateResult2_2({
				text = PromptText,
				images = Images,
				resourceAttachments = ResourceAttachments,
				afterSequenceId = AfterSequenceId
			})
			local UseRef1: (any) -> () = UseRef
			
			if BuildAppStorageKeyEngineFeature and p7 ~= nil then
				local Callback1 = UseRef1
				
				UseRef1 = function(p10)
					-- upvalues: Callback1 (copy), UseResult16 (upval), p7 (upval), Current1 (upval), SessionId (upval)
					if Callback1 ~= nil then
						Callback1(p10)
					end
					UseResult16(p7, Current1.getCasSessionId() or SessionId)
				end
			end
			if FFlagBuildExperienceRestoreStoppedPromptModule and UseRefResult17 ~= nil then
				local Callback = UseRef1
				local UseRefResult = UseRefResult17
				
				UseRef1 = function(p10)
					-- upvalues: UseRefResult (copy), Current2 (upval), Callback (copy)
					UseRefResult.current = Current2
					
					if Callback ~= nil then
						Callback(p10)
					end
				end
			end
			if Callback3 ~= nil then
				local Callback5 = UseRef1
				
				UseRef1 = function(p10)
					-- upvalues: Callback5 (copy), Callback3 (upval), Current1 (upval)
					if Callback5 ~= nil then
						Callback5(p10)
					end
					Callback3(Current1.getCasSessionId())
				end
			end
			local v13: () -> () = if FFlagBuildExperienceLibrary and Callback4 ~= nil then function()
				-- upvalues: BuildAppStorageKeyEngineFeature (upval), p7 (upval), UseResult16 (upval), Current1 (upval), SessionId (upval), Callback4 (upval)
				if BuildAppStorageKeyEngineFeature and p7 ~= nil then
					UseResult16(p7, Current1.getCasSessionId() or SessionId)
				end
				Callback4(Current1.getCasSessionId())
			end else nil
			
			if FFlagBuildExperiencePromptQueueModule and p8 ~= nil and p8.onReceived ~= nil then
				local Callback6 = UseRef1
				local OnReceivedFunction = p8.onReceived
				
				UseRef1 = function(p10)
					-- upvalues: Callback6 (copy), OnReceivedFunction (copy)
					if Callback6 ~= nil then
						Callback6(p10)
					end
					OnReceivedFunction(p10)
				end
			end
			if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
				local Attempt1 = Attempt
				local Callback7 = UseRef1
				
				if Callback7 ~= nil then
					UseRef1 = function(p10)
						-- upvalues: Attempt1 (copy), Callback7 (copy)
						if Attempt1.isCurrent() then
							Callback7(p10)
						end
					end
				end
				local Callback9 = v13
				
				if Callback9 ~= nil then
					v13 = function()
						-- upvalues: Attempt1 (copy), Callback9 (copy)
						if Attempt1.isCurrent() then
							Callback9()
						end
					end
				end
			end
			local Data = if FFlagBuildExperiencePromptQueueModule and p8 ~= nil then {
				onCompleted = p8.onCompleted,
				queueClaimId = if FFlagBuildExperiencePromptQueueModule then p8.queueClaimId else nil
			} else nil
			
			if FFlagBuildExperiencePromptQueueModule and Current then
				local Data1 = Data or {}
				Data1.queueMarker = true
				Data = Data1
			end
			local LiveAssistantTurn = nil
			LiveAssistantTurn = CreatorAgentChatModule1.createLiveAssistantTurn(Current1, p6, function(p10)
				-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Attempt (upval), UseStateResult6 (upval), LiveAssistantTurn (ref), UseRefResult5 (upval), Current2 (upval), UseResult3 (upval), UseRefResult8 (upval), UseStateResult2_2 (upval), Current1 (upval), UseResult6 (upval), Callback2 (upval), UseResult26 (upval), p7 (upval), FFlagBuildExperiencePromptQueueModule (upval), Images (upval), ResourceAttachments (upval)
				if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then
					local IsCurrent = Attempt.isCurrent()
					Attempt.release()
					
					if not IsCurrent then
						if UseStateResult6.current == LiveAssistantTurn and UseRefResult5.current == Current2 then
							UseResult3(nil)
							UseRefResult8.current = nil
							UseStateResult2_2(nil)
							
							if Current1.placeId ~= nil then
								UseResult6(Current1.placeId, "Idle")
							end
						end
						if Callback2 ~= nil then
							Callback2()
						end
						return
					end
				end
				UseResult26(Current2, p10, p7, if FFlagBuildExperiencePromptQueueModule and p7 == nil then nil else Images, if FFlagBuildExperiencePromptQueueModule and p7 == nil then nil else ResourceAttachments, Current1)
				
				if Callback2 ~= nil then
					Callback2()
				end
			end, Callback8(Current2), UseResult, UseRef1, v13, if FFlagBuildExperienceModelPickerModule then p9 else nil, if FFlagBuildExperienceModelPickerModule and p9 ~= nil then p9.sessionId else nil, if FFlagBuildExperienceModelPickerModule and Attempt ~= nil then function(): boolean
				-- upvalues: Attempt (upval)
				return not Attempt.isCurrent()
			end else nil, Selection, Data, if FFlagBuildChatPromptAttachmentTelemetryModule then {
				images = Images,
				resourceAttachments = ResourceAttachments
			} else nil)
			
			if Current1.placeId ~= nil then
				UseResult6(Current1.placeId, "Loading")
			end
			UseResult3(LiveAssistantTurn, Current1)
			UseChatScrollModuleResult.scrollToBottomAfterSend()
			LiveAssistantTurn.start()
		end
		
		if not FFlagBuildExperienceModelPickerModule then
			startAdmitted(nil)
			
			return
		end
		local UseRefResult1 = UseRefResult6
		local Callback: (any) -> () = Callback1
		Attempt = Attempt or BeginBuildModelSendModule(if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry, CreatorCreditModule.getCreatorCreditStore(false), CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(Current1.getCasSessionId()) or v4), if IsEnabled and v4 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(Current1.getCasSessionId()) or v4, false) else nil)
		
		if Attempt ~= nil then
			local Attempt1 = Attempt
			local Current3 = {
				started = false,
				attempt = Attempt1,
				onTerminal = Callback2,
				restoreDraft = Callback5
			}
			UseRefResult1.current = Current3
			Callback(true)
			local ClockTime = os.clock()
			local ChatOpenIdForUniverse = if FFlagBuildExperiencePaywallBlockTelemetryModule and FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(Current1.universeId) else nil
			task.spawn(function()
				-- upvalues: Attempt1 (copy), Current1 (copy), UseRefResult5 (upval), Current2 (copy), UseRefResult1 (copy), Current3 (copy), Callback (copy), UseStateResult2_2 (upval), LocalizationStringsModule (upval), CreatorAgentChatModule1 (upval), GetBuildCreatorCreditRefreshStoreModule (upval), OnPromptFailure (upval), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), Images (copy), ResourceAttachments (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), ClockTime (copy), Callback5 (copy), UseResult5 (upval), UseContextResult (upval), Callback2 (copy), startAdmitted (copy)
				local Success, Result, Result3 = pcall(Attempt1.prepare, Current1)
				local Inverted: boolean = not Attempt1.isCurrent() or UseRefResult5.current ~= Current2
				
				if not Inverted and Success and Result ~= nil then
					Callback(false)
					Current3.started = true
					startAdmitted(Result)
					
					return
				end
				Attempt1.release()
				
				if UseRefResult1.current == Current3 then
					UseRefResult1.current = nil
					Callback(false)
					UseStateResult2_2(nil)
				end
				if Inverted then
					if UseRefResult5.current == Current2 and Callback5 ~= nil then
						Callback5(true)
					end
				else
					local ChatDefaultFailure = LocalizationStringsModule.CHAT_DEFAULT_FAILURE
					
					if Success and Result3 ~= nil then
						if Result3.kind == "setup" then
							ChatDefaultFailure = CreatorAgentChatModule1.getPromptFailureComposerError({
								isContentPolicy = false,
								errorCode = Result3.errorCode,
								setupStage = if Result3.setupError and Result3.setupError.stage ~= "session_load" then Result3.setupError.stage else nil
							})
						elseif Result3.kind == "unavailable" then
							ChatDefaultFailure = LocalizationStringsModule.MODEL_PICKER_UNAVAILABLE
						elseif Result3.kind == "denied" then
							ChatDefaultFailure = LocalizationStringsModule.CHAT_ERROR_OUT_OF_CREDITS
							GetBuildCreatorCreditRefreshStoreModule(false).refresh()
						end
						if OnPromptFailure ~= nil then
							OnPromptFailure(Result3.errorCode, Result3.reason)
						end
					end
					if FFlagBuildExperiencePaywallBlockTelemetryModule then
						local Data = {
							universeId = Current1.universeId,
							placeId = Current1.placeId,
							conversationId = Current1.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse
						}
						SendBuildExperienceEventModule("SEND_PROMPT_START", Data, if FFlagBuildChatPromptAttachmentTelemetryModule then GetPromptStartParametersModule({
							images = Images,
							resourceAttachments = ResourceAttachments
						}, false) elseif FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
							isInExperience = if game.GameId == 0 then "false" else "true"
						} else nil)
						local AdmissionFailureTelemetryParameters = CreatorAgentChatModule1.getAdmissionFailureTelemetryParameters(if Success then Result3 else nil, ChatDefaultFailure, (math.round((os.clock() - ClockTime) * 1000)))
						
						if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
							AdmissionFailureTelemetryParameters.isInExperience = if game.GameId == 0 then "false" else "true"
						end
						SendBuildExperienceEventModule("SEND_PROMPT_FAILED", Data, AdmissionFailureTelemetryParameters)
					end
					if Callback5 ~= nil then
						Callback5(false)
					end
					UseResult5(UseContextResult:Format(ChatDefaultFailure))
				end
				if Callback2 ~= nil then
					Callback2(if Inverted or not Success or Result3 == nil or Result3.kind ~= "denied" then nil else "denied")
				end
			end)
		elseif Callback2 ~= nil then
			Callback2()
		end
	end
	
	local UseResult28 = UseResult16
	local UseCallbackFunction1 = SessionId
	local UseResult29 = {
		UseBuildModelSessionModuleResult, v4, UseRefResult6, UseMemoResult1,
		Callback1, UseResult5, UseContextResult, OnPromptFailure, UseResult26,
		UseResult6, UseChatScrollModuleResult, UseResult3, UseStateResult2_2,
		Callback8, UseResult, UseRef, UseResult28, UseCallbackFunction1,
		if FFlagSendTemplateContextWithPromptModule then UseRefResult else nil
	}
	UseCallbackFunction = UseCallbackFunction(UseRefResult30, UseResult29)
	UseRefResult30 = ReactModule.useRef(Current4.latestSequenceId)
	UseRefResult30.current = Current4.latestSequenceId
	UseResult28 = UseAgentRollbackRequestModule({
		universeId = UniverseId,
		placeId = PlaceId,
		session = UseMemoResult,
		activeTurnHandleRef = UseStateResult6,
		startRollbackTurn = ReactModule.useCallback(function(p6, Callback1, Callback: () -> ())
			-- upvalues: UseMemoResult (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult6 (ref), UseChatScrollModuleResult (copy), UseRefResult5 (copy), UseStateResult2_3 (copy), BuildAgentRollbackPromptModule (upval), UseCallbackFunction (copy), UseRefResult30 (copy)
			if UseMemoResult == nil then
				Callback()
				
				return
			end
			if FFlagBuildExperienceModelPickerModule then
				local Current = UseRefResult6.current
				
				if Current ~= nil and not Current.started and Current.attempt.isCurrent() then
					Callback()
					
					return
				end
			end
			UseChatScrollModuleResult.captureStickToBottomForSend()
			UseRefResult5.current += 1
			local Current = UseRefResult5.current
			UseStateResult2_3(nil)
			local AgentRollbackPromptModule = BuildAgentRollbackPromptModule(p6.versionNumber, p6.noteTitle, p6.noteDescription)
			UseCallbackFunction(UseMemoResult, AgentRollbackPromptModule, AgentRollbackPromptModule, nil, nil, Current, UseRefResult30.current, nil, function()
				-- upvalues: UseChatScrollModuleResult (upval), Callback1 (copy)
				UseChatScrollModuleResult.scrollToBottomUnconditionally()
				Callback1()
			end, Callback)
		end, {
			UseMemoResult,
			UseRefResult6,
			UseChatScrollModuleResult,
			UseStateResult2_3,
			UseCallbackFunction
		})
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult7 (copy), UseRefResult4 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult5 (copy), UseRefResult8 (copy), UseResult28 (copy), UseResult6 (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult6 (ref), UseResult3 (copy), UseStateResult2_2 (copy), UseStateResult2_3 (copy)
		if UseStateResult7 ~= nil then
			local Current = UseRefResult4.current
			local SessionId1 = SessionId
			
			if Current == nil or Current.session ~= UseMemoResult or SessionId1 ~= nil and SessionId1 ~= "" and (Current.sessionId ~= SessionId1 and (Current.sessionId ~= nil or Current.session.getCasSessionId() ~= SessionId1)) then
				local Current1 = UseRefResult4.current
				UseRefResult5.current += 1
				UseRefResult8.current = nil
				
				if UseResult28.stopRequestBeforeReceipt(UseStateResult7) then
					if Current1 ~= nil and Current1.session.placeId ~= nil then
						UseResult6(Current1.session.placeId, "Idle")
					end
				else
					UseStateResult7.detach()
					
					if FFlagBuildExperienceModelPickerModule then
						local UseRefResult = UseRefResult6
						local Current2 = UseRefResult.current
						
						if Current2 ~= nil and Current2.started then
							Current2.attempt.unlockSelection()
							UseRefResult.current = nil
						end
					end
				end
				UseResult3(nil, nil)
				UseStateResult2_2(nil)
				UseStateResult2_3(nil)
			end
		end
	end, {
		UseMemoResult, SessionId, UseStateResult7, UseResult3, UseResult28, UseResult6,
		UseRefResult6
	})
	UseResult29 = ReactModule.useCallback(function(Text, p6, Images, ResourceAttachments, Current, AfterSequenceId, p7, p8, p9)
		-- upvalues: UseStateResult2_2 (copy), FFlagBuildExperienceModelPickerModule (upval), p1 (copy), GetBuildModelSelectionStoreModule (upval), v2 (ref), UseMemoResult1 (ref), UseBuildModelSessionModuleResult (ref), FFlagBuildExperienceChatOpenIdModule (upval), CreatorAgentChatModule (upval), UniverseCreateModule (upval), GetDefaultTemplatePlaceIdModule (upval), Debug (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), UseRefResult5 (copy), UniverseConfigurationModule (upval), UseSignalStateResult (ref), UseStateResult2 (copy), CreatorAgentChatStore (copy), SessionId (ref), IsEnabled (upval), v4 (ref), v5 (ref), UseCallbackFunction (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), UseResult3 (copy), UseResult17 (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult14 (copy), UseRefResult28 (copy), UseRefResult25 (copy), Callback1 (ref), UseResult4 (copy), FormatResult (copy)
		UseStateResult2_2({
			text = Text,
			images = Images,
			resourceAttachments = ResourceAttachments,
			afterSequenceId = AfterSequenceId
		})
		local Callback2 = nil
		local UniverseId = nil
		
		if FFlagBuildExperienceModelPickerModule and p1.modelSelectionDraftId ~= nil then
			Callback2 = GetBuildModelSelectionStoreModule(false).retainDraftForCreation(p1.modelSelectionDraftId)
		end
		local Callback: (any) -> () = v2
		local UseMemoResult = UseMemoResult1
		local Entry = if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry
		
		local function canConfigure(): boolean --[[ Line: 3163 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Entry (copy)
			return Entry ~= nil and Entry.getSelection(false) ~= nil
		end
		
		if UseMemoResult ~= nil then
			UseMemoResult.pending = true
			Callback(true)
		end
		local ClockTime = os.clock()
		local Data = nil
		local ChatOpenIdForUniverse = if FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(nil) else nil
		local Promise = UniverseCreateModule.getUniverseCreateStore().createUniverse({
			isPublish = true,
			templatePlaceId = GetDefaultTemplatePlaceIdModule()
		}):andThen(function(Result)
			-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UniverseId (ref), Debug (upval), ClockTime (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Data (ref), Entry (copy), UseRefResult5 (upval), Current (copy), UniverseConfigurationModule (upval), UseMemoResult (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p7 (copy), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v4 (upval), v5 (upval), UseCallbackFunction (upval), Text (copy), p6 (copy), Images (copy), ResourceAttachments (copy), AfterSequenceId (copy), p8 (copy), p9 (copy), canConfigure (copy)
			if FFlagBuildExperienceModelPickerModule then
				UniverseId = Result.universeId
			end
			Debug.log("info", "build_experience create_universe succeeded", {
				durationMs = math.floor((os.clock() - ClockTime) * 1000 + 0.5),
				universeId = Result.universeId,
				rootPlaceId = Result.rootPlaceId
			})
			
			if FFlagBuildExperiencePromptFailureTelemetry then
				Data = {
					universeId = Result.universeId,
					placeId = Result.rootPlaceId
				}
			end
			if if FFlagBuildExperienceModelPickerModule then not canConfigure() else UseRefResult5.current ~= Current then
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
					-- upvalues: FFlagBuildExperienceModelPickerModule (upval), Entry (upval), UseMemoResult (upval), UseRefResult5 (upval), Current (upval), Result (copy), UseSignalStateResult (upval), UseStateResult2 (upval), p1 (upval), p7 (upval), CreatorAgentChatStore (upval), SessionId (upval), IsEnabled (upval), CreatorAgentChatModule (upval), v4 (upval), v5 (upval), UseCallbackFunction (upval), Text (upval), p6 (upval), Images (upval), ResourceAttachments (upval), AfterSequenceId (upval), p8 (upval), p9 (upval), canConfigure (upval)
					if if FFlagBuildExperienceModelPickerModule then not canConfigure() or (UseMemoResult == nil or not UseMemoResult.mounted) else UseRefResult5.current ~= Current then
						return nil
					end
					local Data = {
						universeId = Result.universeId,
						placeId = Result.rootPlaceId
					}
					
					if FFlagBuildExperienceModelPickerModule then
						local Copy = table.clone(Data)
						Copy.accountId = UseSignalStateResult
						UseStateResult2(Copy)
					else
						UseStateResult2(Data)
					end
					if p1.onProjectResolved ~= nil then
						p1.onProjectResolved(Data)
					end
					if p7 ~= nil and not p7.isCurrent() then
						return nil
					end
					local SessionForProject = CreatorAgentChatStore.getSessionForProject(Result.universeId, Result.rootPlaceId, SessionId)
					
					if IsEnabled and (FFlagBuildExperienceModelPickerModule and CreatorAgentChatModule.experimentOverride.has(v4) or v5 ~= nil and v5.current) then
						SessionForProject.setPendingExperimentKey(v4)
					end
					UseCallbackFunction(SessionForProject, Text, p6, Images, ResourceAttachments, Current, AfterSequenceId, Text, nil, nil, nil, p7, p8, nil, p9)
					
					return nil
				end)
			end
		end):catch(function(Err)
			-- upvalues: Debug (upval), ClockTime (copy), UseRefResult5 (upval), Current (copy), p7 (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), Data (ref), FFlagBuildExperienceChatOpenIdModule (upval), ChatOpenIdForUniverse (copy), LocalizationStringsModule (upval), ChatConstantsModule (upval), RequestFailureKind (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), FFlagBuildChatPromptAttachmentTelemetryModule (upval), GetPromptStartParametersModule (upval), Images (copy), ResourceAttachments (copy), UseResult3 (upval), UseStateResult2_2 (upval), UseResult17 (upval), Text (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult14 (upval), UseRefResult28 (upval), UseRefResult25 (upval), Callback1 (upval), UseResult4 (upval), FormatResult (upval)
			Debug.log("warn", "build_experience create_or_configure_universe failed", {
				durationMs = math.floor((os.clock() - ClockTime) * 1000 + 0.5),
				error = Err
			})
			
			if UseRefResult5.current ~= Current or p7 ~= nil and not p7.isCurrent() then return end
			if FFlagBuildExperiencePromptFailureTelemetry then
				local RoundedClockTime = math.round((os.clock() - ClockTime) * 1000)
				local T = if Data == nil then {} else { universeId = Data.universeId, placeId = Data.placeId }
				
				if FFlagBuildExperienceChatOpenIdModule then
					T = {
						universeId = T.universeId,
						placeId = T.placeId,
						chatOpenId = ChatOpenIdForUniverse
					}
				end
				local Data1 = {
					isContentPolicy = "false",
					receivedResponse = "false",
					setupStage = if Data == nil then "create_universe" else "configure_universe",
					errorCopyKey = LocalizationStringsModule.CHAT_CREATE_UNIVERSE_ERROR,
					elapsedMs = tostring(RoundedClockTime),
					stalled = tostring(ChatConstantsModule.PROMPT_STALL_SECONDS * 1000 <= RoundedClockTime),
					failureKind = RequestFailureKind.Unknown
				}
				
				if typeof(Err) == "table" and typeof(Err.responseCode) == "number" then
					Data1.failureKind = RequestFailureKind.Http
					Data1.httpStatusCode = tostring(Err.responseCode)
				end
				if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
					Data1.isInExperience = if game.GameId == 0 then "false" else "true"
				end
				SendBuildExperienceEventModule("SEND_PROMPT_START", T, if FFlagBuildChatPromptAttachmentTelemetryModule then GetPromptStartParametersModule({
					images = Images,
					resourceAttachments = ResourceAttachments
				}, false) elseif FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
					isInExperience = if game.GameId == 0 then "false" else "true"
				} else nil)
				SendBuildExperienceEventModule("SEND_PROMPT_FAILED", T, Data1)
			end
			UseResult3(nil)
			UseStateResult2_2(nil)
			UseResult17(Text)
			
			if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then
				UseResult14(Text)
			end
			if Images ~= nil then
				UseRefResult28.current(Images)
			end
			if ResourceAttachments ~= nil then
				UseRefResult25.current(ResourceAttachments)
			end
			if p7 ~= nil then
				p7.release()
				Callback1(false)
			end
			UseResult4(FormatResult)
		end)
		
		if FFlagBuildExperienceModelPickerModule then
			Promise:finally(function()
				-- upvalues: Callback2 (ref), UniverseId (ref), UseMemoResult (copy), Callback (copy)
				if Callback2 ~= nil then
					Callback2(UniverseId)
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
		UseMemoResult1, UseBuildModelSessionModuleResult, v2, Callback1, SessionId,
		CreatorAgentChatStore, p1.onProjectResolved, p1.modelSelectionDraftId,
		UseResult3, UseResult17, UseResult4, UseStateResult2, UseSignalStateResult,
		UseStateResult2_2, UseCallbackFunction, FormatResult, v4, v5, UseResult14
	})
	UseCallbackFunction1 = ReactModule.useCallback
	
	local function CanStop(p6): boolean
		-- upvalues: UseStateResult (copy), UseMemoResult1 (ref), UseRefResult9 (copy), UseRefResult20 (copy), UseRefResult21 (copy), FFlagBuildChatAttachTextFilesModule (upval), ChatTypesModule (upval), FFlagBuildChatPasteAsAttachmentModule (upval), PastedTextAttachmentModule (upval), UseResult17 (copy), UseRefResult4 (copy), UseMemoResult (copy), SessionId (ref), UseStateResult6 (copy), IsAssistantResponding (copy), IsIsLibraryChat (copy), UseRefResult23 (copy), UseChatScrollModuleResult (copy), p1 (copy), UniverseId (ref), PlaceId (ref), AgentRollbackRequestStoreModule (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult14 (copy), UseRefResult28 (copy), UseRefResult25 (copy), FFlagBuildExperienceModelPickerModule (upval), UseResult4 (copy), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v4 (ref), IsEnabled (upval), UseRefResult6 (ref), Callback1 (ref), UseRefResult5 (copy), UseStateResult2_3 (copy), UseResult13 (copy), FFlagSendTemplateContextWithPromptModule (upval), UseRefResult (copy), Messages (copy), UseResult9 (copy), UseResult29 (copy), Current4 (copy), UseCallbackFunction (copy), FFlagBuildExperienceLibrary (upval), buildPromptBlocks (upval), Callback9 (ref), sessionOwnerMatches (upval)
		if not UseStateResult then
			return false
		end
		if UseMemoResult1 ~= nil and UseMemoResult1.pending then
			return false
		end
		local Replaced = string.gsub(UseRefResult9.current, "^%s*(.-)%s*$", "%1")
		local Current = UseRefResult20.current
		local Current1 = UseRefResult21.current
		
		if Replaced == "" and #Current == 0 and not (if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(Current1) else FFlagBuildChatPasteAsAttachmentModule and PastedTextAttachmentModule.hasPastedText(Current1)) then
			UseResult17("")
			
			return false
		end
		for _, Value in Current do
			if Value.uri == nil or Value.uploadStatus == "uploading" or Value.uploadStatus == "failed" then
				return false
			end
		end
		if FFlagBuildChatAttachTextFilesModule and ChatTypesModule.hasPendingResourceAttachment(Current1) then
			return false
		end
		local Current2 = UseRefResult4.current
		local SessionId1 = SessionId
		local SessionOwnerMatchesResult: boolean = sessionOwnerMatches(Current2, UseMemoResult, SessionId1)
		local Current3 = if SessionOwnerMatchesResult then UseStateResult6.current else nil
		
		if IsAssistantResponding or IsIsLibraryChat and Current3 ~= nil then
			if #Current > 0 or #Current1 > 0 then
				return false
			end
			if Current3 == nil or not Current3.trySubmitComposerText(Replaced) then
				return false
			end
			UseResult17("")
			
			if UseRefResult23.current then
				UseRefResult23.current.releaseFocus()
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
			local function restoreDraft(p7)
				-- upvalues: UseRefResult9 (upval), UseRefResult20 (upval), UseRefResult21 (upval), UseResult17 (upval), Replaced (copy), BuildAppStorageKeyEngineFeature (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult14 (upval), UseRefResult28 (upval), Current (copy), UseRefResult25 (upval), Current1 (copy)
				if p7 and (UseRefResult9.current ~= "" or #UseRefResult20.current > 0 or #UseRefResult21.current > 0) then return end
				UseResult17(Replaced)
				
				if BuildAppStorageKeyEngineFeature and FFlagBuildExperiencePromptQueueModule then
					UseResult14(Replaced)
				end
				UseRefResult28.current(Current)
				UseRefResult25.current(Current1)
			end
			
			local Attempt = nil
			
			if FFlagBuildExperienceModelPickerModule then
				UseResult4(nil)
				local Entry = if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry
				local CreatorCreditStore = CreatorCreditModule.getCreatorCreditStore(false)
				local PromptExperiment = CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v4)
				local InternalSelection = if IsEnabled and v4 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()) or v4, false) else nil
				Attempt = BeginBuildModelSendModule(Entry, CreatorCreditStore, PromptExperiment, InternalSelection)
				
				if Attempt == nil then
					return false
				end
				UseRefResult6.current = {
					started = false,
					attempt = Attempt,
					restoreDraft = restoreDraft
				}
				Callback1(true)
			end
			UseChatScrollModuleResult.captureStickToBottomForSend()
			UseRefResult5.current += 1
			local Current5 = UseRefResult5.current
			UseStateResult2_3(nil)
			
			if BuildAppStorageKeyEngineFeature then
				UseResult13(if FFlagBuildExperiencePromptQueueModule then "" else Replaced)
			end
			local SnapshotResult = nil
			
			if FFlagSendTemplateContextWithPromptModule and p1.ftuxChipSelection ~= nil then
				SnapshotResult = p1.ftuxChipSelection.snapshot(Replaced)
				local Current6 = UseRefResult.current
				
				if SnapshotResult == nil and (Current6 ~= nil and Current6.session == UseMemoResult and #Messages == 0) then
					local Copy = table.clone(Current6.selection)
					Copy.typedText = Current6.selection.typedText or Replaced ~= Current6.promptText
					SnapshotResult = Copy
				end
				if SnapshotResult == nil then
					UseRefResult.current = nil
				else
					UseRefResult.current = {
						session = UseMemoResult,
						promptText = Replaced,
						selection = SnapshotResult
					}
				end
			end
			UseResult9("")
			UseRefResult28.current({})
			UseRefResult25.current({})
			
			if UseRefResult23.current then
				UseRefResult23.current.releaseFocus()
			end
			local function startPrompt(Replaced1, p7)
				-- upvalues: NoUniverseId (copy), UseResult29 (upval), Replaced (copy), Current1 (copy), Current5 (copy), Current4 (upval), Attempt (ref), FFlagBuildExperienceModelPickerModule (upval), restoreDraft (copy), SnapshotResult (ref), UseCallbackFunction (upval), UseMemoResult (upval), FFlagBuildExperienceLibrary (upval), p6 (copy)
				if NoUniverseId then
					UseResult29(Replaced, Replaced1, p7, Current1, Current5, Current4.latestSequenceId, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil, SnapshotResult)
				else
					UseCallbackFunction(UseMemoResult, Replaced, Replaced1, p7, Current1, Current5, Current4.latestSequenceId, Replaced, nil, nil, if FFlagBuildExperienceLibrary then p6 else nil, Attempt, if FFlagBuildExperienceModelPickerModule then restoreDraft else nil, nil, SnapshotResult)
				end
			end
			
			if #Current == 0 and #Current1 == 0 then
				startPrompt(Replaced, nil)
				
				return true
			else
				local PromptBlocks, PromptBlocks2 = buildPromptBlocks(Replaced, Current, Current1)
				Callback9(PromptBlocks2)
				startPrompt(PromptBlocks, PromptBlocks2)
				
				return true
			end
		end
	end
	
	local UseResult27 = UseResult13
	local NoAutoFocusComposer: () -> string? = UseResult14
	local NoAutoFocusComposer1 = UseResult29
	local UseResult19 = UseCallbackFunction
	local UseMemoResult3 = p1.createUniverseOnFirstPrompt
	local UseMemoResult4 = p1.ftuxChipSelection
	local UseRefResult31 = {
		UseStateResult, UseMemoResult1, UseBuildModelSessionModuleResult, v4,
		UseRefResult6, Callback1, UseResult4, UseMemoResult, SessionId, UniverseId,
		PlaceId, IsAssistantResponding, IsIsLibraryChat, UseChatScrollModuleResult,
		UseResult17, UseResult9, UseResult27, NoAutoFocusComposer,
		NoAutoFocusComposer1, UseResult19, UseMemoResult3, UseMemoResult4,
		if FFlagSendTemplateContextWithPromptModule then UseRefResult else nil,
		if FFlagSendTemplateContextWithPromptModule then Messages else nil,
		UseStateResult2_3, Current4, AgentRollbackRequestStoreModule
	}
	UseCallbackFunction1 = UseCallbackFunction1(CanStop, UseRefResult31)
	CanStop = UseStateResult8 ~= nil or (UseSignalStateResult5 or FFlagBuildExperienceModelPickerModule and Enabled1)
	UseRefResult31 = if FFlagBuildExperiencePromptQueueModule then ReactModule.useRef(nil) else Config
	UseSignalStateResult5 = nil
	
	if Current then
		UseResult27 = ReactModule.useCallback(function(Callback)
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
			end
		end, { UseMemoResult })
		
		NoAutoFocusComposer = function(): string?
			-- upvalues: UseStateResult (copy), UseMemoResult (copy), UseMemoResult1 (ref), IsAssistantResponding (copy), UseStateResult6 (copy), UseRefResult4 (copy), SessionId (ref), PlaceId (ref), AgentRollbackRequestStoreModule (copy), FFlagBuildExperienceModelPickerModule (upval), UseRefResult6 (ref), sessionOwnerMatches (upval)
			if not UseStateResult then
				return "read_only"
			end
			if UseMemoResult == nil then
				return "no_session"
			end
			if UseMemoResult1 ~= nil and UseMemoResult1.pending then
				return "project_creation"
			end
			if IsAssistantResponding then
				return "busy"
			end
			if UseStateResult6.current ~= nil then
				local Current = UseRefResult4.current
				local SessionId1 = SessionId
				
				if sessionOwnerMatches(Current, UseMemoResult, SessionId1) then
					return "busy"
				end
			end
			if PlaceId ~= nil and AgentRollbackRequestStoreModule.getIsPendingForPlaceId(PlaceId)(false) then
				return "rollback"
			end
			if FFlagBuildExperienceModelPickerModule then
				local Current = UseRefResult6.current
				
				if Current ~= nil and not Current.started and Current.attempt.isCurrent() then
					return "model_preparing"
				end
			end
			return nil
		end
		
		NoAutoFocusComposer1 = ReactModule.useCallback(function(p7)
			-- upvalues: NoAutoFocusComposer (copy), buildPromptBlocks (upval), Callback9 (ref), UseMemoResult (copy), FFlagBuildExperienceModelPickerModule (upval), BeginBuildModelSendModule (upval), UseBuildModelSessionModuleResult (ref), CreatorCreditModule (upval), CreatorAgentChatModule (upval), v4 (ref), IsEnabled (upval), UseRefResult6 (ref), Callback1 (ref), UseChatScrollModuleResult (copy), UseRefResult5 (copy), UseStateResult2_3 (copy), UseCallbackFunction (copy), Current4 (copy), FFlagBuildExperiencePromptQueueModule (upval), Set (upval)
			local NoAutoFocusComposerResult = NoAutoFocusComposer()
			
			if NoAutoFocusComposerResult ~= nil then
				return false, NoAutoFocusComposerResult
			end
			local Text = p7.text
			local List = {}
			
			if p7.images ~= nil then
				for _, Image in p7.images do
					table.insert(List, {
						uploadStatus = "uploaded",
						capture = Image.capture,
						uri = Image.uri,
						previewContent = Image.previewContent,
						aspectRatio = Image.aspectRatio
					})
				end
			end
			local ResourceAttachments = p7.resourceAttachments or {}
			local Text1 = Text
			local v13 = nil
			local v14 = nil
			
			if #List > 0 or #ResourceAttachments > 0 then
				Text1, v519 = buildPromptBlocks(Text, List, ResourceAttachments)
				Callback9(v13)
				v14 = ResourceAttachments
			end
			local Attempt = nil
			
			if FFlagBuildExperienceModelPickerModule then
				local Entry = if UseBuildModelSessionModuleResult == nil then nil else UseBuildModelSessionModuleResult.entry
				local CreatorCreditStore = CreatorCreditModule.getCreatorCreditStore(false)
				local PromptExperiment = CreatorAgentChatModule.experimentOverride.getPromptExperiment(CreatorAgentChatModule.experimentOverride.getKey(UseMemoResult.getCasSessionId()) or v4)
				local InternalSelection = if IsEnabled and v4 ~= nil then CreatorAgentChatModule.experimentOverride.getInternalSelection(CreatorAgentChatModule.experimentOverride.getKey(UseMemoResult.getCasSessionId()) or v4, false) else nil
				Attempt = BeginBuildModelSendModule(Entry, CreatorCreditStore, PromptExperiment, InternalSelection)
				
				if Attempt == nil then
					return false, "model_unavailable"
				end
				UseRefResult6.current = { started = false, attempt = Attempt }
				Callback1(true)
			end
			UseChatScrollModuleResult.captureStickToBottomForSend()
			UseRefResult5.current += 1
			local Current = UseRefResult5.current
			UseStateResult2_3(nil)
			local Flag = false
			
			local function finish(p8, p9)
				-- upvalues: Flag (ref), p7 (copy)
				if not Flag then
					Flag = true
					p7.onFinished(p8, p9)
				end
			end
			
			UseCallbackFunction(UseMemoResult, Text, Text1, v13, v14, Current, Current4.latestSequenceId, nil, nil, function(p8)
				-- upvalues: Flag (ref), p7 (copy)
				local Denied: string = if p8 == "denied" then "denied" else "not_started"
				
				if not Flag then
					Flag = true
					p7.onFinished(nil, Denied)
				end
			end, nil, Attempt, nil, {
				onReceived = p7.onReceived,
				queueClaimId = if p7.queueClaim == nil then nil else p7.queueClaim.claimId,
				onCompleted = function(p8, p9)
					-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), p7 (copy), Set (upval), Flag (ref)
					local Ambiguous = nil
					
					if p9 ~= nil then
						Ambiguous = p9.setupStage or ((if p9.isContentPolicy then "content_policy" else nil) or ((if p9.errorCode == nil then nil else `rpc_{p9.errorCode}`) or "prompt_failed"))
						
						if FFlagBuildExperiencePromptQueueModule and p7.queueClaim ~= nil then
							Ambiguous = if p9.setupStage == nil then if p9.queueConflictReason == nil then if p9.errorCode == nil or Set[p9.errorCode] ~= true then "ambiguous" else `rpc_{p9.errorCode}` else `conflict_{p9.queueConflictReason}` else p9.setupStage
						end
					end
					if not Flag then
						Flag = true
						p7.onFinished(p8, Ambiguous)
					end
				end
			})
			
			return true, nil
		end, {
			UseStateResult, UseMemoResult, SessionId, UseMemoResult1,
			IsAssistantResponding, PlaceId, AgentRollbackRequestStoreModule,
			UseBuildModelSessionModuleResult, UseRefResult6, Callback1, v4,
			UseChatScrollModuleResult, UseStateResult2_3, UseCallbackFunction, Current4
		})
		UseResult19 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult31 (ref)
			local CurrentFunction: () -> () = UseRefResult31.current
			
			if CurrentFunction ~= nil then
				CurrentFunction()
			end
		end, {})
		UseSignalStateResult5 = ReactModule.useMemo(function()
			-- upvalues: CasSessionId (copy), NoAutoFocusComposer1 (copy), CanSendWhileResponding (copy), CanStop (copy), UseResult19 (copy), UseResult27 (copy)
			return {
				casSessionId = CasSessionId,
				send = NoAutoFocusComposer1,
				isAwaitingUser = CanSendWhileResponding,
				canStop = CanStop,
				stop = UseResult19,
				refreshHistory = UseResult27
			}
		end, {
			UseResult27, CasSessionId, NoAutoFocusComposer1, CanSendWhileResponding,
			CanStop, UseResult19, UseStateResult, IsAssistantResponding, UseMemoResult1
		})
	end
	UseResult27 = ReactModule.useCallback
	
	NoAutoFocusComposer = function()
		-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UseRefResult6 (ref), Callback1 (ref), UseRefResult5 (copy), UseStateResult2_2 (copy), UseRefResult4 (copy), UseMemoResult (copy), SessionId (ref), UseStateResult6 (copy), UseResult28 (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), FFlagBuildExperiencePromptQueueModule (upval), UseResult3 (copy), UseRefResult8 (copy), FFlagBuildExperienceRestoreStoppedPromptModule (upval), UseRefResult17 (ref), UseStateResult5 (copy), UseRefResult9 (copy), Current4 (copy), UseResult17 (copy), UseRefResult20 (copy), UseRefResult28 (copy), UseRefResult21 (copy), UseRefResult25 (copy), UseStateResult2_3 (copy), FFlagBuildExperienceResumeAfterStopModule (upval), FFlagBuildExperienceOpenTurnResumeModule (upval), PlaceId (ref), UseResult6 (copy), sessionOwnerMatches (upval)
		if FFlagBuildExperienceModelPickerModule then
			local UseRefResult = UseRefResult6
			local Current = UseRefResult.current
			
			if Current ~= nil and not Current.started then
				Current.attempt.release()
				UseRefResult.current = nil
				Callback1(false)
				
				if not Current.started then
					UseRefResult5.current += 1
					UseStateResult2_2(nil)
					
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
		local Current1 = UseRefResult4.current
		local SessionId1 = SessionId
		local SessionOwnerMatchesResult: boolean = sessionOwnerMatches(Current1, UseMemoResult, SessionId1)
		local Current2 = if SessionOwnerMatchesResult then UseStateResult6.current else nil
		
		if Current2 == nil then
			UseResult28.cancelRequestBeforeTurnStarts()
			
			return
		end
		if FFlagBuildExperienceModelPickerModule then
			if FFlagBuildExperiencePromptFailureTelemetry and Current2.reportUserStop ~= nil then
				Current2.reportUserStop()
			end
			Current2.stop()
		else
			local Current = UseRefResult5.current
			UseRefResult5.current += 1
			
			if FFlagBuildExperiencePromptFailureTelemetry and Current2.reportUserStop ~= nil then
				Current2.reportUserStop()
			end
			local HasPromptGoneOut = FFlagBuildExperiencePromptQueueModule and (Current2.hasPromptGoneOut ~= nil and Current2.hasPromptGoneOut())
			
			if not UseResult28.stopRequestBeforeReceipt(Current2) then
				Current2.stop()
			end
			UseResult3(nil)
			UseRefResult8.current = nil
			
			if FFlagBuildExperienceRestoreStoppedPromptModule and not HasPromptGoneOut and UseRefResult17 ~= nil and UseRefResult17.current ~= Current and UseStateResult5 ~= nil and UseRefResult9.current == "" and Current4.isAwaitingUserMessageEcho then
				UseResult17(UseStateResult5.text)
				
				if UseStateResult5.images ~= nil and #UseRefResult20.current == 0 then
					UseRefResult28.current(UseStateResult5.images)
				end
				if UseStateResult5.resourceAttachments ~= nil and #UseRefResult21.current == 0 then
					UseRefResult25.current(UseStateResult5.resourceAttachments)
				end
			end
			UseStateResult2_2(nil)
			UseStateResult2_3({
				session = UseMemoResult,
				sessionId = UseMemoResult.getCasSessionId(),
				startSequenceId = if FFlagBuildExperienceResumeAfterStopModule or FFlagBuildExperienceOpenTurnResumeModule then Current4.activeTurnStartSequenceId or Current4.openTurnStartSequenceId else Current4.activeTurnStartSequenceId,
				baselineSequenceId = if FFlagBuildExperienceResumeAfterStopModule then Current4.latestSequenceId else nil
			})
			
			if PlaceId ~= nil then
				UseResult6(PlaceId, "Idle")
			end
		end
	end
	
	UseResult19 = UseRefResult6
	UseMemoResult3 = Callback1
	UseMemoResult4 = UseMemoResult
	local UseResult20 = SessionId
	local Selection = PlaceId
	local Current2 = UseResult6
	local AnchorToInstance = UseResult3
	NoAutoFocusComposer1 = {
		UseResult19, UseMemoResult3, UseMemoResult4, UseResult20, Selection, Current2,
		AnchorToInstance, UseStateResult2_2, UseStateResult2_3, Current4, UseResult28,
		if FFlagBuildExperienceRestoreStoppedPromptModule then UseStateResult5 else nil,
		if FFlagBuildExperienceRestoreStoppedPromptModule then UseResult17 else nil
	}
	UseResult27 = UseResult27(NoAutoFocusComposer, NoAutoFocusComposer1)
	
	if FFlagBuildExperiencePromptQueueModule then
		UseRefResult31.current = UseResult27
	end
	NoAutoFocusComposer = p1.autoFocusComposer == nil or p1.autoFocusComposer
	NoAutoFocusComposer1 = if p1.focusComposerWhen == nil then NoAutoFocusComposer else p1.focusComposerWhen
	ReactModule.useEffect(function()
		-- upvalues: NoAutoFocusComposer (copy), NoAutoFocusComposer1 (copy), UseRefResult23 (copy)
		if NoAutoFocusComposer and NoAutoFocusComposer1 then
			local Flag = false
			
			local function v540()
				-- upvalues: Flag (ref)
				return Flag
			end
			
			local Count = 8
			
			local function tryFocus()
				-- upvalues: v540 (copy), UseRefResult23 (copy), Count (ref), tryFocus (copy)
				if v540() then return end
				local Current = UseRefResult23.current
				
				if Current then
					Current.focus()
					
					return
				end
				Count -= 1
				
				if Count > 0 then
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
	UseResult19 = ReactModule.useCallback(function(p7)
		-- upvalues: PlaceId (ref), UseStateResult1 (copy), LaunchPlaytestWithLoadingStateModule (upval)
		if PlaceId == nil then return end
		local v13 = if game.GameId == 0 then function()
			-- upvalues: UseStateResult1 (upval)
			UseStateResult1.current = true
		end else nil
		
		if LaunchPlaytestWithLoadingStateModule(PlaceId, p7, true, v13) and v13 ~= nil then
			UseStateResult1.current = false
		end
	end, { PlaceId, UseStateResult1 })
	UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult4 (copy), UseResult4 (copy)
		local OnAnswerSelectedByToolCallId = {}
		
		for i, Value in UseSignalStateResult4.onAnswerSelectedByToolCallId do
			OnAnswerSelectedByToolCallId[i] = function(p7, p8, p9)
				-- upvalues: UseResult4 (upval), Value (copy)
				UseResult4(nil)
				Value(p7, p8, p9)
			end
		end
		local OnAnswerConfirmedByToolCallId = {}
		
		for i1, Value1 in UseSignalStateResult4.onAnswerConfirmedByToolCallId do
			OnAnswerConfirmedByToolCallId[i1] = function()
				-- upvalues: UseResult4 (upval), Value1 (copy)
				UseResult4(nil)
				Value1()
			end
		end
		local OnAnswerBackByToolCallId = {}
		
		for i2, Value2 in UseSignalStateResult4.onAnswerBackByToolCallId do
			OnAnswerBackByToolCallId[i2] = function()
				-- upvalues: UseResult4 (upval), Value2 (copy)
				UseResult4(nil)
				Value2()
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
	end, { UseSignalStateResult4, UseResult4 })
	UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: GetActiveAnswerFormModule (upval), ActiveTurnState (copy), UseSignalStateResult3 (copy), UseMemoResult3 (copy)
		return GetActiveAnswerFormModule(ActiveTurnState, UseSignalStateResult3, UseMemoResult3)
	end, { ActiveTurnState, UseSignalStateResult3, UseMemoResult3 })
	UseResult20 = ReactModule.useCallback(function(p7, p8, p9)
		-- upvalues: UseStateResult6 (copy), UseRefResult4 (copy), UseMemoResult (copy), SessionId (ref), UseResult4 (copy), sessionOwnerMatches (upval)
		local Current = UseStateResult6.current
		
		if Current ~= nil then
			local Current1 = UseRefResult4.current
			local SessionId1 = SessionId
			
			if sessionOwnerMatches(Current1, UseMemoResult, SessionId1) then
				UseResult4(nil)
				
				return Current.trySubmitAnswerText(p7, p8, p9)
			end
		end
		return false
	end, { UseMemoResult, SessionId, UseResult4 })
	Selection = nil
	
	if FFlagSendTemplateContextWithPromptModule then
		Current2 = UseRefResult.current
		
		if Current2 ~= nil and Current2.session == UseMemoResult and #Messages == 0 then
			Selection = Current2.selection
		end
	end
	AnchorToInstance = if FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule then UseStateResult9 or UseAttachmentLoadErrorTextModuleResult else UseStateResult9
	AnchorToInstance = if FFlagBuildChatPasteAsAttachmentModule then UseResult22 else UseResult21
	AnchorToInstance = if FFlagBuildChatPasteAsAttachmentModule then UseResult23 else nil
	AnchorToInstance = if FFlagBuildChatAttachTextFilesModule then UseResult24 else nil
	AnchorToInstance = if FFlagBuildChatAttachPhotosModule then UseResult25 else nil
	AnchorToInstance = if FFlagBuildExperienceModelPickerModule then UseBuildModelSessionModuleResult ~= nil and UseBuildModelSessionModuleResult.hasObservedModels else nil
	AnchorToInstance = if FFlagBuildExperienceModelPickerModule and UseBuildModelSessionModuleResult ~= nil then UseBuildModelSessionModuleResult.models else nil
	AnchorToInstance = HasPendingResourceAttachment or FFlagBuildExperienceModelPickerModule and (Enabled or (Enabled1 or (if UseBuildModelSessionModuleResult == nil or not UseBuildModelSessionModuleResult.isBusy then UseStateResult9 ~= nil and not UseStateResult10 else not IsAssistantResponding or UseStateResult9 ~= nil and not UseStateResult10)))
	AnchorToInstance = if FFlagBuildExperienceChatAccordionScrollAnchorModule then UseChatScrollModuleResult.anchorToInstance else nil
	AnchorToInstance = if PlaceId == nil then nil else UseResult19
	AnchorToInstance = if Current then UseResult1 else nil
	Current2 = {
		currentSessionId = CasSessionId,
		internalTesting = InternalTesting,
		agentSpecVersion = PreviewHash,
		setAgentSpecVersion = UseResult2,
		messages = Messages,
		localToolActions = UseMemoResult3,
		ftuxRetrySelection = Selection,
		answerForm = UseMemoResult4,
		submitAnswerText = UseResult20,
		composerText = UseBindingResult,
		hasComposerText = Current1,
		composerErrorText = AnchorToInstance,
		fundingFailure = LoadError,
		setComposerText = UseResult17,
		setPrefilledComposerText = UseResult18,
		composerImages = UseStateResult11,
		setComposerImages = setComposerImages,
		retryComposerImage = retryComposerImage,
		composerResourceAttachments = UseStateResult12,
		findComposerResourceAttachmentIndexByUri = FindComposerResourceAttachmentIndexByUri,
		addComposerResourceAttachment = AnchorToInstance,
		addComposerPastedText = AnchorToInstance,
		addComposerPickedTextFiles = AnchorToInstance,
		addComposerPickedImages = AnchorToInstance,
		removeComposerResourceAttachmentAtIndex = addComposerPickedTextFiles,
		clearComposerResourceAttachments = clearComposerResourceAttachments,
		hasPreparedModelSession = AnchorToInstance,
		modelSessionModels = AnchorToInstance,
		isComposerSendBlocked = AnchorToInstance,
		isAssistantResponding = IsAssistantResponding,
		canStopAssistantResponse = CanStop,
		canSendWhileResponding = CanSendWhileResponding,
		sendMessage = UseCallbackFunction1,
		stopAssistantResponse = UseResult27,
		setScrollingFrame = UseChatScrollModuleResult.setScrollingFrame,
		anchorScrollToInstance = AnchorToInstance,
		textBoxRef = UseRefResult23,
		clockBinding = UseClockResult,
		playtestPlaceId = PlaceId,
		launchPlaytest = AnchorToInstance,
		hasPublishedTurn = IncludesPublishTool,
		subagentTaskState = SubagentTaskState,
		isHistoryHydrationComplete = NoIsLoading,
		isHistoryLoading = IsHydrateHistoryWhenMatch,
		isHistoryExhausted = IsHistoryExhausted,
		promptQueueSender = UseSignalStateResult5,
		serverQueueCapability = UseSignalStateResult2,
		setQueueRefusalHandler = AnchorToInstance
	}
	
	return Current2
end