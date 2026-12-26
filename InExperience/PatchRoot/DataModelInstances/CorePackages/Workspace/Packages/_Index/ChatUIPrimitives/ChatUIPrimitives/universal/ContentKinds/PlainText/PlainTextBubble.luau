-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateNextOrderFunction = require(Parent.ReactUtils).createNextOrder
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local FormatInlineIconModule = require(ChatUIPrimitives.Utils.formatInlineIcon)
local FFlagExpChatMessageListTranslationAndRephraseModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local BubbleStyleContextModule = require(script.Parent.Parent.Parent.MessageList.Bubble.BubbleStyleContext)
local UseBubbleTextConstraintModule = require(script.Parent.Parent.useBubbleTextConstraint)
local _ = require(script.Parent.PlainTextTypes)
local PlainTextRephraseToggleModule = require(script.Parent.PlainTextRephraseToggle)
local UsePlainTextTranslationModule = require(script.Parent.usePlainTextTranslation)
local ControlState = FoundationModule.Enums.ControlState
local LanguageCharacters = FoundationModule.Enums.IconName.LanguageCharacters

return function(Frame: Frame)
	-- upvalues: BubbleStyleContextModule (copy), UseBubbleTextConstraintModule (copy), FFlagExpChatMessageListTranslationAndRephraseModule (copy), SignalsReactModule (copy), ReactModule (copy), FoundationModule (copy), UsePlainTextTranslationModule (copy), ControlState (copy), FormatInlineIconModule (copy), LanguageCharacters (copy), EscapeRichTextModule (copy), SignalsModule (copy), CreateNextOrderFunction (copy), PlainTextRephraseToggleModule (copy)
	local UseBubbleFontStyleResult, UseBubbleFontStyleResult2 = BubbleStyleContextModule.useBubbleFontStyle()
	local UseBubbleTextConstraintModuleResult = UseBubbleTextConstraintModule()
	
	if not FFlagExpChatMessageListTranslationAndRephraseModule then
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
			Text = SignalsReactModule.useSignalBinding(Frame.getContent):map(function(p1)
				return p1.displayText.text
			end),
			textStyle = UseBubbleFontStyleResult.textStyle,
			fontStyle = UseBubbleFontStyleResult2,
			sizeConstraint = UseBubbleTextConstraintModuleResult,
			LayoutOrder = Frame.LayoutOrder
		})
	end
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
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
		-- upvalues: UsePlainTextTranslationModuleResult (copy), UseMemoResult (copy), EscapeRichTextModule (upval)
		return function(p1)
			-- upvalues: UsePlainTextTranslationModuleResult (upval), UseMemoResult (upval), EscapeRichTextModule (upval)
			local Text = UsePlainTextTranslationModuleResult.getText(p1)
			
			return if UsePlainTextTranslationModuleResult.isOffered then `{UseMemoResult} {EscapeRichTextModule(Text)}` else Text
		end
	end, {
		UsePlainTextTranslationModuleResult.getText,
		UsePlainTextTranslationModuleResult.isOffered,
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
			tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
			Text = UseSignalBindingResult,
			RichText = UsePlainTextTranslationModuleResult.isOffered,
			textStyle = UseBubbleFontStyleResult.textStyle,
			fontStyle = UseBubbleFontStyleResult2,
			sizeConstraint = UseBubbleTextConstraintModuleResult,
			LayoutOrder = if UsePlainTextTranslationModuleResult.isOffered then nil else NextOrderResult
		})
		
		return ReactModule.createElement(FoundationModule.View, {
			tag = "col gap-xsmall auto-xy",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Body = if UsePlainTextTranslationModuleResult.isOffered then ReactModule.createElement(FoundationModule.View, {
				tag = "auto-xy",
				testId = "translate-toggle",
				onActivated = UsePlainTextTranslationModuleResult.onToggle,
				onStateChanged = UseResult,
				LayoutOrder = NextOrderResult
			}, { Text = Element }) else Element,
			Rephrase = if UseSignalStateResult then ReactModule.createElement(PlainTextRephraseToggleModule, {
				getContent = Frame.getContent,
				getMessageId = Frame.getMessageId,
				sizeConstraint = UseBubbleTextConstraintModuleResult,
				LayoutOrder = NextOrder()
			}) else nil
		})
	else
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
			Text = UseSignalBindingResult,
			textStyle = UseBubbleFontStyleResult.textStyle,
			fontStyle = UseBubbleFontStyleResult2,
			sizeConstraint = UseBubbleTextConstraintModuleResult,
			LayoutOrder = Frame.LayoutOrder
		})
	end
end