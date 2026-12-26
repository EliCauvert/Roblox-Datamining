-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ChatImageAttachmentPreviewSheetModule = require(script.Parent.ChatImageAttachmentPreviewSheet)
local ChatTextAttachmentPreviewSheetModule = require(script.Parent.ChatTextAttachmentPreviewSheet)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatPreviewImagesModule = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local AttachmentTelemetryModule = require(BuildExperience.Telemetry.attachmentTelemetry)
local GetAttachmentEventParametersModule = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local _ = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local ChatSessionTelemetryGranularityContextModule = if FFlagBuildChatAttachmentTelemetryModule then require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext) else nil
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local GetChatImageContentModule = require(BuildExperience.Chat.getChatImageContent)
local ReleaseFocusedTextBoxModule = require(BuildExperience.utils.releaseFocusedTextBox)

local function createTextPreview(SheetId, Title, Text)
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

local function createImagePreview(Image, AspectRatio)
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

local function createOpenPreview(p1, p2, p3)
	-- upvalues: ReleaseFocusedTextBoxModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy)
	return if p1 == nil then nil else function()
		-- upvalues: ReleaseFocusedTextBoxModule (upval), p2 (copy), p1 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), p3 (copy)
		ReleaseFocusedTextBoxModule()
		p2(p1)
		
		if FFlagBuildChatAttachmentTelemetryModule and p3 ~= nil then
			p3()
		end
	end
end

local function logsPreviewOpen(p1, p2, p3)
	-- upvalues: AttachmentTelemetryModule (copy)
	return if p1 == nil then nil else function()
		-- upvalues: AttachmentTelemetryModule (upval), p2 (copy), p3 (copy), p1 (copy)
		AttachmentTelemetryModule.get().logPreviewOpen(if p2 == nil then {} else p2(), p3(), p1)
	end
end

return function(p1, p2)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), ChatSessionTelemetryGranularityContextModule (copy), PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy), ChatTextAttachmentPreviewSheetModule (copy), FFlagBuildChatPreviewImagesModule (copy), GetAttachmentEventParametersModule (copy), AttachmentTelemetryModule (copy), ReleaseFocusedTextBoxModule (copy), GetChatImageContentModule (copy), ChatImageAttachmentPreviewSheetModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseLocalizationResult = UseLocalizationFunction({
		pastedTextTitle = LocalizationStringsModule.CHAT_PASTED_TEXT_TITLE
	})
	local UseContextResult = if FFlagBuildChatAttachmentTelemetryModule then ReactModule.useContext(ChatSessionTelemetryGranularityContextModule) else nil
	
	return {
		getOpenPreview = function(p3)
			-- upvalues: PastedTextAttachmentModule (upval), PickedTextFileAttachmentModule (upval), UseLocalizationResult (copy), ReactModule (upval), ChatTextAttachmentPreviewSheetModule (upval), FFlagBuildChatPreviewImagesModule (upval), UseStateResult2 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), p2 (copy), UseContextResult (copy), GetAttachmentEventParametersModule (upval), AttachmentTelemetryModule (upval), ReleaseFocusedTextBoxModule (upval)
			local PastedText = PastedTextAttachmentModule.getPastedText(p3)
			local FileName = PickedTextFileAttachmentModule.getFileName(p3)
			local Data = nil
			
			if PastedText == nil then
				if FileName == nil or p3.type ~= "resource" then
					Data = nil
				else
					local Text = p3.resource.text
					Data = {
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
				Data = {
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
			if not FFlagBuildChatPreviewImagesModule then
				return if Data == nil then nil else function()
					-- upvalues: ReleaseFocusedTextBoxModule (upval), UseStateResult2 (upval), Data (copy)
					ReleaseFocusedTextBoxModule()
					UseStateResult2(Data)
				end
			end
			local v1 = nil
			if FFlagBuildChatAttachmentTelemetryModule then
				local function v30()
					-- upvalues: GetAttachmentEventParametersModule (upval), p3 (copy)
					return GetAttachmentEventParametersModule.forResource(p3)
				end
				
				v1 = if p2 == nil then nil else function()
					-- upvalues: AttachmentTelemetryModule (upval), UseContextResult (copy), v30 (copy), p2 (copy)
					AttachmentTelemetryModule.get().logPreviewOpen(if UseContextResult == nil then {} else UseContextResult(), v30(), p2)
				end
			else
				v1 = nil
			end
			return if Data == nil then nil else function()
				-- upvalues: ReleaseFocusedTextBoxModule (upval), UseStateResult2 (copy), Data (copy), FFlagBuildChatAttachmentTelemetryModule (upval), v1 (copy)
				ReleaseFocusedTextBoxModule()
				UseStateResult2(Data)
				
				if FFlagBuildChatAttachmentTelemetryModule and v1 ~= nil then
					v1()
				end
			end
		end,
		getOpenImagePreview = if FFlagBuildChatPreviewImagesModule then function(p3)
			-- upvalues: GetChatImageContentModule (upval), ReactModule (upval), ChatImageAttachmentPreviewSheetModule (upval), UseStateResult2 (copy), FFlagBuildChatAttachmentTelemetryModule (upval), p2 (copy), UseContextResult (copy), GetAttachmentEventParametersModule (upval), AttachmentTelemetryModule (upval), ReleaseFocusedTextBoxModule (upval)
			local ChatImageContentModule = GetChatImageContentModule(p3)
			local Data = nil
			
			if ChatImageContentModule == nil then
				Data = nil
			else
				local AspectRatio = p3.aspectRatio
				Data = {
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
			local Callback = nil
			if FFlagBuildChatAttachmentTelemetryModule then
				local function v35()
					-- upvalues: GetAttachmentEventParametersModule (upval), p3 (copy)
					return GetAttachmentEventParametersModule.forImage(p3)
				end
				
				Callback = if p2 == nil then nil else function()
					-- upvalues: AttachmentTelemetryModule (upval), UseContextResult (copy), v35 (copy), p2 (copy)
					AttachmentTelemetryModule.get().logPreviewOpen(if UseContextResult == nil then {} else UseContextResult(), v35(), p2)
				end
			else
				Callback = nil
			end
			return if Data == nil then nil else function()
				-- upvalues: ReleaseFocusedTextBoxModule (upval), UseStateResult2 (copy), Data (copy), FFlagBuildChatAttachmentTelemetryModule (upval), Callback (copy)
				ReleaseFocusedTextBoxModule()
				UseStateResult2(Data)
				
				if FFlagBuildChatAttachmentTelemetryModule and Callback ~= nil then
					Callback()
				end
			end
		end else nil,
		sheet = if UseStateResult == nil then nil else UseStateResult.renderSheet(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(nil)
		end, `{p1}.{UseStateResult.sheetId}`)
	}
end