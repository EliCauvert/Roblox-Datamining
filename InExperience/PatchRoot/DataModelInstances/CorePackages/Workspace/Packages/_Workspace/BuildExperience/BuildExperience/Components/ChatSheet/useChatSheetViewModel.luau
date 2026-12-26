-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local UseBuildModelSelectionModule = require(BuildExperience.Chat.useBuildModelSelection)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local GetRemainingImageAttachmentsModule = require(BuildExperience.Chat.getRemainingImageAttachments)
local UseChatPlaytestFooterModule = require(BuildExperience.Chat.useChatPlaytestFooter)
local UseBuildPromptDraftModule = require(BuildExperience.Chat.useBuildPromptDraft)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDeveloperProductContextModule = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local UseChatSessionCoreModule = require(BuildExperience.Chat.useChatSessionCore)
local UseDictationTelemetryGranularityModule = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local _ = require(BuildExperience.Components.Chat.createComposerDictationTelemetry)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local ResponsiveModule = require(Parent.Responsive)
local _ = require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal)
local GetAssistantBuildStoreModule = require(BuildExperience.Stores.GetAssistantBuildStore)
local GetCreatorAgentResumeStoreModule = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local GetPlayButtonStoreModule = require(BuildExperience.Stores.GetPlayButtonStore)
local GetCurrentExperienceProjectModule = require(BuildExperience.utils.getCurrentExperienceProject)
local _ = require(script.Parent.ChatSheetView)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagBuildExperienceAnalytics = SharedFlagsModule.FFlagBuildExperienceAnalytics
local FFlagBuildExperienceInstanceSelection = SharedFlagsModule.FFlagBuildExperienceInstanceSelection
local FFlagBuildExperienceInGameCaptureToChat = SharedFlagsModule.FFlagBuildExperienceInGameCaptureToChat
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceInGameShellComposer = SharedFlagsModule.FFlagBuildExperienceInGameShellComposer
local UseGamePermissionsModule = require(BuildExperience.useGamePermissions)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local UsePromptQueueModule = if FFlagBuildExperiencePromptQueueModule then require(BuildExperience.PromptQueue.usePromptQueue) else nil
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local GetPromptQueueViewKeyModule = require(BuildExperience.PromptQueue.getPromptQueueViewKey)
local UseKeepComposerFocusOnSendModule = require(BuildExperience.PromptQueue.useKeepComposerFocusOnSend)
local FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule = require(BuildExperience.Flags.FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt)
local GetIsBottomSheetModule = require(BuildExperience.utils.getIsBottomSheet)
local FFlagBuildExperienceFTUXLandingCardModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local UseIsNewBuildUserModule = require(BuildExperience.utils.useIsNewBuildUser)
local UseChatSheetFundingRecoveryModule = require(BuildExperience.Components.ChatSheet.useChatSheetFundingRecovery)

local function noop() end

local function getAttachmentSurface(): string --[[ Line: 86 | Recovered 4 calls inlined by the compiler ]]
	return if game.PlaceId == 0 then "app_shell_sheet" else "in_game_sheet"
end

