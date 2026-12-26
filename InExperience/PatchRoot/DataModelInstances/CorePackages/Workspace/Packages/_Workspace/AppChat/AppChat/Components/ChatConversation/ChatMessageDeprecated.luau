-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local RoactModule = require(Parent.Roact)
local MemoizeFunction = require(Parent.AppCommonLib).memoize
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local WithStyleFunction = require(Parent.UIBlox).Style.withStyle
local EnumMessageTypesModule = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local ChatMessageContainerModule = require(script.Parent.ChatMessageContainer)
local LoggerModule = require(script.Parent.Logger)
local PruneConsecutiveNewLinesFunction = require(AppChat.SocialLibraries).Utils.pruneConsecutiveNewLines
local GetModeratedMaskTextModule = require(AppChat.Utils.getModeratedMaskText)
local FFlagAppChatEnableAutotranslationModule = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local FFlagAppChatConsoleFocusFixesModule = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatSkipUnsupportedReplyQuoteModule = require(AppChat.Flags.FFlagAppChatSkipUnsupportedReplyQuote)
local MessageModelModule = require(AppChat.Models.MessageModel)
local ChatMessageContainerConstantsModule = require(script.Parent.ChatMessageContainerConstants)
local BubblePadding = ChatMessageContainerConstantsModule.BUBBLE_PADDING
local TextBubbleXPadding = ChatMessageContainerConstantsModule.TEXT_BUBBLE_X_PADDING
local TextBubbleXWideAdditionalPadding = ChatMessageContainerConstantsModule.TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
local Map = {
	[EnumMessageTypesModule.PlainText] = {
		name = "PlainText",
		paddingOffset = 0,
		component = require(script.Parent.PlainText)
	},
	[EnumMessageTypesModule.Link] = {
		name = "AssetCard",
		paddingOffset = 0,
		component = require(script.Parent.AssetCard)
	}
}
local HiddenInfo = {
	name = "Hidden",
	paddingOffset = 0,
	component = require(script.Parent.HiddenMessage)
}

