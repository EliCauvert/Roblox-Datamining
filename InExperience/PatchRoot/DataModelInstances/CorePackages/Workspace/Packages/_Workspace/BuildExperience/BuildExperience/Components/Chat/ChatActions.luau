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
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachmentsInComposerModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FIntBuildChatMaxResourceAttachmentsModule = require(BuildExperience.Flags.FIntBuildChatMaxResourceAttachments)
local FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule = require(BuildExperience.Flags.FIntBuildChatMaxFilesSnackbarAutoDismissSeconds)
local IsImageAttachmentSupportedModule = require(BuildExperience.utils.isImageAttachmentSupported)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local CreateGalleryCaptureSourceModule = require(Parent.Moments.createGalleryCaptureSource)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local GetRemainingResourceAttachmentsModule = require(BuildExperience.Chat.getRemainingResourceAttachments)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local ChatCaptureGalleryContainerModule = require(script.Parent.ChatCaptureGallery.ChatCaptureGalleryContainer)
local ChatComposerModule = require(script.Parent.ChatComposer)
local ChatComposerAttachmentRowModule = require(script.Parent.ChatComposerAttachmentRow)
local ChatImagePreviewListModule = require(script.Parent.ChatImagePreviewList)
local PromptChipGroupModule = require(script.Parent.PromptChipGroup)
local ChatResourceAttachmentListModule = require(script.Parent.ChatResourceAttachmentList)
local UsePickedTextFilesModule = require(script.Parent.usePickedTextFiles)
local AutoDismissSnackbarModule = require(BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar)
local View = FoundationModule.View
local Text = FoundationModule.Text
local IconName = FoundationModule.Enums.IconName

local function sendNothing(): boolean
	return false
end

