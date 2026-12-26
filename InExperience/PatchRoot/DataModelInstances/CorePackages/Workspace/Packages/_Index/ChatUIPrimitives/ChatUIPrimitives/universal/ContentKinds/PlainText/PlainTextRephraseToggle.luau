-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local UseInExperienceLocalizationModule = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)
local _ = require(script.Parent.PlainTextTypes)
local Signal = SignalsModule.createSignal(nil)

return function(Frame)
	-- upvalues: FoundationModule (copy), UseInExperienceLocalizationModule (copy), ReactModule (copy), SignalsReactModule (copy), Signal (copy), SignalsModule (copy), EscapeRichTextModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseInExperienceLocalizationModuleResult = UseInExperienceLocalizationModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {
		(SignalsReactModule.useSignalState(Frame.getMessageId or Signal))
	})
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Frame (copy)
		return SignalsModule.createComputed(function(p1): boolean
			-- upvalues: Frame (upval)
			return Frame.getContent(p1).wasRewritten == true
		end)
	end, { Frame.getContent })))
	local UseSignalStateResult1 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Frame (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: Frame (upval)
			local OriginalText = Frame.getContent(p1).originalText
			
			return if OriginalText == nil or OriginalText.text == "" then nil else OriginalText.text
		end)
	end, { Frame.getContent })))
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p1): boolean
			return not p1
		end)
	end, {})
	
	if UseSignalStateResult then
		local HasSizeConstraint = Frame.sizeConstraint ~= nil
		local ColGapXxsmallAutoXyPaddingSmallRadiusMedium: string = if HasSizeConstraint then "col gap-xxsmall auto-xy padding-small radius-medium" else "col gap-xxsmall size-full-0 auto-y padding-small radius-medium"
		local AutoXyTextCaptionMediumTextWrapTextAlignXLeftContentMuted: string = if HasSizeConstraint then "auto-xy text-caption-medium text-wrap text-align-x-left content-muted" else "size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-muted"
		
		return ReactModule.createElement(FoundationModule.View, {
			testId = "plain-text-rephrase-toggle",
			tag = if HasSizeConstraint then "col gap-xsmall auto-xy" else "col gap-xsmall size-full-0 auto-y",
			LayoutOrder = Frame.LayoutOrder
		}, {
			ToggleRow = ReactModule.createElement(FoundationModule.View, {
				tag = "row align-y-center gap-xsmall auto-xy",
				LayoutOrder = 1
			}, {
				Label = ReactModule.createElement(FoundationModule.Text, {
					tag = "auto-xy text-caption-small text-align-x-left content-muted",
					LayoutOrder = 1,
					Text = `({UseInExperienceLocalizationModuleResult("CoreScripts.TextChat.ChatWindow.RephrasedLabel")})`
				}),
				Caret = ReactModule.createElement(FoundationModule.IconButton, {
					isCircular = true,
					testId = "rephrase-caret",
					LayoutOrder = 2,
					icon = if UseStateResult then FoundationModule.Enums.IconName.ChevronLargeUp else FoundationModule.Enums.IconName.ChevronLargeDown,
					variant = FoundationModule.Enums.ButtonVariant.Utility,
					size = FoundationModule.Enums.InputSize.XSmall,
					onActivated = UseResult
				})
			}),
			Dropdown = if UseStateResult then ReactModule.createElement(FoundationModule.View, {
				testId = "rephrase-dropdown",
				LayoutOrder = 2,
				tag = ColGapXxsmallAutoXyPaddingSmallRadiusMedium,
				backgroundStyle = {
					Transparency = 0.7,
					Color3 = UseTokensResult.Color.Common.Scrim.Color3
				}
			}, {
				Original = if UseSignalStateResult1 == nil then nil else ReactModule.createElement(FoundationModule.Text, {
					RichText = true,
					LayoutOrder = 1,
					tag = AutoXyTextCaptionMediumTextWrapTextAlignXLeftContentMuted,
					Text = `<s>{EscapeRichTextModule(UseSignalStateResult1)}</s>`,
					sizeConstraint = Frame.sizeConstraint
				}),
				Explanation = ReactModule.createElement(FoundationModule.Text, {
					LayoutOrder = 2,
					tag = AutoXyTextCaptionMediumTextWrapTextAlignXLeftContentMuted,
					Text = UseInExperienceLocalizationModuleResult("CoreScripts.TextChat.ChatWindow.RephrasedReason.Description"),
					sizeConstraint = Frame.sizeConstraint
				})
			}) else nil
		})
	else
		return nil
	end
end