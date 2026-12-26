-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local FFlagExpChatMessageListInlineMetricsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local EmojiContentModelModule = require(script.Parent.EmojiContentModel)
local _ = require(script.Parent.EmojiTypes)

return function(Frame: Frame)
	-- upvalues: FFlagExpChatMessageListInlineMetricsModule (copy), FoundationModule (copy), ReactModule (copy), EmojiContentModelModule (copy), EscapeRichTextModule (copy), SignalsReactModule (copy)
	if FFlagExpChatMessageListInlineMetricsModule then
		local FontSize = FoundationModule.Hooks.useTokens().Typography.HeadingSmall.FontSize
		local GetContentFunction = Frame.getContent
		local GetLeadingTextFunction = Frame.getLeadingText
		local UseSignalBindingResult = SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
			-- upvalues: EmojiContentModelModule (upval), GetContentFunction (copy), GetLeadingTextFunction (copy), FontSize (copy), EscapeRichTextModule (upval)
			return function(p1)
				-- upvalues: EmojiContentModelModule (upval), GetContentFunction (upval), GetLeadingTextFunction (upval), FontSize (upval), EscapeRichTextModule (upval)
				local DisplayText = EmojiContentModelModule.getDisplayText(GetContentFunction(p1))
				
				return if GetLeadingTextFunction == nil then DisplayText else `{GetLeadingTextFunction(p1)}<font size="{FontSize}">{EscapeRichTextModule(DisplayText)}</font>`
			end
		end, { GetContentFunction, GetLeadingTextFunction, FontSize })))
		local HasGetLeadingTextFunction = GetLeadingTextFunction ~= nil
		
		return ReactModule.createElement(FoundationModule.Text, {
			tag = {
				["size-full-0 auto-y text-wrap text-align-x-left text-align-y-top"] = true,
				["text-heading-small"] = not HasGetLeadingTextFunction
			},
			Text = UseSignalBindingResult,
			RichText = HasGetLeadingTextFunction,
			LayoutOrder = Frame.LayoutOrder
		})
	else
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left text-align-y-top",
			Text = SignalsReactModule.useSignalBinding(Frame.getContent):map(EmojiContentModelModule.getDisplayText),
			LayoutOrder = Frame.LayoutOrder
		})
	end
end