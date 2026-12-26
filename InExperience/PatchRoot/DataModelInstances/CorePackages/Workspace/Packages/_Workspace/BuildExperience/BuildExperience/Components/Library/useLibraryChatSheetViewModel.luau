-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseChatPlaytestFooterModule = require(BuildExperience.Chat.useChatPlaytestFooter)
local UseChatSessionCoreModule = require(BuildExperience.Chat.useChatSessionCore)
local UseDictationTelemetryGranularityModule = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildLibraryAttachPhotosAndFilesModule = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local _ = require(BuildExperience.Components.ChatSheet.ChatSheetView)
local _ = require(BuildExperience.Components.ChatSheet.useChatSheetViewModel)
local GetAssistantBuildStoreModule = require(BuildExperience.Stores.GetAssistantBuildStore)
local GetCreatorAgentResumeStoreModule = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local GetLibraryStoreModule = require(BuildExperience.Stores.GetLibraryStore)
local GetCurrentExperienceProjectModule = require(BuildExperience.utils.getCurrentExperienceProject)
local UseLibraryChatComposerModule = require(script.Parent.useLibraryChatComposer)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local UseGamePermissionsModule = require(BuildExperience.useGamePermissions)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local UseBuildModelSelectionModule = require(BuildExperience.Chat.useBuildModelSelection)
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local UseChatSheetFundingRecoveryModule = require(BuildExperience.Components.ChatSheet.useChatSheetFundingRecovery)
local UsePromptQueueModule = if FFlagBuildExperiencePromptQueueModule then require(BuildExperience.PromptQueue.usePromptQueue) else nil

local function noop() end

