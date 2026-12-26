-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceInertResourceAttachmentChipModule = require(BuildExperience.Flags.FFlagBuildExperienceInertResourceAttachmentChip)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentsInComposerModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatCompactMessageAttachmentsModule = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local FFlagBuildChatResourceAttachmentTilesModule = require(BuildExperience.Flags.FFlagBuildChatResourceAttachmentTiles)
local FFlagBuildLibraryAttachPhotosAndFilesModule = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local GetResourceAttachmentStatusModule = require(BuildExperience.Chat.getResourceAttachmentStatus)
local PastedTextTileModule = require(script.Parent.ChatAttachmentTile.PastedTextTile)
local ResourceTileModule = require(script.Parent.ChatAttachmentTile.ResourceTile)
local TextFileTileModule = require(script.Parent.ChatAttachmentTile.TextFileTile)
local ChatTextAttachmentPreviewSheetModule = require(script.Parent.ChatTextAttachmentPreviewSheet)
local ReleaseFocusedTextBoxModule = require(BuildExperience.utils.releaseFocusedTextBox)
local UseAttachmentPreviewModule = require(script.Parent.useAttachmentPreview)
local _ = require(BuildExperience.Telemetry.attachmentTelemetry)
local Chip = FoundationModule.Chip
local View = FoundationModule.View
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant

