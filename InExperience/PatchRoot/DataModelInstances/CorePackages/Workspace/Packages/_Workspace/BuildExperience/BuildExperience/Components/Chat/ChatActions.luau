-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 37.5ms ]]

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

local function createChipTranscriptHandler(p1, p2)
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

local function getTruncatedAddedCount(p1, FIntBuildChatMaxResourceAttachmentsModule) --[[ Line: 171 | Recovered 4 calls inlined by the compiler ]]
	local PickError = p1.pickError
	
	return if PickError == nil or PickError.addedCount == nil then FIntBuildChatMaxResourceAttachmentsModule else PickError.addedCount
end

local function createPickErrorSnackbar(p1, p2, p3, TestId)
	-- upvalues: renderMaxAttachmentsSnackbar (copy)
	local PickError = p1.pickError
	
	if PickError == nil then
		return nil
	else
		return renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then p3 else p2, p1.dismissPickError, TestId)
	end
end

local function withSurface(p1, Surface)
	return if p1 == nil then nil else function(p2)
		-- upvalues: p1 (copy), Surface (copy)
		p1(p2, Surface)
	end
end

local function logsRemoval(p1, Attachments, p2)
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
	local T = {}
	
	for _, Image in Images do
		if Image.capture ~= nil then
			T[Image.capture] = true
		end
	end
	local Count = 0
	
	for _, Value in List do
		if not T[Value] then
			Count += 1
		end
	end
	return Count
end

local function countScreenshots(List): number
	local Count = 0
	
	for _, Value in List do
		if Value.CaptureType == Enum.CaptureType.Screenshot then
			Count += 1
		end
	end
	return Count
end

