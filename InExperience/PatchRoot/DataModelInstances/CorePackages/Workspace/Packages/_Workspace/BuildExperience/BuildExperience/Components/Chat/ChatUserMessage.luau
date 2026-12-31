local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatCompactMessageAttachmentsModule = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local UserMessageBubble = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.UserMessageBubble else nil
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local EscapeRichTextModule = require(BuildExperience.utils.escapeRichText)
local ChatImagePreviewListModule = require(script.Parent.ChatImagePreviewList)
local ChatMessageAttachmentListModule = require(script.Parent.ChatMessageAttachmentList)
local ChatResourceAttachmentListModule = require(script.Parent.ChatResourceAttachmentList)
local UseTriggerFeedbackFunction = require(Parent.InteractionFeedback).useTriggerFeedback
local Menu = FoundationModule.Menu
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local UseTokensFunction = FoundationModule.Hooks.useTokens
local config = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function _(p1)
	-- upvalues: ReactModule (copy), EscapeRichTextModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: EscapeRichTextModule (upval), p1 (copy)
		return EscapeRichTextModule(p1)
	end, { p1 })
end

local function UserMessageBubble1(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), EscapeRichTextModule (copy), Text (copy), config (copy)
	local MessageText = Frame.messageText
	
	return ReactModule.createElement(Text, {
		RichText = true,
		tag = "auto-xy padding-medium text-body-medium text-wrap text-align-x-left bg-shift-200 content-emphasis",
		LayoutOrder = Frame.LayoutOrder,
		cornerRadius = UDim.new(0, UseTokensFunction().Size.Size_500),
		onSecondaryActivated = Frame.onSecondaryActivated,
		stateLayer = if Frame.onSecondaryActivated == nil then nil else config,
		Text = ReactModule.useMemo(function()
			-- upvalues: EscapeRichTextModule (upval), MessageText (copy)
			return EscapeRichTextModule(MessageText)
		end, { MessageText }),
		testId = Frame.testId
	})
end

local function CopyableUserMessageBubble(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), UseTriggerFeedbackFunction (copy), IconName (copy), Menu (copy), PopoverAlign (copy), Default (copy), PopoverSide (copy), InputSize (copy), UserMessageBubble1 (copy)
	local UseLocalizationResult = UseLocalizationFunction({ copyText = LocalizationStringsModule.CHAT_COPY_TEXT })
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseTriggerFeedbackResult = UseTriggerFeedbackFunction()
	
	return ReactModule.createElement(Menu, {
		LayoutOrder = Frame.LayoutOrder,
		align = PopoverAlign.End,
		isOpen = UseStateResult,
		items = {
			{
				id = "copy-text",
				icon = IconName.TwoStackedSquares,
				text = UseLocalizationResult.copyText
			}
		},
		onActivated = function(p1)
			-- upvalues: Default (upval), Frame (copy), UseStateResult2 (copy)
			if p1 == "copy-text" then
				Default:setClipboardText({ context = "Build-UserMessage", text = Frame.messageText })
			end
			UseStateResult2(false)
		end,
		onPressedOutside = function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end,
		side = PopoverSide.Bottom,
		size = InputSize.Medium
	}, {
		Bubble = ReactModule.createElement(UserMessageBubble1, {
			LayoutOrder = 1,
			testId = "ChatUserMessage.Bubble",
			messageText = Frame.messageText,
			onSecondaryActivated = function()
				-- upvalues: UseTriggerFeedbackResult (copy), UseStateResult2 (copy)
				UseTriggerFeedbackResult("Default", "SecondaryActivated")
				UseStateResult2(true)
			end
		})
	})
end

