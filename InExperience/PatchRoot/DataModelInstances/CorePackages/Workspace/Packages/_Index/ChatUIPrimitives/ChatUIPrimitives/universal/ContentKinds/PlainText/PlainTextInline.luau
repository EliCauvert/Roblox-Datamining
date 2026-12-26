-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateNextOrderFunction = require(Parent.ReactUtils).createNextOrder
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local FormatInlineIconModule = require(ChatUIPrimitives.Utils.formatInlineIcon)
local FFlagExpChatMessageListInlineMetricsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FFlagExpChatMessageListTranslationAndRephraseModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local _ = require(script.Parent.PlainTextTypes)
local PlainTextRephraseToggleModule = require(script.Parent.PlainTextRephraseToggle)
local UsePlainTextTranslationModule = require(script.Parent.usePlainTextTranslation)
local ControlState = FoundationModule.Enums.ControlState
local LanguageCharacters = FoundationModule.Enums.IconName.LanguageCharacters

return function(Frame: Frame)
	-- upvalues: FFlagExpChatMessageListTranslationAndRephraseModule (copy), FFlagExpChatMessageListInlineMetricsModule (copy), ReactModule (copy), EscapeRichTextModule (copy), SignalsReactModule (copy), FoundationModule (copy), UsePlainTextTranslationModule (copy), ControlState (copy), FormatInlineIconModule (copy), LanguageCharacters (copy), SignalsModule (copy), CreateNextOrderFunction (copy), PlainTextRephraseToggleModule (copy)
	if FFlagExpChatMessageListTranslationAndRephraseModule then
		local GetLeadingTextFunction = Frame.getLeadingText
		local UsePlainTextTranslationModuleResult = UsePlainTextTranslationModule(Frame.getContent, Frame.getMessageId)
		local UseStateResult, UseStateResult2 = ReactModule.useState(false)
		local UseResult = ReactModule.useCallback(function(Hover)
			-- upvalues: UseStateResult2 (copy), ControlState (upval)
			UseStateResult2(Hover == ControlState.Hover or Hover == ControlState.Pressed)
		end, {})
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: FormatInlineIconModule (upval), LanguageCharacters (upval), UseStateResult (copy)
			return FormatInlineIconModule(LanguageCharacters, { weight = if UseStateResult then "700" else "400" })
		end, { UseStateResult })
		local HasGetLeadingTextFunction = GetLeadingTextFunction ~= nil or UsePlainTextTranslationModuleResult.isOffered
		local UseSignalBindingResult = SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
			-- upvalues: UsePlainTextTranslationModuleResult (copy), HasGetLeadingTextFunction (copy), GetLeadingTextFunction (copy), UseMemoResult (copy), EscapeRichTextModule (upval)
			return function(p1)
				-- upvalues: UsePlainTextTranslationModuleResult (upval), HasGetLeadingTextFunction (upval), GetLeadingTextFunction (upval), UseMemoResult (upval), EscapeRichTextModule (upval)
				local Text = UsePlainTextTranslationModuleResult.getText(p1)
				
				return if HasGetLeadingTextFunction then (if GetLeadingTextFunction == nil then "" else GetLeadingTextFunction(p1)) .. (if UsePlainTextTranslationModuleResult.isOffered then `{UseMemoResult} ` else "") .. EscapeRichTextModule(Text) else Text
			end
		end, {
			UsePlainTextTranslationModuleResult.getText,
			UsePlainTextTranslationModuleResult.isOffered,
			HasGetLeadingTextFunction,
			GetLeadingTextFunction,
			UseMemoResult
		})))
		local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), Frame (copy)
			return SignalsModule.createComputed(function(p1): boolean
				-- upvalues: Frame (upval)
				return Frame.getContent(p1).wasRewritten == true
			end)
		end, { Frame.getContent })))
		
		if UsePlainTextTranslationModuleResult.isOffered or UseSignalStateResult then
			local NextOrder = CreateNextOrderFunction()
			local NextOrderResult = NextOrder()
			local Element = ReactModule.createElement(FoundationModule.Text, {
				tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
				Text = UseSignalBindingResult,
				RichText = HasGetLeadingTextFunction,
				LayoutOrder = if UsePlainTextTranslationModuleResult.isOffered then nil else NextOrderResult
			})
			
			return ReactModule.createElement(FoundationModule.View, {
				tag = "col gap-xsmall size-full-0 auto-y",
				LayoutOrder = Frame.LayoutOrder
			}, {
				Body = if UsePlainTextTranslationModuleResult.isOffered then ReactModule.createElement(FoundationModule.View, {
					tag = "size-full-0 auto-y",
					testId = "translate-toggle",
					onActivated = UsePlainTextTranslationModuleResult.onToggle,
					onStateChanged = UseResult,
					LayoutOrder = NextOrderResult
				}, { Text = Element }) else Element,
				Rephrase = if UseSignalStateResult then ReactModule.createElement(PlainTextRephraseToggleModule, {
					getContent = Frame.getContent,
					getMessageId = Frame.getMessageId,
					LayoutOrder = NextOrder()
				}) else nil
			})
		else
			return ReactModule.createElement(FoundationModule.Text, {
				tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
				Text = UseSignalBindingResult,
				RichText = HasGetLeadingTextFunction,
				LayoutOrder = Frame.LayoutOrder
			})
		end
	elseif FFlagExpChatMessageListInlineMetricsModule then
		local GetContentFunction = Frame.getContent
		local GetLeadingTextFunction1 = Frame.getLeadingText
		
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
			Text = SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
				-- upvalues: GetContentFunction (copy), GetLeadingTextFunction1 (copy), EscapeRichTextModule (upval)
				return function(p1)
					-- upvalues: GetContentFunction (upval), GetLeadingTextFunction1 (upval), EscapeRichTextModule (upval)
					local Text = GetContentFunction(p1).displayText.text
					
					return if GetLeadingTextFunction1 == nil then Text else GetLeadingTextFunction1(p1) .. EscapeRichTextModule(Text)
				end
			end, { GetContentFunction, GetLeadingTextFunction1 }))),
			RichText = GetLeadingTextFunction1 ~= nil,
			LayoutOrder = Frame.LayoutOrder
		})
	else
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
			Text = SignalsReactModule.useSignalBinding(Frame.getContent):map(function(p1)
				return p1.displayText.text
			end),
			LayoutOrder = Frame.LayoutOrder
		})
	end
end