local function useDictationOptions(Frame, PromptChips, Enabled)
	-- upvalues: FFlagBuildExperienceComposerDictationModule (copy), FFlagBuildExperienceComposerDictationChipsModule (copy), ReactModule (copy), MatchPromptChipModule (copy)
	if FFlagBuildExperienceComposerDictationModule then
		local OnPromptChipActivatedFunction = Frame.onPromptChipActivated
		local HasOnPromptChipActivatedFunction: boolean = FFlagBuildExperienceComposerDictationChipsModule and (Enabled and (#PromptChips > 0 and OnPromptChipActivatedFunction ~= nil))
		local DictationSurface = Frame.dictationSurface
		local GetDictationTelemetryGranularity = Frame.getDictationTelemetryGranularity
		local IsDictationSurfaceVisible = Frame.isDictationSurfaceVisible
		
		return ReactModule.useMemo(function()
			-- upvalues: DictationSurface (copy), GetDictationTelemetryGranularity (copy), IsDictationSurfaceVisible (copy), HasOnPromptChipActivatedFunction (copy), OnPromptChipActivatedFunction (copy), PromptChips (copy), MatchPromptChipModule (upval)
			return {
				surface = DictationSurface or "other",
				getTelemetryGranularity = GetDictationTelemetryGranularity,
				isSurfaceVisible = IsDictationSurfaceVisible,
				onTranscript = if HasOnPromptChipActivatedFunction and OnPromptChipActivatedFunction ~= nil then function(p1): boolean
					-- upvalues: MatchPromptChipModule (upval), PromptChips (copy), OnPromptChipActivatedFunction (copy)
					local v1 = MatchPromptChipModule(p1, PromptChips)
					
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
	-- upvalues: FFlagBuildChatAttachmentTelemetryModule (copy), ReactModule (copy), CreateComposerAttachmentTelemetryModule (copy), FFlagBuildChatCapturesMaxImagesMessageModule (copy), UseMaxAttachmentsMessageModule (copy), GetRemainingResourceAttachmentsModule (copy), FFlagBuildChatAttachTextFilesModule (copy), UsePickedTextFilesModule (copy), GetRemainingImageAttachmentsModule (copy), FFlagBuildChatAttachPhotosModule (copy), UsePickedImagesModule (copy), FFlagBuildEnableFTUXChipsModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), useDictationOptions (copy), IsImageAttachmentSupportedModule (copy), FFlagBuildChatAttachmentMenuModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FIntBuildChatMaxResourceAttachmentsModule (copy), ChatConstantsModule (copy), FFlagBuildChatFilePickerErrorMessagesModule (copy), FFlagBuildChatSingularTruncatedMessagesModule (copy), CreateGalleryCaptureSourceModule (copy), countNewCaptures (copy), IconName (copy), ChatResourceAttachmentListModule (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), FFlagBuildChatAttachmentsInComposerModule (copy), View (copy), FFlagBuildExperiencePromptQueueModule (copy), PromptQueuePanelModule (copy), renderMaxAttachmentsSnackbar (copy), AutoDismissSnackbarModule (copy), FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule (copy), ChatImagePreviewListModule (copy), ChatComposerModule (copy), FFlagBuildExperienceModelPickerModule (copy), ChatComposerAttachmentRowModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), ChatTypesModule (copy), PastedTextAttachmentModule (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildExperienceSingleLineComposerModule (copy), PromptChipGroupModule (copy), FFlagBuildExperienceFTUXChipExhaustedTelemetryModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy), Text (copy), ChatCaptureGalleryContainerModule (copy), ChatSessionTelemetryGranularityContextModule (copy), getTruncatedAddedCount (copy)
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
		local Data = { resourceAttachments = ResourceAttachments }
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
		Data.onAddPickedTextFiles = OnAddPickedTextFiles1
		Data.onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModuleResult.show else nil
		Data.onPickFinished = if FFlagBuildChatAttachmentTelemetryModule then function(p1)
			-- upvalues: UseMemoResult (copy)
			UseMemoResult.logFilePickFinished("files", p1)
		end else nil
		v1 = UsePickedTextFilesModule(Data)
	else
		v1 = nil
	end
	local IsRemainingImageAttachmentsModuleAbove = if FFlagBuildChatCapturesMaxImagesMessageModule then GetRemainingImageAttachmentsModule(Images) > 0 else nil
	local UseMaxAttachmentsMessageModuleResult1 = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModule(IsRemainingImageAttachmentsModuleAbove) else nil
	local v2 = nil
	
	if FFlagBuildChatAttachPhotosModule then
		local Data = { images = Images }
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
		Data.onAddPickedImages = OnAddPickedImages
		Data.onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then UseMaxAttachmentsMessageModuleResult1.show else nil
		Data.onPickFinished = if FFlagBuildChatAttachmentTelemetryModule then function(p1)
			-- upvalues: UseMemoResult (copy)
			UseMemoResult.logFilePickFinished("photos", p1)
		end else nil
		v2 = UsePickedImagesModule(Data)
	else
		v2 = nil
	end
	local Enabled = #Images > 0
	local Enabled1 = #ResourceAttachments > 0
	local Enabled2: boolean = FFlagBuildEnableFTUXChipsModule and (#PromptChips > 0 or Frame.isPromptChipsLoading == true)
	local HasFtuxGuidanceText: boolean = FFlagBuildExperienceFTUXChipSendGuidanceModule and (Enabled2 and Frame.ftuxGuidanceText ~= nil)
	local LayoutOrder: number = if Enabled1 then if Enabled then 3 else 2 elseif Enabled then 2 else 1
	local UseDictationOptionsResult = useDictationOptions(Frame, PromptChips, Enabled2)
	local Unmounted, Unmounted2 = ReactModule.useState("unmounted")
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = if FFlagBuildChatAttachmentTelemetryModule then ReactModule.useRef(nil) else nil
	local UseRefResult2 = ReactModule.useRef(false)
	local IsImageAttachmentSupportedModule1 = Frame.allowImageAttachments ~= false and IsImageAttachmentSupportedModule()
	local v3 = nil
	
	if FFlagBuildChatAttachmentMenuModule then
		local Data = {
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
		local ChatAttachmentFilesTruncatedSingular = nil
		
		if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachTextFilesModule then
			local Flag = false
			
			if FFlagBuildChatSingularTruncatedMessagesModule then
				if getTruncatedAddedCount(v1, FIntBuildChatMaxResourceAttachmentsModule) == 1 then
					ChatAttachmentFilesTruncatedSingular = LocalizationStringsModule.CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR
				else
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				ChatAttachmentFilesTruncatedSingular = {
					LocalizationStringsModule.CHAT_ATTACHMENT_FILES_TRUNCATED,
					count = getTruncatedAddedCount(v1, FIntBuildChatMaxResourceAttachmentsModule)
				}
			end
		else
			ChatAttachmentFilesTruncatedSingular = nil
		end
		Data.filesTruncated = ChatAttachmentFilesTruncatedSingular
		local ChatAttachmentImagesTruncatedSingular = nil
		
		if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachPhotosModule then
			local Flag1 = false
			
			if FFlagBuildChatSingularTruncatedMessagesModule then
				local MaxImageAttachments = ChatConstantsModule.MAX_IMAGE_ATTACHMENTS
				
				if getTruncatedAddedCount(v2, MaxImageAttachments) == 1 then
					ChatAttachmentImagesTruncatedSingular = LocalizationStringsModule.CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR
				else
					Flag1 = true
				end
			else
				Flag1 = true
			end
			if Flag1 then
				local MaxImageAttachments = ChatConstantsModule.MAX_IMAGE_ATTACHMENTS
				ChatAttachmentImagesTruncatedSingular = {
					LocalizationStringsModule.CHAT_ATTACHMENT_IMAGES_TRUNCATED,
					count = getTruncatedAddedCount(v2, MaxImageAttachments)
				}
			end
		else
			ChatAttachmentImagesTruncatedSingular = nil
		end
		Data.imagesTruncated = ChatAttachmentImagesTruncatedSingular
		v3 = UseLocalizationFunction(Data)
	else
		v3 = nil
	end
	local function setCapturedImages(List)
		-- upvalues: Frame (copy), FFlagBuildChatAttachPhotosModule (upval), Images (copy), FFlagBuildChatAttachmentTelemetryModule (upval), DictationSurface (copy)
		if Frame.onImagesChanged == nil then return end
		local List1 = {}
		
		if FFlagBuildChatAttachPhotosModule then
			local T = {}
			
			for _, Value in List do
				T[Value] = true
			end
			local T1 = {}
			
			for _, Image in Images do
				if Image.capture == nil or T[Image.capture] then
					table.insert(List1, Image)
				end
				if Image.capture ~= nil then
					T1[Image.capture] = true
				end
			end
			for _, Capture in List do
				if not T1[Capture] then
					table.insert(List1, { capture = Capture })
				end
			end
		else
			local v4 = nil
			for _, Capture in List do
				v4 = nil
				
				for _, Image in Images do
					if Image.capture == Capture then
						v4 = Image
						break
					end
				end
				table.insert(List1, v4 or { capture = Capture })
			end
		end
		if FFlagBuildChatAttachmentTelemetryModule then
			Frame.onImagesChanged(List1, DictationSurface)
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
	
	local v5 = if FFlagBuildChatCapturesMaxImagesMessageModule then function()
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
	
	local function requestCloseCaptureGallery() --[[ Line: 474 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Unmounted2 (copy)
		Unmounted2("closing")
	end
	
	local function confirmCaptureGallery(p1)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), UseRefResult1 (copy), countNewCaptures (upval), Images (copy), setCapturedImages (copy), Unmounted2 (copy), requestCloseCaptureGallery (copy)
		if FFlagBuildChatAttachmentTelemetryModule and UseRefResult1.current ~= nil then
			UseRefResult1.current.confirm((countNewCaptures(p1, Images)))
		end
		setCapturedImages(p1)
		requestCloseCaptureGallery()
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
				
				for _, Value in Current.getCaptures(false) do
					if Value.CaptureType == Enum.CaptureType.Screenshot then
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
	
	for _, Image in Images do
		if Image.capture ~= nil then
			table.insert(InitialCaptures, Image.capture)
		end
	end
	local T = if FFlagBuildChatAttachmentMenuModule then {} else nil
	
	if FFlagBuildChatAttachPhotosModule and v2.pick ~= nil then
		table.insert(T, {
			id = "photos",
			text = v3.photos,
			icon = IconName.Image,
			onActivated = v2.pick
		})
	end
	if FFlagBuildChatAttachTextFilesModule and v1.pick ~= nil then
		table.insert(T, {
			id = "files",
			text = v3.files,
			icon = IconName.Page,
			onActivated = v1.pick
		})
	end
	if FFlagBuildChatAttachmentMenuModule and IsImageAttachmentSupportedModule1 then
		table.insert(T, {
			id = "captures",
			text = v3.captures,
			icon = IconName.FrameCamera,
			onActivated = if FFlagBuildChatCapturesMaxImagesMessageModule then v5 else openCaptureGallery
		})
	end
	local ResourceList = nil
	if Enabled1 then
		local CreateElementFunction = ReactModule.createElement
		local Data = {
			LayoutOrder = 1,
			testId = "ChatActions.ResourceAttachments",
			attachments = ResourceAttachments
		}
		local OnRemoveResourceAttachment = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			local OnRemoveResourceAttachmentFunction = Frame.onRemoveResourceAttachment
			OnRemoveResourceAttachment = if OnRemoveResourceAttachmentFunction == nil then nil else function(p1)
				-- upvalues: ResourceAttachments (copy), UseMemoResult (copy), OnRemoveResourceAttachmentFunction (copy)
				local v6 = ResourceAttachments[p1]
				
				if v6 ~= nil then
					UseMemoResult.logResourceRemoved(v6)
				end
				OnRemoveResourceAttachmentFunction(p1)
			end
		else
			OnRemoveResourceAttachment = Frame.onRemoveResourceAttachment
		end
		Data.onRemove = OnRemoveResourceAttachment
		Data.isRemovable = if FFlagBuildLibraryAttachPhotosAndFilesModule then Frame.isResourceAttachmentRemovable else nil
		Data.onActivateAttachment = Frame.onActivateResourceAttachment
		Data.isSingleRow = if FFlagBuildChatAttachmentsInComposerModule then true else nil
		Data.previewFrom = if FFlagBuildChatAttachmentTelemetryModule then "Composer" else nil
		ResourceList = CreateElementFunction(ChatResourceAttachmentListModule, Data)
	else
		ResourceList = nil
	end
	local CreateElementFunction1 = ReactModule.createElement
	local Data1 = {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder
	}
	local Data2 = {
		PromptQueue = if FFlagBuildExperiencePromptQueueModule and Frame.promptQueue ~= nil then ReactModule.createElement(PromptQueuePanelModule, { LayoutOrder = 0, promptQueue = Frame.promptQueue }) else nil,
		MaxFilesSnackbar = if FFlagBuildChatCapturesMaxImagesMessageModule then if FFlagBuildChatAttachTextFilesModule and UseMaxAttachmentsMessageModuleResult.count ~= nil then renderMaxAttachmentsSnackbar(UseMaxAttachmentsMessageModuleResult.count, v3.maxFiles, UseMaxAttachmentsMessageModuleResult.dismiss, "ChatActions.MaxFilesSnackbar") else nil elseif FFlagBuildChatAttachTextFilesModule and v1.maxMessageCount ~= nil then if FFlagBuildChatAttachPhotosModule then renderMaxAttachmentsSnackbar(v1.maxMessageCount, v3.maxFiles, v1.dismissMaxMessage, "ChatActions.MaxFilesSnackbar") else ReactModule.createElement(ReactModule.Fragment, nil, {
			[`Shown{v1.maxMessageCount}`] = ReactModule.createElement(AutoDismissSnackbarModule, {
				testId = "ChatActions.MaxFilesSnackbar",
				title = v3.maxFiles,
				onClose = v1.dismissMaxMessage,
				autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSecondsModule
			})
		}) else nil,
		MaxImagesSnackbar = if FFlagBuildChatCapturesMaxImagesMessageModule then if UseMaxAttachmentsMessageModuleResult1.count == nil then nil else renderMaxAttachmentsSnackbar(UseMaxAttachmentsMessageModuleResult1.count, v3.maxImages, UseMaxAttachmentsMessageModuleResult1.dismiss, "ChatActions.MaxImagesSnackbar") elseif FFlagBuildChatAttachPhotosModule and v2.maxMessageCount ~= nil then renderMaxAttachmentsSnackbar(v2.maxMessageCount, v3.maxImages, v2.dismissMaxMessage, "ChatActions.MaxImagesSnackbar") else nil
	}
	local ChatActionsFilesPickErrorSnackbar = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachTextFilesModule then
		local PickFailed = v3.pickFailed
		local FilesTruncated = v3.filesTruncated
		local PickError = v1.pickError
		ChatActionsFilesPickErrorSnackbar = if PickError == nil then nil else renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then FilesTruncated else PickFailed, v1.dismissPickError, "ChatActions.FilesPickErrorSnackbar")
	else
		ChatActionsFilesPickErrorSnackbar = nil
	end
	Data2.FilesPickErrorSnackbar = ChatActionsFilesPickErrorSnackbar
	local ChatActionsImagesPickErrorSnackbar = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule and FFlagBuildChatAttachPhotosModule then
		local PickFailed = v3.pickFailed
		local ImagesTruncated = v3.imagesTruncated
		local PickError = v2.pickError
		ChatActionsImagesPickErrorSnackbar = if PickError == nil then nil else renderMaxAttachmentsSnackbar(PickError.count, if PickError.reason == "Truncated" then ImagesTruncated else PickFailed, v2.dismissPickError, "ChatActions.ImagesPickErrorSnackbar")
	else
		ChatActionsImagesPickErrorSnackbar = nil
	end
	Data2.ImagesPickErrorSnackbar = ChatActionsImagesPickErrorSnackbar
	Data2.ResourceAttachments = if FFlagBuildChatAttachmentsInComposerModule then nil else ResourceList
	Data2.Images = if FFlagBuildChatAttachmentsInComposerModule or not Enabled then nil else ReactModule.createElement(ChatImagePreviewListModule, {
		testId = "ChatActions.Images",
		LayoutOrder = if Enabled1 then 2 else 1,
		images = Images,
		onRemove = removeImage,
		onRetry = Frame.onRetryImage
	})
	Data2.Composer = ReactModule.createElement(ChatComposerModule, {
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
		attachmentRow = if FFlagBuildChatAttachmentsInComposerModule and (Enabled1 or Enabled) then ReactModule.createElement(ChatComposerAttachmentRowModule, {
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
	Data2.PromptChips = if Enabled2 then ReactModule.createElement(PromptChipGroupModule, {
		LayoutOrder = LayoutOrder + (if HasFtuxGuidanceText then 2 else 1),
		promptChips = PromptChips,
		isLoading = Frame.isPromptChipsLoading,
		onActivated = Frame.onPromptChipActivated,
		onExhausted = if FFlagBuildExperienceFTUXChipExhaustedTelemetryModule or FFlagBuildFTUXChipInfiniteScrollModule then Frame.onPromptChipExhausted else nil
	}) else nil
	Data2.FtuxGuidance = if HasFtuxGuidanceText then ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted",
		LayoutOrder = LayoutOrder + 1,
		Text = Frame.ftuxGuidanceText
	}) else nil
	Data2.Gallery = if Unmounted == "unmounted" or (UseRefResult == nil or UseRefResult.current == nil) then nil else ReactModule.createElement(ChatCaptureGalleryContainerModule, {
		captureSource = UseRefResult.current,
		initialCaptures = InitialCaptures,
		isOpen = Unmounted == "open",
		maxSelections = if FFlagBuildChatAttachPhotosModule then GetRemainingImageAttachmentsModule(Images) + #InitialCaptures else 2,
		onClose = handleCaptureGalleryClosed,
		onConfirm = confirmCaptureGallery,
		shouldProgressivelyLoad = UseRefResult2.current
	})
	local Element = CreateElementFunction1(View, Data1, Data2)
	
	return if FFlagBuildChatAttachmentTelemetryModule and Frame.getDictationTelemetryGranularity ~= nil then ReactModule.createElement(ChatSessionTelemetryGranularityContextModule.Provider, { value = Frame.getDictationTelemetryGranularity }, Element) else Element
end