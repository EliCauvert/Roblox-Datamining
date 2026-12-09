local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceSingleLineComposerModule = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
local FFlagBuildEnableFTUXChipsModule = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceFTUXChipSendGuidanceModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildExperienceFTUXChipExhaustedTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScrollModule = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentMenuModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildExperienceComposerDictationChipsModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationChips)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentsInComposerModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FFlagBuildChatFilePickerErrorMessagesModule = require(BuildExperience.Flags.FFlagBuildChatFilePickerErrorMessages)
local FFlagBuildChatCapturesMaxImagesMessageModule = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildLibraryAttachPhotosAndFilesModule = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local FIntBuildChatMaxResourceAttachmentsModule = require(BuildExperience.Flags.FIntBuildChatMaxResourceAttachments)
local FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule = require(BuildExperience.Flags.FIntBuildChatMaxFilesSnackbarAutoDismissSeconds)
local IsImageAttachmentSupportedModule = require(BuildExperience.utils.isImageAttachmentSupported)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local CreateGalleryCaptureSourceModule = require(Parent.Moments.createGalleryCaptureSource)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local ChatConstantsModule = require(BuildExperience.Chat.chatConstants)
local GetRemainingImageAttachmentsModule = require(BuildExperience.Chat.getRemainingImageAttachments)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local GetRemainingResourceAttachmentsModule = require(BuildExperience.Chat.getRemainingResourceAttachments)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local ChatCaptureGalleryContainerModule = require(script.Parent.ChatCaptureGallery.ChatCaptureGalleryContainer)
local ChatComposerModule = require(script.Parent.ChatComposer)
local ChatComposerAttachmentRowModule = require(script.Parent.ChatComposerAttachmentRow)
local ChatImagePreviewListModule = require(script.Parent.ChatImagePreviewList)
local _ = require(script.Parent.createComposerDictationTelemetry)
local MatchPromptChipModule = require(script.Parent.matchPromptChip)
local PromptChipGroupModule = require(script.Parent.PromptChipGroup)
local ChatResourceAttachmentListModule = require(script.Parent.ChatResourceAttachmentList)
local UseMaxAttachmentsMessageModule = require(script.Parent.useMaxAttachmentsMessage)
local _ = require(script.Parent.usePickFiles)
local UsePickedImagesModule = require(script.Parent.usePickedImages)
local UsePickedTextFilesModule = require(script.Parent.usePickedTextFiles)
local AutoDismissSnackbarModule = require(BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar)
local View = FoundationModule.View
local Text = FoundationModule.Text
local IconName = FoundationModule.Enums.IconName

local function renderMaxAttachmentsSnackbar(Count, MaxFiles, DismissPickError, TestId)
	-- upvalues: ReactModule (copy), AutoDismissSnackbarModule (copy), FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule (copy)
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		[`Shown{Count}`] = ReactModule.createElement(AutoDismissSnackbarModule, {
			title = MaxFiles,
			onClose = DismissPickError,
			autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule,
			testId = TestId
		})
	})
end

local function _(p1, p2)
	-- upvalues: MatchPromptChipModule (copy)
	return function(p3): boolean
		-- upvalues: MatchPromptChipModule (upval), p1 (copy), p2 (copy)
		local v1 = MatchPromptChipModule(p3, p1)
		
		if v1 == nil then
			return false
		else
			p2(v1)
			
			return true
		end
	end
end

local _ = function(p1, p2)
	local PickError = p1.pickError
	
	return if PickError == nil or PickError.addedCount == nil then p2 else PickError.addedCount
end

local _ = function(p1, p2, p3, TestId)
	-- upvalues: renderMaxAttachmentsSnackbar (copy)
	local PickError = p1.pickError
	
	return if PickError == nil then nil else renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then p3 else p2, p1.dismissPickError, TestId)
end

