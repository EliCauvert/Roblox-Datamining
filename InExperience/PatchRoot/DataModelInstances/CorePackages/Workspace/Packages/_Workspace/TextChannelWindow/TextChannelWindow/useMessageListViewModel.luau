local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local ChatUIPrimitivesModule = require(Parent.ChatUIPrimitives)
local _ = require(Parent.ChatUIPrimitives.MessageList)
local FFlagExpChatMessageListInlineMetrics = ChatUIPrimitivesModule.Flags.FFlagExpChatMessageListInlineMetrics
local FFlagExpChatTCWMessageListTranslationModule = require(script.Parent.Flags.FFlagExpChatTCWMessageListTranslation)
local CreateProjectorFunction = require(script.Parent.toMessageEnvelopes).createProjector
local TextChannelWindowPerfTracker = ChatUIPrimitivesModule.Telemetry.TextChannelWindowPerfTracker
local Signal = SignalsModule.createSignal({})

return function(p1)
	-- upvalues: Signal (copy), ReactModule (copy), CreateProjectorFunction (copy), SignalsModule (copy), TextChannelWindowPerfTracker (copy), FFlagExpChatMessageListInlineMetrics (copy), FFlagExpChatTCWMessageListTranslationModule (copy)
	local MessagesSignal = p1.messagesSignal or Signal
	
	return {
		displayMode = "inline",
		groupingEnabled = false,
		getMessageEnvelopes = ReactModule.useMemo(function()
			-- upvalues: CreateProjectorFunction (upval), SignalsModule (upval), MessagesSignal (copy)
			local Projector = CreateProjectorFunction()
			
			return SignalsModule.createComputed(function(p2)
				-- upvalues: Projector (copy), MessagesSignal (upval)
				return Projector(MessagesSignal(p2))
			end)
		end, { MessagesSignal }),
		onUserScrollInput = p1.onScroll,
		onMessageRendered = TextChannelWindowPerfTracker.finishMessageIntervals,
		display = if FFlagExpChatMessageListInlineMetrics then { mode = "inline", showAvatars = p1.showAvatars } else nil,
		isTranslationSettingEnabled = if FFlagExpChatTCWMessageListTranslationModule then p1.isTranslationSettingEnabled else nil
	}
end