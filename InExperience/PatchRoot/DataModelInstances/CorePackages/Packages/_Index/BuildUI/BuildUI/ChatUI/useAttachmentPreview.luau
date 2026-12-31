local UserInputService = game:GetService("UserInputService")
local BuildUI = script:FindFirstAncestor("BuildUI")
local ReactModule = require(BuildUI.Parent.React)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatImageAttachmentPreviewSheetModule = require(script.Parent.ChatImageAttachmentPreviewSheet)
local ChatTextAttachmentPreviewSheetModule = require(script.Parent.ChatTextAttachmentPreviewSheet)
local PastedTextAttachment = ChatCoreModule.pastedTextAttachment
local PickedTextFileAttachment = ChatCoreModule.pickedTextFileAttachment
local GetChatImageContentFunction = ChatCoreModule.getChatImageContent

local function _()
	-- upvalues: UserInputService (copy)
	local FocusedTextBox = UserInputService:GetFocusedTextBox()
	
	if FocusedTextBox ~= nil then
		FocusedTextBox:ReleaseFocus()
	end
end

local _ = function(SheetId, Title, Text)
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
	-- upvalues: UserInputService (copy)
	return if p1 == nil then nil else function()
		-- upvalues: UserInputService (upval), p2 (copy), p1 (copy)
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		
		if FocusedTextBox ~= nil then
			FocusedTextBox:ReleaseFocus()
		end
		p2(p1)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), ChatHostModule (copy), PastedTextAttachment (copy), PickedTextFileAttachment (copy), ChatTextAttachmentPreviewSheetModule (copy), UserInputService (copy), GetChatImageContentFunction (copy), ChatImageAttachmentPreviewSheetModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		return nil
	end)
	local FormatByKeyResult = ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.CHAT_PASTED_TEXT_TITLE)
	
	return {
		getOpenPreview = ReactModule.useCallback(function(p2)
			-- upvalues: PastedTextAttachment (upval), PickedTextFileAttachment (upval), FormatByKeyResult (copy), ReactModule (upval), ChatTextAttachmentPreviewSheetModule (upval), UseStateResult2 (copy), UserInputService (upval)
			local PastedText = PastedTextAttachment.getPastedText(p2)
			local FileName = PickedTextFileAttachment.getFileName(p2)
			local config = nil
			
			if PastedText == nil then
				if FileName == nil or p2.type ~= "resource" or p2.loadStatus ~= nil then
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
				config = {
					sheetId = "PastedTextPreview",
					renderSheet = function(OnClose, TestId)
						-- upvalues: ReactModule (upval), ChatTextAttachmentPreviewSheetModule (upval), PastedText (copy), FormatByKeyResult (copy)
						return ReactModule.createElement(ChatTextAttachmentPreviewSheetModule, {
							text = PastedText,
							title = FormatByKeyResult,
							onClose = OnClose,
							testId = TestId
						})
					end
				}
			end
			return if config == nil then nil else function()
				-- upvalues: UserInputService (upval), UseStateResult2 (copy), config (copy)
				local FocusedTextBox = UserInputService:GetFocusedTextBox()
				
				if FocusedTextBox ~= nil then
					FocusedTextBox:ReleaseFocus()
				end
				UseStateResult2(config)
			end
		end, { FormatByKeyResult }),
		getOpenImagePreview = ReactModule.useCallback(function(p2)
			-- upvalues: GetChatImageContentFunction (upval), ReactModule (upval), ChatImageAttachmentPreviewSheetModule (upval), UseStateResult2 (copy), UserInputService (upval)
			local ChatImageContent = GetChatImageContentFunction(p2)
			local config = nil
			
			if ChatImageContent == nil then
				config = nil
			else
				local AspectRatio = p2.aspectRatio
				config = {
					sheetId = "ImagePreview",
					renderSheet = function(OnClose, TestId)
						-- upvalues: ReactModule (upval), ChatImageAttachmentPreviewSheetModule (upval), ChatImageContent (copy), AspectRatio (copy)
						return ReactModule.createElement(ChatImageAttachmentPreviewSheetModule, {
							image = ChatImageContent,
							aspectRatio = AspectRatio,
							onClose = OnClose,
							testId = TestId
						})
					end
				}
			end
			return if config == nil then nil else function()
				-- upvalues: UserInputService (upval), UseStateResult2 (copy), config (copy)
				local FocusedTextBox = UserInputService:GetFocusedTextBox()
				
				if FocusedTextBox ~= nil then
					FocusedTextBox:ReleaseFocus()
				end
				UseStateResult2(config)
			end
		end, {}),
		sheet = if UseStateResult == nil then nil else UseStateResult.renderSheet(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(nil)
		end, `{p1}.{UseStateResult.sheetId}`)
	}
end