local function getMessageComponent(RepliesTo) --[[ Line: 51 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: MessageModelModule (copy), HiddenInfo (copy), Map (copy)
	return if RepliesTo and RepliesTo.visibility == MessageModelModule.VisibilityTypes.Hidden then HiddenInfo else Map[RepliesTo.messageType]
end

local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local ChatMessage = RoactModule.PureComponent:extend("ChatMessage")
ChatMessage.defaultProps = {
	additionalProps = {
		shareLink = nil,
		placeId = nil,
		universeId = nil,
		senderUserId = nil,
		onDetailsOpened = function() end,
		openGameDetailsPage = function() end
	},
	conversationId = nil,
	BackgroundColor3 = nil,
	content = "",
	debugElement = nil,
	displayName = nil,
	failed = false,
	filteredForReceivers = false,
	isIncoming = false,
	isNewSender = false,
	isSending = false,
	isUnfiltered = false,
	isLastMessageInMessageGroup = false,
	isLastIncomingChatMessage = false,
	messageType = nil,
	moderated = false,
	parentWidth = 0,
	senderUserId = nil,
	sent = nil,
	showDateTime = false,
	thumbnail = nil,
	Transparency = nil,
	wideMode = false,
	viewProfileOnAvatarPressed = true,
	closeKeyboard = function() end,
	inputBoxRef = nil,
	repliesTo = nil,
	translatedText = nil,
	autotranslationOriginalTextFontSize = 16,
	messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message.",
	messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent.",
	messageHiddenNoticeText = "PLACEHOLDER This message is not available",
	unknownUserText = "PLACEHOLDER unknown user"
}

function ChatMessage.init(p1)
	-- upvalues: GetModeratedMaskTextModule (copy), TextBubbleXPadding (copy), BubblePadding (copy), TextBubbleXWideAdditionalPadding (copy), FFlagAppChatEnableAutotranslationModule (copy), MemoizeFunction (copy), GetTextSizeFunction (copy)
	function p1.getModeratedText(p2)
		-- upvalues: GetModeratedMaskTextModule (upval), p1 (copy)
		return GetModeratedMaskTextModule(p1.props.messageId or p2)
	end
	
	function p1.messageMaxWidth(WideMode, ParentWidth)
		-- upvalues: TextBubbleXPadding (upval), BubblePadding (upval), TextBubbleXWideAdditionalPadding (upval)
		local ScaledTextBubbleXPadding = (TextBubbleXPadding + BubblePadding) * 2
		
		if WideMode then
			ScaledTextBubbleXPadding += TextBubbleXWideAdditionalPadding
		end
		return ParentWidth - ScaledTextBubbleXPadding
	end
	
	if FFlagAppChatEnableAutotranslationModule then
		p1.getBubbleMaxWidth = MemoizeFunction(function(X, p2, p3, p4, p5): number
			-- upvalues: GetTextSizeFunction (upval), p1 (copy), BubblePadding (upval)
			return if p5 then math.max(GetTextSizeFunction(p2, p1.props.autotranslationOriginalTextFontSize, p4, Vector2.new(X, 10000)).X, GetTextSizeFunction(p5, p3, p4, Vector2.new(X, 10000)).X) + BubblePadding * 2 else GetTextSizeFunction(p2, p3, p4, Vector2.new(X, 10000)).X + BubblePadding * 2
		end)
	else
		p1.getBubbleMaxWidth = MemoizeFunction(function(X, p2, p3, p4): number
			-- upvalues: GetTextSizeFunction (upval), BubblePadding (upval)
			return GetTextSizeFunction(p2, p3, p4, Vector2.new(X, 10000)).X + BubblePadding * 2
		end)
	end
end

function ChatMessage.render(p1)
	-- upvalues: MessageModelModule (copy), HiddenInfo (copy), Map (copy), LoggerModule (copy), PruneConsecutiveNewLinesFunction (copy), FFlagAppChatSkipUnsupportedReplyQuoteModule (copy), WithStyleFunction (copy), RoactModule (copy), ChatMessageContainerModule (copy), CryoModule (copy), ReactModule (copy), FFlagAppChatConsoleFocusFixesModule (copy), BubblePadding (copy), FFlagAppChatEnableAutotranslationModule (copy), getMessageComponent (copy)
	local Props = p1.props
	local MessageComponent = getMessageComponent(Props)
	local MessageMaxWidthResult = p1.messageMaxWidth(p1.props.wideMode, p1.props.parentWidth)
	
	if not MessageComponent then
		LoggerModule:warning("ChatMessage doesn't support messageType: {}", p1.props.messageType)
		
		return nil
	end
	local PruneConsecutiveNewLinesResult = PruneConsecutiveNewLinesFunction(p1.props.content)
	local ModeratedText = p1.props.moderated and p1.getModeratedText(PruneConsecutiveNewLinesResult) or PruneConsecutiveNewLinesResult
	local Content = p1.props.repliesTo and (p1.props.repliesTo.messageType and p1.props.repliesTo.content)
	
	if FFlagAppChatSkipUnsupportedReplyQuoteModule and Content then
		local RepliesTo = p1.props.repliesTo
		
		if not getMessageComponent(RepliesTo) then
			Content = false
		end
	end
	return WithStyleFunction(function(p2)
		-- upvalues: RoactModule (upval), ChatMessageContainerModule (upval), CryoModule (upval), p1 (copy), MessageMaxWidthResult (copy), MessageComponent (copy), ReactModule (upval), FFlagAppChatConsoleFocusFixesModule (upval), Content (ref), MessageModelModule (upval), HiddenInfo (upval), Map (upval), BubblePadding (upval), FFlagAppChatEnableAutotranslationModule (upval), ModeratedText (copy), getMessageComponent (upval)
		local ScaledBaseSize = p2.Font.BaseSize * p2.Font.Body.RelativeSize
		local ScaledBaseSize1 = p2.Font.BaseSize * p2.Font.BodySmall.RelativeSize
		
		return RoactModule.createElement(ChatMessageContainerModule, CryoModule.Dictionary.join(p1.props, {
			messageMaxWidth = MessageMaxWidthResult,
			messageTypePaddingOffset = MessageComponent.paddingOffset,
			messageId = p1.props.messageId,
			isPending = p1.props.isSending or (p1.props.moderated or p1.props.failed),
			visibility = p1.props.visibility,
			renderMessage = function(p3, p4)
				-- upvalues: ReactModule (upval), CryoModule (upval), FFlagAppChatConsoleFocusFixesModule (upval), p1 (upval), Content (upval), RoactModule (upval), MessageModelModule (upval), HiddenInfo (upval), Map (upval), p2 (copy), BubblePadding (upval), MessageMaxWidthResult (upval), ScaledBaseSize1 (copy), MessageComponent (upval), FFlagAppChatEnableAutotranslationModule (upval), ModeratedText (upval), ScaledBaseSize (copy), getMessageComponent (upval)
				local CreateElementFunction = ReactModule.createElement
				local Str = "ImageButton"
				local JoinResult = CryoModule.Dictionary.join({
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.XY,
					Selectable = not FFlagAppChatConsoleFocusFixesModule and nil
				}, if p3 then p3 else {})
				local Data = {
					UIListLayout = ReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						HorizontalAlignment = if p1.props.isIncoming then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Right,
						Padding = UDim.new(0, 10)
					})
				}
				local Element = nil
				
				if Content then
					local RepliesTo = p1.props.repliesTo
					Element = RoactModule.createElement(getMessageComponent(RepliesTo).component, {
						additionalProps = p1.props.additionalProps,
						font = p2.Tokens.Typography.BodyLarge.Font,
						hasTail = false,
						innerPadding = BubblePadding,
						isIncoming = p1.props.isIncoming,
						isPending = false,
						isUnfiltered = p1.props.isUnfiltered,
						isRepliedTo = true,
						isLastMessageInMessageGroup = p1.props.isLastMessageInMessageGroup,
						maxWidth = MessageMaxWidthResult,
						messageDefaultNoticeText = p1.props.messageDefaultNoticeText,
						messageModeratedNoticeText = p1.props.messageModeratedNoticeText,
						parentWidth = p1.props.parentWidth,
						text = p1.props.repliesTo.content,
						textSize = ScaledBaseSize1,
						wideMode = p1.props.wideMode,
						[RoactModule.Change.AbsoluteSize] = p1.messageSizeChanged,
						LayoutOrder = 1
					})
				else
					Element = nil
				end
				Data.repliesTo = Element
				Data.mainMessage = ReactModule.createElement("Frame", {
					AutomaticSize = Enum.AutomaticSize.XY,
					BackgroundTransparency = 1,
					[ReactModule.Change.AbsoluteSize] = p1.messageSizeChanged,
					LayoutOrder = 2,
					ref = if p4 then p4.ref else nil
				}, {
					UIListLayout = ReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Left,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, p2.Tokens.Size.Size_100)
					}),
					Icons = if p4 then p4.Icons else nil,
					[MessageComponent.name] = RoactModule.createElement(MessageComponent.component, {
						additionalProps = p1.props.additionalProps,
						font = p2.Tokens.Typography.BodyLarge.Font,
						hasTail = p1.props.isNewSender,
						innerPadding = BubblePadding,
						isIncoming = p1.props.isIncoming,
						isPending = p1.props.isSending or (p1.props.moderated or p1.props.failed),
						isUnfiltered = p1.props.isUnfiltered,
						isLastMessageInMessageGroup = p1.props.isLastMessageInMessageGroup,
						isLastIncomingChatMessage = p1.props.isLastIncomingChatMessage,
						isPressed = if p4 then p4.isPressed else nil,
						bubbleRef = if p4 then p4.bubbleRef else nil,
						maxWidth = if FFlagAppChatEnableAutotranslationModule then p1.getBubbleMaxWidth(MessageMaxWidthResult, ModeratedText, ScaledBaseSize, p2.Tokens.Typography.BodyLarge.Font, p1.props.translatedText) else p1.getBubbleMaxWidth(MessageMaxWidthResult, ModeratedText, ScaledBaseSize, p2.Tokens.Typography.BodyLarge.Font),
						messageDefaultNoticeText = p1.props.messageDefaultNoticeText,
						messageModeratedNoticeText = p1.props.messageModeratedNoticeText,
						parentWidth = p1.props.parentWidth,
						text = ModeratedText,
						textSize = ScaledBaseSize,
						wideMode = p1.props.wideMode,
						[RoactModule.Change.AbsoluteSize] = p1.messageSizeChanged,
						LayoutOrder = if p1.props.isIncoming then 1 else 2,
						translatedText = if FFlagAppChatEnableAutotranslationModule then p1.props.translatedText else nil
					})
				})
				
				return CreateElementFunction(Str, JoinResult, Data)
			end
		}))
	end)
end

return if FFlagAppChatEnableAutotranslationModule then function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), ChatMessage (copy), CryoModule (copy)
	return ReactModule.createElement(ChatMessage, CryoModule.Dictionary.union(p1, {
		autotranslationOriginalTextFontSize = UseTokensFunction().Typography.BodySmall.FontSize
	}))
end else ChatMessage