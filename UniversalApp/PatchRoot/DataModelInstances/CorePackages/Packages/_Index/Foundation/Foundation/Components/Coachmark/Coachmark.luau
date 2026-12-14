local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local ButtonModule = require(Foundation.Components.Button)
local ButtonGroupModule = require(Foundation.Components.ButtonGroup)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local FlagsModule = require(Foundation.Utility.Flags)
local InputSizeModule = require(Foundation.Enums.InputSize)
local LoggerModule = require(Foundation.Utility.Logger)
local OrientationModule = require(Foundation.Enums.Orientation)
local PopoverModule = require(Foundation.Components.Popover)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local RadiusModule = require(Foundation.Enums.Radius)
local TextModule = require(Foundation.Components.Text)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	isOpen = false,
	hasArrow = true,
	testId = "--foundation-coachmark",
	align = require(Foundation.Enums.PopoverAlign).Start,
	side = require(Foundation.Enums.PopoverSide).Right,
	actionsFillBehavior = if FlagsModule.FoundationEducationalTooltipRefresh then FillBehaviorModule.Fill else nil
}
local config1 = { colorNamespace = ColorNamespaceModule.Inverse }

local function _(Current, Total)
	-- upvalues: TranslatorModule (copy)
	return TranslatorModule:FormatByKey("CommonUI.Controls.Label.PageCount", { current = Current, total = Total })
end

