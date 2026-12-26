-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local CreateNextOrderFunction = require(Parent.ReactUtils).createNextOrder
local _ = require(script.Parent.Parent.groupMessages)
local FFlagExpChatMessageAvatarAdornmentModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageAvatarAdornment)
local MessageAvatarModule = require(script.Parent.Parent.Parent.Adornments.MessageAvatar)
local BubbleAvatarModule = require(script.Parent.BubbleAvatar)
local SizingModule = require(script.Parent.Parent.Parent.Sizing)
local BubbleStyleContextModule = require(script.Parent.BubbleStyleContext)
local BubbleUsernameModule = require(script.Parent.BubbleUsername)
local BubbleViewModule = require(script.Parent.BubbleView)
local ReplyQuoteModule = require(script.Parent.Parent.Reply.ReplyQuote)
local GetBubbleToneModule = require(script.Parent.getBubbleTone)
local UseMessageBubbleViewModelModule = require(script.Parent.useMessageBubbleViewModel)
local UseFinishMessageRenderIntervalsModule = require(script.Parent.Parent.useFinishMessageRenderIntervals)
local FinishMessageRenderIntervalsModule = require(script.Parent.Parent.FinishMessageRenderIntervals)
local MessageRenderedContextModule = require(script.Parent.Parent.MessageRenderedContext)
local FFlagExpChatMessageListScrollParityModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListFinishIntervalsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local WithMessageContentModule = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local Data = {
	plainText = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextBubble), require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel).getDetail),
	preset = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetBubble), require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetContentModel).getDetail),
	emoji = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiBubble), require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel).getDetail)
}

return function(p1)
	-- upvalues: UseMessageBubbleViewModelModule (copy), FFlagExpChatMessageListFinishIntervalsModule (copy), ReactModule (copy), MessageRenderedContextModule (copy), FFlagExpChatMessageListScrollParityModule (copy), UseFinishMessageRenderIntervalsModule (copy), FoundationModule (copy), SizingModule (copy), CreateNextOrderFunction (copy), GetBubbleToneModule (copy), Data (copy), ReplyQuoteModule (copy), BubbleUsernameModule (copy), BubbleViewModule (copy), FFlagExpChatMessageAvatarAdornmentModule (copy), MessageAvatarModule (copy), BubbleAvatarModule (copy), BubbleStyleContextModule (copy), FinishMessageRenderIntervalsModule (copy)
	local UseMessageBubbleViewModelModuleResult = UseMessageBubbleViewModelModule(p1.itemSignal)
	local UseContextResult = if FFlagExpChatMessageListFinishIntervalsModule then ReactModule.useContext(MessageRenderedContextModule) else nil
	
	if FFlagExpChatMessageListScrollParityModule and not FFlagExpChatMessageListFinishIntervalsModule then
		UseFinishMessageRenderIntervalsModule(p1.itemSignal)
	end
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseSizingResult = SizingModule.useSizing()
	local IsCompact = UseSizingResult.density == "compact"
	local NextOrder = CreateNextOrderFunction()
	local IsSending = UseMessageBubbleViewModelModuleResult.deliveryState == "sending"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetBubbleToneModule (upval), UseMessageBubbleViewModelModuleResult (copy), UseTokensResult (copy), IsSending (copy)
		local BubbleToneModule = GetBubbleToneModule(UseMessageBubbleViewModelModuleResult.isObservingUser, UseTokensResult, IsSending)
		
		return {
			backgroundStyle = BubbleToneModule.backgroundStyle,
			style = { textStyle = BubbleToneModule.textStyle }
		}
	end, {
		UseMessageBubbleViewModelModuleResult.isObservingUser,
		UseTokensResult,
		IsSending
	})
	local Elements = {}
	
	for LayoutOrder, Content in UseMessageBubbleViewModelModuleResult.contents do
		local Entry = Data[Content.kind]
		
		if Entry then
			Elements["content" .. LayoutOrder] = ReactModule.createElement(Entry, {
				getContent = Content.getContent,
				getMessageId = UseMessageBubbleViewModelModuleResult.getMessageId,
				LayoutOrder = LayoutOrder
			})
		end
	end
	local IsRight = UseMessageBubbleViewModelModuleResult.alignment == "right"
	local IsFirst = UseMessageBubbleViewModelModuleResult.groupPosition.isFirst
	local NextOrder1 = CreateNextOrderFunction()
	local T = {}
	
	if UseMessageBubbleViewModelModuleResult.replyText ~= nil then
		T.Reply = ReactModule.createElement(ReplyQuoteModule.Bubble, {
			text = UseMessageBubbleViewModelModuleResult.replyText,
			label = UseMessageBubbleViewModelModuleResult.replyLabel,
			isObservingUser = UseMessageBubbleViewModelModuleResult.isObservingUser,
			LayoutOrder = NextOrder1()
		})
	end
	if UseMessageBubbleViewModelModuleResult.showUsername then
		T.Username = ReactModule.createElement(BubbleUsernameModule, {
			testId = "bubble-username",
			getIdentity = UseMessageBubbleViewModelModuleResult.getIdentity,
			LayoutOrder = NextOrder1()
		})
	end
	T.Bubble = ReactModule.createElement(BubbleViewModule, {
		testId = "message-bubble",
		backgroundStyle = UseMemoResult.backgroundStyle,
		cornerRadii = UseMessageBubbleViewModelModuleResult.cornerRadii,
		LayoutOrder = NextOrder1()
	}, Elements)
	local T1 = {}
	
	if not UseMessageBubbleViewModelModuleResult.isObservingUser then
		if FFlagExpChatMessageAvatarAdornmentModule then
			T1.Avatar = ReactModule.createElement(MessageAvatarModule, {
				testId = "bubble-avatar",
				getIdentity = UseMessageBubbleViewModelModuleResult.getIdentity,
				visible = UseMessageBubbleViewModelModuleResult.showAvatar,
				sizeTag = UseSizingResult.avatar.tag,
				LayoutOrder = NextOrder()
			})
		else
			T1.Avatar = ReactModule.createElement(BubbleAvatarModule, {
				testId = "bubble-avatar",
				getIdentity = UseMessageBubbleViewModelModuleResult.getIdentity,
				visible = UseMessageBubbleViewModelModuleResult.showAvatar,
				LayoutOrder = NextOrder()
			})
		end
	end
	T1.Stack = ReactModule.createElement(FoundationModule.View, {
		tag = {
			["col align-x-right gap-xxsmall auto-xy"] = IsRight,
			["col align-x-left gap-xxsmall auto-xy"] = not IsRight
		},
		LayoutOrder = NextOrder()
	}, T)
	
	return ReactModule.createElement(BubbleStyleContextModule.Context.Provider, { value = UseMemoResult.style }, {
		Row = ReactModule.createElement(FoundationModule.View, {
			testId = "message-bubble-row",
			tag = {
				["size-full-0 auto-y"] = true,
				["col align-x-right"] = IsRight,
				["row align-x-left align-y-bottom"] = not IsRight,
				["gap-xsmall"] = not IsRight and not IsCompact,
				["gap-xxsmall"] = not IsRight and IsCompact,
				["padding-top-small"] = IsFirst,
				["padding-top-xxsmall"] = not IsFirst
			}
		}, T1),
		Finish = if FFlagExpChatMessageListFinishIntervalsModule and (FFlagExpChatMessageListScrollParityModule or UseContextResult ~= nil) then ReactModule.createElement(FinishMessageRenderIntervalsModule, { itemSignal = p1.itemSignal }) else nil
	})
end