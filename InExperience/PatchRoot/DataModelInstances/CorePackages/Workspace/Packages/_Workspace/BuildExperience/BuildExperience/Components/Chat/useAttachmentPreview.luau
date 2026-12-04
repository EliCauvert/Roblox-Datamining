local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ChatImageAttachmentPreviewSheetModule = require(script.Parent.ChatImageAttachmentPreviewSheet)
local ChatTextAttachmentPreviewSheetModule = require(script.Parent.ChatTextAttachmentPreviewSheet)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatPreviewImagesModule = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local GetChatImageContentModule = require(BuildExperience.Chat.getChatImageContent)
local ReleaseFocusedTextBoxModule = require(BuildExperience.utils.releaseFocusedTextBox)

local function _(SheetId, Title, Text)
	-- upvalues: ReactModule (copy), ChatTextAttachmentPreviewSheetModule (copy)
	return {
		sheetId = SheetId,
		renderSheet = function(OnClose, TestId)
			-- upvalues: ReactModule (upval), ChatTextAttachmentPreviewSheetModule (upval), Text (copy), Title (copy)
			return ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
				text = Text,
				title = Title,
				onClose = OnClose,
				testId = TestId
			})
		end
	}
end

local _ = function(Image, AspectRatio)
	-- upvalues: ReactModule (copy), ChatImageAttachmentPreviewSheetModule (copy)
	return {
		sheetId = "ImagePreview",
		renderSheet = function(OnClose, TestId)
			-- upvalues: ReactModule (upval), ChatImageAttachmentPreviewSheetModule (upval), Image (copy), AspectRatio (copy)
			return ReactModule.createElement(ChatImageAttachmentPreviewSheetModule, {
				image = Image,
				aspectRatio = AspectRatio,
				onClose = OnClose,
				testId = TestId
			})
		end
	}
end

local _ = function(p1, p2)
	-- upvalues: ReleaseFocusedTextBoxModule (copy)
	return if p1 == nil then nil else function()
		-- upvalues: ReleaseFocusedTextBoxModule (upval), p2 (copy), p1 (copy)
		ReleaseFocusedTextBoxModule()
		p2(p1)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy), ChatTextAttachmentPreviewSheetModule (copy), FFlagBuildChatPreviewImagesModule (copy), ReleaseFocusedTextBoxModule (copy), GetChatImageContentModule (copy), ChatImageAttachmentPreviewSheetModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseLocalizationResult = UseLocalizationFunction({
		pastedTextTitle = LocalizationStringsModule.CHAT_PASTED_TEXT_TITLE
	})
	
	return {
		getOpenPreview = function(p2)
			-- upvalues: PastedTextAttachmentModule (upval), PickedTextFileAttachmentModule (upval), UseLocalizationResult (copy), ReactModule (upval), ChatTextAttachmentPreviewSheetModule (upval), FFlagBuildChatPreviewImagesModule (upval), UseStateResult2 (copy), ReleaseFocusedTextBoxModule (upval)
			local PastedText = PastedTextAttachmentModule.getPastedText(p2)
			local FileName = PickedTextFileAttachmentModule.getFileName(p2)
			local config = nil
			
			if PastedText == nil then
				if FileName == nil or p2.type ~= "resource" then
					config = nil
				else
					local Text = p2.resource.text
					config = {
						sheetId = "PickedFilePreview",
						renderSheet = function(OnClose, TestId)
							-- upvalues: ReactModule (upval), ChatTextAttachmentPreviewSheetModule (upval), Text (copy), FileName (copy)
							return ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
								text = Text,
								title = FileName,
								onClose = OnClose,
								testId = TestId
							})
						end
					}
				end
			else
				local PastedTextTitle = UseLocalizationResult.pastedTextTitle
				config = {
					sheetId = "PastedTextPreview",
					renderSheet = function(OnClose, TestId)
						-- upvalues: ReactModule (upval), ChatTextAttachmentPreviewSheetModule (upval), PastedText (copy), PastedTextTitle (copy)
						return ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
							text = PastedText,
							title = PastedTextTitle,
							onClose = OnClose,
							testId = TestId
						})
					end
				}
			end
			return if FFlagBuildChatPreviewImagesModule then if config == nil then nil else function()
				-- upvalues: ReleaseFocusedTextBoxModule (upval), UseStateResult2 (copy), config (copy)
				ReleaseFocusedTextBoxModule()
				UseStateResult2(config)
			end elseif config == nil then nil else function()
				-- upvalues: ReleaseFocusedTextBoxModule (upval), UseStateResult2 (upval), config (copy)
				ReleaseFocusedTextBoxModule()
				UseStateResult2(config)
			end
		end,
		getOpenImagePreview = if FFlagBuildChatPreviewImagesModule then function(p2)
			-- upvalues: GetChatImageContentModule (upval), ReactModule (upval), ChatImageAttachmentPreviewSheetModule (upval), UseStateResult2 (copy), ReleaseFocusedTextBoxModule (upval)
			local ChatImageContentModule = GetChatImageContentModule(p2)
			local config = nil
			
			if ChatImageContentModule == nil then
				config = nil
			else
				local AspectRatio = p2.aspectRatio
				config = {
					sheetId = "ImagePreview",
					renderSheet = function(OnClose, TestId)
						-- upvalues: ReactModule (upval), ChatImageAttachmentPreviewSheetModule (upval), ChatImageContentModule (copy), AspectRatio (copy)
						return ReactModule.createElement(ChatImageAttachmentPreviewSheetModule, {
							image = ChatImageContentModule,
							aspectRatio = AspectRatio,
							onClose = OnClose,
							testId = TestId
						})
					end
				}
			end
			return if config == nil then nil else function()
				-- upvalues: ReleaseFocusedTextBoxModule (upval), UseStateResult2 (copy), config (copy)
				ReleaseFocusedTextBoxModule()
				UseStateResult2(config)
			end
		end else nil,
		sheet = if UseStateResult == nil then nil else UseStateResult.renderSheet(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(nil)
		end, `{p1}.{UseStateResult.sheetId}`)
	}
end