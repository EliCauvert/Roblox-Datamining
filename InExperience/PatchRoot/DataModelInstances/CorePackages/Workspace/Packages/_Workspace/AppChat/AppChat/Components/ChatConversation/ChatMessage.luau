-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")

if require(AppChat.Flags.FFlagAppChatRefactorChatMessage) then
	local Parent = AppChat.Parent
	local CryoModule = require(Parent.Cryo)
	local _ = require(Parent.MomentsTypes)
	local ReactModule = require(Parent.React)
	local GetTextSizeFunction = require(Parent.Style).GetTextSize
	local EnumMessageTypesModule = require(AppChat.Components.ChatConversation.EnumMessageTypes)
	local ChatMessageContainerModule = require(script.Parent.ChatMessageContainer)
	local LoggerModule = require(script.Parent.Logger)
	local PruneConsecutiveNewLinesFunction = require(AppChat.SocialLibraries).Utils.pruneConsecutiveNewLines
	local GetModeratedMaskTextModule = require(AppChat.Utils.getModeratedMaskText)
	local FFlagAppChatEnableAutotranslationModule = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
	local FFlagAppChatSkipUnsupportedReplyQuoteModule = require(AppChat.Flags.FFlagAppChatSkipUnsupportedReplyQuote)
	local MessageModelModule = require(AppChat.Models.MessageModel)
	local FoundationModule = require(Parent.Foundation)
	local View = FoundationModule.View
	local Image = FoundationModule.Image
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
	
	local function getMessageComponent(RepliesTo) --[[ Line: 56 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: MessageModelModule (copy), HiddenInfo (copy), Map (copy)
		return if RepliesTo and RepliesTo.visibility == MessageModelModule.VisibilityTypes.Hidden then HiddenInfo else Map[RepliesTo.messageType]
	end
	
	local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
	local Data = {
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
		visibility = nil,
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
	
	return function(p1)
		-- upvalues: CryoModule (copy), Data (copy), GetModeratedMaskTextModule (copy), TextBubbleXPadding (copy), BubblePadding (copy), TextBubbleXWideAdditionalPadding (copy), UseTokensFunction (copy), FFlagAppChatEnableAutotranslationModule (copy), ReactModule (copy), GetTextSizeFunction (copy), MessageModelModule (copy), HiddenInfo (copy), Map (copy), PruneConsecutiveNewLinesFunction (copy), FFlagAppChatSkipUnsupportedReplyQuoteModule (copy), LoggerModule (copy), View (copy), ChatMessageContainerModule (copy), Image (copy), getMessageComponent (copy)
		local UnionResult = CryoModule.Dictionary.union(Data, p1)
		
		local function getModeratedText(p2)
			-- upvalues: GetModeratedMaskTextModule (upval), UnionResult (copy)
			return GetModeratedMaskTextModule(UnionResult.messageId or p2)
		end
		
		local function messageMaxWidth(WideMode, ParentWidth) --[[ Line: 179 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: TextBubbleXPadding (upval), BubblePadding (upval), TextBubbleXWideAdditionalPadding (upval)
			local ScaledTextBubbleXPadding = (TextBubbleXPadding + BubblePadding) * 2
			
			if WideMode then
				ScaledTextBubbleXPadding += TextBubbleXWideAdditionalPadding
			end
			return ParentWidth - ScaledTextBubbleXPadding
		end
		
		local UseTokensResult = UseTokensFunction()
		local UseResult = nil
		UseResult = if FFlagAppChatEnableAutotranslationModule then ReactModule.useCallback(function(X, p2, p3, p4, p5): number
			-- upvalues: GetTextSizeFunction (upval), UseTokensResult (copy), BubblePadding (upval)
			return if p5 then math.max(GetTextSizeFunction(p2, UseTokensResult.Typography.BodySmall.FontSize, p4, Vector2.new(X, 10000)).X, GetTextSizeFunction(p5, p3, p4, Vector2.new(X, 10000)).X) + BubblePadding * 2 else GetTextSizeFunction(p2, p3, p4, Vector2.new(X, 10000)).X + BubblePadding * 2
		end) else ReactModule.useCallback(function(X, p2, p3, p4, _): number
			-- upvalues: GetTextSizeFunction (upval), BubblePadding (upval)
			return GetTextSizeFunction(p2, p3, p4, Vector2.new(X, 10000)).X + BubblePadding * 2
		end)
		local MessageComponent = getMessageComponent(UnionResult)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: UnionResult (copy), TextBubbleXPadding (upval), BubblePadding (upval), TextBubbleXWideAdditionalPadding (upval), messageMaxWidth (copy)
			local ParentWidth = UnionResult.parentWidth
			return messageMaxWidth(UnionResult.wideMode, ParentWidth)
		end, {
			messageMaxWidth,
			UnionResult.wideMode,
			UnionResult.parentWidth
		})
		local PruneConsecutiveNewLinesResult = PruneConsecutiveNewLinesFunction(UnionResult.content)
		local ModeratedMaskTextModule = UnionResult.moderated and GetModeratedMaskTextModule(UnionResult.messageId or PruneConsecutiveNewLinesResult) or PruneConsecutiveNewLinesResult
		local Content = UnionResult.repliesTo and (UnionResult.repliesTo.messageType and UnionResult.repliesTo.content)
		
		if FFlagAppChatSkipUnsupportedReplyQuoteModule and Content then
			local RepliesTo = UnionResult.repliesTo
			
			if not getMessageComponent(RepliesTo) then
				Content = false
			end
		end
		local BodyLarge = UseTokensResult.Typography.BodyLarge
		local FontSize = BodyLarge.FontSize
		local FontSize1 = UseTokensResult.Typography.BodySmall.FontSize
		
		if MessageComponent then
			return ReactModule.createElement(ChatMessageContainerModule, CryoModule.Dictionary.union(UnionResult, {
				messageMaxWidth = UseMemoResult,
				messageTypePaddingOffset = MessageComponent.paddingOffset,
				messageId = UnionResult.messageId,
				isPending = UnionResult.isSending or (UnionResult.moderated or UnionResult.failed),
				visibility = UnionResult.visibility,
				renderMessage = function(p2, p3)
					-- upvalues: ReactModule (upval), Image (upval), CryoModule (upval), UnionResult (copy), Content (ref), MessageModelModule (upval), HiddenInfo (upval), Map (upval), BodyLarge (copy), BubblePadding (upval), UseMemoResult (copy), FontSize1 (copy), View (upval), MessageComponent (copy), FFlagAppChatEnableAutotranslationModule (upval), UseResult (ref), ModeratedMaskTextModule (copy), FontSize (copy), getMessageComponent (upval)
					local CreateElementFunction = ReactModule.createElement
					local UnionResult1 = CryoModule.Dictionary.union({
						tag = {
							["auto-xy gui-object-defaults col align-y-center"] = true,
							["align-x-left"] = UnionResult.isIncoming,
							["align-x-right"] = not UnionResult.isIncoming
						},
						layout = {
							FillDirection = Enum.FillDirection.Vertical,
							Padding = UDim.new(0, 10)
						}
					}, if p2 then p2 else {})
					local T = {}
					local Element = nil
					
					if Content then
						local RepliesTo = UnionResult.repliesTo
						Element = ReactModule.createElement(getMessageComponent(RepliesTo).component, {
							hasTail = false,
							isPending = false,
							isRepliedTo = true,
							LayoutOrder = 1,
							additionalProps = UnionResult.additionalProps,
							font = BodyLarge.Font,
							innerPadding = BubblePadding,
							isIncoming = UnionResult.isIncoming,
							isUnfiltered = UnionResult.isUnfiltered,
							isLastMessageInMessageGroup = UnionResult.isLastMessageInMessageGroup,
							maxWidth = UseMemoResult,
							messageDefaultNoticeText = UnionResult.messageDefaultNoticeText,
							messageModeratedNoticeText = UnionResult.messageModeratedNoticeText,
							parentWidth = UnionResult.parentWidth,
							text = UnionResult.repliesTo.content,
							textSize = FontSize1,
							wideMode = UnionResult.wideMode
						})
					else
						Element = nil
					end
					T.repliesTo = Element
					T.mainMessage = ReactModule.createElement(View, {
						tag = "row auto-xy align-y-center gap-xxsmall",
						LayoutOrder = 2,
						ref = if p3 then p3.ref else nil
					}, {
						Icons = if p3 then p3.Icons else nil,
						[MessageComponent.name] = ReactModule.createElement(MessageComponent.component, {
							additionalProps = UnionResult.additionalProps,
							font = BodyLarge.Font,
							hasTail = UnionResult.isNewSender == true,
							innerPadding = BubblePadding,
							isIncoming = UnionResult.isIncoming,
							isPending = UnionResult.isSending or (UnionResult.moderated or UnionResult.failed),
							isUnfiltered = UnionResult.isUnfiltered,
							isLastMessageInMessageGroup = UnionResult.isLastMessageInMessageGroup,
							isLastIncomingChatMessage = UnionResult.isLastIncomingChatMessage,
							isPressed = if p3 then p3.isPressed else nil,
							bubbleRef = if p3 then p3.bubbleRef else nil,
							maxWidth = if FFlagAppChatEnableAutotranslationModule then UseResult(UseMemoResult, ModeratedMaskTextModule, FontSize, BodyLarge.Font, UnionResult.translatedText) else UseResult(UseMemoResult, ModeratedMaskTextModule, FontSize, BodyLarge.Font),
							messageDefaultNoticeText = UnionResult.messageDefaultNoticeText,
							messageModeratedNoticeText = UnionResult.messageModeratedNoticeText,
							parentWidth = UnionResult.parentWidth,
							text = ModeratedMaskTextModule,
							textSize = FontSize,
							wideMode = UnionResult.wideMode,
							LayoutOrder = if UnionResult.isIncoming then 1 else 2,
							translatedText = if FFlagAppChatEnableAutotranslationModule then UnionResult.translatedText else nil
						})
					})
					
					return CreateElementFunction(Image, UnionResult1, T)
				end
			}))
		else
			LoggerModule:warning("ChatMessage doesn't support messageType: {}", UnionResult.messageType)
			
			return ReactModule.createElement(View, {})
		end
	end
else
	return require(script.Parent.ChatMessageDeprecated)
end