local function BuildUIChatUserMessage(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseTriggerFeedbackFunction (copy), ReactModule (copy), Default (copy), FFlagBuildChatCompactMessageAttachmentsModule (copy), ChatMessageAttachmentListModule (copy), ChatResourceAttachmentListModule (copy), ChatImagePreviewListModule (copy), UserMessageBubble (copy)
	local UseLocalizationResult = UseLocalizationFunction({ copyText = LocalizationStringsModule.CHAT_COPY_TEXT })
	local UseTriggerFeedbackResult = UseTriggerFeedbackFunction()
	local ResourceAttachments = Frame.message.resourceAttachments or {}
	local v1: boolean = Frame.message.images ~= nil and #Frame.message.images > 0
	local v2 = #ResourceAttachments > 0
	
	return ReactModule.createElement(UserMessageBubble, {
		bubbleTestId = "ChatUserMessage.Bubble",
		message = Frame.message,
		LayoutOrder = Frame.LayoutOrder,
		copyLabel = UseLocalizationResult.copyText,
		onCopyText = ReactModule.useCallback(function(Text)
			-- upvalues: Default (upval)
			Default:setClipboardText({ context = "Build-UserMessage", text = Text })
		end, {}),
		onSecondaryActivated = ReactModule.useCallback(function()
			-- upvalues: UseTriggerFeedbackResult (copy)
			UseTriggerFeedbackResult("Default", "SecondaryActivated")
		end, { UseTriggerFeedbackResult }),
		renderAttachments = ReactModule.useCallback(function()
			-- upvalues: FFlagBuildChatCompactMessageAttachmentsModule (upval), v1 (copy), v2 (copy), ReactModule (upval), ChatMessageAttachmentListModule (upval), Frame (copy), ResourceAttachments (copy), ChatResourceAttachmentListModule (upval), ChatImagePreviewListModule (upval)
			return if FFlagBuildChatCompactMessageAttachmentsModule then if v1 or v2 then ReactModule.createElement(ChatMessageAttachmentListModule, {
				LayoutOrder = 1,
				testId = "ChatUserMessage.Attachments",
				images = Frame.message.images or {},
				resourceAttachments = ResourceAttachments
			}) else nil elseif v1 or v2 then ReactModule.createElement(ReactModule.Fragment, nil, {
				ResourceAttachments = if v2 then ReactModule.createElement(ChatResourceAttachmentListModule, {
					alignRight = true,
					LayoutOrder = 1,
					testId = "ChatUserMessage.ResourceAttachments",
					attachments = ResourceAttachments
				}) else nil,
				Images = if v1 then ReactModule.createElement(ChatImagePreviewListModule, {
					alignRight = true,
					testId = "ChatUserMessage.Images",
					LayoutOrder = if v2 then 2 else 1,
					images = Frame.message.images
				}) else nil
			}) else nil
		end, { v1, v2, Frame.message.images, ResourceAttachments }),
		gapTag = if FFlagBuildChatCompactMessageAttachmentsModule then "col align-x-right gap-small auto-y" else "col align-x-right gap-xsmall auto-y"
	})
end

return ReactModule.memo(function(Frame)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), ReactModule (copy), BuildUIChatUserMessage (copy), View (copy), FFlagBuildChatCompactMessageAttachmentsModule (copy), ChatMessageAttachmentListModule (copy), ChatResourceAttachmentListModule (copy), ChatImagePreviewListModule (copy), CopyableUserMessageBubble (copy)
	if FFlagBuildExperienceUseBuildUIModule then
		return ReactModule.createElement(BuildUIChatUserMessage, Frame)
	else
		local Text = Frame.message.text
		local ResourceAttachments = Frame.message.resourceAttachments or {}
		local v1: boolean = Frame.message.images ~= nil and #Frame.message.images > 0
		local v2 = #ResourceAttachments > 0
		
		return ReactModule.createElement(View, {
			tag = "row gap-small size-full-0 auto-y",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Spacer = ReactModule.createElement(View, { LayoutOrder = 1, tag = "fill" }),
			Message = ReactModule.createElement(View, {
				LayoutOrder = 2,
				Size = UDim2.new(0.78, 0, 0, 0),
				tag = if FFlagBuildChatCompactMessageAttachmentsModule then "col align-x-right gap-small auto-y" else "col align-x-right gap-xsmall auto-y"
			}, {
				Attachments = if FFlagBuildChatCompactMessageAttachmentsModule and (v1 or v2) then ReactModule.createElement(ChatMessageAttachmentListModule, {
					LayoutOrder = 1,
					testId = "ChatUserMessage.Attachments",
					images = Frame.message.images or {},
					resourceAttachments = ResourceAttachments
				}) else nil,
				ResourceAttachments = if FFlagBuildChatCompactMessageAttachmentsModule or not v2 then nil else ReactModule.createElement(ChatResourceAttachmentListModule, {
					alignRight = true,
					LayoutOrder = 1,
					testId = "ChatUserMessage.ResourceAttachments",
					attachments = ResourceAttachments
				}),
				Images = if FFlagBuildChatCompactMessageAttachmentsModule or not v1 then nil else ReactModule.createElement(ChatImagePreviewListModule, {
					alignRight = true,
					testId = "ChatUserMessage.Images",
					LayoutOrder = if v2 then 2 else 1,
					images = Frame.message.images
				}),
				Bubble = if Text == "" then nil else ReactModule.createElement(CopyableUserMessageBubble, {
					LayoutOrder = if FFlagBuildChatCompactMessageAttachmentsModule then 2 elseif v2 and v1 then 3 else 2,
					messageText = Text
				})
			})
		})
	end
end)