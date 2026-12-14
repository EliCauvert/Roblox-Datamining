local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local AlertActionsModule = require(Foundation.Components.AlertActions)
local AlertConstantsModule = require(Foundation.Components.AlertActions.AlertConstants)
local _ = require(Foundation.Enums.AlertSeverity)
local AlertVariantModule = require(Foundation.Enums.AlertVariant)
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local BuilderIconsModule = require(Parent.BuilderIcons)
local _ = require(Foundation.Enums.ButtonVariant)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local IconVariant = BuilderIconsModule.IconVariant
local InputSizeModule = require(Foundation.Enums.InputSize)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseBreakpointModule = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseSystemBannerVariantsModule = require(script.Parent.useSystemBannerVariants)
local SEVERITYTOICON = AlertConstantsModule.SEVERITY_TO_ICON
local config = {
	testId = "--foundation-system-banner",
	variant = AlertVariantModule.Standard
}
local config1 = {
	[AlertVariantModule.System] = AlertVariantModule.Standard,
	[AlertVariantModule.Feedback] = AlertVariantModule.Standard
}
local list = { { LayoutOrder = 2, tag = "col auto-xy" } }

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), config1 (copy), UseSystemBannerVariantsModule (copy), ReactModule (copy), ReactUtilsModule (copy), UseBreakpointModule (copy), BreakpointModule (copy), AlertActionsModule (copy), WithCommonPropsModule (copy), SEVERITYTOICON (copy), IconModule (copy), IconSizeModule (copy), IconVariant (copy), TextModule (copy), ViewModule (copy), list (copy), CloseAffordanceModule (copy), InputSizeModule (copy), CloseAffordanceVariantModule (copy), PresentationContextModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseTokensModuleResult = nil
	local UseSystemBannerVariantsModuleResult1 = nil
	local Col = nil
	local CResult = ReactCompilerRuntimeModule.c(45)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	UseTokensModuleResult = UseTokensModule()
	local UseSystemBannerVariantsModuleResult = UseSystemBannerVariantsModule(UseTokensModuleResult, config1[WithDefaultsModuleResult1.variant] or WithDefaultsModuleResult1.variant, WithDefaultsModuleResult1.severity)
	UseSystemBannerVariantsModuleResult1 = UseSystemBannerVariantsModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseComposedRefResult = ReactUtilsModule.useComposedRef(p2, UseStateResult2)
	local IsUseBreakpointModuleResultMatch = UseBreakpointModule(UseStateResult) == BreakpointModule.XSmall
	Col = IsUseBreakpointModuleResultMatch
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), AlertActionsModule (upval), WithDefaultsModuleResult1 (ref), Col (ref), UseTokensModuleResult (ref)
		return (ReactModule.createElement(AlertActionsModule, {
			LayoutOrder = 3,
			actions = WithDefaultsModuleResult1.actions,
			testId = `{WithDefaultsModuleResult1.testId}--actions`,
			tag = {
				["row gap-small auto-xy"] = true,
				["align-x-left"] = Col,
				["align-x-right"] = not Col
			},
			padding = if Col then { top = UDim.new(0, UseTokensModuleResult.Gap.Small) } else nil
		}))
	end, {
		WithDefaultsModuleResult1.actions,
		WithDefaultsModuleResult1.testId,
		Col,
		UseTokensModuleResult.Gap.Small
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseSystemBannerVariantsModuleResult1 (ref)
		return {
			colorNamespace = UseSystemBannerVariantsModuleResult1.container.colorNamespace
		}
	end, {
		UseSystemBannerVariantsModuleResult1.container.colorNamespace
	})
	local Tag = UseSystemBannerVariantsModuleResult.container.tag
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= WithDefaultsModuleResult or CResult[2] ~= Tag or CResult[3] ~= UseComposedRefResult then
		local Description = WithDefaultsModuleResult.description
		local Title = WithDefaultsModuleResult.title
		local Tag1 = UseSystemBannerVariantsModuleResult.container.tag
		local CResultEntry1 = CResult[8]
		
		if CResult[5] ~= Description or CResult[6] ~= Title or CResult[7] ~= Tag1 then
			CResultEntry1 = {
				[UseSystemBannerVariantsModuleResult1.container.tag] = true,
				["align-y-center"] = WithDefaultsModuleResult1.title == "" or WithDefaultsModuleResult1.description == nil,
				["align-y-top"] = WithDefaultsModuleResult1.title ~= "" and WithDefaultsModuleResult1.description ~= nil
			}
			CResult[5] = Description
			CResult[6] = Title
			CResult[7] = Tag1
			CResult[8] = CResultEntry1
		end
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult1, { tag = CResultEntry1, ref = UseComposedRefResult })
		CResult[1] = WithDefaultsModuleResult
		CResult[2] = Tag
		CResult[3] = UseComposedRefResult
		CResult[4] = CResultEntry
	end
	local CResultEntry2 = CResult[10]
	
	if CResult[9] ~= UseMemoResult1 then
		CResultEntry2 = { value = UseMemoResult1 }
		CResult[9] = UseMemoResult1
		CResult[10] = CResultEntry2
	end
	local SEVERITYTOICONEntry = SEVERITYTOICON[WithDefaultsModuleResult1.severity]
	local Style = UseSystemBannerVariantsModuleResult1.icon.style
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--icon"
	local Style1 = UseSystemBannerVariantsModuleResult.icon.style
	local CResultEntry3 = CResult[14]
	
	if CResult[11] ~= Style1 or CResult[12] ~= SEVERITYTOICONEntry or CResult[13] ~= Text then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(IconModule, {
			LayoutOrder = 1,
			name = SEVERITYTOICONEntry,
			size = IconSizeModule.Large,
			variant = IconVariant.Filled,
			style = Style,
			testId = Text
		})
		CResult[11] = Style1
		CResult[12] = SEVERITYTOICONEntry
		CResult[13] = Text
		CResult[14] = CResultEntry3
	end
	local CResultEntry4 = CResult[16]
	
	if CResult[15] ~= IsUseBreakpointModuleResultMatch then
		CResultEntry4 = { ["fill auto-xy"] = true, col = Col, row = not Col }
		CResult[15] = IsUseBreakpointModuleResultMatch
		CResult[16] = CResultEntry4
	end
	local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--content"
	local Title2 = nil
	
	if WithDefaultsModuleResult1.title == "" then
		Title2 = nil
	else
		local Title = WithDefaultsModuleResult1.title
		local Style2 = UseSystemBannerVariantsModuleResult1.title.style
		local Tag2 = UseSystemBannerVariantsModuleResult1.title.tag
		local Text11 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--title"
		local Title1 = WithDefaultsModuleResult.title
		local Style21 = UseSystemBannerVariantsModuleResult.title.style
		local Tag21 = UseSystemBannerVariantsModuleResult.title.tag
		local CResultEntry5 = CResult[21]
		
		if CResult[17] ~= Title1 or CResult[18] ~= Style21 or CResult[19] ~= Tag21 or CResult[20] ~= Text11 then
			CResultEntry5 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 1,
				Text = Title,
				textStyle = Style2,
				tag = Tag2,
				testId = Text11
			})
			CResult[17] = Title1
			CResult[18] = Style21
			CResult[19] = Tag21
			CResult[20] = Text11
			CResult[21] = CResultEntry5
		end
		Title2 = CResultEntry5
	end
	local Description2 = nil
	if WithDefaultsModuleResult1.description then
		local Description = WithDefaultsModuleResult1.description
		local Style3 = UseSystemBannerVariantsModuleResult1.description.style
		local Tag3 = UseSystemBannerVariantsModuleResult1.description.tag
		local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--description"
		local Description1 = WithDefaultsModuleResult.description
		local Style31 = UseSystemBannerVariantsModuleResult.description.style
		local Tag31 = UseSystemBannerVariantsModuleResult.description.tag
		local CResultEntry7 = CResult[26]
		
		if CResult[22] ~= Description1 or CResult[23] ~= Style31 or CResult[24] ~= Tag31 or CResult[25] ~= Text2 then
			CResultEntry7 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = Description,
				textStyle = Style3,
				tag = Tag3,
				testId = Text2
			})
			CResult[22] = Description1
			CResult[23] = Style31
			CResult[24] = Tag31
			CResult[25] = Text2
			CResult[26] = CResultEntry7
		end
		Description2 = CResultEntry7
	else
		Description2 = nil
	end
	local UseMemoResult2 = if Col then UseMemoResult else nil
	local _ = CResult[32]
	local CResultEntry8 = CResult[33]
	
	if CResult[27] ~= CResultEntry4 or CResult[28] ~= Text1 or CResult[29] ~= Title2 or CResult[30] ~= Description2 or CResult[31] ~= UseMemoResult2 then
		local Element1 = ReactModule.createElement(ViewModule, list[1], {
			Title = Title2,
			Description = Description2,
			Actions = UseMemoResult2
		})
		CResultEntry8 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = CResultEntry4, testId = Text1 }, { Text = Element1 })
		CResult[27] = CResultEntry4
		CResult[28] = Text1
		CResult[29] = Title2
		CResult[30] = Description2
		CResult[31] = UseMemoResult2
		CResult[32] = Element1
		CResult[33] = CResultEntry8
	end
	local UseMemoResult3 = if Col then nil else UseMemoResult
	local Close = nil
	
	if WithDefaultsModuleResult1.onClose == nil then
		Close = nil
	else
		local OnClose = WithDefaultsModuleResult1.onClose
		local Text3 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--close"
		local OnClose1 = WithDefaultsModuleResult.onClose
		local JsxResult = CResult[36]
		
		if CResult[34] ~= OnClose1 or CResult[35] ~= Text3 then
			JsxResult = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
				LayoutOrder = 4,
				onActivated = OnClose,
				size = InputSizeModule.Small,
				variant = CloseAffordanceVariantModule.Utility,
				testId = Text3
			})
			CResult[34] = OnClose1
			CResult[35] = Text3
			CResult[36] = JsxResult
		end
		Close = JsxResult
	end
	local Element = CResult[42]
	
	if CResult[37] ~= CResultEntry2 or (CResult[38] ~= CResultEntry3 or CResult[39] ~= CResultEntry8 or CResult[40] ~= UseMemoResult3 or CResult[41] ~= Close) then
		Element = ReactModule.createElement(PresentationContextModule.Provider, CResultEntry2, {
			Icon = CResultEntry3,
			Content = CResultEntry8,
			Actions = UseMemoResult3,
			Close = Close
		})
		CResult[37] = CResultEntry2
		CResult[38] = CResultEntry3
		CResult[39] = CResultEntry8
		CResult[40] = UseMemoResult3
		CResult[41] = Close
		CResult[42] = Element
	end
	local CResultEntry6 = CResult[45]
	
	if CResult[43] ~= CResultEntry or CResult[44] ~= Element then
		CResultEntry6 = ReactModule.createElement(ViewModule, CResultEntry, Element)
		CResult[43] = CResultEntry
		CResult[44] = Element
		CResult[45] = CResultEntry6
	end
	return CResultEntry6
end))