return function(p1)
	-- upvalues: noop (copy), GetAssistantBuildStoreModule (copy), SignalsReactModule (copy), FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule (copy), GetIsBottomSheetModule (copy), ReactModule (copy), GetCreatorAgentResumeStoreModule (copy), GetCurrentExperienceProjectModule (copy), FFlagBuildCheckGamePermissionsModule (copy), UseGamePermissionsModule (copy), ResponsiveModule (copy), UseChatSessionCoreModule (copy), FFlagBuildExperiencePromptQueueModule (copy), UsePromptQueueModule (copy), FFlagBuildExperienceInGameShellComposer (copy), UseKeepComposerFocusOnSendModule (copy), GetPromptQueueViewKeyModule (copy), FFlagBuildExperienceModelPickerModule (copy), UseBuildModelSelectionModule (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), UseBuildPromptDraftModule (copy), FFlagBuildExperienceDeveloperProductContextModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), UseChatPlaytestFooterModule (copy), FFlagBuildExperienceInstanceSelection (copy), GetPlayButtonStoreModule (copy), ChatTypesModule (copy), FFlagBuildExperienceInGameCaptureToChat (copy), GetRemainingImageAttachmentsModule (copy), FFlagBuildExperienceAnalytics (copy), UseChatSheetFundingRecoveryModule (copy), FFlagBuildExperienceFTUXLandingCardModule (copy), UseIsNewBuildUserModule (copy), FFlagBuildExperienceComposerDictationModule (copy), UseDictationTelemetryGranularityModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildChatAttachPhotosModule (copy), getAttachmentSurface (copy)
	local OnClose = p1.onClose or noop
	local NoIsOpen = p1.isOpen == nil or p1.isOpen
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetAssistantBuildStoreModule().getIsDisabled)
	local UseSignalStateResult1 = if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule then SignalsReactModule.useSignalState(GetIsBottomSheetModule) else nil
	local v1 = nil
	local Callback: (any) -> () = nil
	
	if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule then
		v1, Callback = ReactModule.useState({ isOpen = false, showsOnlyComposer = false })
	end
	local CreatorAgentResumeStoreModule = GetCreatorAgentResumeStoreModule()
	local CurrentExperienceProjectModule = GetCurrentExperienceProjectModule()
	local UniverseId = p1.universeId or CurrentExperienceProjectModule.universeId
	local PlaceId = p1.placeId or CurrentExperienceProjectModule.placeId
	local ChatPermissions = nil
	local NoCanEditOnBuild = false
	local Enabled = false
	
	if FFlagBuildCheckGamePermissionsModule then
		local UseGamePermissionsModuleResult, UseGamePermissionsModuleResult2 = UseGamePermissionsModule({ universeId = UniverseId })
		ChatPermissions = UseGamePermissionsModuleResult
		NoCanEditOnBuild = not UseGamePermissionsModuleResult.canEditOnBuild
		Enabled = UseGamePermissionsModuleResult2
	end
	local IsAutoFocusComposer = p1.autoFocusComposer == true
	local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Pointer
	local UseChatSessionCoreModuleResult = UseChatSessionCoreModule({
		universeId = UniverseId,
		placeId = PlaceId,
		sessionId = p1.sessionId,
		autoFocusComposer = IsAutoFocusComposer or IsUsePreferredInputResultMatch,
		focusComposerWhen = NoIsOpen,
		hydrateHistoryWhen = NoIsOpen,
		sendMessageWhen = not NoCanEditOnBuild,
		onComposerTextChanged = p1.onComposerTextChanged,
		enablesPromptQueue = if FFlagBuildExperiencePromptQueueModule then true else nil
	})
	local Tbl = nil
	
	if FFlagBuildExperiencePromptQueueModule then
		Tbl = UsePromptQueueModule(UseChatSessionCoreModuleResult, {
			universeId = UniverseId,
			isVisible = NoIsOpen or FFlagBuildExperienceInGameShellComposer
		})
		local UseKeepComposerFocusOnSendModuleResult, UseKeepComposerFocusOnSendModuleResult2 = UseKeepComposerFocusOnSendModule({
			enabled = Tbl ~= nil,
			isOpen = NoIsOpen,
			textBoxRef = UseChatSessionCoreModuleResult.textBoxRef,
			onSend = if Tbl == nil then UseChatSessionCoreModuleResult.sendMessage else Tbl.onSend,
			onQueue = if Tbl == nil then nil else Tbl.onQueue
		})
		
		if Tbl ~= nil then
			local Copy = table.clone(Tbl)
			Copy.onSend = UseKeepComposerFocusOnSendModuleResult
			Copy.onQueue = UseKeepComposerFocusOnSendModuleResult2
			Tbl = Copy
		end
	end
	if FFlagBuildExperienceInGameShellComposer and FFlagBuildExperiencePromptQueueModule then
		local OnPromptQueueChangedFunction = p1.onPromptQueueChanged
		local PromptQueueViewKeyModule = GetPromptQueueViewKeyModule(Tbl)
		local UseRefResult = ReactModule.useRef(Tbl)
		UseRefResult.current = Tbl
		local UseResult = ReactModule.useCallback(function(p2)
			-- upvalues: UseRefResult (copy)
			local Current = UseRefResult.current
			
			if Current ~= nil and Current.onEdit ~= nil then
				Current.onEdit(p2)
			end
		end, {})
		ReactModule.useEffect(function()
			-- upvalues: OnPromptQueueChangedFunction (copy), Tbl (ref), UseResult (copy)
			if OnPromptQueueChangedFunction ~= nil then
				local v2 = nil
				
				if Tbl ~= nil and (#Tbl.items > 0 or Tbl.isDispatching == true) then
					v2 = Tbl
					
					if Tbl.onEdit ~= nil then
						local Copy = table.clone(Tbl)
						Copy.onEdit = UseResult
						v2 = Copy
					end
				end
				OnPromptQueueChangedFunction(v2)
			end
		end, {
			PromptQueueViewKeyModule, OnPromptQueueChangedFunction, UseResult,
			if Tbl == nil then nil else Tbl.onRemove,
			if Tbl == nil then nil else Tbl.onEdit ~= nil,
			if Tbl == nil then nil else Tbl.onSteer,
			if Tbl == nil then nil else Tbl.onMove,
			if Tbl == nil then nil else Tbl.isEditDisabled
		})
	end
	if FFlagBuildExperienceInGameShellComposer then
		local A = #UseChatSessionCoreModuleResult.composerImages + #UseChatSessionCoreModuleResult.composerResourceAttachments
		local OnComposerAttachmentCountChangedFunction = p1.onComposerAttachmentCountChanged
		ReactModule.useEffect(function()
			-- upvalues: OnComposerAttachmentCountChangedFunction (copy), A (copy)
			if OnComposerAttachmentCountChangedFunction ~= nil then
				OnComposerAttachmentCountChangedFunction(A)
			end
		end, { A, OnComposerAttachmentCountChangedFunction })
	end
	local UseBuildModelSelectionModuleResult = if FFlagBuildExperienceModelPickerModule then UseBuildModelSelectionModule(UniverseId, p1.modelSelectionDraftId, p1.modelPicker, UseChatSessionCoreModuleResult.modelSessionModels, UseChatSessionCoreModuleResult.hasPreparedModelSession, UseChatSessionCoreModuleResult.internalTesting) else nil
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		UseBuildPromptDraftModule(UniverseId, p1.sessionId, UseChatSessionCoreModuleResult.setPrefilledComposerText, UseChatSessionCoreModuleResult.sendMessage, NoIsOpen and not UseSignalStateResult, if FFlagBuildExperienceDeveloperProductContextModule then UseChatSessionCoreModuleResult else nil, if FFlagBuildChatAttachmentTelemetryModule then getAttachmentSurface() else nil)
	end
	local ChatSheetPlaytestCta = UseChatPlaytestFooterModule(UseChatSessionCoreModuleResult, "ChatSheetPlaytestCta")
	
	if FFlagBuildExperienceInstanceSelection then
		local PlayButtonStoreModule = GetPlayButtonStoreModule()
		local UseSignalStateResult2 = SignalsReactModule.useSignalState(PlayButtonStoreModule.getPendingResourceAttachment)
		ReactModule.useEffect(function()
			-- upvalues: UseSignalStateResult2 (copy), ChatTypesModule (upval), UseChatSessionCoreModuleResult (copy), FFlagBuildChatAttachmentTelemetryModule (upval), PlayButtonStoreModule (copy), getAttachmentSurface (upval)
			if UseSignalStateResult2 == nil then return end
			if UseChatSessionCoreModuleResult.findComposerResourceAttachmentIndexByUri((ChatTypesModule.getResourceAttachmentUri(UseSignalStateResult2))) == nil then
				if FFlagBuildChatAttachmentTelemetryModule then
					UseChatSessionCoreModuleResult.addComposerResourceAttachment(UseSignalStateResult2, getAttachmentSurface())
				else
					UseChatSessionCoreModuleResult.addComposerResourceAttachment(UseSignalStateResult2)
				end
			end
			PlayButtonStoreModule.setPendingResourceAttachment(nil)
		end, {
			UseSignalStateResult2,
			UseChatSessionCoreModuleResult.addComposerResourceAttachment,
			UseChatSessionCoreModuleResult.findComposerResourceAttachmentIndexByUri
		})
	end
	if FFlagBuildExperienceInGameCaptureToChat then
		local UseRefResult1 = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseRefResult1 (copy), UseChatSessionCoreModuleResult (copy), GetRemainingImageAttachmentsModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), getAttachmentSurface (upval)
			if p1.captureToAttach == nil or UseRefResult1.current == p1.captureToAttach then return end
			UseRefResult1.current = p1.captureToAttach
			local Copy = table.clone(UseChatSessionCoreModuleResult.composerImages)
			
			if GetRemainingImageAttachmentsModule(Copy) == 0 then
				table.remove(Copy, 1)
			end
			table.insert(Copy, { capture = p1.captureToAttach })
			
			if FFlagBuildChatAttachmentTelemetryModule then
				UseChatSessionCoreModuleResult.setComposerImages(Copy, getAttachmentSurface())
			else
				UseChatSessionCoreModuleResult.setComposerImages(Copy)
			end
			if p1.onCaptureAttached ~= nil then
				p1.onCaptureAttached()
			end
		end, {
			p1.captureToAttach,
			p1.onCaptureAttached,
			UseChatSessionCoreModuleResult.composerImages,
			UseChatSessionCoreModuleResult.setComposerImages
		})
	end
	local UseResult1 = noop
	
	if FFlagBuildExperienceAnalytics then
		local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
		UseResult1 = ReactModule.useCallback(function(p2)
			-- upvalues: UseChatSessionCoreModuleResult (copy), UseStateResult2 (copy)
			UseChatSessionCoreModuleResult.setComposerText(p2)
			UseStateResult2(p2)
		end, { UseChatSessionCoreModuleResult.setComposerText })
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult (copy), UseChatSessionCoreModuleResult (copy), UseStateResult2 (copy)
			if UseStateResult == nil then return end
			UseChatSessionCoreModuleResult.setComposerText(UseStateResult)
			
			if UseChatSessionCoreModuleResult.sendMessage() then
				UseStateResult2(nil)
			end
		end, {
			UseStateResult,
			UseChatSessionCoreModuleResult.sendMessage,
			UseChatSessionCoreModuleResult.setComposerText
		})
	end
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
	local ShowsOnlyComposer = false
	
	if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule then
		ShowsOnlyComposer = if NoIsOpen then if v1.isOpen then v1.showsOnlyComposer and (UseSignalStateResult1 and (#UseChatSessionCoreModuleResult.messages == 0 and not UseChatSessionCoreModuleResult.canStopAssistantResponse)) else UseSignalStateResult1 and (#UseChatSessionCoreModuleResult.messages == 0 and not UseChatSessionCoreModuleResult.canStopAssistantResponse) else v1.showsOnlyComposer
		
		if NoIsOpen ~= v1.isOpen or ShowsOnlyComposer ~= v1.showsOnlyComposer then
			Callback({ isOpen = NoIsOpen, showsOnlyComposer = ShowsOnlyComposer })
		end
	end
	return {
		dictationSurface = if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then getAttachmentSurface() else nil,
		getDictationTelemetryGranularity = if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then UseDictationTelemetryGranularityModule(UniverseId, PlaceId, UseChatSessionCoreModuleResult.currentSessionId or p1.sessionId) else nil,
		isOpen = NoIsOpen,
		creatorCreditRecovery = if FFlagBuildExperienceModelPickerModule then UseChatSheetFundingRecoveryModule(UseChatSessionCoreModuleResult, UseBuildModelSelectionModuleResult, UniverseId, PlaceId, p1.sessionId, NoIsOpen) else nil,
		onClose = OnClose,
		snapPoints = p1.snapPoints,
		defaultSnapPointIndex = p1.defaultSnapPointIndex,
		showsOnlyComposer = if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule then ShowsOnlyComposer else nil,
		messages = UseChatSessionCoreModuleResult.messages,
		localToolActions = UseChatSessionCoreModuleResult.localToolActions,
		answerForm = UseChatSessionCoreModuleResult.answerForm,
		onSubmitAnswerText = UseChatSessionCoreModuleResult.submitAnswerText,
		clockBinding = UseChatSessionCoreModuleResult.clockBinding,
		onPlaytest = ChatSheetPlaytestCta.onPlaytest,
		isPlaytestLoading = ChatSheetPlaytestCta.isPlaytestLoading,
		isHistoryLoading = UseChatSessionCoreModuleResult.isHistoryLoading or Enabled,
		isNewBuildUser = if FFlagBuildExperienceFTUXLandingCardModule then UseIsNewBuildUserModule() else nil,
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
		onAddComposerPastedText = if FFlagBuildChatPasteAsAttachmentModule then UseChatSessionCoreModuleResult.addComposerPastedText else nil,
		onAddComposerPickedTextFiles = if FFlagBuildChatAttachTextFilesModule then UseChatSessionCoreModuleResult.addComposerPickedTextFiles else nil,
		onAddComposerPickedImages = if FFlagBuildChatAttachPhotosModule then UseChatSessionCoreModuleResult.addComposerPickedImages else nil,
		onRemoveComposerResourceAttachment = UseChatSessionCoreModuleResult.removeComposerResourceAttachmentAtIndex,
		isComposerSendBlocked = UseChatSessionCoreModuleResult.isComposerSendBlocked,
		textBoxRef = UseChatSessionCoreModuleResult.textBoxRef,
		isAssistantResponding = UseChatSessionCoreModuleResult.isAssistantResponding,
		canStopAssistantResponse = UseChatSessionCoreModuleResult.canStopAssistantResponse,
		canSendWhileResponding = UseChatSessionCoreModuleResult.canSendWhileResponding,
		isChatReadOnly = NoCanEditOnBuild,
		chatPermissions = ChatPermissions,
		onSend = if Tbl == nil then UseChatSessionCoreModuleResult.sendMessage else Tbl.onSend,
		onStop = UseChatSessionCoreModuleResult.stopAssistantResponse,
		promptQueue = Tbl,
		onOpenChat = UseResult1,
		topBarPillMenuTarget = p1.topBarPillMenuTarget,
		onComposerSelectionActivated = p1.onComposerSelectionActivated,
		onComposerCaptureActivated = p1.onComposerCaptureActivated
	}
end