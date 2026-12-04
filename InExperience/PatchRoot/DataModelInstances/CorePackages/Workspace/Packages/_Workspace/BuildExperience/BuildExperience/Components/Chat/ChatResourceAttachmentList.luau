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
local FFlagBuildChatCompactMessageAttachmentsModule = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local FFlagBuildChatResourceAttachmentTilesModule = require(BuildExperience.Flags.FFlagBuildChatResourceAttachmentTiles)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local PastedTextTileModule = require(script.Parent.ChatAttachmentTile.PastedTextTile)
local ResourceTileModule = require(script.Parent.ChatAttachmentTile.ResourceTile)
local TextFileTileModule = require(script.Parent.ChatAttachmentTile.TextFileTile)
local ChatTextAttachmentPreviewSheetModule = require(script.Parent.ChatTextAttachmentPreviewSheet)
local ReleaseFocusedTextBoxModule = require(BuildExperience.utils.releaseFocusedTextBox)
local UseAttachmentPreviewModule = require(script.Parent.useAttachmentPreview)
local Chip = FoundationModule.Chip
local View = FoundationModule.View
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant

return ReactModule.memo(function(Frame)
	-- upvalues: FFlagBuildChatAttachmentsInComposerModule (copy), FFlagBuildChatCompactMessageAttachmentsModule (copy), UseAttachmentPreviewModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildExperienceInertResourceAttachmentChipModule (copy), FFlagBuildExperienceLibrary (copy), PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy), PastedTextTileModule (copy), ReleaseFocusedTextBoxModule (copy), TextFileTileModule (copy), FFlagBuildChatResourceAttachmentTilesModule (copy), ResourceTileModule (copy), Chip (copy), ChipSize (copy), FoundationModule (copy), ChipVariant (copy), ChatTextAttachmentPreviewSheetModule (copy), View (copy)
	local Elements = {}
	local TestId = Frame.testId or "ChatResourceAttachmentList"
	local IsIsSingleRow: boolean = FFlagBuildChatAttachmentsInComposerModule and Frame.isSingleRow == true
	local UseAttachmentPreviewModuleResult = if FFlagBuildChatCompactMessageAttachmentsModule then UseAttachmentPreviewModule(TestId) else nil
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
	for LayoutOrder, attachment in Frame.attachments do
		local OnRemoveFunction = Frame.onRemove
		local OnActivateAttachmentFunction = Frame.onActivateAttachment
		local PastedText = if FFlagBuildChatPasteAsAttachmentModule then PastedTextAttachmentModule.getPastedText(attachment) else nil
		local FileName = if FFlagBuildChatAttachTextFilesModule then PickedTextFileAttachmentModule.getFileName(attachment) else nil
		Elements[`Attachment-{LayoutOrder}`] = if FFlagBuildChatPasteAsAttachmentModule and PastedText ~= nil then ReactModule.createElement(PastedTextTileModule, {
			LayoutOrder = LayoutOrder,
			text = PastedText,
			onActivated = if FFlagBuildChatCompactMessageAttachmentsModule then UseAttachmentPreviewModuleResult.getOpenPreview(attachment) else function()
				-- upvalues: ReleaseFocusedTextBoxModule (upval), Callback (ref), PastedText (copy)
				ReleaseFocusedTextBoxModule()
				Callback(PastedText)
			end,
			onRemove = if OnRemoveFunction == nil then nil else function()
				-- upvalues: OnRemoveFunction (copy), LayoutOrder (copy)
				OnRemoveFunction(LayoutOrder)
			end,
			testId = `{TestId}.Attachment.{LayoutOrder}`
		}) elseif FFlagBuildChatAttachTextFilesModule and FileName ~= nil then ReactModule.createElement(TextFileTileModule, {
			LayoutOrder = LayoutOrder,
			fileName = FileName,
			status = if attachment.type == "resource" then attachment.loadStatus else nil,
			onActivated = if FFlagBuildChatCompactMessageAttachmentsModule then UseAttachmentPreviewModuleResult.getOpenPreview(attachment) else function()
				-- upvalues: Callback1 (ref), attachment (copy)
				Callback1(attachment)
			end,
			onRemove = if OnRemoveFunction == nil then nil else function()
				-- upvalues: OnRemoveFunction (copy), LayoutOrder (copy)
				OnRemoveFunction(LayoutOrder)
			end,
			testId = `{TestId}.Attachment.{LayoutOrder}`
		}) elseif FFlagBuildChatResourceAttachmentTilesModule then ReactModule.createElement(ResourceTileModule, {
			LayoutOrder = LayoutOrder,
			attachment = attachment,
			onActivated = if OnActivateAttachmentFunction == nil then nil else function()
				-- upvalues: OnActivateAttachmentFunction (copy), LayoutOrder (copy)
				OnActivateAttachmentFunction(LayoutOrder)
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