return function(Frame)
	-- upvalues: FFlagBuildChatAttachTextFilesModule (copy), UsePickedTextFilesModule (copy), FFlagBuildEnableFTUXChipsModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), ReactModule (copy), IsImageAttachmentSupportedModule (copy), FFlagBuildChatAttachmentMenuModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FIntBuildChatMaxResourceAttachmentsModule (copy), CreateGalleryCaptureSourceModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), PastedTextAttachmentModule (copy), IconName (copy), ChatResourceAttachmentListModule (copy), FFlagBuildChatAttachmentsInComposerModule (copy), View (copy), AutoDismissSnackbarModule (copy), FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule (copy), ChatImagePreviewListModule (copy), ChatComposerModule (copy), FFlagBuildExperienceModelPickerModule (copy), ChatComposerAttachmentRowModule (copy), GetRemainingResourceAttachmentsModule (copy), ChatTypesModule (copy), FFlagBuildExperienceInGameShellComposer (copy), sendNothing (copy), FFlagBuildExperienceSingleLineComposerModule (copy), PromptChipGroupModule (copy), FFlagBuildExperienceFTUXChipExhaustedTelemetryModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy), Text (copy), ChatCaptureGalleryContainerModule (copy)
	local Images = Frame.images or {}
	local ResourceAttachments = Frame.resourceAttachments or {}
	local PromptChips = Frame.promptChips or {}
	local UsePickedTextFilesModuleResult = if FFlagBuildChatAttachTextFilesModule then UsePickedTextFilesModule({
		resourceAttachments = ResourceAttachments,
		onAddResourceAttachment = Frame.onAddResourceAttachment
	}) else nil
	local v1: boolean = FFlagBuildChatAttachTextFilesModule and #UsePickedTextFilesModuleResult.pendingAttachments > 0
	local v2 = #Images > 0
	local v3: boolean = #ResourceAttachments > 0 or v1
	local v4: boolean = FFlagBuildEnableFTUXChipsModule and (#PromptChips > 0 or Frame.isPromptChipsLoading == true)
	local HasFtuxGuidanceText: boolean = FFlagBuildExperienceFTUXChipSendGuidanceModule and (v4 and Frame.ftuxGuidanceText ~= nil)
	local LayoutOrder: number = if v3 then if v2 then 3 else 2 elseif v2 then 2 else 1
	local Unmounted, Unmounted2 = ReactModule.useState("unmounted")
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(false)
	local IsImageAttachmentSupportedModule1 = Frame.allowImageAttachments ~= false and IsImageAttachmentSupportedModule()
	local UseLocalizationResult = if FFlagBuildChatAttachmentMenuModule then UseLocalizationFunction({
		captures = LocalizationStringsModule.CHAT_ATTACHMENT_MENU_CAPTURES,
		files = if FFlagBuildChatAttachTextFilesModule then LocalizationStringsModule.CHAT_ATTACHMENT_MENU_FILES else nil,
		maxFiles = if FFlagBuildChatAttachTextFilesModule then {
			LocalizationStringsModule.CHAT_ATTACHMENT_MAX_FILES,
			limit = FIntBuildChatMaxResourceAttachmentsModule
		} else nil
	}) else nil
	
	local function setCapturedImages(Captures)
		-- upvalues: Frame (copy), Images (copy)
		if Frame.onImagesChanged == nil then return end
		local List = {}
		local v5 = nil
		
		for _, capture in Captures do
			v5 = nil
			
			for _, image in Images do
				if image.capture == capture then
					v5 = image
					break
				end
			end
			table.insert(List, v5 or { capture = capture })
		end
		Frame.onImagesChanged(List)
	end
	
	local function openCaptureGallery()
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy), CreateGalleryCaptureSourceModule (upval), Unmounted2 (copy)
		UseRefResult1.current = true
		UseRefResult.current = CreateGalleryCaptureSourceModule(nil, nil, { Enum.CaptureType.Screenshot })
		Unmounted2("open")
	end
	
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
	
	if FFlagBuildChatAttachTextFilesModule and UsePickedTextFilesModuleResult.pickFiles ~= nil then
		table.insert(T, {
			id = "files",
			text = UseLocalizationResult.files,
			icon = IconName.Page,
			onActivated = UsePickedTextFilesModuleResult.pickFiles
		})
	end
	if FFlagBuildChatAttachmentMenuModule and IsImageAttachmentSupportedModule1 then
		table.insert(T, {
			id = "captures",
			text = UseLocalizationResult.captures,
			icon = IconName.FrameCamera,
			onActivated = openCaptureGallery
		})
	end
	local Element = if v3 then ReactModule.createElement(ChatResourceAttachmentListModule, {
		LayoutOrder = 1,
		testId = "ChatActions.ResourceAttachments",
		attachments = ResourceAttachments,
		onRemove = Frame.onRemoveResourceAttachment,
		onActivateAttachment = Frame.onActivateResourceAttachment,
		pendingAttachments = if FFlagBuildChatAttachTextFilesModule then UsePickedTextFilesModuleResult.pendingAttachments else nil,
		onRemovePendingAttachment = if FFlagBuildChatAttachTextFilesModule then UsePickedTextFilesModuleResult.removePendingAttachment else nil,
		isSingleRow = if FFlagBuildChatAttachmentsInComposerModule then true else nil
	}) else nil
	
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder
	}, {
		MaxFilesSnackbar = if FFlagBuildChatAttachTextFilesModule and UsePickedTextFilesModuleResult.maxFilesMessageCount ~= nil then ReactModule.createElement(ReactModule.Fragment, nil, {
			[`Shown{UsePickedTextFilesModuleResult.maxFilesMessageCount}`] = ReactModule.createElement(AutoDismissSnackbarModule, {
				testId = "ChatActions.MaxFilesSnackbar",
				title = UseLocalizationResult.maxFiles,
				onClose = UsePickedTextFilesModuleResult.dismissMaxFilesMessage,
				autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule
			})
		}) else nil,
		ResourceAttachments = if FFlagBuildChatAttachmentsInComposerModule then nil else Element,
		Images = if FFlagBuildChatAttachmentsInComposerModule or not v2 then nil else ReactModule.createElement(ChatImagePreviewListModule, {
			testId = "ChatActions.Images",
			LayoutOrder = if v3 then 2 else 1,
			images = Images,
			onRemove = removeImage,
			onRetry = Frame.onRetryImage
		}),
		Composer = ReactModule.createElement(ChatComposerModule, {
			LayoutOrder = LayoutOrder,
			modelPicker = if FFlagBuildExperienceModelPickerModule then Frame.modelPicker else nil,
			text = Frame.composerText,
			composerErrorText = if FFlagBuildChatAttachTextFilesModule then Frame.composerErrorText or UsePickedTextFilesModuleResult.errorText else Frame.composerErrorText,
			onChanged = Frame.onComposerChanged,
			placeholder = Frame.placeholder,
			textBoxRef = Frame.textBoxRef,
			isAssistantResponding = Frame.isAssistantResponding,
			canStopAssistantResponse = Frame.canStopAssistantResponse,
			canSendWhileResponding = Frame.canSendWhileResponding,
			allowsTypingWhileResponding = Frame.allowsTypingWhileResponding,
			images = Images,
			isSendBlocked = Frame.isSendBlocked or v1,
			isFtuxSendGated = if FFlagBuildExperienceFTUXChipSendGuidanceModule then Frame.isFtuxSendGated else nil,
			isReadOnly = Frame.isReadOnly,
			tracksExternalText = Frame.tracksExternalText,
			isAttachmentSupported = if FFlagBuildChatAttachmentMenuModule then nil else IsImageAttachmentSupportedModule1,
			onOpenCaptureGallery = if FFlagBuildChatAttachmentMenuModule then nil elseif IsImageAttachmentSupportedModule1 then openCaptureGallery else nil,
			attachmentMenuItems = T,
			attachmentRow = if FFlagBuildChatAttachmentsInComposerModule and (v3 or v2) then ReactModule.createElement(ChatComposerAttachmentRowModule, {
				testId = "ChatActions.Attachments",
				resourceList = Element,
				images = Images,
				onRemoveImage = removeImage,
				onRetryImage = Frame.onRetryImage
			}) else nil,
			onTextPasted = if FFlagBuildChatPasteAsAttachmentModule and not Frame.isAssistantResponding and GetRemainingResourceAttachmentsModule(ResourceAttachments, if FFlagBuildChatAttachTextFilesModule then #UsePickedTextFilesModuleResult.pendingAttachments else 0) > 0 then UseMemoResult else nil,
			hasSendableAttachments = if FFlagBuildChatPasteAsAttachmentModule then if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(ResourceAttachments) else PastedTextAttachmentModule.hasPastedText(ResourceAttachments) else nil,
			onSelectionActivated = if FFlagBuildExperienceInGameShellComposer then Frame.onSelectionActivated else nil,
			onCaptureActivated = if FFlagBuildExperienceInGameShellComposer then Frame.onCaptureActivated else nil,
			onSend = if v1 then sendNothing else Frame.onSend,
			onStop = Frame.onStop,
			maxLines = Frame.maxLines,
			isSingleLine = if FFlagBuildExperienceSingleLineComposerModule then Frame.isSingleLine else nil,
			composerDebug = Frame.composerDebug
		}),
		PromptChips = if v4 then ReactModule.createElement(PromptChipGroupModule, {
			LayoutOrder = LayoutOrder + (if HasFtuxGuidanceText then 2 else 1),
			promptChips = PromptChips,
			isLoading = Frame.isPromptChipsLoading,
			onActivated = Frame.onPromptChipActivated,
			onExhausted = if FFlagBuildExperienceFTUXChipExhaustedTelemetryModule or FFlagBuildFTUXChipInfiniteScrollModule then Frame.onPromptChipExhausted else nil
		}) else nil,
		FtuxGuidance = if HasFtuxGuidanceText then ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted",
			LayoutOrder = LayoutOrder + 1,
			Text = Frame.ftuxGuidanceText
		}) else nil,
		Gallery = if Unmounted == "unmounted" or UseRefResult == nil or UseRefResult.current == nil then nil else ReactModule.createElement(ChatCaptureGalleryContainerModule, {
			maxSelections = 2,
			captureSource = UseRefResult.current,
			initialCaptures = InitialCaptures,
			isOpen = Unmounted == "open",
			onClose = handleCaptureGalleryClosed,
			onConfirm = confirmCaptureGallery,
			shouldProgressivelyLoad = UseRefResult1.current
		})
	})
end