return function(p1)
	-- upvalues: noop (copy), SignalsReactModule (copy), GetAssistantBuildStoreModule (copy), GetCreatorAgentResumeStoreModule (copy), GetCurrentExperienceProjectModule (copy), FFlagBuildCheckGamePermissionsModule (copy), UseGamePermissionsModule (copy), UseChatSessionCoreModule (copy), GetLibraryStoreModule (copy), FFlagBuildExperiencePromptQueueModule (copy), UsePromptQueueModule (copy), UseChatPlaytestFooterModule (copy), FFlagBuildExperienceModelPickerModule (copy), UseBuildModelSelectionModule (copy), UseLibraryChatComposerModule (copy), ReactModule (copy), ChatTypesModule (copy), UseChatSheetFundingRecoveryModule (copy), FFlagBuildExperienceComposerDictationModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), UseDictationTelemetryGranularityModule (copy), FoundationModule (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildChatAttachPhotosModule (copy)
	local OnClose = p1.onClose or noop
	local NoIsOpen = p1.isOpen == nil or p1.isOpen
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetAssistantBuildStoreModule().getIsDisabled)
	local CreatorAgentResumeStoreModule = GetCreatorAgentResumeStoreModule()
	local CurrentExperienceProjectModule = GetCurrentExperienceProjectModule()
	local UniverseId = p1.universeId or CurrentExperienceProjectModule.universeId
	local ChatPermissions = nil
	local NoCanEditOnBuild = false
	local Enabled = false
	
	if FFlagBuildCheckGamePermissionsModule then
		local UseGamePermissionsModuleResult, UseGamePermissionsModuleResult2 = UseGamePermissionsModule({ universeId = UniverseId })
		ChatPermissions = UseGamePermissionsModuleResult
		NoCanEditOnBuild = not UseGamePermissionsModuleResult.canEditOnBuild
		Enabled = UseGamePermissionsModuleResult2
	end
	local UseChatSessionCoreModuleResult = UseChatSessionCoreModule({
		autoFocusComposer = false,
		isLibraryChat = true,
		universeId = UniverseId,
		placeId = p1.placeId or CurrentExperienceProjectModule.placeId,
		sessionId = p1.sessionId,
		hydrateHistoryWhen = NoIsOpen,
		sendMessageWhen = not NoCanEditOnBuild,
		onPromptFailure = GetLibraryStoreModule().reportPromptFailure,
		enablesPromptQueue = if FFlagBuildExperiencePromptQueueModule then true else nil
	})
	local PromptQueue = nil
	
	if FFlagBuildExperiencePromptQueueModule then
		local UseIsOpenResult = GetLibraryStoreModule().useIsOpen()
		PromptQueue = UsePromptQueueModule(UseChatSessionCoreModuleResult, {
			universeId = UniverseId,
			isVisible = NoIsOpen or UseIsOpenResult
		})
	end
	local ChatSheetPlaytestCta = UseChatPlaytestFooterModule(UseChatSessionCoreModuleResult, "ChatSheetPlaytestCta")
	local UseBuildModelSelectionModuleResult = if FFlagBuildExperienceModelPickerModule then UseBuildModelSelectionModule(UniverseId, p1.modelSelectionDraftId, p1.modelPicker, UseChatSessionCoreModuleResult.modelSessionModels, UseChatSessionCoreModuleResult.hasPreparedModelSession, UseChatSessionCoreModuleResult.internalTesting) else nil
	local UseLibraryChatComposerModuleResult = UseLibraryChatComposerModule(UseChatSessionCoreModuleResult, NoIsOpen, NoCanEditOnBuild, UseBuildModelSelectionModuleResult, PromptQueue)
	ReactModule.useEffect(function()
		-- upvalues: NoIsOpen (copy), UseSignalStateResult (copy), OnClose (copy)
		if NoIsOpen and UseSignalStateResult then
			OnClose()
		end
	end, { NoIsOpen, UseSignalStateResult, OnClose })
	ReactModule.useEffect(function()
		-- upvalues: NoIsOpen (copy), CreatorAgentResumeStoreModule (copy), UniverseId (copy), p1 (copy)
		if not NoIsOpen then
			CreatorAgentResumeStoreModule.setActiveTarget(nil)
			
			return
		end
		CreatorAgentResumeStoreModule.setActiveTarget({ universeId = UniverseId, sessionId = p1.sessionId })
		
		return function()
			-- upvalues: CreatorAgentResumeStoreModule (upval)
			CreatorAgentResumeStoreModule.setActiveTarget(nil)
		end
	end, {
		CreatorAgentResumeStoreModule,
		NoIsOpen,
		UniverseId,
		p1.sessionId
	})
	local ComposerResourceAttachments = UseChatSessionCoreModuleResult.composerResourceAttachments
	local RemoveComposerResourceAttachmentAtIndexFunction = UseChatSessionCoreModuleResult.removeComposerResourceAttachmentAtIndex
	local SendMessage = if PromptQueue == nil then UseChatSessionCoreModuleResult.sendMessage else PromptQueue.onSend
	
	return {
		dictationSurface = if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then "library_sheet" else nil,
		getDictationTelemetryGranularity = if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then UseDictationTelemetryGranularityModule(UniverseId, p1.placeId or CurrentExperienceProjectModule.placeId, UseChatSessionCoreModuleResult.currentSessionId or p1.sessionId) else nil,
		isOpen = NoIsOpen,
		creatorCreditRecovery = if FFlagBuildExperienceModelPickerModule then UseChatSheetFundingRecoveryModule(UseChatSessionCoreModuleResult, UseBuildModelSelectionModuleResult, UniverseId, p1.placeId or CurrentExperienceProjectModule.placeId, p1.sessionId, NoIsOpen) else nil,
		onClose = OnClose,
		sheetComponent = FoundationModule.Sheet,
		snapPoints = p1.snapPoints,
		defaultSnapPointIndex = p1.defaultSnapPointIndex,
		messages = UseChatSessionCoreModuleResult.messages,
		localToolActions = UseChatSessionCoreModuleResult.localToolActions,
		answerForm = UseChatSessionCoreModuleResult.answerForm,
		onSubmitAnswerText = UseChatSessionCoreModuleResult.submitAnswerText,
		clockBinding = UseChatSessionCoreModuleResult.clockBinding,
		onPlaytest = ChatSheetPlaytestCta.onPlaytest,
		isPlaytestLoading = ChatSheetPlaytestCta.isPlaytestLoading,
		isHistoryLoading = UseChatSessionCoreModuleResult.isHistoryLoading or Enabled,
		scrollingFrameRef = UseChatSessionCoreModuleResult.setScrollingFrame,
		anchorScrollToInstance = UseChatSessionCoreModuleResult.anchorScrollToInstance,
		modelPicker = UseBuildModelSelectionModuleResult,
		composerText = UseChatSessionCoreModuleResult.composerText,
		composerErrorText = UseChatSessionCoreModuleResult.composerErrorText,
		onComposerChanged = UseChatSessionCoreModuleResult.setComposerText,
		composerImages = UseChatSessionCoreModuleResult.composerImages,
		onComposerImagesChanged = UseChatSessionCoreModuleResult.setComposerImages,
		onRetryComposerImage = UseChatSessionCoreModuleResult.retryComposerImage,
		composerResourceAttachments = UseChatSessionCoreModuleResult.composerResourceAttachments,
		onAddComposerPickedTextFiles = if FFlagBuildLibraryAttachPhotosAndFilesModule and FFlagBuildChatAttachTextFilesModule then UseChatSessionCoreModuleResult.addComposerPickedTextFiles else nil,
		onAddComposerPickedImages = if FFlagBuildLibraryAttachPhotosAndFilesModule and FFlagBuildChatAttachPhotosModule then UseChatSessionCoreModuleResult.addComposerPickedImages else nil,
		onRemoveComposerResourceAttachment = ReactModule.useCallback(function(p2)
			-- upvalues: ComposerResourceAttachments (copy), RemoveComposerResourceAttachmentAtIndexFunction (copy), GetLibraryStoreModule (upval), ChatTypesModule (upval)
			local ComposerResourceAttachment = ComposerResourceAttachments[p2]
			RemoveComposerResourceAttachmentAtIndexFunction(p2)
			
			if ComposerResourceAttachment ~= nil then
				GetLibraryStoreModule().reportChipEvent("Removed", {
					ChatTypesModule.getResourceAttachmentUri(ComposerResourceAttachment)
				})
			end
		end, {
			ComposerResourceAttachments,
			RemoveComposerResourceAttachmentAtIndexFunction
		}),
		onActivateComposerResourceAttachment = ReactModule.useCallback(function(p2)
			-- upvalues: ComposerResourceAttachments (copy), GetLibraryStoreModule (upval), ChatTypesModule (upval)
			local ComposerResourceAttachment = ComposerResourceAttachments[p2]
			
			if ComposerResourceAttachment ~= nil then
				GetLibraryStoreModule().reportChipEvent("Activated", {
					ChatTypesModule.getResourceAttachmentUri(ComposerResourceAttachment)
				})
			end
		end, { ComposerResourceAttachments }),
		isComposerSendBlocked = UseLibraryChatComposerModuleResult,
		tracksExternalComposerText = true,
		textBoxRef = UseChatSessionCoreModuleResult.textBoxRef,
		isAssistantResponding = UseChatSessionCoreModuleResult.isAssistantResponding,
		canStopAssistantResponse = UseChatSessionCoreModuleResult.canStopAssistantResponse,
		canSendWhileResponding = UseChatSessionCoreModuleResult.canSendWhileResponding,
		promptQueue = PromptQueue,
		allowsComposerTypingWhileResponding = true,
		isChatReadOnly = NoCanEditOnBuild,
		chatPermissions = ChatPermissions,
		reservesHandleSpace = true,
		onSend = ReactModule.useCallback(function(p2)
			-- upvalues: ComposerResourceAttachments (copy), ChatTypesModule (upval), SendMessage (copy), PromptQueue (ref), GetLibraryStoreModule (upval)
			local ResourceAttachmentUris = {}
			
			for _, ComposerResourceAttachment in ComposerResourceAttachments do
				table.insert(ResourceAttachmentUris, ChatTypesModule.getResourceAttachmentUri(ComposerResourceAttachment))
			end
			local SendMessageResult = SendMessage(p2)
			local WasLastSendQueuedResult = PromptQueue ~= nil and (PromptQueue.wasLastSendQueued ~= nil and PromptQueue.wasLastSendQueued())
			
			if SendMessageResult and not WasLastSendQueuedResult and #ResourceAttachmentUris > 0 then
				GetLibraryStoreModule().reportChipEvent("Sent", ResourceAttachmentUris)
			end
			return SendMessageResult
		end, { ComposerResourceAttachments, SendMessage, PromptQueue }),
		onStop = UseChatSessionCoreModuleResult.stopAssistantResponse,
		onOpenChat = noop
	}
end