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
local _ = require(script.Parent.PresetTypes)
local GetPresetIconRichTextModule = require(script.Parent.getPresetIconRichText)

return function(Frame: Frame)
	-- upvalues: FoundationModule (copy), ReactModule (copy), GetPresetIconRichTextModule (copy), FFlagExpChatMessageListInlineMetricsModule (copy), EscapeRichTextModule (copy), SignalsReactModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetPresetIconRichTextModule (upval), UseTokensResult (copy)
		return GetPresetIconRichTextModule(UseTokensResult.Typography.BodyLarge.FontSize)
	end, { UseTokensResult })
	
	if FFlagExpChatMessageListInlineMetricsModule then
		local GetContentFunction = Frame.getContent
		local GetLeadingTextFunction = Frame.getLeadingText
		
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
			RichText = true,
			Text = SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
				-- upvalues: EscapeRichTextModule (upval), GetContentFunction (copy), UseMemoResult (copy), GetLeadingTextFunction (copy)
				return function(p1): string
					-- upvalues: EscapeRichTextModule (upval), GetContentFunction (upval), UseMemoResult (upval), GetLeadingTextFunction (upval)
					local Text: string = `{EscapeRichTextModule(GetContentFunction(p1).displayText)} {UseMemoResult}`
					
					return if GetLeadingTextFunction == nil then Text else GetLeadingTextFunction(p1) .. Text
				end
			end, {
				GetContentFunction,
				GetLeadingTextFunction,
				UseMemoResult
			}))),
			LayoutOrder = Frame.LayoutOrder
		})
	else
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
			RichText = true,
			Text = SignalsReactModule.useSignalBinding(Frame.getContent):map(function(p1): string
				-- upvalues: EscapeRichTextModule (upval), UseMemoResult (copy)
				return `{EscapeRichTextModule(p1.displayText)} {UseMemoResult}`
			end),
			LayoutOrder = Frame.LayoutOrder
		})
	end
end