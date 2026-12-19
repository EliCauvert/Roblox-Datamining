local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ResponsiveModule = require(Parent.Responsive)
local SizingModule = require(script.Parent.Parent.Sizing)
local HeaderItemModule = require(script.Parent.HeaderItem)
local MessageListClockModule = require(script.Parent.MessageListClock)
local MessageListViewModule = require(script.Parent.MessageListView)
local MessageRenderedContextModule = require(script.Parent.MessageRenderedContext)
local ObservingUserContextModule = require(script.Parent.ObservingUserContext)
local TranslationSettingContextModule = require(script.Parent.TranslationSettingContext)
local InlineAvatarsContextModule = require(script.Parent.InlineAvatarsContext)
local DisplayModule = require(script.Parent.Display)
local ReactionActivationContextModule = require(script.Parent.ReactionActivationContext)
local ThreadActivationContextModule = require(script.Parent.ThreadActivationContext)
local FFlagExpChatMessageListFinishIntervalsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local FFlagExpChatMessageListInlineMetricsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FFlagExpChatMessageListThreadsAndReactionsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListThreadsAndReactions)
local FFlagExpChatMessageListTranslationAndRephraseModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local UseMessageListViewModelModule = require(script.Parent.useMessageListViewModel)

local function MessageListContent(p1)
	-- upvalues: UseMessageListViewModelModule (copy), FFlagExpChatMessageListInlineMetricsModule (copy), DisplayModule (copy), FFlagExpChatMessageListThreadsAndReactionsModule (copy), ReactModule (copy), SizingModule (copy), MessageListClockModule (copy), HeaderItemModule (copy), FoundationModule (copy), ResponsiveModule (copy), FFlagExpChatMessageListFinishIntervalsModule (copy), MessageRenderedContextModule (copy), MessageListViewModule (copy), ThreadActivationContextModule (copy), ReactionActivationContextModule (copy), ObservingUserContextModule (copy), FFlagExpChatMessageListTranslationAndRephraseModule (copy), TranslationSettingContextModule (copy)
	local UseMessageListViewModelModuleResult = UseMessageListViewModelModule(p1)
	local ObservingUserId = if p1.observingUserId == "" then nil else p1.observingUserId
	local UseMemoResult = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return { onThreadActivated = p1.onThreadActivated }
	end, { p1.onThreadActivated }) else nil
	local UseMemoResult1 = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return {
			onReactionToggled = p1.onReactionToggled,
			reactionOptions = p1.reactionOptions,
			canAddReactions = p1.canAddReactions
		}
	end, {
		p1.onReactionToggled,
		p1.reactionOptions,
		p1.canAddReactions
	}) else nil
	local Element = ReactModule.createElement(SizingModule.Context.Provider, { value = UseMessageListViewModelModuleResult.sizing }, {
		Clock = ReactModule.createElement(MessageListClockModule, {
			enabled = (if FFlagExpChatMessageListInlineMetricsModule then DisplayModule.getMode(p1.display, p1.displayMode) else p1.displayMode) == "discussion"
		}, {
			Header = ReactModule.createElement(HeaderItemModule.Context.Provider, { value = p1.header }, {
				Frame = ReactModule.createElement(FoundationModule.View, { Size = UDim2.fromScale(1, 1) }, {
					ResponsiveContainer = ReactModule.createElement(ResponsiveModule.ResponsiveContainerFrame),
					MessageListView = if UseMessageListViewModelModuleResult.isMeasured then if FFlagExpChatMessageListFinishIntervalsModule then ReactModule.createElement(MessageRenderedContextModule.Provider, { value = p1.onMessageRendered }, {
						List = ReactModule.createElement(MessageListViewModule, {
							listProps = UseMessageListViewModelModuleResult.listProps
						})
					}) else ReactModule.createElement(MessageListViewModule, {
						listProps = UseMessageListViewModelModuleResult.listProps
					}) else nil
				})
			})
		})
	})
	
	if FFlagExpChatMessageListThreadsAndReactionsModule and UseMemoResult ~= nil and UseMemoResult1 ~= nil then
		Element = ReactModule.createElement(ThreadActivationContextModule.Context.Provider, { value = UseMemoResult }, {
			Reactions = ReactModule.createElement(ReactionActivationContextModule.Context.Provider, { value = UseMemoResult1 }, { Sizing = Element })
		})
	end
	return ReactModule.createElement(ObservingUserContextModule.Context.Provider, { value = ObservingUserId }, {
		Content = if FFlagExpChatMessageListTranslationAndRephraseModule then ReactModule.createElement(TranslationSettingContextModule.Context.Provider, { value = p1.isTranslationSettingEnabled == true }, { Sizing = Element }) else Element
	})
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), MessageListContent (copy), FFlagExpChatMessageListInlineMetricsModule (copy), InlineAvatarsContextModule (copy), DisplayModule (copy), ResponsiveModule (copy)
	local Element = ReactModule.createElement(MessageListContent, p1)
	
	if FFlagExpChatMessageListInlineMetricsModule then
		Element = ReactModule.createElement(InlineAvatarsContextModule.Provider, {
			value = DisplayModule.shouldShowInlineAvatars(p1.display)
		}, { Content = Element })
	end
	return ReactModule.createElement(ResponsiveModule.ResponsiveProvider, nil, { Content = Element })
end)