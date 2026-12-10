local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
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
local FFlagBuildChatSingularTruncatedMessagesModule = require(BuildExperience.Flags.FFlagBuildChatSingularTruncatedMessages)
local FFlagBuildChatCapturesMaxImagesMessageModule = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildLibraryAttachPhotosAndFilesModule = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local ChatSessionTelemetryGranularityContextModule = if FFlagBuildChatAttachmentTelemetryModule then require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext) else nil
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
local CreateComposerAttachmentTelemetryModule = require(script.Parent.createComposerAttachmentTelemetry)
local ChatImagePreviewListModule = require(script.Parent.ChatImagePreviewList)
local _ = require(script.Parent.createComposerDictationTelemetry)
local MatchPromptChipModule = require(script.Parent.matchPromptChip)
local PromptChipGroupModule = require(script.Parent.PromptChipGroup)
local ChatResourceAttachmentListModule = require(script.Parent.ChatResourceAttachmentList)
local PromptQueuePanelModule = require(script.Parent.PromptQueuePanel)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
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

local _ = function(p1, Surface)
	return if p1 == nil then nil else function(p2)
		-- upvalues: p1 (copy), Surface (copy)
		p1(p2, Surface)
	end
end

local _ = function(p1, Attachments, p2)
	return if p1 == nil then nil else function(p3)
		-- upvalues: Attachments (copy), p2 (copy), p1 (copy)
		local v1 = Attachments[p3]
		
		if v1 ~= nil then
			p2.logResourceRemoved(v1)
		end
		p1(p3)
	end
end

local function countNewCaptures(List, Images): number
	local t = {}
	
	for _, image in Images do
		if image.capture ~= nil then
			t[image.capture] = true
		end
	end
	local Count = 0
	
	for _, value in List do
		if not t[value] then
			Count += 1
		end
	end
	return Count
end

