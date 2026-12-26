-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local ChatUIPrimitivesModule = require(Parent.ChatUIPrimitives)
local TextChannelWindowAnalyticsModule = require(script.Parent.TextChannelWindowAnalytics)
local UseTranslationToggleAvailableModule = require(script.Parent.useTranslationToggleAvailable)
local UseInExperienceLocalizationFunction = require(Parent.ChatUIPrimitives).Hooks.useInExperienceLocalization
local FFlagTCWTranslationSupport = ChatUIPrimitivesModule.Flags.FFlagTCWTranslationSupport
local FFlagExpChatMessageListFinishIntervals = ChatUIPrimitivesModule.Flags.FFlagExpChatMessageListFinishIntervals
local FFlagExpChatMessageListInlineMetrics = ChatUIPrimitivesModule.Flags.FFlagExpChatMessageListInlineMetrics
local MessageLayoutContainer = ChatUIPrimitivesModule.MessageLayoutContainer
local MessageListContainerModule = if require(script.Parent.Flags.FFlagExpChatTCWMessageList) and FFlagExpChatMessageListFinishIntervals then require(script.Parent.MessageListContainer) else nil

return ReactModule.memo(function(p1)
	-- upvalues: FoundationModule (copy), UseInExperienceLocalizationFunction (copy), FFlagTCWTranslationSupport (copy), UseTranslationToggleAvailableModule (copy), ReactModule (copy), TextChannelWindowAnalyticsModule (copy), MessageListContainerModule (copy), FFlagExpChatMessageListInlineMetrics (copy), MessageLayoutContainer (copy)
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
	
	if p1.channelState == "no-channel" then
		return ReactModule.createElement(FoundationModule.Empty, {
			icon = { name = "icons/status/oof_xlarge" },
			text = UseInExperienceLocalizationResult("CoreScripts.TextChat.Error.NoChannelSelected")
		})
	elseif p1.channelState == "not-member" then
		return ReactModule.createElement(FoundationModule.Empty, {
			icon = { name = "icons/status/oof_xlarge" },
			text = UseInExperienceLocalizationResult("CoreScripts.TextChat.Error.NoChannelAccess")
		})
	elseif p1.channelState ~= "member" then
		return ReactModule.createElement(FoundationModule.Empty, {
			icon = { name = "icons/status/oof_xlarge" },
			text = UseInExperienceLocalizationResult("CoreScripts.TextChat.InputBar.Hint.ChatUnavailable")
		})
	elseif MessageListContainerModule then
		return ReactModule.createElement(MessageListContainerModule, {
			messagesSignal = p1.messagesSignal,
			onScroll = UseMemoResult,
			contentPadding = UseMemoResult1,
			showAvatars = if FFlagExpChatMessageListInlineMetrics then p1.showAvatars else nil
		})
	else
		return ReactModule.createElement(MessageLayoutContainer, {
			layoutStyle = "textLine",
			messagesSignal = p1.messagesSignal,
			fontFace = p1.fontFace,
			Size = UDim2.fromScale(1, 1),
			contentPadding = UseMemoResult1,
			onScroll = UseMemoResult,
			selectableRows = p1.selectableRows,
			selectionCursor = p1.selectionCursor,
			isTranslationSettingEnabled = UseTranslationToggleAvailableModuleResult,
			onLatestUsernameChanged = p1.onLatestUsernameChanged
		})
	end
end)