local function useDictationOptions(Frame, PromptChips, p1)
	-- upvalues: FFlagBuildExperienceComposerDictationModule (copy), FFlagBuildExperienceComposerDictationChipsModule (copy), ReactModule (copy), MatchPromptChipModule (copy)
	if FFlagBuildExperienceComposerDictationModule then
		local OnPromptChipActivatedFunction = Frame.onPromptChipActivated
		local HasOnPromptChipActivatedFunction: boolean = FFlagBuildExperienceComposerDictationChipsModule and (p1 and (#PromptChips > 0 and OnPromptChipActivatedFunction ~= nil))
		local DictationSurface = Frame.dictationSurface
		local GetDictationTelemetryGranularity = Frame.getDictationTelemetryGranularity
		local IsDictationSurfaceVisible = Frame.isDictationSurfaceVisible
		
		return ReactModule.useMemo(function()
			-- upvalues: DictationSurface (copy), GetDictationTelemetryGranularity (copy), IsDictationSurfaceVisible (copy), HasOnPromptChipActivatedFunction (copy), OnPromptChipActivatedFunction (copy), PromptChips (copy), MatchPromptChipModule (upval)
			return {
				surface = DictationSurface or "other",
				getTelemetryGranularity = GetDictationTelemetryGranularity,
				isSurfaceVisible = IsDictationSurfaceVisible,
				onTranscript = if HasOnPromptChipActivatedFunction and OnPromptChipActivatedFunction ~= nil then function(p2): boolean
					-- upvalues: MatchPromptChipModule (upval), PromptChips (copy), OnPromptChipActivatedFunction (copy)
					local v1 = MatchPromptChipModule(p2, PromptChips)
					
					if v1 == nil then
						return false
					else
						OnPromptChipActivatedFunction(v1)
						
						return true
					end
				end else nil
			}
		end, {
			DictationSurface, GetDictationTelemetryGranularity, IsDictationSurfaceVisible,
			HasOnPromptChipActivatedFunction,
			if HasOnPromptChipActivatedFunction then OnPromptChipActivatedFunction else nil,
			if HasOnPromptChipActivatedFunction then PromptChips else nil
		})
	else
		return nil
	end
end

return function(Frame)
	-- upvalues: FFlagBuildChatCapturesMaxImagesMessageModule (copy), UseMaxAttachmentsMessageModule (copy), GetRemainingResourceAttachmentsModule (copy), FFlagBuildChatAttachTextFilesModule (copy), UsePickedTextFilesModule (copy), GetRemainingImageAttachmentsModule (copy), FFlagBuildChatAttachPhotosModule (copy), UsePickedImagesModule (copy), FFlagBuildEnableFTUXChipsModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), useDictationOptions (copy), ReactModule (copy), IsImageAttachmentSupportedModule (copy), FFlagBuildChatAttachmentMenuModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FIntBuildChatMaxResourceAttachmentsModule (copy), ChatConstantsModule (copy), FFlagBuildChatFilePickerErrorMessagesModule (copy), CreateGalleryCaptureSourceModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), PastedTextAttachmentModule (copy), IconName (copy), ChatResourceAttachmentListModule (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), FFlagBuildChatAttachmentsInComposerModule (copy), View (copy), renderMaxAttachmentsSnackbar (copy), AutoDismissSnackbarModule (copy), FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule (copy), ChatImagePreviewListModule (copy), ChatComposerModule (copy), FFlagBuildExperienceModelPickerModule (copy), ChatComposerAttachmentRowModule (copy), ChatTypesModule (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperienceSingleLineComposerModule (copy), PromptChipGroupModule (copy), FFlagBuildExperienceFTUXChipExhaustedTelemetryModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy), Text (copy), ChatCaptureGalleryContainerModule (copy)
	local Images = Frame.images or {}
	local ResourceAttachments = Frame.resourceAttachments or {}
	local PromptChips = Frame.promptChips or {}
	local UseMaxAttachmentsMessageModuleResult = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModule(GetRemainingResourceAttachmentsModule(ResourceAttachments) > 0) else nil
	local UsePickedTextFilesModuleResult = if FFlagBuildChatAttachTextFilesModule then UsePickedTextFilesModule({
		resourceAttachments = ResourceAttachments,
		onAddPickedTextFiles = Frame.onAddPickedTextFiles,
		onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModuleResult.show else nil
	}) else nil
	local IsRemainingImageAttachmentsModuleAbove = if FFlagBuildChatCapturesMaxImagesMessageModule then GetRemainingImageAttachmentsModule(Images) > 0 else nil
	local UseMaxAttachmentsMessageModuleResult1 = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModule(IsRemainingImageAttachmentsModuleAbove) else nil
	local UsePickedImagesModuleResult = if FFlagBuildChatAttachPhotosModule then UsePickedImagesModule({
		images = Images,
		onAddPickedImages = Frame.onAddPickedImages,
		onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModuleResult1.show else nil
	}) else nil
	local v1 = #Images > 0
	local v2 = #ResourceAttachments > 0
	local v3: boolean = FFlagBuildEnableFTUXChipsModule and (#PromptChips > 0 or Frame.isPromptChipsLoading == true)
	local HasFtuxGuidanceText: boolean = FFlagBuildExperienceFTUXChipSendGuidanceModule and (v3 and Frame.ftuxGuidanceText ~= nil)
	local LayoutOrder: number = if v2 then if v1 then 3 else 2 elseif v1 then 2 else 1
	local UseDictationOptionsResult = useDictationOptions(Frame, PromptChips, v3)
	local Unmounted, Unmounted2 = ReactModule.useState("unmounted")
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(false)
	local IsImageAttachmentSupportedModule1 = Frame.allowImageAttachments ~= false and IsImageAttachmentSupportedModule()
	local v4 = nil
	
	if FFlagBuildChatAttachmentMenuModule then
		local config = {
			captures = LocalizationStringsModule.CHAT_ATTACHMENT_MENU_CAPTURES,
			files = if FFlagBuildChatAttachTextFilesModule then LocalizationStringsModule.CHAT_ATTACHMENT_MENU_FILES else nil,
			maxFiles = if FFlagBuildChatAttachTextFilesModule then {
				LocalizationStringsModule.CHAT_ATTACHMENT_MAX_FILES,
				limit = FIntBuildChatMaxResourceAttachmentsModule
			} else nil,
			photos = if FFlagBuildChatAttachPhotosModule then LocalizationStringsModule.CHAT_ATTACHMENT_MENU_PHOTOS else nil,
			maxImages = if FFlagBuildChatAttachPhotosModule or FFlagBuildChatCapturesMaxImagesMessageModule then {
				LocalizationStringsModule.CHAT_ATTACHMENT_MAX_IMAGES,
				limit = ChatConstantsModule.MAX_IMAGE_ATTACHMENTS
			} else nil,
			pickFailed = if FFlagBuildChatFilePickerErrorMessagesModule and (FFlagBuildChatAttachTextFilesModule or FFlagBuildChatAttachPhotosModule) then LocalizationStringsModule.CHAT_ATTACHMENT_PICK_FAILED else nil
		}
		local FilesTruncated = nil
		
		if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachTextFilesModule then
			local PickError = UsePickedTextFilesModuleResult.pickError
			FilesTruncated = {
				LocalizationStringsModule.CHAT_ATTACHMENT_FILES_TRUNCATED,
				count = if PickError == nil or PickError.addedCount == nil then FIntBuildChatMaxResourceAttachmentsModule else PickError.addedCount
			}
		else
			FilesTruncated = nil
		end
		config.filesTruncated = FilesTruncated
		local ImagesTruncated = nil
		
		if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachPhotosModule then
			local MAXIMAGEATTACHMENTS = ChatConstantsModule.MAX_IMAGE_ATTACHMENTS
			local PickError = UsePickedImagesModuleResult.pickError
			ImagesTruncated = {
				LocalizationStringsModule.CHAT_ATTACHMENT_IMAGES_TRUNCATED,
				count = if PickError == nil or PickError.addedCount == nil then MAXIMAGEATTACHMENTS else PickError.addedCount
			}
		else
			ImagesTruncated = nil
		end
		config.imagesTruncated = ImagesTruncated
		v4 = UseLocalizationFunction(config)
	else
		v4 = nil
	end
	local function setCapturedImages(List)
		-- upvalues: Frame (copy), FFlagBuildChatAttachPhotosModule (upval), Images (copy)
		if Frame.onImagesChanged == nil then return end
		local List1 = {}
		
		if FFlagBuildChatAttachPhotosModule then
			local t = {}
			
			for _, value in List do
				t[value] = true
			end
			local t1 = {}
			
			for _, image in Images do
				if image.capture == nil or t[image.capture] then
					table.insert(List1, image)
				end
				if image.capture ~= nil then
					t1[image.capture] = true
				end
			end
			for _, Capture in List do
				if not t1[Capture] then
					table.insert(List1, { capture = Capture })
				end
			end
		else
			local v5 = nil
			for _, Capture1 in List do
				v5 = nil
				
				for _, image1 in Images do
					if image1.capture == Capture1 then
						v5 = image1
						break
					end
				end
				table.insert(List1, v5 or { capture = Capture1 })
			end
		end
		Frame.onImagesChanged(List1)
	end
	
	local function openCaptureGallery()
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy), CreateGalleryCaptureSourceModule (upval), Unmounted2 (copy)
		UseRefResult1.current = true
		UseRefResult.current = CreateGalleryCaptureSourceModule(nil, nil, { Enum.CaptureType.Screenshot })
		Unmounted2("open")
	end
	
	local v6 = if FFlagBuildChatCapturesMaxImagesMessageModule then function()
		-- upvalues: IsRemainingImageAttachmentsModuleAbove (copy), UseRefResult1 (copy), UseRefResult (copy), CreateGalleryCaptureSourceModule (upval), Unmounted2 (copy), UseMaxAttachmentsMessageModuleResult1 (copy)
		if IsRemainingImageAttachmentsModuleAbove then
			UseRefResult1.current = true
			UseRefResult.current = CreateGalleryCaptureSourceModule(nil, nil, { Enum.CaptureType.Screenshot })
			Unmounted2("open")
			
			return
		else
			UseMaxAttachmentsMessageModuleResult1.show()
		end
	end else nil
	
	local function _()
		-- upvalues: Unmounted2 (copy)
		Unmounted2("closing")
	end
	
	local function confirmCaptureGallery(p1)
		-- upvalues: setCapturedImages (copy), Unmounted2 (copy)
		setCapturedImages(p1)
		Unmounted2("closing")
	end
	
	local function handleCaptureGalleryClosed()
		-- upvalues: Unmounted2 (copy)
		Unmounted2("unmounted")
	end
	
	local function removeImage(Index)
		-- upvalues: Frame (copy), Images (copy)
		if Frame.onImagesChanged ~= nil then
			local Copy = table.clone(Images)
			table.remove(Copy, Index)
			Frame.onImagesChanged(Copy)
			
			return
		end
	end
	
	local UseMemoResult = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useMemo(function()
		-- upvalues: Frame (copy), PastedTextAttachmentModule (upval)
		local OnAddResourceAttachmentFunction = Frame.onAddResourceAttachment
		
		return if OnAddResourceAttachmentFunction == nil then nil else function(p1)
			-- upvalues: OnAddResourceAttachmentFunction (copy), PastedTextAttachmentModule (upval)
			OnAddResourceAttachmentFunction(PastedTextAttachmentModule.create(p1))
		end
	end, { Frame.onAddResourceAttachment }) else nil
	local InitialCaptures = {}
	
	for _, image in Images do
		if image.capture ~= nil then
			table.insert(InitialCaptures, image.capture)
		end
	end
	local T = if FFlagBuildChatAttachmentMenuModule then {} else nil
	
	if FFlagBuildChatAttachPhotosModule and UsePickedImagesModuleResult.pick ~= nil then
		table.insert(T, {
			id = "photos",
			text = v4.photos,
			icon = IconName.Image,
			onActivated = UsePickedImagesModuleResult.pick
		})
	end
	if FFlagBuildChatAttachTextFilesModule and UsePickedTextFilesModuleResult.pick ~= nil then
		table.insert(T, {
			id = "files",
			text = v4.files,
			icon = IconName.Page,
			onActivated = UsePickedTextFilesModuleResult.pick
		})
	end
	if FFlagBuildChatAttachmentMenuModule and IsImageAttachmentSupportedModule1 then
		table.insert(T, {
			id = "captures",
			text = v4.captures,
			icon = IconName.FrameCamera,
			onActivated = if FFlagBuildChatCapturesMaxImagesMessageModule then v6 else openCaptureGallery
		})
	end
	local Element = if v2 then ReactModule.createElement(ChatResourceAttachmentListModule, {
		LayoutOrder = 1,
		testId = "ChatActions.ResourceAttachments",
		attachments = ResourceAttachments,
		onRemove = Frame.onRemoveResourceAttachment,
		isRemovable = if FFlagBuildLibraryAttachPhotosAndFilesModule then Frame.isResourceAttachmentRemovable else nil,
		onActivateAttachment = Frame.onActivateResourceAttachment,
		isSingleRow = if FFlagBuildChatAttachmentsInComposerModule then true else nil
	}) else nil
	local CreateElementFunction = ReactModule.createElement
	local config = {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder
	}
	local config1 = {
		MaxFilesSnackbar = if FFlagBuildChatCapturesMaxImagesMessageModule then if FFlagBuildChatAttachTextFilesModule and UseMaxAttachmentsMessageModuleResult.count ~= nil then renderMaxAttachmentsSnackbar(UseMaxAttachmentsMessageModuleResult.count, v4.maxFiles, UseMaxAttachmentsMessageModuleResult.dismiss, "ChatActions.MaxFilesSnackbar") else nil elseif FFlagBuildChatAttachTextFilesModule and UsePickedTextFilesModuleResult.maxMessageCount ~= nil then if FFlagBuildChatAttachPhotosModule then renderMaxAttachmentsSnackbar(UsePickedTextFilesModuleResult.maxMessageCount, v4.maxFiles, UsePickedTextFilesModuleResult.dismissMaxMessage, "ChatActions.MaxFilesSnackbar") else ReactModule.createElement(ReactModule.Fragment, nil, {
			[`Shown{UsePickedTextFilesModuleResult.maxMessageCount}`] = ReactModule.createElement(AutoDismissSnackbarModule, {
				testId = "ChatActions.MaxFilesSnackbar",
				title = v4.maxFiles,
				onClose = UsePickedTextFilesModuleResult.dismissMaxMessage,
				autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule
			})
		}) else nil,
		MaxImagesSnackbar = if FFlagBuildChatCapturesMaxImagesMessageModule then if UseMaxAttachmentsMessageModuleResult1.count == nil then nil else renderMaxAttachmentsSnackbar(UseMaxAttachmentsMessageModuleResult1.count, v4.maxImages, UseMaxAttachmentsMessageModuleResult1.dismiss, "ChatActions.MaxImagesSnackbar") elseif FFlagBuildChatAttachPhotosModule and UsePickedImagesModuleResult.maxMessageCount ~= nil then renderMaxAttachmentsSnackbar(UsePickedImagesModuleResult.maxMessageCount, v4.maxImages, UsePickedImagesModuleResult.dismissMaxMessage, "ChatActions.MaxImagesSnackbar") else nil
	}
	local ChatActionsFilesPickErrorSnackbar = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachTextFilesModule then
		local PickFailed = v4.pickFailed
		local FilesTruncated = v4.filesTruncated
		local PickError = UsePickedTextFilesModuleResult.pickError
		ChatActionsFilesPickErrorSnackbar = if PickError == nil then nil else renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then FilesTruncated else PickFailed, UsePickedTextFilesModuleResult.dismissPickError, "ChatActions.FilesPickErrorSnackbar")
	else
		ChatActionsFilesPickErrorSnackbar = nil
	end
	config1.FilesPickErrorSnackbar = ChatActionsFilesPickErrorSnackbar
	local ChatActionsImagesPickErrorSnackbar = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachPhotosModule then
		local PickFailed = v4.pickFailed
		local ImagesTruncated = v4.imagesTruncated
		local PickError = UsePickedImagesModuleResult.pickError
		ChatActionsImagesPickErrorSnackbar = if PickError == nil then nil else renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then ImagesTruncated else PickFailed, UsePickedImagesModuleResult.dismissPickError, "ChatActions.ImagesPickErrorSnackbar")
	else
		ChatActionsImagesPickErrorSnackbar = nil
	end
	config1.ImagesPickErrorSnackbar = ChatActionsImagesPickErrorSnackbar
	config1.ResourceAttachments = if FFlagBuildChatAttachmentsInComposerModule then nil else Element
	config1.Images = if FFlagBuildChatAttachmentsInComposerModule or not v1 then nil else ReactModule.createElement(ChatImagePreviewListModule, {
		testId = "ChatActions.Images",
		LayoutOrder = if v2 then 2 else 1,
		images = Images,
		onRemove = removeImage,
		onRetry = Frame.onRetryImage
	})
	config1.Composer = ReactModule.createElement(ChatComposerModule, {
		dictation = UseDictationOptionsResult,
		LayoutOrder = LayoutOrder,
		modelPicker = if FFlagBuildExperienceModelPickerModule then Frame.modelPicker else nil,
		text = Frame.composerText,
		composerErrorText = Frame.composerErrorText,
		onChanged = Frame.onComposerChanged,
		placeholder = Frame.placeholder,
		textBoxRef = Frame.textBoxRef,
		isAssistantResponding = Frame.isAssistantResponding,
		canStopAssistantResponse = Frame.canStopAssistantResponse,
		canSendWhileResponding = Frame.canSendWhileResponding,
		allowsTypingWhileResponding = Frame.allowsTypingWhileResponding,
		images = Images,
		isSendBlocked = Frame.isSendBlocked,
		isFtuxSendGated = if FFlagBuildExperienceFTUXChipSendGuidanceModule then Frame.isFtuxSendGated else nil,
		isReadOnly = Frame.isReadOnly,
		tracksExternalText = Frame.tracksExternalText,
		isAttachmentSupported = if FFlagBuildChatAttachmentMenuModule then nil else IsImageAttachmentSupportedModule1,
		onOpenCaptureGallery = if FFlagBuildChatAttachmentMenuModule then nil elseif IsImageAttachmentSupportedModule1 then openCaptureGallery else nil,
		attachmentMenuItems = T,
		attachmentRow = if FFlagBuildChatAttachmentsInComposerModule and (v2 or v1) then ReactModule.createElement(ChatComposerAttachmentRowModule, {
			testId = "ChatActions.Attachments",
			resourceList = Element,
			images = Images,
			onRemoveImage = removeImage,
			onRetryImage = Frame.onRetryImage
		}) else nil,
		onTextPasted = if FFlagBuildChatPasteAsAttachmentModule and not Frame.isAssistantResponding and GetRemainingResourceAttachmentsModule(ResourceAttachments) > 0 then UseMemoResult else nil,
		hasSendableAttachments = if FFlagBuildChatPasteAsAttachmentModule then if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(ResourceAttachments) else PastedTextAttachmentModule.hasPastedText(ResourceAttachments) else nil,
		onSelectionActivated = if FFlagBuildExperienceInGameShellComposer then Frame.onSelectionActivated else nil,
		onCaptureActivated = if FFlagBuildExperienceInGameShellComposer then Frame.onCaptureActivated else nil,
		onSend = Frame.onSend,
		onStop = Frame.onStop,
		maxLines = Frame.maxLines,
		isSingleLine = if FFlagBuildExperienceSingleLineComposerModule then Frame.isSingleLine else nil,
		composerDebug = Frame.composerDebug
	})
	config1.PromptChips = if v3 then ReactModule.createElement(PromptChipGroupModule, {
		LayoutOrder = LayoutOrder + (if HasFtuxGuidanceText then 2 else 1),
		promptChips = PromptChips,
		isLoading = Frame.isPromptChipsLoading,
		onActivated = Frame.onPromptChipActivated,
		onExhausted = if FFlagBuildExperienceFTUXChipExhaustedTelemetryModule or FFlagBuildFTUXChipInfiniteScrollModule then Frame.onPromptChipExhausted else nil
	}) else nil
	config1.FtuxGuidance = if HasFtuxGuidanceText then ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted",
		LayoutOrder = LayoutOrder + 1,
		Text = Frame.ftuxGuidanceText
	}) else nil
	config1.Gallery = if Unmounted == "unmounted" or UseRefResult == nil or UseRefResult.current == nil then nil else ReactModule.createElement(ChatCaptureGalleryContainerModule, {
		captureSource = UseRefResult.current,
		initialCaptures = InitialCaptures,
		isOpen = Unmounted == "open",
		maxSelections = if FFlagBuildChatAttachPhotosModule then GetRemainingImageAttachmentsModule(Images) + #InitialCaptures else 2,
		onClose = handleCaptureGalleryClosed,
		onConfirm = confirmCaptureGallery,
		shouldProgressivelyLoad = UseRefResult1.current
	})
	
	return CreateElementFunction(View, config, config1)
end