-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(BuildExperience.Chat.useChatSessionCore)
local GetLibraryStoreModule = require(BuildExperience.Stores.GetLibraryStore)
local _ = require(BuildExperience.Stores.GetLibraryStore.createLibraryStore)
local LibraryTypesModule = require(script.Parent.LibraryTypes)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildLibraryAttachPhotosAndFilesModule = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local _ = require(BuildExperience.Telemetry.attachmentTelemetry)
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local GetPromptQueueViewKeyModule = require(BuildExperience.PromptQueue.getPromptQueueViewKey)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)

return function(Current, p1, IsReadOnly, ModelPicker, p2)
	-- upvalues: GetLibraryStoreModule (copy), SignalsReactModule (copy), ReactModule (copy), LibraryTypesModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildChatAttachPhotosModule (copy), FFlagBuildExperienceComposerDictationModule (copy), GetPromptQueueViewKeyModule (copy)
	local LibraryStoreModule = GetLibraryStoreModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(LibraryStoreModule.getChatResourceRequest)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(Current)
	UseRefResult2.current = Current
	local UseResult = ReactModule.useCallback(function(p3, p4, p5): boolean
		-- upvalues: UseRefResult2 (copy), LibraryTypesModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval)
		local Current = UseRefResult2.current
		local ResourceAttachment = LibraryTypesModule.toResourceAttachment(p3)
		
		if Current.findComposerResourceAttachmentIndexByUri(ResourceAttachment.uri) ~= nil then
			return false
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			Current.addComposerResourceAttachment(ResourceAttachment, p4, p5)
		else
			Current.addComposerResourceAttachment(ResourceAttachment)
		end
		return true
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p3): boolean
		-- upvalues: UseRefResult2 (copy), LibraryTypesModule (upval)
		local Current = UseRefResult2.current
		local ComposerResourceAttachmentIndexByUri = Current.findComposerResourceAttachmentIndexByUri(LibraryTypesModule.toResourceUri(p3))
		
		if ComposerResourceAttachmentIndexByUri == nil then
			return false
		else
			Current.removeComposerResourceAttachmentAtIndex(ComposerResourceAttachmentIndexByUri)
			
			return true
		end
	end, {})
	local PromptQueue = if FFlagBuildExperiencePromptQueueModule then p2 else nil
	local QueuesWhileResponding = PromptQueue ~= nil and PromptQueue.queuesWhileResponding
	local IsComposerSendBlocked = Current.isComposerSendBlocked or Current.isAssistantResponding and (#Current.composerResourceAttachments > 0 and not QueuesWhileResponding)
	local AnswerForm = Current.answerForm
	local LocalToolActions = Current.localToolActions
	local SubmitAnswerText = Current.submitAnswerText
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), UseRefResult (copy), UseResult1 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), UseResult (copy), LibraryStoreModule (copy), p1 (copy), AnswerForm (copy), Current (copy)
		if UseSignalStateResult == nil or UseSignalStateResult.token <= UseRefResult.current then return end
		UseRefResult.current = UseSignalStateResult.token
		local Resources = UseSignalStateResult.resources
		
		if UseSignalStateResult.action == "Remove" then
			for _, Resource in Resources do
				UseResult1(Resource.path)
			end
		else
			local T = {}
			
			for _, Resource1 in Resources do
				T[Resource1.path] = true
			end
			for _, ReplacePath in UseSignalStateResult.replacePaths do
				if not T[ReplacePath] then
					UseResult1(ReplacePath)
				end
			end
			for _, Resource2 in Resources do
				if FFlagBuildChatAttachmentTelemetryModule then
					UseResult(Resource2, "library_sheet")
				else
					UseResult(Resource2)
				end
			end
		end
		LibraryStoreModule.consumeChatResourceRequest(UseSignalStateResult.token)
		
		if p1 and AnswerForm == nil and UseSignalStateResult.action == "Add" and UseSignalStateResult.focusComposer ~= false and Current.textBoxRef.current ~= nil then
			Current.textBoxRef.current.focus()
		end
	end, {
		LibraryStoreModule, UseSignalStateResult, p1, AnswerForm, UseResult,
		UseResult1, Current.textBoxRef
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: ModelPicker (copy), AnswerForm (copy), LocalToolActions (copy), SubmitAnswerText (copy), Current (copy), UseResult (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (upval), FFlagBuildChatAttachTextFilesModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult1 (copy), IsComposerSendBlocked (copy), IsReadOnly (copy), PromptQueue (copy), FFlagBuildExperienceComposerDictationModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), UseRefResult1 (copy), LibraryStoreModule (copy)
		local Current1 = {
			tracksExternalText = true,
			modelPicker = ModelPicker,
			answerForm = AnswerForm,
			localToolActions = LocalToolActions,
			onSubmitAnswerText = SubmitAnswerText,
			composerText = Current.composerText,
			composerErrorText = Current.composerErrorText,
			onComposerChanged = Current.setComposerText,
			images = Current.composerImages,
			onImagesChanged = Current.setComposerImages,
			onRetryImage = Current.retryComposerImage,
			resourceAttachments = Current.composerResourceAttachments,
			onAddResource = UseResult,
			onAddPickedTextFiles = if FFlagBuildLibraryAttachPhotosAndFilesModule and FFlagBuildChatAttachTextFilesModule then Current.addComposerPickedTextFiles else nil,
			onAddPickedImages = if FFlagBuildLibraryAttachPhotosAndFilesModule and FFlagBuildChatAttachPhotosModule then Current.addComposerPickedImages else nil,
			onRemoveResourceAttachment = Current.removeComposerResourceAttachmentAtIndex,
			onRemoveResourceByPath = UseResult1,
			isSendBlocked = IsComposerSendBlocked,
			isReadOnly = IsReadOnly,
			textBoxRef = Current.textBoxRef,
			isAssistantResponding = Current.isAssistantResponding,
			canStopAssistantResponse = Current.canStopAssistantResponse,
			canSendWhileResponding = Current.canSendWhileResponding,
			onSend = if PromptQueue == nil then Current.sendMessage else PromptQueue.onSend,
			onStop = Current.stopAssistantResponse,
			promptQueue = PromptQueue,
			currentSessionId = if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then Current.currentSessionId else nil
		}
		UseRefResult1.current = Current1
		LibraryStoreModule.setChatComposerState(Current1)
	end, {
		LibraryStoreModule, ModelPicker, Current.composerText, AnswerForm,
		LocalToolActions, SubmitAnswerText, Current.composerErrorText,
		Current.setComposerText, Current.composerImages, Current.setComposerImages,
		Current.retryComposerImage, Current.composerResourceAttachments, UseResult,
		if FFlagBuildLibraryAttachPhotosAndFilesModule and FFlagBuildChatAttachTextFilesModule then Current.addComposerPickedTextFiles else nil,
		if FFlagBuildLibraryAttachPhotosAndFilesModule and FFlagBuildChatAttachPhotosModule then Current.addComposerPickedImages else nil,
		Current.removeComposerResourceAttachmentAtIndex, UseResult1,
		IsComposerSendBlocked, IsReadOnly, Current.textBoxRef,
		Current.isAssistantResponding, Current.canStopAssistantResponse,
		Current.canSendWhileResponding, Current.sendMessage,
		Current.stopAssistantResponse,
		if FFlagBuildExperiencePromptQueueModule then GetPromptQueueViewKeyModule(PromptQueue) else false,
		PromptQueue ~= nil and PromptQueue.onSend,
		PromptQueue ~= nil and PromptQueue.onQueue,
		PromptQueue ~= nil and PromptQueue.onRemove,
		PromptQueue ~= nil and PromptQueue.onEdit,
		PromptQueue ~= nil and PromptQueue.onSteer,
		PromptQueue ~= nil and PromptQueue.onMove,
		PromptQueue ~= nil and PromptQueue.isEditDisabled, QueuesWhileResponding,
		if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then Current.currentSessionId else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: LibraryStoreModule (copy), UseRefResult1 (copy)
		return function()
			-- upvalues: LibraryStoreModule (upval), UseRefResult1 (upval)
			if LibraryStoreModule.getChatComposerState(false) == UseRefResult1.current then
				LibraryStoreModule.setChatComposerState(nil)
			end
		end
	end, { LibraryStoreModule })
	
	return IsComposerSendBlocked
end