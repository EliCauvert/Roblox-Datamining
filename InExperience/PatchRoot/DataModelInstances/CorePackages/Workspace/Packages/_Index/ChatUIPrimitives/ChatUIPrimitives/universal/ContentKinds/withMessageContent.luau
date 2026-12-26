-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local FFlagExpChatMessageListInlineMetricsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FFlagExpChatMessageListTranslationAndRephraseModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local _ = require(script.Parent.Parent.Types)

return function(p1, Callback)
	-- upvalues: ReactModule (copy), FFlagExpChatMessageListTranslationAndRephraseModule (copy), FFlagExpChatMessageListInlineMetricsModule (copy)
	return function(Frame)
		-- upvalues: ReactModule (upval), Callback (copy), p1 (copy), FFlagExpChatMessageListTranslationAndRephraseModule (upval), FFlagExpChatMessageListInlineMetricsModule (upval)
		return ReactModule.createElement(p1, {
			getContent = ReactModule.useMemo(function()
				-- upvalues: Callback (upval), Frame (copy)
				return function(p2)
					-- upvalues: Callback (upval), Frame (upval)
					local CallbackResult = Callback(Frame.getContent(p2))
					assert(CallbackResult ~= nil, "Message content did not match its registered renderer")
					
					return CallbackResult
				end
			end, { Frame.getContent }),
			getMessageId = if FFlagExpChatMessageListTranslationAndRephraseModule then Frame.getMessageId else nil,
			LayoutOrder = Frame.LayoutOrder,
			getLeadingText = if FFlagExpChatMessageListInlineMetricsModule then Frame.getLeadingText else nil
		})
	end
end