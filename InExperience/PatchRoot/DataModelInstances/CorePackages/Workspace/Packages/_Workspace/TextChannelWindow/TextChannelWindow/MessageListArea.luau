local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local ChatUIPrimitivesModule = require(Parent.ChatUIPrimitives)
local TypingModule = require(Parent.ChatUIPrimitives.Typing)
local TextChannelWindowAnalyticsModule = require(script.Parent.TextChannelWindowAnalytics)
local UseTranslationToggleAvailableModule = require(script.Parent.useTranslationToggleAvailable)
local UseInExperienceLocalizationFunction = require(Parent.ChatUIPrimitives).Hooks.useInExperienceLocalization
local FFlagTCWTranslationSupport = ChatUIPrimitivesModule.Flags.FFlagTCWTranslationSupport
local FFlagExpChatMessageListFinishIntervals = ChatUIPrimitivesModule.Flags.FFlagExpChatMessageListFinishIntervals
local FFlagExpChatTypingIndicators = require(Parent.SharedFlags).FFlagExpChatTypingIndicators
local _ = require(script.Parent.Message)
local MessageLayoutContainer = ChatUIPrimitivesModule.MessageLayoutContainer
local MessageListContainerModule = if require(script.Parent.Flags.FFlagExpChatTCWMessageList) and FFlagExpChatMessageListFinishIntervals then require(script.Parent.MessageListContainer) else nil

local function toTypingArrival(p1)
	return p1.messageId, (tonumber(if p1.messageType == "user" then p1.senderUserId else nil))
end

return ReactModule.memo(function(p1)
	-- upvalues: FoundationModule (copy), UseInExperienceLocalizationFunction (copy), FFlagTCWTranslationSupport (copy), UseTranslationToggleAvailableModule (copy), ReactModule (copy), TextChannelWindowAnalyticsModule (copy), FFlagExpChatTypingIndicators (copy), MessageListContainerModule (copy), TypingModule (copy), toTypingArrival (copy), MessageLayoutContainer (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseInExperienceLocalizationResult = UseInExperienceLocalizationFunction()
	local UseTranslationToggleAvailableModuleResult = if FFlagTCWTranslationSupport then UseTranslationToggleAvailableModule() else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: TextChannelWindowAnalyticsModule (upval), p1 (copy)
		return TextChannelWindowAnalyticsModule.createOnScrollCallback(p1.windowName)
	end, { p1.windowName })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseTokensResult (copy)
		return {
			top = UDim.new(0, UseTokensResult.Size.Size_100),
			bottom = UDim.new(0, UseTokensResult.Size.Size_100),
			left = UDim.new(0, UseTokensResult.Size.Size_200),
			right = UDim.new(0, UseTokensResult.Size.Size_1400)
		}
	end, {
		UseTokensResult.Size.Size_100,
		UseTokensResult.Size.Size_200,
		UseTokensResult.Size.Size_1400
	})
	local TypingChannel = if FFlagExpChatTypingIndicators then p1.typingChannel else nil
	local TypingStore = if FFlagExpChatTypingIndicators then p1.typingStore else nil
	local MutedColor3 = UseTokensResult.Color.Content.Muted.Color3
	local UseMemoResult2 = if FFlagExpChatTypingIndicators then ReactModule.useMemo(function()
		-- upvalues: MessageListContainerModule (upval), TypingChannel (copy), TypingStore (copy), TypingModule (upval), ReactModule (upval), MutedColor3 (copy)
		return if MessageListContainerModule or TypingChannel == nil or TypingStore == nil then nil else TypingModule.DebugSlots.wrapFooter(ReactModule.createElement(TypingModule.TypingIndicatorRow, {
			store = TypingStore,
			channel = TypingChannel,
			textColor = MutedColor3
		}))
	end, { TypingChannel, TypingStore, MutedColor3 }) else nil
	TypingModule.useReleaseTypersOnMessage(TypingStore, TypingChannel, p1.messagesSignal, toTypingArrival)
	
	return if p1.channelState == "no-channel" then ReactModule.createElement(FoundationModule.Empty, {
		icon = { name = "icons/status/oof_xlarge" },
		text = UseInExperienceLocalizationResult("CoreScripts.TextChat.Error.NoChannelSelected")
	}) elseif p1.channelState == "not-member" then ReactModule.createElement(FoundationModule.Empty, {
		icon = { name = "icons/status/oof_xlarge" },
		text = UseInExperienceLocalizationResult("CoreScripts.TextChat.Error.NoChannelAccess")
	}) elseif p1.channelState == "member" then if MessageListContainerModule then ReactModule.createElement(MessageListContainerModule, {
		messagesSignal = p1.messagesSignal,
		onScroll = UseMemoResult,
		contentPadding = UseMemoResult1,
		typingChannel = TypingChannel,
		typingStore = TypingStore
	}) else ReactModule.createElement(MessageLayoutContainer, {
		layoutStyle = "textLine",
		messagesSignal = p1.messagesSignal,
		fontFace = p1.fontFace,
		Size = UDim2.fromScale(1, 1),
		contentPadding = UseMemoResult1,
		onScroll = UseMemoResult,
		selectableRows = p1.selectableRows,
		selectionCursor = p1.selectionCursor,
		isTranslationSettingEnabled = UseTranslationToggleAvailableModuleResult,
		onLatestUsernameChanged = p1.onLatestUsernameChanged,
		footer = UseMemoResult2
	}) else ReactModule.createElement(FoundationModule.Empty, {
		icon = { name = "icons/status/oof_xlarge" },
		text = UseInExperienceLocalizationResult("CoreScripts.TextChat.InputBar.Hint.ChatUnavailable")
	})
end)