local _ = function(List): number
	local Count = 0
	
	for _, value in List do
		if value.CaptureType == Enum.CaptureType.Screenshot then
			Count += 1
		end
	end
	return Count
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
	-- upvalues: FFlagBuildChatAttachmentTelemetryModule (copy), ReactModule (copy), CreateComposerAttachmentTelemetryModule (copy), FFlagBuildChatCapturesMaxImagesMessageModule (copy), UseMaxAttachmentsMessageModule (copy), GetRemainingResourceAttachmentsModule (copy), FFlagBuildChatAttachTextFilesModule (copy), UsePickedTextFilesModule (copy), GetRemainingImageAttachmentsModule (copy), FFlagBuildChatAttachPhotosModule (copy), UsePickedImagesModule (copy), FFlagBuildEnableFTUXChipsModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), useDictationOptions (copy), IsImageAttachmentSupportedModule (copy), FFlagBuildChatAttachmentMenuModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FIntBuildChatMaxResourceAttachmentsModule (copy), ChatConstantsModule (copy), FFlagBuildChatFilePickerErrorMessagesModule (copy), FFlagBuildChatSingularTruncatedMessagesModule (copy), CreateGalleryCaptureSourceModule (copy), countNewCaptures (copy), IconName (copy), ChatResourceAttachmentListModule (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), FFlagBuildChatAttachmentsInComposerModule (copy), View (copy), FFlagBuildExperiencePromptQueueModule (copy), PromptQueuePanelModule (copy), renderMaxAttachmentsSnackbar (copy), AutoDismissSnackbarModule (copy), FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule (copy), ChatImagePreviewListModule (copy), ChatComposerModule (copy), FFlagBuildExperienceModelPickerModule (copy), ChatComposerAttachmentRowModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), ChatTypesModule (copy), PastedTextAttachmentModule (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperienceSingleLineComposerModule (copy), PromptChipGroupModule (copy), FFlagBuildExperienceFTUXChipExhaustedTelemetryModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy), Text (copy), ChatCaptureGalleryContainerModule (copy), ChatSessionTelemetryGranularityContextModule (copy)
	local Images = Frame.images or {}
	local ResourceAttachments = Frame.resourceAttachments or {}
	local PromptChips = Frame.promptChips or {}
	local DictationSurface = if FFlagBuildChatAttachmentTelemetryModule then Frame.dictationSurface or "other" else nil
	local UseMemoResult = if FFlagBuildChatAttachmentTelemetryModule then ReactModule.useMemo(function()
		-- upvalues: CreateComposerAttachmentTelemetryModule (upval), DictationSurface (copy), Frame (copy)
		return CreateComposerAttachmentTelemetryModule({
			surface = DictationSurface,
			getGranularity = Frame.getDictationTelemetryGranularity
		})
	end, { DictationSurface, Frame.getDictationTelemetryGranularity }) else nil
	local UseMaxAttachmentsMessageModuleResult = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModule(GetRemainingResourceAttachmentsModule(ResourceAttachments) > 0) else nil
	local v1 = nil
	
	if FFlagBuildChatAttachTextFilesModule then
		local config = { resourceAttachments = ResourceAttachments }
		local OnAddPickedTextFiles1 = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local OnAddPickedTextFiles = Frame.onAddPickedTextFiles
			OnAddPickedTextFiles1 = if OnAddPickedTextFiles == nil then nil else function(p1)
				-- upvalues: OnAddPickedTextFiles (copy), DictationSurface (copy)
				OnAddPickedTextFiles(p1, DictationSurface)
			end
		else
			OnAddPickedTextFiles1 = Frame.onAddPickedTextFiles
		end
		config.onAddPickedTextFiles = OnAddPickedTextFiles1
		config.onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModuleResult.show else nil
		config.onPickFinished = if FFlagBuildChatAttachmentTelemetryModule then function(p1)
			-- upvalues: UseMemoResult (copy)
			UseMemoResult.logFilePickFinished("files", p1)
		end else nil
		v1 = UsePickedTextFilesModule(config)
	else
		v1 = nil
	end
	local IsRemainingImageAttachmentsModuleAbove = if FFlagBuildChatCapturesMaxImagesMessageModule then GetRemainingImageAttachmentsModule(Images) > 0 else nil
	local UseMaxAttachmentsMessageModuleResult1 = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModule(IsRemainingImageAttachmentsModuleAbove) else nil
	local v2 = nil
	
	if FFlagBuildChatAttachPhotosModule then
		local config = { images = Images }
		local OnAddPickedImages = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local OnAddPickedImagesFunction = Frame.onAddPickedImages
			OnAddPickedImages = if OnAddPickedImagesFunction == nil then nil else function(p1)
				-- upvalues: OnAddPickedImagesFunction (copy), DictationSurface (copy)
				OnAddPickedImagesFunction(p1, DictationSurface)
			end
		else
			OnAddPickedImages = Frame.onAddPickedImages
		end
		config.onAddPickedImages = OnAddPickedImages
		config.onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModuleResult1.show else nil
		config.onPickFinished = if FFlagBuildChatAttachmentTelemetryModule then function(p1)
			-- upvalues: UseMemoResult (copy)
			UseMemoResult.logFilePickFinished("photos", p1)
		end else nil
		v2 = UsePickedImagesModule(config)
	else
		v2 = nil
	end
	local v3 = #Images > 0
	local v4 = #ResourceAttachments > 0
	local v5: boolean = FFlagBuildEnableFTUXChipsModule and (#PromptChips > 0 or Frame.isPromptChipsLoading == true)
	local HasFtuxGuidanceText: boolean = FFlagBuildExperienceFTUXChipSendGuidanceModule and (v5 and Frame.ftuxGuidanceText ~= nil)
	local LayoutOrder: number = if v4 then if v3 then 3 else 2 elseif v3 then 2 else 1
	local UseDictationOptionsResult = useDictationOptions(Frame, PromptChips, v5)
	local Unmounted, Unmounted2 = ReactModule.useState("unmounted")
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = if FFlagBuildChatAttachmentTelemetryModule then ReactModule.useRef(nil) else nil
	local UseRefResult2 = ReactModule.useRef(false)
	local IsImageAttachmentSupportedModule1 = Frame.allowImageAttachments ~= false and IsImageAttachmentSupportedModule()
	local v6 = nil
	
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
		local CHATATTACHMENTFILESTRUNCATEDSINGULAR = nil
		repeat
			if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachTextFilesModule then
				if FFlagBuildChatSingularTruncatedMessagesModule then
					local PickError = v1.pickError
					
					if (if PickError == nil or PickError.addedCount == nil then FIntBuildChatMaxResourceAttachmentsModule else PickError.addedCount) == 1 then
						CHATATTACHMENTFILESTRUNCATEDSINGULAR = LocalizationStringsModule.CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR
						break
					end
				end
				local PickError = v1.pickError
				CHATATTACHMENTFILESTRUNCATEDSINGULAR = {
					LocalizationStringsModule.CHAT_ATTACHMENT_FILES_TRUNCATED,
					count = if PickError == nil or PickError.addedCount == nil then FIntBuildChatMaxResourceAttachmentsModule else PickError.addedCount
				}
				break
			end
			CHATATTACHMENTFILESTRUNCATEDSINGULAR = nil
		until true
		config.filesTruncated = CHATATTACHMENTFILESTRUNCATEDSINGULAR
		local CHATATTACHMENTIMAGESTRUNCATEDSINGULAR = nil
		repeat
			if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachPhotosModule then
				if FFlagBuildChatSingularTruncatedMessagesModule then
					local MAXIMAGEATTACHMENTS = ChatConstantsModule.MAX_IMAGE_ATTACHMENTS
					local PickError = v2.pickError
					
					if (if PickError == nil or PickError.addedCount == nil then MAXIMAGEATTACHMENTS else PickError.addedCount) == 1 then
						CHATATTACHMENTIMAGESTRUNCATEDSINGULAR = LocalizationStringsModule.CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR
						break
					end
				end
				local MAXIMAGEATTACHMENTS = ChatConstantsModule.MAX_IMAGE_ATTACHMENTS
				local PickError = v2.pickError
				CHATATTACHMENTIMAGESTRUNCATEDSINGULAR = {
					LocalizationStringsModule.CHAT_ATTACHMENT_IMAGES_TRUNCATED,
					count = if PickError == nil or PickError.addedCount == nil then MAXIMAGEATTACHMENTS else PickError.addedCount
				}
				break
			else
				CHATATTACHMENTIMAGESTRUNCATEDSINGULAR = nil
				continue
			end
		until true
		config.imagesTruncated = CHATATTACHMENTIMAGESTRUNCATEDSINGULAR
		v6 = UseLocalizationFunction(config)
	else
		v6 = nil
	end
	local function setCapturedImages(List)
		-- upvalues: Frame (copy), FFlagBuildChatAttachPhotosModule (upval), Images (copy), FFlagBuildChatAttachmentTelemetryModule (upval), DictationSurface (copy)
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
			local v7 = nil
			for _, Capture1 in List do
				v7 = nil
				
				for _, image1 in Images do
					if image1.capture == Capture1 then
						v7 = image1
						break
					end
				end
				table.insert(List1, v7 or { capture = Capture1 })
			end
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			Frame.onImagesChanged(List1, DictationSurface)
			
			return
		else
			Frame.onImagesChanged(List1)
		end
	end
	
	local function openCaptureGallery()
		-- upvalues: UseRefResult2 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), UseMemoResult (copy), UseRefResult1 (copy), UseRefResult (copy), CreateGalleryCaptureSourceModule (upval), Unmounted2 (copy)
		UseRefResult2.current = true
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local StartCaptureGalleryPickTelemetryResult = UseMemoResult.startCaptureGalleryPickTelemetry()
			UseRefResult1.current = StartCaptureGalleryPickTelemetryResult
			UseRefResult.current = CreateGalleryCaptureSourceModule(nil, StartCaptureGalleryPickTelemetryResult.onInitialLoad, { Enum.CaptureType.Screenshot })
		else
			UseRefResult.current = CreateGalleryCaptureSourceModule(nil, nil, { Enum.CaptureType.Screenshot })
		end
		Unmounted2("open")
	end
	
	local v8 = if FFlagBuildChatCapturesMaxImagesMessageModule then function()
		-- upvalues: IsRemainingImageAttachmentsModuleAbove (copy), openCaptureGallery (copy), FFlagBuildChatAttachmentTelemetryModule (upval), UseMemoResult (copy), UseMaxAttachmentsMessageModuleResult1 (copy)
		if IsRemainingImageAttachmentsModuleAbove then
			openCaptureGallery()
			
			return
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			UseMemoResult.logCapturePickAtLimit()
		end
		UseMaxAttachmentsMessageModuleResult1.show()
	end else nil
	
	local function _()
		-- upvalues: Unmounted2 (copy)
		Unmounted2("closing")
	end
	
	local function confirmCaptureGallery(p1)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), UseRefResult1 (copy), countNewCaptures (upval), Images (copy), setCapturedImages (copy), Unmounted2 (copy)
		if FFlagBuildChatAttachmentTelemetryModule and UseRefResult1.current ~= nil then
			UseRefResult1.current.confirm((countNewCaptures(p1, Images)))
		end
		setCapturedImages(p1)
		Unmounted2("closing")
	end
	
	local function handleCaptureGalleryClosed()
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), UseRefResult1 (copy), UseRefResult (copy), Unmounted2 (copy)
		if FFlagBuildChatAttachmentTelemetryModule and UseRefResult1.current ~= nil then
			local Current = UseRefResult.current
			local FinishFunction: (any) -> () = UseRefResult1.current.finish
			local Count = nil
			
			if Current == nil then
				Count = 0
			else
				Count = 0
				
				for _, value in Current.getCaptures(false) do
					if value.CaptureType == Enum.CaptureType.Screenshot then
						Count += 1
					end
				end
			end
			FinishFunction(Count)
			UseRefResult1.current = nil
		end
		Unmounted2("unmounted")
	end
	
	local function removeImage(Index)
		-- upvalues: Frame (copy), FFlagBuildChatAttachmentTelemetryModule (upval), Images (copy), UseMemoResult (copy)
		if Frame.onImagesChanged == nil then return end
		if FFlagBuildChatAttachmentTelemetryModule and Images[Index] ~= nil then
			UseMemoResult.logImageRemoved(Images[Index])
		end
		local Copy = table.clone(Images)
		table.remove(Copy, Index)
		Frame.onImagesChanged(Copy)
	end
	
	local UseMemoResult1 = if FFlagBuildChatAttachmentTelemetryModule then ReactModule.useMemo(function()
		-- upvalues: Frame (copy), DictationSurface (copy)
		local OnAddPastedTextFunction = Frame.onAddPastedText
		
		return if OnAddPastedTextFunction == nil then nil else function(p1)
			-- upvalues: OnAddPastedTextFunction (copy), DictationSurface (upval)
			return OnAddPastedTextFunction(p1, DictationSurface)
		end
	end, { Frame.onAddPastedText, DictationSurface }) else nil
	local InitialCaptures = {}
	
	for _, image in Images do
		if image.capture ~= nil then
			table.insert(InitialCaptures, image.capture)
		end
	end
	local T = if FFlagBuildChatAttachmentMenuModule then {} else nil
	
	if FFlagBuildChatAttachPhotosModule and v2.pick ~= nil then
		table.insert(T, {
			id = "photos",
			text = v6.photos,
			icon = IconName.Image,
			onActivated = v2.pick
		})
	end
	if FFlagBuildChatAttachTextFilesModule and v1.pick ~= nil then
		table.insert(T, {
			id = "files",
			text = v6.files,
			icon = IconName.Page,
			onActivated = v1.pick
		})
	end
	if FFlagBuildChatAttachmentMenuModule and IsImageAttachmentSupportedModule1 then
		table.insert(T, {
			id = "captures",
			text = v6.captures,
			icon = IconName.FrameCamera,
			onActivated = if FFlagBuildChatCapturesMaxImagesMessageModule then v8 else openCaptureGallery
		})
	end
	local ResourceList = nil
	if v4 then
		local CreateElementFunction = ReactModule.createElement
		local config = {
			LayoutOrder = 1,
			testId = "ChatActions.ResourceAttachments",
			attachments = ResourceAttachments
		}
		local OnRemoveResourceAttachment = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local OnRemoveResourceAttachmentFunction = Frame.onRemoveResourceAttachment
			OnRemoveResourceAttachment = if OnRemoveResourceAttachmentFunction == nil then nil else function(p1)
				-- upvalues: ResourceAttachments (copy), UseMemoResult (copy), OnRemoveResourceAttachmentFunction (copy)
				local v9 = ResourceAttachments[p1]
				
				if v9 ~= nil then
					UseMemoResult.logResourceRemoved(v9)
				end
				OnRemoveResourceAttachmentFunction(p1)
			end
		else
			OnRemoveResourceAttachment = Frame.onRemoveResourceAttachment
		end
		config.onRemove = OnRemoveResourceAttachment
		config.isRemovable = if FFlagBuildLibraryAttachPhotosAndFilesModule then Frame.isResourceAttachmentRemovable else nil
		config.onActivateAttachment = Frame.onActivateResourceAttachment
		config.isSingleRow = if FFlagBuildChatAttachmentsInComposerModule then true else nil
		config.previewFrom = if FFlagBuildChatAttachmentTelemetryModule then "Composer" else nil
		ResourceList = CreateElementFunction(ChatResourceAttachmentListModule, config)
	else
		ResourceList = nil
	end
	local CreateElementFunction1 = ReactModule.createElement
	local config1 = {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder
	}
	local config2 = {
		PromptQueue = if FFlagBuildExperiencePromptQueueModule and Frame.promptQueue ~= nil then ReactModule.createElement(PromptQueuePanelModule, { LayoutOrder = 0, promptQueue = Frame.promptQueue }) else nil,
		MaxFilesSnackbar = if FFlagBuildChatCapturesMaxImagesMessageModule then if FFlagBuildChatAttachTextFilesModule and UseMaxAttachmentsMessageModuleResult.count ~= nil then renderMaxAttachmentsSnackbar(UseMaxAttachmentsMessageModuleResult.count, v6.maxFiles, UseMaxAttachmentsMessageModuleResult.dismiss, "ChatActions.MaxFilesSnackbar") else nil elseif FFlagBuildChatAttachTextFilesModule and v1.maxMessageCount ~= nil then if FFlagBuildChatAttachPhotosModule then renderMaxAttachmentsSnackbar(v1.maxMessageCount, v6.maxFiles, v1.dismissMaxMessage, "ChatActions.MaxFilesSnackbar") else ReactModule.createElement(ReactModule.Fragment, nil, {
			[`Shown{v1.maxMessageCount}`] = ReactModule.createElement(AutoDismissSnackbarModule, {
				testId = "ChatActions.MaxFilesSnackbar",
				title = v6.maxFiles,
				onClose = v1.dismissMaxMessage,
				autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule
			})
		}) else nil,
		MaxImagesSnackbar = if FFlagBuildChatCapturesMaxImagesMessageModule then if UseMaxAttachmentsMessageModuleResult1.count == nil then nil else renderMaxAttachmentsSnackbar(UseMaxAttachmentsMessageModuleResult1.count, v6.maxImages, UseMaxAttachmentsMessageModuleResult1.dismiss, "ChatActions.MaxImagesSnackbar") elseif FFlagBuildChatAttachPhotosModule and v2.maxMessageCount ~= nil then renderMaxAttachmentsSnackbar(v2.maxMessageCount, v6.maxImages, v2.dismissMaxMessage, "ChatActions.MaxImagesSnackbar") else nil
	}
	local ChatActionsFilesPickErrorSnackbar = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachTextFilesModule then
		local PickFailed = v6.pickFailed
		local FilesTruncated = v6.filesTruncated
		local PickError = v1.pickError
		ChatActionsFilesPickErrorSnackbar = if PickError == nil then nil else renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then FilesTruncated else PickFailed, v1.dismissPickError, "ChatActions.FilesPickErrorSnackbar")
	else
		ChatActionsFilesPickErrorSnackbar = nil
	end
	config2.FilesPickErrorSnackbar = ChatActionsFilesPickErrorSnackbar
	local ChatActionsImagesPickErrorSnackbar = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachPhotosModule then
		local PickFailed = v6.pickFailed
		local ImagesTruncated = v6.imagesTruncated
		local PickError = v2.pickError
		ChatActionsImagesPickErrorSnackbar = if PickError == nil then nil else renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then ImagesTruncated else PickFailed, v2.dismissPickError, "ChatActions.ImagesPickErrorSnackbar")
	else
		ChatActionsImagesPickErrorSnackbar = nil
	end
	config2.ImagesPickErrorSnackbar = ChatActionsImagesPickErrorSnackbar
	config2.ResourceAttachments = if FFlagBuildChatAttachmentsInComposerModule then nil else ResourceList
	config2.Images = if FFlagBuildChatAttachmentsInComposerModule or not v3 then nil else ReactModule.createElement(ChatImagePreviewListModule, {
		testId = "ChatActions.Images",
		LayoutOrder = if v4 then 2 else 1,
		images = Images,
		onRemove = removeImage,
		onRetry = Frame.onRetryImage
	})
	config2.Composer = ReactModule.createElement(ChatComposerModule, {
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
		attachmentTelemetry = if FFlagBuildChatAttachmentTelemetryModule then UseMemoResult else nil,
		attachmentRow = if FFlagBuildChatAttachmentsInComposerModule and (v4 or v3) then ReactModule.createElement(ChatComposerAttachmentRowModule, {
			testId = "ChatActions.Attachments",
			resourceList = ResourceList,
			images = Images,
			onRemoveImage = removeImage,
			onRetryImage = Frame.onRetryImage
		}) else nil,
		onTextPasted = if FFlagBuildChatPasteAsAttachmentModule and (not Frame.isAssistantResponding or FFlagBuildExperiencePromptQueueModule and Frame.promptQueue ~= nil and Frame.promptQueue.queuesWhileResponding) then if FFlagBuildChatAttachmentTelemetryModule then UseMemoResult1 else Frame.onAddPastedText else nil,
		hasSendableAttachments = if FFlagBuildChatPasteAsAttachmentModule then if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(ResourceAttachments) else PastedTextAttachmentModule.hasPastedText(ResourceAttachments) else nil,
		onSelectionActivated = if FFlagBuildExperienceInGameShellComposer then Frame.onSelectionActivated else nil,
		onCaptureActivated = if FFlagBuildExperienceInGameShellComposer then Frame.onCaptureActivated else nil,
		onSend = Frame.onSend,
		onStop = Frame.onStop,
		queuesWhileResponding = if FFlagBuildExperiencePromptQueueModule and Frame.promptQueue ~= nil then Frame.promptQueue.queuesWhileResponding else nil,
		maxLines = Frame.maxLines,
		isSingleLine = if FFlagBuildExperienceSingleLineComposerModule then Frame.isSingleLine else nil,
		composerDebug = Frame.composerDebug
	})
	config2.PromptChips = if v5 then ReactModule.createElement(PromptChipGroupModule, {
		LayoutOrder = LayoutOrder + (if HasFtuxGuidanceText then 2 else 1),
		promptChips = PromptChips,
		isLoading = Frame.isPromptChipsLoading,
		onActivated = Frame.onPromptChipActivated,
		onExhausted = if FFlagBuildExperienceFTUXChipExhaustedTelemetryModule or FFlagBuildFTUXChipInfiniteScrollModule then Frame.onPromptChipExhausted else nil
	}) else nil
	config2.FtuxGuidance = if HasFtuxGuidanceText then ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted",
		LayoutOrder = LayoutOrder + 1,
		Text = Frame.ftuxGuidanceText
	}) else nil
	config2.Gallery = if Unmounted == "unmounted" or (UseRefResult == nil or UseRefResult.current == nil) then nil else ReactModule.createElement(ChatCaptureGalleryContainerModule, {
		captureSource = UseRefResult.current,
		initialCaptures = InitialCaptures,
		isOpen = Unmounted == "open",
		maxSelections = if FFlagBuildChatAttachPhotosModule then GetRemainingImageAttachmentsModule(Images) + #InitialCaptures else 2,
		onClose = handleCaptureGalleryClosed,
		onConfirm = confirmCaptureGallery,
		shouldProgressivelyLoad = UseRefResult2.current
	})
	local Element = CreateElementFunction1(View, config1, config2)
	
	return if FFlagBuildChatAttachmentTelemetryModule and Frame.getDictationTelemetryGranularity ~= nil then ReactModule.createElement(ChatSessionTelemetryGranularityContextModule.Provider, { value = Frame.getDictationTelemetryGranularity }, Element) else Element
end