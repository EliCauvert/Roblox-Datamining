-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script.Types)

return {
	ChatInputBarView = require(script.Components.ChatInputBar.ChatInputBarView),
	chatTabNavigationSignal = require(script.chatTabNavigationSignal),
	["jest.config"] = script["jest.config"],
	["jest.bench.config"] = script["jest.bench.config"],
	MessageLayoutContainer = require(script.Components.MessageLayoutContainer.MessageLayoutContainer),
	useMessagePool = require(script.Components.MessageLayoutContainer.useMessagePool),
	Utils = {
		computeNameColor = require(script.Utils.computeNameColor),
		getMessageTextSize = require(script.Utils.getMessageTextSize),
		formatInlineIcon = require(script.Utils.formatInlineIcon),
		escapeRichText = require(script.Utils.escapeRichText)
	},
	Hooks = {
		useStableSignal = require(script.Hooks.useStableSignal),
		usePropSignal = require(script.Hooks.usePropSignal),
		useFinishChatWindowMessageRenderIntervals = require(script.Hooks.useFinishChatWindowMessageRenderIntervals),
		useFocusInputBar = require(script.Hooks.useFocusInputBar),
		useInputBarTabNavigation = require(script.Hooks.useInputBarTabNavigation),
		useInExperienceLocalization = require(script.Hooks.useInExperienceLocalization),
		useLastInputGroup = require(script.Hooks.useLastInputGroup),
		useDismissOnEscapeOrMenu = require(script.Hooks.useDismissOnEscapeOrMenu),
		restoreSelectionIfStranded = require(script.Hooks.restoreSelectionIfStranded)
	},
	Telemetry = {
		ExpChatPerfTracker = require(script.Telemetry.ExpChatPerfTracker),
		TextChannelWindowPerfTracker = require(script.Telemetry.TextChannelWindowPerfTracker)
	},
	Flags = {
		FFlagExpChatExpressionPillSelectableOnCooldown = require(script.Flags.FFlagExpChatExpressionPillSelectableOnCooldown),
		FFlagExpChatExpressionTrayReducedMotion = require(script.Flags.FFlagExpChatExpressionTrayReducedMotion),
		FFlagExpChatHidePlaceholderUnderOverlay = require(script.Flags.FFlagExpChatHidePlaceholderUnderOverlay),
		FFlagExpChatMessageListScrollParity = require(script.Flags.FFlagExpChatMessageListScrollParity),
		FFlagExpChatMessageListFinishIntervals = require(script.Flags.FFlagExpChatMessageListFinishIntervals),
		FFlagExpChatMessageListInlineMetrics = require(script.Flags.FFlagExpChatMessageListInlineMetrics),
		FFlagExpChatPerfTrackerTabName = require(script.Flags.FFlagExpChatPerfTrackerTabName),
		FFlagTCWTranslationSupport = require(script.Flags.FFlagTCWTranslationSupport)
	}
}