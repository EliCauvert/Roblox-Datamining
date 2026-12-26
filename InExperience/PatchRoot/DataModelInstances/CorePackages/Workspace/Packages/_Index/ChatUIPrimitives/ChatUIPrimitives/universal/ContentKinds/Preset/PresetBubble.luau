-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local BubbleStyleContextModule = require(script.Parent.Parent.Parent.MessageList.Bubble.BubbleStyleContext)
local UseBubbleTextConstraintModule = require(script.Parent.Parent.useBubbleTextConstraint)
local _ = require(script.Parent.PresetTypes)
local GetPresetIconRichTextModule = require(script.Parent.getPresetIconRichText)

return function(Frame)
	-- upvalues: BubbleStyleContextModule (copy), SignalsReactModule (copy), UseBubbleTextConstraintModule (copy), ReactModule (copy), GetPresetIconRichTextModule (copy), FoundationModule (copy), EscapeRichTextModule (copy)
	local UseBubbleFontStyleResult, UseBubbleFontStyleResult2 = BubbleStyleContextModule.useBubbleFontStyle()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Frame.getContent)
	local UseBubbleTextConstraintModuleResult = UseBubbleTextConstraintModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetPresetIconRichTextModule (upval), UseBubbleFontStyleResult2 (copy)
		return GetPresetIconRichTextModule(UseBubbleFontStyleResult2.FontSize)
	end, { UseBubbleFontStyleResult2.FontSize })
	
	return ReactModule.createElement(FoundationModule.Text, {
		tag = "auto-xy text-wrap text-align-x-left text-align-y-top",
		RichText = true,
		Text = UseSignalBindingResult:map(function(p1): string
			-- upvalues: EscapeRichTextModule (upval), UseMemoResult (copy)
			return `{EscapeRichTextModule(p1.displayText)} {UseMemoResult}`
		end),
		textStyle = UseBubbleFontStyleResult.textStyle,
		fontStyle = UseBubbleFontStyleResult2,
		sizeConstraint = UseBubbleTextConstraintModuleResult,
		LayoutOrder = Frame.LayoutOrder
	})
end