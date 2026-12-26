-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local TextArea = FoundationModule.TextArea
local AbuseReportAnalyticsContextModule = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local AnalyticsServiceModule = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local EyebrowModule = require(GenericAbuseReporting.BeduiV2.Components.Eyebrow)
local FooterModule = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local GetCodePointLengthModule = require(GenericAbuseReporting.BeduiV2.Utils.getCodePointLength)
local LayoutSlotsModule = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local TranslateModule = require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)
local UseArTranslationFunction = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation
local TelemetryEventType = AnalyticsServiceModule.TelemetryEventType
local UseAbuseReportAnalyticsFunction = AbuseReportAnalyticsContextModule.useAbuseReportAnalytics
local UseLayoutSlotsFunction = LayoutSlotsModule.useLayoutSlots

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), TranslateModule (copy), UseArTranslationFunction (copy), UseAbuseReportAnalyticsFunction (copy), UseLayoutSlotsFunction (copy), GetCodePointLengthModule (copy), TelemetryEventType (copy), EyebrowModule (copy), TextArea (copy), FooterModule (copy), Button (copy), ButtonVariant (copy), FillBehavior (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(p1.initialValue or "")
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local MergeTranslationParamsFunction = TranslateModule.mergeTranslationParams
	local TranslateIntoStringFunction = UseArTranslationFunction().translateIntoString
	local SendEventFunction = UseAbuseReportAnalyticsFunction().sendEvent
	local UseRefResult = ReactModule.useRef(false)
	local UseLayoutSlotsResult = UseLayoutSlotsFunction()
	local Title = UseLayoutSlotsResult.Title
	local Layout = UseLayoutSlotsResult.Layout
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseBindingResult2 (copy), p1 (copy), GetCodePointLengthModule (upval), UseStateResult2 (copy), UseRefResult (copy)
		UseBindingResult2(p2)
		
		if p1.maxLength then
			local CodePointLengthModule = GetCodePointLengthModule(p2)
			local IsMaxLengthBelow = p1.maxLength < CodePointLengthModule
			UseStateResult2(IsMaxLengthBelow)
			
			if IsMaxLengthBelow then
				UseRefResult.current = true
			end
		end
	end, { p1.maxLength })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: SendEventFunction (copy), TelemetryEventType (upval), GetCodePointLengthModule (upval), UseBindingResult (copy), p1 (copy), UseRefResult (copy)
		SendEventFunction({
			sub_event_type = TelemetryEventType.CommentInput,
			comment_input_detail = {
				comment_length = GetCodePointLengthModule(UseBindingResult:getValue()),
				has_initial_value = p1.initialValue ~= nil and p1.initialValue ~= "",
				did_modify_initial = p1.initialValue ~= nil and UseBindingResult:getValue() ~= p1.initialValue,
				hit_character_limit = UseRefResult.current,
				max_length = p1.maxLength or 0
			}
		})
		
		if p1.onNext then
			p1.onNext(UseBindingResult:getValue())
		end
	end, {
		UseBindingResult,
		p1.onNext,
		SendEventFunction,
		p1.initialValue,
		p1.maxLength
	})
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), MergeTranslationParamsFunction (copy), TranslateIntoStringFunction (copy), GetCodePointLengthModule (upval)
		if p1.helperText and p1.maxLength and MergeTranslationParamsFunction then
			return TranslateIntoStringFunction(MergeTranslationParamsFunction(p1.helperText, {
				currentLength = tostring(GetCodePointLengthModule(p2)),
				maxLength = tostring(p1.maxLength)
			}))
		elseif p1.helperText then
			return TranslateIntoStringFunction(p1.helperText)
		else
			return nil
		end
	end, { p1.helperText, p1.maxLength })
	local Data = {
		Eyebrow = ReactModule.createElement(EyebrowModule, { layoutOrder = 0, eyebrow = p1.eyebrow }),
		Title = ReactModule.createElement(Title, {
			layoutOrder = 1,
			input = p1.title,
			subtitle = p1.subtitle
		}),
		TextArea = ReactModule.createElement(TextArea, {
			numLines = 6,
			LayoutOrder = 2,
			text = UseBindingResult,
			hint = if p1.helperText then UseBindingResult:map(function(p2)
				-- upvalues: UseResult2 (copy)
				return UseResult2(p2)
			end) else nil,
			onChanged = UseResult,
			label = if p1.textAreaLabel then TranslateIntoStringFunction(p1.textAreaLabel) else "",
			placeholder = TranslateIntoStringFunction(p1.placeholder or ""),
			hasError = UseStateResult,
			width = UDim.new(1, 0)
		}),
		Footer = if p1.footerItems then ReactModule.createElement(FooterModule, {
			additionalTag = "padding-top-medium",
			layoutOrder = 3,
			footerItems = p1.footerItems
		}) else nil
	}
	local Element = if p1.onNext then ReactModule.createElement(Button, {
		text = TranslateIntoStringFunction(p1.nextButtonText or ""),
		variant = ButtonVariant.Emphasis,
		fillBehavior = FillBehavior.Fill,
		isLoading = p1.isSubmitting,
		isDisabled = p1.isSubmitting or UseStateResult,
		onActivated = UseResult1
	}) else nil
	
	return ReactModule.createElement(Layout, {
		body = ReactModule.createElement(ReactModule.Fragment, nil, Data),
		actions = Element
	})
end)