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

return function(Current, p1, IsReadOnly, ModelPicker)
	-- upvalues: GetLibraryStoreModule (copy), SignalsReactModule (copy), ReactModule (copy), LibraryTypesModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildChatAttachPhotosModule (copy), FFlagBuildExperienceComposerDictationModule (copy)
	local LibraryStoreModule = GetLibraryStoreModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(LibraryStoreModule.getChatResourceRequest)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(Current)
	UseRefResult2.current = Current
	local UseResult = ReactModule.useCallback(function(p2, p3, p4): boolean
		-- upvalues: UseRefResult2 (copy), LibraryTypesModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval)
		local Current = UseRefResult2.current
		local ResourceAttachment = LibraryTypesModule.toResourceAttachment(p2)
		
		if Current.findComposerResourceAttachmentIndexByUri(ResourceAttachment.uri) ~= nil then
			return false
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			Current.addComposerResourceAttachment(ResourceAttachment, p3, p4)
		else
			Current.addComposerResourceAttachment(ResourceAttachment)
		end
		return true
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p2): boolean
		-- upvalues: UseRefResult2 (copy), LibraryTypesModule (upval)
		local Current = UseRefResult2.current
		local ComposerResourceAttachmentIndexByUri = Current.findComposerResourceAttachmentIndexByUri(LibraryTypesModule.toResourceUri(p2))
		
		if ComposerResourceAttachmentIndexByUri == nil then
			return false
		else
			Current.removeComposerResourceAttachmentAtIndex(ComposerResourceAttachmentIndexByUri)
			
			return true
		end
	end, {})
	local IsComposerSendBlocked = Current.isComposerSendBlocked or Current.isAssistantResponding and #Current.composerResourceAttachments > 0
	local AnswerForm = Current.answerForm
	local LocalToolActions = Current.localToolActions
	local SubmitAnswerText = Current.submitAnswerText
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), UseRefResult (copy), UseResult1 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), UseResult (copy), LibraryStoreModule (copy), p1 (copy), AnswerForm (copy), Current (copy)
		if UseSignalStateResult == nil or UseSignalStateResult.token <= UseRefResult.current then return end
		UseRefResult.current = UseSignalStateResult.token
		local Resources = UseSignalStateResult.resources
		
		if UseSignalStateResult.action == "Remove" then
			for _, resource in Resources do
				UseResult1(resource.path)
			end
		else
			local t = {}
			
			for _, resource1 in Resources do
				t[resource1.path] = true
			end
			for _, replacePath in UseSignalStateResult.replacePaths do
				if not t[replacePath] then
					UseResult1(replacePath)
				end
			end
			for _, resource2 in Resources do
				if FFlagBuildChatAttachmentTelemetryModule then
					UseResult(resource2, "library_sheet")
				else
					UseResult(resource2)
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
		-- upvalues: ModelPicker (copy), AnswerForm (copy), LocalToolActions (copy), SubmitAnswerText (copy), Current (copy), UseResult (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (upval), FFlagBuildChatAttachTextFilesModule (upval), FFlagBuildChatAttachPhotosModule (upval), UseResult1 (copy), IsComposerSendBlocked (copy), IsReadOnly (copy), FFlagBuildExperienceComposerDictationModule (upval), FFlagBuildChatAttachmentTelemetryModule (upval), UseRefResult1 (copy), LibraryStoreModule (copy)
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
			onSend = Current.sendMessage,
			onStop = Current.stopAssistantResponse,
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