return ReactModule.memo(function(Frame)
	-- upvalues: FFlagBuildChatAttachmentsInComposerModule (copy), FFlagBuildChatCompactMessageAttachmentsModule (copy), UseAttachmentPreviewModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildExperienceInertResourceAttachmentChipModule (copy), FFlagBuildExperienceLibrary (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy), PastedTextTileModule (copy), ReleaseFocusedTextBoxModule (copy), TextFileTileModule (copy), GetResourceAttachmentStatusModule (copy), FFlagBuildChatResourceAttachmentTilesModule (copy), ResourceTileModule (copy), Chip (copy), ChipSize (copy), FoundationModule (copy), ChipVariant (copy), ChatTextAttachmentPreviewSheetModule (copy), View (copy)
	local Elements = {}
	local TestId = Frame.testId or "ChatResourceAttachmentList"
	local IsIsSingleRow: boolean = FFlagBuildChatAttachmentsInComposerModule and Frame.isSingleRow == true
	local UseAttachmentPreviewModuleResult = if FFlagBuildChatCompactMessageAttachmentsModule then UseAttachmentPreviewModule(TestId, if FFlagBuildChatAttachmentTelemetryModule then Frame.previewFrom else nil) else nil
	local Text = nil
	local Callback = nil
	
	if not FFlagBuildChatCompactMessageAttachmentsModule and FFlagBuildChatPasteAsAttachmentModule then
		Text, Callback = ReactModule.useState(nil)
	end
	local UseLocalizationResult = if FFlagBuildChatCompactMessageAttachmentsModule or not FFlagBuildChatPasteAsAttachmentModule then nil else UseLocalizationFunction({
		pastedTextTitle = LocalizationStringsModule.CHAT_PASTED_TEXT_TITLE
	})
	local v1 = nil
	local Callback1 = nil
	
	if not FFlagBuildChatCompactMessageAttachmentsModule and FFlagBuildChatAttachTextFilesModule then
		v1, Callback1 = ReactModule.useState(nil)
	end
	local NoOnActivateAttachment: boolean = if FFlagBuildExperienceInertResourceAttachmentChipModule then Frame.onActivateAttachment == nil else FFlagBuildExperienceLibrary and (Frame.onRemove == nil and Frame.onActivateAttachment == nil)
	
	for LayoutOrder, Attachment in Frame.attachments do
		local OnRemove = if FFlagBuildLibraryAttachPhotosAndFilesModule and Frame.isRemovable ~= nil and not Frame.isRemovable(Attachment) then nil else Frame.onRemove
		local OnActivateAttachmentFunction = Frame.onActivateAttachment
		local NoOnActivateAttachmentFunction = if FFlagBuildLibraryAttachPhotosAndFilesModule then if FFlagBuildExperienceInertResourceAttachmentChipModule then OnActivateAttachmentFunction == nil else FFlagBuildExperienceLibrary and (OnRemove == nil and OnActivateAttachmentFunction == nil) else nil
		local PastedText = if FFlagBuildChatPasteAsAttachmentModule then PastedTextAttachmentModule.getPastedText(Attachment) else nil
		local FileName = if FFlagBuildChatAttachTextFilesModule then PickedTextFileAttachmentModule.getFileName(Attachment) else nil
		local AttachmentName: string = `Attachment-{LayoutOrder}`
		local Element = nil
		
		if FFlagBuildChatPasteAsAttachmentModule and PastedText ~= nil then
			Element = ReactModule.createElement(PastedTextTileModule, {
				LayoutOrder = LayoutOrder,
				text = PastedText,
				onActivated = if FFlagBuildChatCompactMessageAttachmentsModule then UseAttachmentPreviewModuleResult.getOpenPreview(Attachment) else function()
					-- upvalues: ReleaseFocusedTextBoxModule (upval), Callback (ref), PastedText (copy)
					ReleaseFocusedTextBoxModule()
					Callback(PastedText)
				end,
				onRemove = if OnRemove == nil then nil else function()
					-- upvalues: OnRemove (copy), LayoutOrder (copy)
					OnRemove(LayoutOrder)
				end,
				testId = `{TestId}.Attachment.{LayoutOrder}`
			})
		elseif FFlagBuildChatAttachTextFilesModule and FileName ~= nil then
			Element = ReactModule.createElement(TextFileTileModule, {
				LayoutOrder = LayoutOrder,
				fileName = FileName,
				status = if FFlagBuildChatAttachmentTelemetryModule then GetResourceAttachmentStatusModule(Attachment) elseif Attachment.type == "resource" then Attachment.loadStatus else nil,
				onActivated = if FFlagBuildChatCompactMessageAttachmentsModule then UseAttachmentPreviewModuleResult.getOpenPreview(Attachment) else function()
					-- upvalues: Callback1 (ref), Attachment (copy)
					Callback1(Attachment)
				end,
				onRemove = if OnRemove == nil then nil else function()
					-- upvalues: OnRemove (copy), LayoutOrder (copy)
					OnRemove(LayoutOrder)
				end,
				testId = `{TestId}.Attachment.{LayoutOrder}`
			})
		elseif FFlagBuildChatResourceAttachmentTilesModule then
			Element = ReactModule.createElement(ResourceTileModule, {
				LayoutOrder = LayoutOrder,
				attachment = Attachment,
				onActivated = if OnActivateAttachmentFunction == nil then nil else function()
					-- upvalues: OnActivateAttachmentFunction (copy), LayoutOrder (copy)
					OnActivateAttachmentFunction(LayoutOrder)
				end,
				onRemove = if OnRemove == nil then nil else function()
					-- upvalues: OnRemove (copy), LayoutOrder (copy)
					OnRemove(LayoutOrder)
				end,
				testId = `{TestId}.Attachment.{LayoutOrder}`
			})
		else
			local NoOnActivateAttachmentFunction1 = if FFlagBuildLibraryAttachPhotosAndFilesModule then NoOnActivateAttachmentFunction else NoOnActivateAttachment
			Element = ReactModule.createElement(Chip, {
				LayoutOrder = LayoutOrder,
				onActivated = if NoOnActivateAttachmentFunction1 then nil else function()
					-- upvalues: OnActivateAttachmentFunction (copy), LayoutOrder (copy), OnRemove (copy)
					if OnActivateAttachmentFunction ~= nil then
						OnActivateAttachmentFunction(LayoutOrder)
						
						return
					end
					if OnRemove ~= nil then
						OnRemove(LayoutOrder)
					end
				end,
				Selectable = not (if FFlagBuildLibraryAttachPhotosAndFilesModule then NoOnActivateAttachmentFunction else NoOnActivateAttachment) and nil,
				size = ChipSize.Small,
				text = if Attachment.type == "resource_link" then Attachment.name else Attachment.resource.uri,
				trailing = if OnRemove == nil then nil elseif (if FFlagBuildLibraryAttachPhotosAndFilesModule then NoOnActivateAttachmentFunction else NoOnActivateAttachment) or OnActivateAttachmentFunction ~= nil then {
					iconName = FoundationModule.Enums.IconName.X,
					onActivated = function()
						-- upvalues: OnRemove (copy), LayoutOrder (copy)
						OnRemove(LayoutOrder)
					end
				} else FoundationModule.Enums.IconName.X,
				variant = ChipVariant.Standard,
				testId = `{TestId}.Attachment.{LayoutOrder}`
			})
		end
		Elements[AttachmentName] = Element
	end
	Elements.PastedTextPreview = if FFlagBuildChatCompactMessageAttachmentsModule or not FFlagBuildChatPasteAsAttachmentModule or Text == nil then nil else ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
		text = Text,
		title = UseLocalizationResult.pastedTextTitle,
		onClose = function()
			-- upvalues: Callback (ref)
			Callback(nil)
		end,
		testId = `{TestId}.PastedTextPreview`
	})
	
	if FFlagBuildChatAttachTextFilesModule then
		Elements.PickedFilePreview = if FFlagBuildChatCompactMessageAttachmentsModule or v1 == nil or v1.type ~= "resource" then nil else ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
			text = v1.resource.text,
			title = PickedTextFileAttachmentModule.getFileName(v1),
			onClose = function()
				-- upvalues: Callback1 (ref)
				Callback1(nil)
			end,
			testId = `{TestId}.PickedFilePreview`
		})
	end
	Elements.AttachmentPreview = if FFlagBuildChatCompactMessageAttachmentsModule then UseAttachmentPreviewModuleResult.sheet else nil
	
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			["row wrap gap-small size-full-0 auto-y"] = not IsIsSingleRow,
			["row align-y-center gap-small auto-xy"] = IsIsSingleRow,
			["align-x-right"] = Frame.alignRight == true
		},
		testId = TestId
	}, Elements)
end)