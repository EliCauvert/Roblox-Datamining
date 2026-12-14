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
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local PastedTextTileModule = require(script.Parent.ChatAttachmentTile.PastedTextTile)
local TextFileTileModule = require(script.Parent.ChatAttachmentTile.TextFileTile)
local ChatTextAttachmentPreviewSheetModule = require(script.Parent.ChatTextAttachmentPreviewSheet)
local ReleaseFocusedTextBoxModule = require(BuildExperience.utils.releaseFocusedTextBox)
local Chip = FoundationModule.Chip
local View = FoundationModule.View
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant

return ReactModule.memo(function(Frame)
	-- upvalues: FFlagBuildChatAttachmentsInComposerModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildExperienceInertResourceAttachmentChipModule (copy), FFlagBuildExperienceLibrary (copy), PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy), PastedTextTileModule (copy), ReleaseFocusedTextBoxModule (copy), TextFileTileModule (copy), Chip (copy), ChipSize (copy), FoundationModule (copy), ChipVariant (copy), ChatTextAttachmentPreviewSheetModule (copy), View (copy)
	local Elements = {}
	local TestId = Frame.testId or "ChatResourceAttachmentList"
	local IsIsSingleRow: boolean = FFlagBuildChatAttachmentsInComposerModule and Frame.isSingleRow == true
	local Text = nil
	local Callback1 = nil
	
	if FFlagBuildChatPasteAsAttachmentModule then
		Text, Callback1 = ReactModule.useState(nil)
	end
	local UseLocalizationResult = if FFlagBuildChatPasteAsAttachmentModule then UseLocalizationFunction({
		pastedTextTitle = LocalizationStringsModule.CHAT_PASTED_TEXT_TITLE
	}) else nil
	local v1 = nil
	local Callback = nil
	
	if FFlagBuildChatAttachTextFilesModule then
		v1, Callback = ReactModule.useState(nil)
	end
	local NoOnActivateAttachment: boolean = if FFlagBuildExperienceInertResourceAttachmentChipModule then Frame.onActivateAttachment == nil else FFlagBuildExperienceLibrary and (Frame.onRemove == nil and Frame.onActivateAttachment == nil)
	for LayoutOrder, attachment in Frame.attachments do
		local OnRemoveFunction = Frame.onRemove
		local OnActivateAttachmentFunction = Frame.onActivateAttachment
		local PastedText = if FFlagBuildChatPasteAsAttachmentModule then PastedTextAttachmentModule.getPastedText(attachment) else nil
		local FileName = if FFlagBuildChatAttachTextFilesModule then PickedTextFileAttachmentModule.getFileName(attachment) else nil
		Elements[`Attachment-{LayoutOrder}`] = if FFlagBuildChatPasteAsAttachmentModule and PastedText ~= nil then ReactModule.createElement(PastedTextTileModule, {
			LayoutOrder = LayoutOrder,
			text = PastedText,
			onActivated = function()
				-- upvalues: ReleaseFocusedTextBoxModule (upval), Callback1 (ref), PastedText (copy)
				ReleaseFocusedTextBoxModule()
				Callback1(PastedText)
			end,
			onRemove = if OnRemoveFunction == nil then nil else function()
				-- upvalues: OnRemoveFunction (copy), LayoutOrder (copy)
				OnRemoveFunction(LayoutOrder)
			end,
			testId = `{TestId}.Attachment.{LayoutOrder}`
		}) elseif FFlagBuildChatAttachTextFilesModule and FileName ~= nil then ReactModule.createElement(TextFileTileModule, {
			LayoutOrder = LayoutOrder,
			fileName = FileName,
			onActivated = function()
				-- upvalues: Callback (ref), attachment (copy)
				Callback(attachment)
			end,
			onRemove = if OnRemoveFunction == nil then nil else function()
				-- upvalues: OnRemoveFunction (copy), LayoutOrder (copy)
				OnRemoveFunction(LayoutOrder)
			end,
			testId = `{TestId}.Attachment.{LayoutOrder}`
		}) else ReactModule.createElement(Chip, {
			LayoutOrder = LayoutOrder,
			onActivated = if NoOnActivateAttachment then nil else function()
				-- upvalues: OnActivateAttachmentFunction (copy), LayoutOrder (copy), OnRemoveFunction (copy)
				if OnActivateAttachmentFunction ~= nil then
					OnActivateAttachmentFunction(LayoutOrder)
					
					return
				end
				if OnRemoveFunction ~= nil then
					OnRemoveFunction(LayoutOrder)
				end
			end,
			Selectable = not NoOnActivateAttachment and nil,
			size = ChipSize.Small,
			text = if attachment.type == "resource_link" then attachment.name else attachment.resource.uri,
			trailing = if OnRemoveFunction == nil then nil elseif NoOnActivateAttachment or OnActivateAttachmentFunction ~= nil then {
				iconName = FoundationModule.Enums.IconName.X,
				onActivated = function()
					-- upvalues: OnRemoveFunction (copy), LayoutOrder (copy)
					OnRemoveFunction(LayoutOrder)
				end
			} else FoundationModule.Enums.IconName.X,
			variant = ChipVariant.Standard,
			testId = `{TestId}.Attachment.{LayoutOrder}`
		})
	end
	Elements.PastedTextPreview = if FFlagBuildChatPasteAsAttachmentModule and Text ~= nil then ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
		text = Text,
		title = UseLocalizationResult.pastedTextTitle,
		onClose = function()
			-- upvalues: Callback1 (ref)
			Callback1(nil)
		end,
		testId = `{TestId}.PastedTextPreview`
	}) else nil
	
	if FFlagBuildChatAttachTextFilesModule then
		local OnRemovePendingAttachmentFunction = Frame.onRemovePendingAttachment
		local PendingAttachments = Frame.pendingAttachments or {}
		for i, value in PendingAttachments do
			Elements[`PendingAttachment-{value.id}`] = ReactModule.createElement(TextFileTileModule, {
				LayoutOrder = #Frame.attachments + i,
				fileName = value.name,
				status = value.status,
				onRemove = if OnRemovePendingAttachmentFunction == nil then nil else function()
					-- upvalues: OnRemovePendingAttachmentFunction (copy), value (copy)
					OnRemovePendingAttachmentFunction(value.id)
				end,
				testId = `{TestId}.PendingAttachment.{i}`
			})
		end
		Elements.PickedFilePreview = if v1 == nil or v1.type ~= "resource" then nil else ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
			text = v1.resource.text,
			title = PickedTextFileAttachmentModule.getFileName(v1),
			onClose = function()
				-- upvalues: Callback (ref)
				Callback(nil)
			end,
			testId = `{TestId}.PickedFilePreview`
		})
	end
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