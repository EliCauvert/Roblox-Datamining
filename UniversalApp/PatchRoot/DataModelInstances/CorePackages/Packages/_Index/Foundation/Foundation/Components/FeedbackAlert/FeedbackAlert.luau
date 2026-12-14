local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local AlertActionsModule = require(Foundation.Components.AlertActions)
local AlertConstantsModule = require(Foundation.Components.AlertActions.AlertConstants)
local _ = require(Foundation.Enums.AlertSeverity)
local BuilderIconsModule = require(Parent.BuilderIcons)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local ControlStateModule = require(Foundation.Enums.ControlState)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local EscapeRichTextModule = require(Foundation.Utility.escapeRichText)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local IconVariant = BuilderIconsModule.IconVariant
local UseFeedbackAlertVariantsModule = require(script.Parent.useFeedbackAlertVariants)
local config = { testId = "--foundation-feedback-alert" }
local StateLayers = { false }

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseFeedbackAlertVariantsModule (copy), UseTokensModule (copy), ReactUtilsModule (copy), EscapeRichTextModule (copy), ReactModule (copy), ControlStateModule (copy), WithCommonPropsModule (copy), AlertConstantsModule (copy), IconModule (copy), IconSizeModule (copy), IconVariant (copy), TextModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), ViewModule (copy), CloseAffordanceModule (copy), InputSizeModule (copy), CloseAffordanceVariantModule (copy), AlertActionsModule (copy)
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(54)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseFeedbackAlertVariantsModuleResult = UseFeedbackAlertVariantsModule(UseTokensModule(), WithDefaultsModuleResult.severity)
	local UseComposedRefResult = ReactUtilsModule.useComposedRef(p2)
	local EscapeRichTextModuleResult = if WithDefaultsModuleResult.link then EscapeRichTextModule(WithDefaultsModuleResult.link.text) else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback = UseStateResult2
	local CResultEntry: (any) -> () = CResult[2]
	
	if CResult[1] ~= true then
		CResultEntry = function(Hover)
			-- upvalues: Callback (ref), ControlStateModule (upval)
			Callback(Hover == ControlStateModule.Hover)
		end
		
		CResult[1] = true
		CResult[2] = CResultEntry
	end
	local BackgroundStyle = UseFeedbackAlertVariantsModuleResult.backgroundStyle
	local Tag = UseFeedbackAlertVariantsModuleResult.container.tag
	local Stroke = UseFeedbackAlertVariantsModuleResult.stroke
	local CResultEntry1 = CResult[8]
	
	if CResult[3] ~= WithDefaultsModuleResult or CResult[4] ~= BackgroundStyle or CResult[5] ~= Tag or CResult[6] ~= Stroke or CResult[7] ~= UseComposedRefResult then
		CResultEntry1 = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseFeedbackAlertVariantsModuleResult.container.tag,
			stroke = UseFeedbackAlertVariantsModuleResult.stroke,
			backgroundStyle = UseFeedbackAlertVariantsModuleResult.backgroundStyle,
			ref = UseComposedRefResult
		})
		CResult[3] = WithDefaultsModuleResult
		CResult[4] = BackgroundStyle
		CResult[5] = Tag
		CResult[6] = Stroke
		CResult[7] = UseComposedRefResult
		CResult[8] = CResultEntry1
	end
	local Tag1 = UseFeedbackAlertVariantsModuleResult.headerRow.tag
	local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--header"
	local SEVERITYTOICONEntry = AlertConstantsModule.SEVERITY_TO_ICON[WithDefaultsModuleResult.severity]
	local Style = UseFeedbackAlertVariantsModuleResult.icon.style
	local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--icon"
	local CResultEntry2 = CResult[12]
	
	if CResult[9] ~= Style or CResult[10] ~= SEVERITYTOICONEntry or CResult[11] ~= Text1 then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(IconModule, {
			LayoutOrder = 1,
			name = SEVERITYTOICONEntry,
			size = IconSizeModule.Large,
			variant = IconVariant.Filled,
			style = Style,
			testId = Text1
		})
		CResult[9] = Style
		CResult[10] = SEVERITYTOICONEntry
		CResult[11] = Text1
		CResult[12] = CResultEntry2
	end
	local Text2 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--content"
	local Title = WithDefaultsModuleResult.title
	local Tag11 = UseFeedbackAlertVariantsModuleResult.title.tag
	local Text3 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--title"
	local CResultEntry3 = CResult[16]
	
	if CResult[13] ~= Title or CResult[14] ~= Tag11 or CResult[15] ~= Text3 then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 1,
			Text = Title,
			tag = Tag11,
			testId = Text3
		})
		CResult[13] = Title
		CResult[14] = Tag11
		CResult[15] = Text3
		CResult[16] = CResultEntry3
	end
	local Subtitle1 = nil
	if WithDefaultsModuleResult.subtitle then
		local Subtitle = WithDefaultsModuleResult.subtitle
		local Tag2 = UseFeedbackAlertVariantsModuleResult.subtitle.tag
		local Text4 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--subtitle"
		local CResultEntry4 = CResult[20]
		
		if CResult[17] ~= Subtitle or CResult[18] ~= Tag2 or CResult[19] ~= Text4 then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = Subtitle,
				tag = Tag2,
				testId = Text4
			})
			CResult[17] = Subtitle
			CResult[18] = Tag2
			CResult[19] = Text4
			CResult[20] = CResultEntry4
		end
		Subtitle1 = CResultEntry4
	else
		Subtitle1 = nil
	end
	local Separator = nil
	if WithDefaultsModuleResult.link then
		local Text5 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--separator"
		local CResultEntry5 = CResult[22]
		
		if CResult[21] ~= Text5 then
			CResultEntry5 = ReactCompilerRuntimeModule.jsx(TextModule, {
				Text = "·",
				tag = "auto-xy text-body-medium content-default",
				LayoutOrder = 3,
				testId = Text5
			})
			CResult[21] = Text5
			CResult[22] = CResultEntry5
		end
		Separator = CResultEntry5
	else
		Separator = nil
	end
	local Link = nil
	if WithDefaultsModuleResult.link then
		local Text6 = if UseStateResult then ("<u>" .. tostring(EscapeRichTextModuleResult)) .. "</u>" else EscapeRichTextModuleResult
		local Tag3 = UseFeedbackAlertVariantsModuleResult.link.tag
		local StateLayer = StateLayers[1]
		
		if StateLayer == false then
			StateLayer = { affordance = StateLayerAffordanceModule.None }
			StateLayers[1] = StateLayer
		end
		local OnActivated = WithDefaultsModuleResult.link.onActivated
		local Text7 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--link"
		local CResultEntry6 = CResult[27]
		
		if CResult[23] ~= OnActivated or CResult[24] ~= Tag3 or CResult[25] ~= Text6 or CResult[26] ~= Text7 then
			CResultEntry6 = ReactCompilerRuntimeModule.jsx(TextModule, {
				RichText = true,
				LayoutOrder = 4,
				Text = Text6,
				tag = Tag3,
				stateLayer = StateLayer,
				onStateChanged = CResultEntry,
				onActivated = OnActivated,
				testId = Text7
			})
			CResult[23] = OnActivated
			CResult[24] = Tag3
			CResult[25] = Text6
			CResult[26] = Text7
			CResult[27] = CResultEntry6
		end
		Link = CResultEntry6
	else
		Link = nil
	end
	local CResultEntry7 = CResult[33]
	
	if CResult[28] ~= Text2 or CResult[29] ~= CResultEntry3 or CResult[30] ~= Subtitle1 or CResult[31] ~= Separator or CResult[32] ~= Link then
		CResultEntry7 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			tag = "row align-y-center fill gap-xsmall auto-y",
			testId = Text2
		}, {
			Title = CResultEntry3,
			Subtitle = Subtitle1,
			Separator = Separator,
			Link = Link
		})
		CResult[28] = Text2
		CResult[29] = CResultEntry3
		CResult[30] = Subtitle1
		CResult[31] = Separator
		CResult[32] = Link
		CResult[33] = CResultEntry7
	end
	local Close = nil
	if WithDefaultsModuleResult.onClose == nil then
		Close = nil
	else
		local OnClose = WithDefaultsModuleResult.onClose
		local Text8 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--close"
		local CResultEntry71 = CResult[36]
		
		if CResult[34] ~= OnClose or CResult[35] ~= Text8 then
			CResultEntry71 = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
				LayoutOrder = 3,
				onActivated = OnClose,
				size = InputSizeModule.XSmall,
				variant = CloseAffordanceVariantModule.Utility,
				testId = Text8
			})
			CResult[34] = OnClose
			CResult[35] = Text8
			CResult[36] = CResultEntry71
		end
		Close = CResultEntry71
	end
	local JsxResult = CResult[42]
	
	if CResult[37] ~= Tag1 or CResult[38] ~= Text or CResult[39] ~= CResultEntry2 or (CResult[40] ~= CResultEntry7 or CResult[41] ~= Close) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag1, testId = Text }, {
			Icon = CResultEntry2,
			Content = CResultEntry7,
			Close = Close
		})
		CResult[37] = Tag1
		CResult[38] = Text
		CResult[39] = CResultEntry2
		CResult[40] = CResultEntry7
		CResult[41] = Close
		CResult[42] = JsxResult
	end
	local Description1 = nil
	if WithDefaultsModuleResult.description then
		local Description = WithDefaultsModuleResult.description
		local Tag4 = UseFeedbackAlertVariantsModuleResult.description.tag
		local Text9 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--description"
		local CResultEntry8 = CResult[46]
		
		if CResult[43] ~= Description or CResult[44] ~= Tag4 or CResult[45] ~= Text9 then
			CResultEntry8 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = Description,
				tag = Tag4,
				testId = Text9
			})
			CResult[43] = Description
			CResult[44] = Tag4
			CResult[45] = Text9
			CResult[46] = CResultEntry8
		end
		Description1 = CResultEntry8
	else
		Description1 = nil
	end
	local Actions = WithDefaultsModuleResult.actions
	local Text10 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--actions"
	local CResultEntry9 = CResult[49]
	
	if CResult[47] ~= Actions or CResult[48] ~= Text10 then
		CResultEntry9 = ReactCompilerRuntimeModule.jsx(AlertActionsModule, { LayoutOrder = 3, actions = Actions, testId = Text10 })
		CResult[47] = Actions
		CResult[48] = Text10
		CResult[49] = CResultEntry9
	end
	local Element = CResult[54]
	
	if CResult[50] ~= CResultEntry1 or (CResult[51] ~= JsxResult or CResult[52] ~= Description1 or CResult[53] ~= CResultEntry9) then
		Element = ReactModule.createElement(ViewModule, CResultEntry1, {
			HeaderRow = JsxResult,
			Description = Description1,
			Actions = CResultEntry9
		})
		CResult[50] = CResultEntry1
		CResult[51] = JsxResult
		CResult[52] = Description1
		CResult[53] = CResultEntry9
		CResult[54] = Element
	end
	return Element
end))