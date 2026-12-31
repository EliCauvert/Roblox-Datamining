local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local CreateNextOrderFunction = require(Parent.ReactUtils).createNextOrder
local _ = require(script.Parent.Parent.groupMessages)
local _ = require(script.Parent.Parent.Parent.Types)
local SizingModule = require(script.Parent.Parent.Parent.Sizing)
local MessageAvatarModule = require(script.Parent.Parent.Parent.Adornments.MessageAvatar)
local DiscussionTopLineModule = require(script.Parent.DiscussionTopLine)
local DiscussionReactionsModule = require(script.Parent.DiscussionReactions)
local ReactionActivationContextModule = require(script.Parent.Parent.ReactionActivationContext)
local ThreadActivationContextModule = require(script.Parent.Parent.ThreadActivationContext)
local UseMessageDiscussionViewModelModule = require(script.Parent.useMessageDiscussionViewModel)
local UseDiscussionThreadLabelModule = require(script.Parent.useDiscussionThreadLabel)
local UseSourceMessageIdModule = require(script.Parent.useSourceMessageId)
local UseDiscussionReactionsModule = require(script.Parent.useDiscussionReactions)
local FFlagExpChatMessageListThreadsAndReactionsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListThreadsAndReactions)
local WithMessageContentModule = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local config = {
	plainText = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextInline), require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel).getDetail),
	emoji = WithMessageContentModule(require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiInline), require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel).getDetail)
}
local Frozen = if FFlagExpChatMessageListThreadsAndReactionsModule then table.freeze({}) else nil
local Frozen1 = table.freeze({})

local function DiscussionReactionsSlot(Frame)
	-- upvalues: UseDiscussionReactionsModule (copy), ReactModule (copy), DiscussionReactionsModule (copy), Frozen (copy)
	return ReactModule.createElement(DiscussionReactionsModule, {
		reactions = UseDiscussionReactionsModule(Frame.itemSignal) or Frozen,
		options = Frame.options,
		canAdd = Frame.canAdd,
		onToggle = Frame.onToggle,
		LayoutOrder = Frame.LayoutOrder
	})
end

local function DiscussionThreadLinkSlot(Frame)
	-- upvalues: UseDiscussionThreadLabelModule (copy), ReactModule (copy), FoundationModule (copy)
	local UseDiscussionThreadLabelModuleResult = UseDiscussionThreadLabelModule(Frame.itemSignal)
	
	return if UseDiscussionThreadLabelModuleResult == nil then nil else ReactModule.createElement(FoundationModule.Button, {
		testId = "discussion-thread-link",
		text = UseDiscussionThreadLabelModuleResult,
		size = FoundationModule.Enums.InputSize.XSmall,
		variant = FoundationModule.Enums.ButtonVariant.Link,
		onActivated = function()
			-- upvalues: Frame (copy)
			Frame.onThreadActivated(Frame.sourceMessageId)
		end,
		LayoutOrder = Frame.LayoutOrder
	})
end

