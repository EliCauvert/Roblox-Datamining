-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatCompactMessageAttachmentsModule = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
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
local Data = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function useEscapedRichText(p1)
	-- upvalues: ReactModule (copy), EscapeRichTextModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: EscapeRichTextModule (upval), p1 (copy)
		return EscapeRichTextModule(p1)
	end, { p1 })
end

local function UserMessageBubble(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), EscapeRichTextModule (copy), Text (copy), Data (copy)
	local UseTokensResult = UseTokensFunction()
	local MessageText = Frame.messageText
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: EscapeRichTextModule (upval), MessageText (copy)
		return EscapeRichTextModule(MessageText)
	end, { MessageText })
	
	return ReactModule.createElement(Text, {
		RichText = true,
		tag = "auto-xy padding-medium text-body-medium text-wrap text-align-x-left bg-shift-200 content-emphasis",
		LayoutOrder = Frame.LayoutOrder,
		cornerRadius = UDim.new(0, UseTokensResult.Size.Size_500),
		onSecondaryActivated = Frame.onSecondaryActivated,
		stateLayer = if Frame.onSecondaryActivated == nil then nil else Data,
		Text = UseMemoResult,
		testId = Frame.testId
	})
end

local function CopyableUserMessageBubble(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), UseTriggerFeedbackFunction (copy), IconName (copy), Menu (copy), PopoverAlign (copy), Default (copy), PopoverSide (copy), InputSize (copy), UserMessageBubble (copy)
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
		Bubble = ReactModule.createElement(UserMessageBubble, {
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

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), View (copy), FFlagBuildChatCompactMessageAttachmentsModule (copy), ChatMessageAttachmentListModule (copy), ChatResourceAttachmentListModule (copy), ChatImagePreviewListModule (copy), CopyableUserMessageBubble (copy)
	local Text = Frame.message.text
	local ResourceAttachments = Frame.message.resourceAttachments or {}
	local Enabled: boolean = Frame.message.images ~= nil and #Frame.message.images > 0
	local Enabled1 = #ResourceAttachments > 0
	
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
			Attachments = if FFlagBuildChatCompactMessageAttachmentsModule and (Enabled or Enabled1) then ReactModule.createElement(ChatMessageAttachmentListModule, {
				LayoutOrder = 1,
				testId = "ChatUserMessage.Attachments",
				images = Frame.message.images or {},
				resourceAttachments = ResourceAttachments
			}) else nil,
			ResourceAttachments = if FFlagBuildChatCompactMessageAttachmentsModule or not Enabled1 then nil else ReactModule.createElement(ChatResourceAttachmentListModule, {
				alignRight = true,
				LayoutOrder = 1,
				testId = "ChatUserMessage.ResourceAttachments",
				attachments = ResourceAttachments
			}),
			Images = if FFlagBuildChatCompactMessageAttachmentsModule or not Enabled then nil else ReactModule.createElement(ChatImagePreviewListModule, {
				alignRight = true,
				testId = "ChatUserMessage.Images",
				LayoutOrder = if Enabled1 then 2 else 1,
				images = Frame.message.images
			}),
			Bubble = if Text == "" then nil else ReactModule.createElement(CopyableUserMessageBubble, {
				LayoutOrder = if FFlagBuildChatCompactMessageAttachmentsModule then 2 elseif Enabled1 and Enabled then 3 else 2,
				messageText = Text
			})
		})
	})
end)