local list = {
	false,
	function(Current, Total)
		-- upvalues: TranslatorModule (copy)
		return TranslatorModule:FormatByKey("CommonUI.Controls.Label.PageCount", { current = Current, total = Total })
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), FlagsModule (copy), ConstantsModule (copy), UseScaledValueModule (copy), LoggerModule (copy), InputSizeModule (copy), FillBehaviorModule (copy), DashModule (copy), ReactModule (copy), ButtonModule (copy), PopoverModule (copy), WithCommonPropsModule (copy), RadiusModule (copy), list (copy), config1 (copy), CloseAffordanceModule (copy), CloseAffordanceVariantModule (copy), ViewModule (copy), TextModule (copy), ButtonGroupModule (copy), OrientationModule (copy), PresentationContextModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(33)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	local UseScaledValueModuleResult = UseScaledValueModule(if FlagsModule.FoundationEducationalTooltipRefresh then ConstantsModule.TOOLTIP_MAX_WIDTH else 320)
	local UseScaledValueModuleResult1 = UseScaledValueModule(240)
	local UseScaledValueModuleResult2 = if FlagsModule.FoundationEducationalTooltipMinMediaWidth then if WithDefaultsModuleResult1.media then UseScaledValueModuleResult1 else UseTokensModuleResult.Size.Size_3000 else UseScaledValueModuleResult1
	local Config = if FlagsModule.FoundationEducationalTooltipMinMediaWidth then nil elseif WithDefaultsModuleResult1.onClose then {
		MaxSize = Vector2.new(UseScaledValueModuleResult - UseTokensModuleResult.Size.Size_1200, 1e999)
	} else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), FlagsModule (upval), LoggerModule (upval), InputSizeModule (upval), FillBehaviorModule (upval), DashModule (upval), ReactModule (upval), ButtonModule (upval)
		local Elements = {}
		
		if not WithDefaultsModuleResult1.actions then
			return Elements
		end
		for LayoutOrder, action in WithDefaultsModuleResult1.actions do
			if not FlagsModule.FoundationEducationalTooltipRefresh and LayoutOrder > 2 then
				LoggerModule:warning(`Coachmark only supports up to {2} actions`)
				
				return Elements
			end
			if FlagsModule.FoundationEducationalTooltipRefresh then
				Elements[LayoutOrder] = action
			else
				Elements["CoachmarkButton" .. LayoutOrder] = ReactModule.createElement(ButtonModule, (DashModule.union(action, {
					LayoutOrder = LayoutOrder,
					size = InputSizeModule.Medium,
					fillBehavior = FillBehaviorModule.Fill,
					testId = `{WithDefaultsModuleResult1.testId}--action-{LayoutOrder}`
				})))
			end
		end
		return Elements
	end, {
		WithDefaultsModuleResult1.actions,
		WithDefaultsModuleResult1.testId
	})
	local NoMedia = if FlagsModule.FoundationEducationalTooltipMinMediaWidth then WithDefaultsModuleResult1.onClose and not WithDefaultsModuleResult1.media else nil
	local NoActions = nil
	
	if FlagsModule.FoundationEducationalTooltipBodyOnlyContentLayout then
		local NoSteps: boolean = WithDefaultsModuleResult1.title == "" and WithDefaultsModuleResult1.text ~= nil and WithDefaultsModuleResult1.text ~= "" and WithDefaultsModuleResult1.media == nil and WithDefaultsModuleResult1.steps == nil
		NoActions = if NoSteps then WithDefaultsModuleResult1.actions == nil or #WithDefaultsModuleResult1.actions == 0 else NoSteps
	else
		NoActions = false
	end
	local config2 = {
		isOpen = WithDefaultsModuleResult1.isOpen,
		testId = WithDefaultsModuleResult1.testId
	}
	local Element = ReactModule.createElement(PopoverModule.Anchor, WithCommonPropsModule(WithDefaultsModuleResult1, { anchorRef = WithDefaultsModuleResult1.anchorRef }), WithDefaultsModuleResult1.children)
	local config3 = {
		DO_NOT_USE_hasContentInputSink = true,
		hasArrow = WithDefaultsModuleResult1.hasArrow,
		align = WithDefaultsModuleResult1.align,
		onPressedOutside = WithDefaultsModuleResult1.onPressedOutside,
		side = {
			position = WithDefaultsModuleResult1.side,
			offset = UseTokensModuleResult.Size.Size_200
		},
		radius = RadiusModule.Medium,
		backgroundStyle = UseTokensModuleResult.Inverse.Surface.Surface_0,
		selection = WithDefaultsModuleResult1.selection,
		selectionGroup = WithDefaultsModuleResult1.selectionGroup,
		ref = Ref
	}
	local Entry = list[1]
	
	if Entry == false then
		Entry = { value = config1 }
		list[1] = Entry
	end
	local config4 = {
		testId = WithDefaultsModuleResult1.testId,
		tag = if FlagsModule.FoundationEducationalTooltipRefresh then "col auto-xy" else "col gap-medium auto-xy padding-bottom-medium",
		sizeConstraint = {
			MaxSize = Vector2.new(UseScaledValueModuleResult, 1e999),
			MinSize = if FlagsModule.FoundationEducationalTooltipRefresh then Vector2.new(UseScaledValueModuleResult2, 0) else nil
		}
	}
	local Folder = if WithDefaultsModuleResult1.onClose then ReactCompilerRuntimeModule.el("Folder", {}, {
		CloseAffordance = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
			ZIndex = 2,
			onActivated = WithDefaultsModuleResult1.onClose,
			size = InputSizeModule.Small,
			variant = CloseAffordanceVariantModule.Utility,
			Position = UDim2.new(1, -UseTokensModuleResult.Padding.Small, 0, UseTokensModuleResult.Padding.Small),
			AnchorPoint = Vector2.new(1, 0),
			testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--close-affordance"
		})
	}) else nil
	local JsxResult3 = if WithDefaultsModuleResult1.media then ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = "size-full-0 auto-y" }, WithDefaultsModuleResult1.media) else nil
	local Config1 = if FlagsModule.FoundationEducationalTooltipMinMediaWidth then {
		[if FlagsModule.FoundationEducationalTooltipRefresh then "col auto-xy" else "col gap-xsmall auto-xy"] = not FlagsModule.FoundationEducationalTooltipBodyOnlyContentLayout or not NoActions,
		["col align-y-center auto-xy"] = if FlagsModule.FoundationEducationalTooltipBodyOnlyContentLayout then NoActions else false,
		[if FlagsModule.FoundationEducationalTooltipRefresh then "padding-medium" else "padding-x-medium padding-bottom-xsmall padding-top-medium"] = not NoMedia and not NoActions
	} elseif FlagsModule.FoundationEducationalTooltipRefresh then "col auto-xy padding-medium" else "col gap-xsmall auto-xy padding-x-medium padding-bottom-xsmall padding-top-medium"
	local Config2 = if NoActions then {
		top = UDim.new(0, UseTokensModuleResult.Padding.Small),
		bottom = UDim.new(0, UseTokensModuleResult.Padding.Small),
		left = UDim.new(0, UseTokensModuleResult.Padding.Medium),
		right = UDim.new(0, if NoMedia then UseTokensModuleResult.Size.Size_1200 else UseTokensModuleResult.Padding.Medium)
	} elseif FlagsModule.FoundationEducationalTooltipMinMediaWidth and NoMedia then {
		top = UDim.new(0, UseTokensModuleResult.Padding.Medium),
		bottom = UDim.new(0, if FlagsModule.FoundationEducationalTooltipRefresh then UseTokensModuleResult.Padding.Medium else UseTokensModuleResult.Padding.XSmall),
		left = UDim.new(0, UseTokensModuleResult.Padding.Medium),
		right = UDim.new(0, UseTokensModuleResult.Size.Size_1200)
	} else nil
	local SizeConstraint = nil
	
	if NoActions then
		local _Vector2 = Vector2.new(0, UseTokensModuleResult.Size.Size_800)
		local CResultEntry = CResult[2]
		
		if CResult[1] ~= _Vector2 then
			CResultEntry = { MinSize = _Vector2 }
			CResult[1] = _Vector2
			CResult[2] = CResultEntry
		end
		SizeConstraint = CResultEntry
	else
		SizeConstraint = nil
	end
	local StepIndicator = nil
	if WithDefaultsModuleResult1.steps then
		local Text = list[2](WithDefaultsModuleResult1.steps.current, WithDefaultsModuleResult1.steps.total)
		local AutoXyTextCaptionMediumTextAlignXLeftTextTruncateEndContentInverseDefault: string = if FlagsModule.FoundationEducationalTooltipRefresh then "auto-xy text-caption-medium text-align-x-left text-truncate-end content-inverse-default" else "auto-xy text-label-small text-align-x-left text-truncate-end content-inverse-default"
		local Config3 = if FlagsModule.FoundationEducationalTooltipMinMediaWidth then nil else Config
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--step-indicator"
		local JsxResult2 = CResult[7]
		
		if CResult[3] ~= Text or CResult[4] ~= AutoXyTextCaptionMediumTextAlignXLeftTextTruncateEndContentInverseDefault or (CResult[5] ~= Config3 or CResult[6] ~= Text1) then
			JsxResult2 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 1,
				Text = Text,
				tag = AutoXyTextCaptionMediumTextAlignXLeftTextTruncateEndContentInverseDefault,
				sizeConstraint = Config3,
				testId = Text1
			})
			CResult[3] = Text
			CResult[4] = AutoXyTextCaptionMediumTextAlignXLeftTextTruncateEndContentInverseDefault
			CResult[5] = Config3
			CResult[6] = Text1
			CResult[7] = JsxResult2
		end
		StepIndicator = JsxResult2
	else
		StepIndicator = nil
	end
	local Header = nil
	if WithDefaultsModuleResult1.title == "" then
		Header = nil
	else
		local Title = WithDefaultsModuleResult1.title
		local Config4 = if FlagsModule.FoundationEducationalTooltipMinMediaWidth then nil else Config
		local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--header"
		local Title1 = WithDefaultsModuleResult.title
		local CResultEntry = CResult[11]
		
		if CResult[8] ~= Title1 or CResult[9] ~= Config4 or CResult[10] ~= Text then
			CResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				tag = "auto-xy text-title-large text-align-x-left text-truncate-split content-inverse-emphasis",
				Text = Title,
				sizeConstraint = Config4,
				testId = Text
			})
			CResult[8] = Title1
			CResult[9] = Config4
			CResult[10] = Text
			CResult[11] = CResultEntry
		end
		Header = CResultEntry
	end
	local Text4 = nil
	if WithDefaultsModuleResult1.text and WithDefaultsModuleResult1.text ~= "" then
		local Text = WithDefaultsModuleResult1.text
		local AutoXyTextBodyMediumTextWrapTextAlignXLeftContentInverseDefault: string = if FlagsModule.FoundationEducationalTooltipMinMediaWidth then "auto-xy text-body-medium text-wrap text-align-x-left content-inverse-default" else "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-inverse-default"
		local Config5 = if FlagsModule.FoundationEducationalTooltipRefresh then if FlagsModule.FoundationEducationalTooltipMinMediaWidth then if WithDefaultsModuleResult1.title == "" then nil else { top = UDim.new(0, UseTokensModuleResult.Size.Size_100) } else { top = UDim.new(0, UseTokensModuleResult.Size.Size_100) } else nil
		local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--text"
		local Text3 = WithDefaultsModuleResult.text
		local JsxResult = CResult[16]
		
		if CResult[12] ~= Text3 or (CResult[13] ~= AutoXyTextBodyMediumTextWrapTextAlignXLeftContentInverseDefault or (CResult[14] ~= Config5 or CResult[15] ~= Text2)) then
			JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 3,
				Text = Text,
				tag = AutoXyTextBodyMediumTextWrapTextAlignXLeftContentInverseDefault,
				padding = Config5,
				testId = Text2
			})
			CResult[12] = Text3
			CResult[13] = AutoXyTextBodyMediumTextWrapTextAlignXLeftContentInverseDefault
			CResult[14] = Config5
			CResult[15] = Text2
			CResult[16] = JsxResult
		end
		Text4 = JsxResult
	else
		Text4 = nil
	end
	local JsxResult1 = CResult[23]
	
	if CResult[17] ~= Config1 or CResult[18] ~= Config2 or CResult[19] ~= SizeConstraint or (CResult[20] ~= StepIndicator or CResult[21] ~= Header or CResult[22] ~= Text4) then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			tag = Config1,
			padding = Config2,
			sizeConstraint = SizeConstraint
		}, {
			StepIndicator = StepIndicator,
			Header = Header,
			Text = Text4
		})
		CResult[17] = Config1
		CResult[18] = Config2
		CResult[19] = SizeConstraint
		CResult[20] = StepIndicator
		CResult[21] = Header
		CResult[22] = Text4
		CResult[23] = JsxResult1
	end
	local Actions = nil
	if WithDefaultsModuleResult1.actions and #WithDefaultsModuleResult1.actions > 0 then
		local RowAlignXRightSizeFull0AutoYPaddingXMediumPaddingBottomMedium: string = if FlagsModule.FoundationEducationalTooltipRefresh then "row align-x-right size-full-0 auto-y padding-x-medium padding-bottom-medium" else "row gap-small size-full-0 auto-y padding-x-medium"
		local config5 = CResult[25]
		
		if CResult[24] ~= RowAlignXRightSizeFull0AutoYPaddingXMediumPaddingBottomMedium then
			config5 = {
				LayoutOrder = 3,
				tag = RowAlignXRightSizeFull0AutoYPaddingXMediumPaddingBottomMedium
			}
			CResult[24] = RowAlignXRightSizeFull0AutoYPaddingXMediumPaddingBottomMedium
			CResult[25] = config5
		end
		local UseMemoResult1 = nil
		if FlagsModule.FoundationEducationalTooltipRefresh then
			local ActionsFillBehavior = WithDefaultsModuleResult1.actionsFillBehavior
			local Text5 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--actions"
			local ActionsFillBehavior1 = WithDefaultsModuleResult.actionsFillBehavior
			local _ = CResult[29]
			local config6 = CResult[30]
			
			if CResult[26] ~= ActionsFillBehavior1 or (CResult[27] ~= UseMemoResult or CResult[28] ~= Text5) then
				local JsxResult4 = ReactCompilerRuntimeModule.jsx(ButtonGroupModule, {
					maxButtonCount = 2,
					buttons = UseMemoResult,
					fillBehavior = ActionsFillBehavior,
					orientation = OrientationModule.Horizontal,
					size = InputSizeModule.Small,
					testId = Text5
				})
				config6 = { ButtonGroup = JsxResult4 }
				CResult[26] = ActionsFillBehavior1
				CResult[27] = UseMemoResult
				CResult[28] = Text5
				CResult[29] = JsxResult4
				CResult[30] = config6
			end
			UseMemoResult1 = config6
		else
			UseMemoResult1 = UseMemoResult
		end
		local Element1 = CResult[33]
		
		if CResult[31] ~= config5 or CResult[32] ~= UseMemoResult1 then
			Element1 = ReactModule.createElement(ViewModule, config5, UseMemoResult1)
			CResult[31] = config5
			CResult[32] = UseMemoResult1
			CResult[33] = Element1
		end
		Actions = Element1
	else
		Actions = nil
	end
	return ReactCompilerRuntimeModule.jsx(PopoverModule.Root, config2, {
		Anchor = Element,
		Content = ReactCompilerRuntimeModule.jsx(PopoverModule.Content, config3, ReactModule.createElement(PresentationContextModule.Provider, Entry, ReactCompilerRuntimeModule.jsx(ViewModule, config4, {
			CloseAffordanceContainer = Folder,
			Media = JsxResult3,
			ContentSection = JsxResult1,
			Actions = Actions
		})))
	})
end))