return function(p1)
	-- upvalues: UseMessageDiscussionViewModelModule (copy), FFlagExpChatMessageListThreadsAndReactionsModule (copy), UseSourceMessageIdModule (copy), ThreadActivationContextModule (copy), ReactionActivationContextModule (copy), ReactModule (copy), SizingModule (copy), CreateNextOrderFunction (copy), DiscussionTopLineModule (copy), config (copy), DiscussionReactionsSlot (copy), Frozen1 (copy), DiscussionThreadLinkSlot (copy), FoundationModule (copy), MessageAvatarModule (copy)
	local UseMessageDiscussionViewModelModuleResult = UseMessageDiscussionViewModelModule(p1.itemSignal)
	local UseSourceMessageIdModuleResult = if FFlagExpChatMessageListThreadsAndReactionsModule then UseSourceMessageIdModule(p1.itemSignal) else nil
	local UseOnThreadActivatedResult = if FFlagExpChatMessageListThreadsAndReactionsModule then ThreadActivationContextModule.useOnThreadActivated() else nil
	local UseOnReactionToggledResult = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactionActivationContextModule.useOnReactionToggled() else nil
	local UseReactionOptionsResult = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactionActivationContextModule.useReactionOptions() else nil
	local UseCanAddReactionsResult = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactionActivationContextModule.useCanAddReactions() else nil
	local UseResult = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactModule.useCallback(function(p2, p3)
		-- upvalues: UseSourceMessageIdModuleResult (copy), UseOnReactionToggledResult (copy)
		if UseSourceMessageIdModuleResult ~= nil and UseOnReactionToggledResult ~= nil then
			UseOnReactionToggledResult(UseSourceMessageIdModuleResult, p2, p3)
		end
	end, {
		UseSourceMessageIdModuleResult,
		UseOnReactionToggledResult
	}) else nil
	local Discussion = SizingModule.useSizing().discussion
	local NextOrder = CreateNextOrderFunction()
	local NextOrder1 = CreateNextOrderFunction()
	local Elements = {}
	
	if UseMessageDiscussionViewModelModuleResult.showIdentity then
		Elements.TopLine = ReactModule.createElement(DiscussionTopLineModule, {
			testId = "discussion-top-line",
			getIdentity = UseMessageDiscussionViewModelModuleResult.getIdentity,
			getSentAtUnixMilliseconds = UseMessageDiscussionViewModelModuleResult.getSentAtUnixMilliseconds,
			tag = Discussion.topLineTag,
			nameTag = Discussion.nameTag,
			timestampTag = Discussion.timestampTag,
			LayoutOrder = NextOrder1()
		})
	end
	for i, content in UseMessageDiscussionViewModelModuleResult.contents do
		local Entry = config[content.kind]
		
		if Entry then
			Elements["content" .. i] = ReactModule.createElement(Entry, {
				getContent = content.getContent,
				getMessageId = UseMessageDiscussionViewModelModuleResult.getMessageId,
				LayoutOrder = NextOrder1()
			})
		end
	end
	if FFlagExpChatMessageListThreadsAndReactionsModule and UseSourceMessageIdModuleResult ~= nil then
		if UseOnReactionToggledResult ~= nil and UseResult ~= nil then
			Elements[`Reactions{UseSourceMessageIdModuleResult}`] = ReactModule.createElement(DiscussionReactionsSlot, {
				itemSignal = p1.itemSignal,
				options = UseReactionOptionsResult or Frozen1,
				canAdd = UseCanAddReactionsResult,
				onToggle = UseResult,
				LayoutOrder = NextOrder1()
			})
		end
		if UseOnThreadActivatedResult ~= nil then
			Elements.ThreadLink = ReactModule.createElement(DiscussionThreadLinkSlot, {
				itemSignal = p1.itemSignal,
				sourceMessageId = UseSourceMessageIdModuleResult,
				onThreadActivated = UseOnThreadActivatedResult,
				LayoutOrder = NextOrder1()
			})
		end
	end
	return ReactModule.createElement(FoundationModule.View, {
		testId = "message-discussion-row",
		tag = if UseMessageDiscussionViewModelModuleResult.showIdentity then Discussion.headRowTag else Discussion.continuationRowTag
	}, {
		Avatar = ReactModule.createElement(MessageAvatarModule, {
			testId = "discussion-avatar",
			getIdentity = UseMessageDiscussionViewModelModuleResult.getIdentity,
			visible = UseMessageDiscussionViewModelModuleResult.showIdentity,
			sizeTag = Discussion.avatarTag,
			gutterTag = Discussion.gutterTag,
			LayoutOrder = NextOrder()
		}),
		Column = ReactModule.createElement(FoundationModule.View, { tag = Discussion.columnTag, LayoutOrder = NextOrder() }, Elements)
	})
end