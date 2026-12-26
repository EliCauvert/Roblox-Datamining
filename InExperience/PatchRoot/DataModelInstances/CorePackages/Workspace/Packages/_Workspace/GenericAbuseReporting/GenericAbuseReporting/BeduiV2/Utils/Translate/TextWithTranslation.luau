-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ControlState = FoundationModule.Enums.ControlState
local Text = FoundationModule.Text
local AbuseReportAnalyticsContextModule = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
local AnalyticsServiceModule = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local UseOpenLinkModule = require(GenericAbuseReporting.BeduiV2.Hooks.useOpenLink)
local _ = require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)
local UseArTranslationFunction = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation
local TelemetryEventType = AnalyticsServiceModule.TelemetryEventType
local UseOptionalAbuseReportAnalyticsFunction = AbuseReportAnalyticsContextModule.useOptionalAbuseReportAnalytics
local FFlagAbuseReportTranslateColorWrapperModule = require(GenericAbuseReporting.Flags.FFlagAbuseReportTranslateColorWrapper)
local AddFontStyleToTextWithTranslation = game:DefineFastFlag("AddFontStyleToTextWithTranslation", false)

return ReactModule.memo(function(p1)
	-- upvalues: UseArTranslationFunction (copy), UseOpenLinkModule (copy), ReactModule (copy), UseOptionalAbuseReportAnalyticsFunction (copy), FFlagAbuseReportTranslateColorWrapperModule (copy), TelemetryEventType (copy), ControlState (copy), Text (copy), AddFontStyleToTextWithTranslation (copy)
	local TranslateIntoStringFunction = UseArTranslationFunction().translateIntoString
	local TranslateIntoRichTextStringFunction = UseArTranslationFunction().translateIntoRichTextString
	local UseOpenLinkModuleResult = UseOpenLinkModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseOptionalAbuseReportAnalyticsResult = UseOptionalAbuseReportAnalyticsFunction()
	local SendEvent = if UseOptionalAbuseReportAnalyticsResult then UseOptionalAbuseReportAnalyticsResult.sendEvent else nil
	local UseStateResult1 = FFlagAbuseReportTranslateColorWrapperModule and UseStateResult
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: TranslateIntoRichTextStringFunction (copy), p1 (copy), UseStateResult1 (copy)
		return TranslateIntoRichTextStringFunction(p1.input, UseStateResult1)
	end, {
		p1.input,
		TranslateIntoRichTextStringFunction,
		UseStateResult1
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult2 (copy), SendEvent (copy), TelemetryEventType (upval), p1 (copy), UseOpenLinkModuleResult (copy), TranslateIntoStringFunction (copy)
		local Href = if UseMemoResult2 ~= nil then UseMemoResult2.href else nil
		
		if SendEvent and Href then
			SendEvent({
				sub_event_type = TelemetryEventType.LinkOpened,
				link_detail = { href = Href, link_id = p1.linkId, source = p1.linkSource }
			})
		end
		UseOpenLinkModuleResult(TranslateIntoStringFunction(p1.input), Href)
	end, {
		UseMemoResult2, p1.input, UseOpenLinkModuleResult, TranslateIntoStringFunction,
		SendEvent, p1.linkId, p1.linkSource
	})
	local UseResult1 = ReactModule.useCallback(function(Hover)
		-- upvalues: ControlState (upval), UseStateResult2 (copy)
		if Hover == ControlState.Hover then
			UseStateResult2(true)
		else
			UseStateResult2(false)
		end
	end, {})
	
	return ReactModule.createElement(Text, {
		RichText = true,
		TextWrapped = true,
		Text = if UseStateResult and not FFlagAbuseReportTranslateColorWrapperModule then `<u>{UseMemoResult}</u>` else UseMemoResult,
		TextXAlignment = Enum.TextXAlignment.Left,
		fontStyle = if AddFontStyleToTextWithTranslation then p1.fontStyle else nil,
		tag = p1.tag,
		LayoutOrder = p1.layoutOrder,
		onActivated = if UseMemoResult2 == nil then nil else UseResult,
		onStateChanged = if UseMemoResult2 == nil then nil else UseResult1
	})
end)