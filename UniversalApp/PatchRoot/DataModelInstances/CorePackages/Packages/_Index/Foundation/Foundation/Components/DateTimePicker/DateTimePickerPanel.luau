local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DateTimeCalendarConstantsModule = require(script.Parent.Utilities.DateTimeCalendarConstants)
local DateTimeLayoutUtilitiesModule = require(script.Parent.Utilities.DateTimeLayoutUtilities)
local ButtonModule = require(Foundation.Components.Button)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local DividerModule = require(Foundation.Components.Divider)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local JsxResults = {
	{
		LayoutOrder = 2,
		tag = "row align-x-right grow gap-small auto-y"
	},
	false
}

local function DateTimePickerPanel(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), DateTimePickerPanel (copy), UseTokensModule (copy), UseScaledValueModule (copy), DateTimeLayoutUtilitiesModule (copy), TranslatorModule (copy), ButtonModule (copy), ButtonVariantModule (copy), ReactModule (copy), ViewModule (copy), JsxResults (copy), DateTimeCalendarConstantsModule (copy), DividerModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(34, DateTimePickerPanel)
	local UseTokensModuleResult = UseTokensModule()
	local UseScaledValueModuleResult: number = UseScaledValueModule(DateTimeLayoutUtilitiesModule.PANE_WIDTH)
	local UseScaledValueModuleResult1 = UseScaledValueModule(DateTimeLayoutUtilitiesModule.CALENDAR_WIDTH)
	local UseScaledValueModuleResult2 = UseScaledValueModule(DateTimeLayoutUtilitiesModule.TIME_LIST_WIDTH)
	local Text = ("" .. tostring(p1.testId)) .. "--apply-button"
	local CommonUIControlsActionApply = TranslatorModule.FormatByKey(TranslatorModule, "CommonUI.Controls.Action.Apply")
	local CgResultEntry = CgResult[5]
	
	if CgResult[1] ~= p1.isApplyButtonDisabled or CgResult[2] ~= p1.onApply or CgResult[3] ~= Text or CgResult[4] ~= CommonUIControlsActionApply then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ButtonModule, {
			LayoutOrder = 2,
			isDisabled = p1.isApplyButtonDisabled,
			onActivated = p1.onApply,
			testId = Text,
			text = CommonUIControlsActionApply,
			variant = ButtonVariantModule.Emphasis
		})
		local OnApply = p1.onApply
		CgResult[1] = p1.isApplyButtonDisabled
		CgResult[2] = OnApply
		CgResult[3] = Text
		CgResult[4] = CommonUIControlsActionApply
		CgResult[5] = CgResultEntry
	end
	local Text1 = ("" .. tostring(p1.testId)) .. "--cancel-button"
	local CommonUIControlsActionCancel = TranslatorModule.FormatByKey(TranslatorModule, "CommonUI.Controls.Action.Cancel")
	local CgResultEntry1 = CgResult[9]
	
	if CgResult[6] ~= p1.onCancel or CgResult[7] ~= Text1 or CgResult[8] ~= CommonUIControlsActionCancel then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ButtonModule, {
			LayoutOrder = 3,
			onActivated = p1.onCancel,
			testId = Text1,
			text = CommonUIControlsActionCancel,
			variant = ButtonVariantModule.Standard
		})
		CgResult[6] = p1.onCancel
		CgResult[7] = Text1
		CgResult[8] = CommonUIControlsActionCancel
		CgResult[9] = CgResultEntry1
	end
	local PaddingXLargePaddingYLarge: string = if p1.isSectioned then "padding-x-large padding-y-large" else "padding-top-large"
	local Actions = nil
	
	if p1.showReset and p1.onReset then
		local Text2 = "row align-y-center gap-small size-full-0 auto-y " .. tostring(PaddingXLargePaddingYLarge)
		local Text11 = ("" .. tostring(p1.testId)) .. "--reset-button"
		local CommonUIControlsActionResetAll = TranslatorModule.FormatByKey(TranslatorModule, "CommonUI.Controls.Action.ResetAll")
		local CgResultEntry2 = CgResult[18]
		
		if CgResult[14] ~= p1.isResetButtonDisabled or CgResult[15] ~= p1.onReset or CgResult[16] ~= Text11 or CgResult[17] ~= CommonUIControlsActionResetAll then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(ButtonModule, {
				LayoutOrder = 1,
				isDisabled = p1.isResetButtonDisabled,
				onActivated = p1.onReset,
				testId = Text11,
				text = CommonUIControlsActionResetAll,
				variant = ButtonVariantModule.Utility
			})
			local OnReset = p1.onReset
			CgResult[14] = p1.isResetButtonDisabled
			CgResult[15] = OnReset
			CgResult[16] = Text11
			CgResult[17] = CommonUIControlsActionResetAll
			CgResult[18] = CgResultEntry2
		end
		local CgResultEntry4 = CgResult[21]
		
		if CgResult[19] ~= CgResultEntry or CgResult[20] ~= CgResultEntry1 then
			CgResultEntry4 = ReactModule.createElement(ViewModule, JsxResults[1], {
				ApplyButton = CgResultEntry,
				CancelButton = CgResultEntry1
			})
			CgResult[19] = CgResultEntry
			CgResult[20] = CgResultEntry1
			CgResult[21] = CgResultEntry4
		end
		local CgResultEntry5 = CgResult[25]
		
		if CgResult[22] ~= Text2 or CgResult[23] ~= CgResultEntry2 or CgResult[24] ~= CgResultEntry4 then
			CgResultEntry5 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 3, tag = Text2 }, {
				ResetButton = CgResultEntry2,
				PrimaryActions = CgResultEntry4
			})
			CgResult[22] = Text2
			CgResult[23] = CgResultEntry2
			CgResult[24] = CgResultEntry4
			CgResult[25] = CgResultEntry5
		end
		Actions = CgResultEntry5
	else
		local Text2 = "row flex-fill gap-small size-full-0 auto-y " .. tostring(PaddingXLargePaddingYLarge)
		local CgResultEntry3 = CgResult[13]
		
		if CgResult[10] ~= CgResultEntry or CgResult[11] ~= CgResultEntry1 or CgResult[12] ~= Text2 then
			CgResultEntry3 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 3, tag = Text2 }, {
				ApplyButton = CgResultEntry,
				CancelButton = CgResultEntry1
			})
			CgResult[10] = CgResultEntry
			CgResult[11] = CgResultEntry1
			CgResult[12] = Text2
			CgResult[13] = CgResultEntry3
		end
		Actions = CgResultEntry3
	end
	local NewUseScaledValueModuleResult = 2 * UseScaledValueModuleResult + 3 * UseTokensModuleResult.Padding.Large
	local ContentWidth = DateTimeLayoutUtilitiesModule.computeSingleWithTimeLayout(UseScaledValueModuleResult1, UseScaledValueModuleResult2, UseTokensModuleResult, DateTimeCalendarConstantsModule.NUM_CALENDAR_GRID_ROWS).contentWidth
	local XOffset = if p1.sectionedLayout == "dual" then NewUseScaledValueModuleResult elseif p1.sectionedLayout == "singleWithTime" then ContentWidth else nil
	local IsIsSectioned = p1.isSectioned == true
	local HasSectionedLayout: boolean = IsIsSectioned and p1.sectionedLayout ~= nil
	local _UDim2 = if XOffset then UDim2.fromOffset(XOffset, 0) else nil
	local CgResultEntry6 = CgResult[28]
	
	if CgResult[26] ~= IsIsSectioned or CgResult[27] ~= HasSectionedLayout then
		CgResultEntry6 = {
			col = true,
			["bg-surface-200"] = true,
			["stroke-default"] = true,
			["radius-large"] = true,
			["auto-y"] = HasSectionedLayout,
			["auto-xy"] = not HasSectionedLayout,
			clip = IsIsSectioned,
			["padding-large"] = not IsIsSectioned
		}
		CgResult[26] = IsIsSectioned
		CgResult[27] = HasSectionedLayout
		CgResult[28] = CgResultEntry6
	end
	local ActionsDivider = nil
	if p1.isSectioned then
		local JsxResult = JsxResults[2]
		
		if JsxResult == false then
			JsxResult = ReactCompilerRuntimeModule.jsx(DividerModule, { LayoutOrder = 2 })
			JsxResults[2] = JsxResult
		end
		ActionsDivider = JsxResult
	else
		ActionsDivider = nil
	end
	local CgResultEntry7 = CgResult[34]
	
	if CgResult[29] ~= p1.children or CgResult[30] ~= Actions or CgResult[31] ~= _UDim2 or CgResult[32] ~= CgResultEntry6 or CgResult[33] ~= ActionsDivider then
		CgResultEntry7 = ReactCompilerRuntimeModule.jsx(ViewModule, { Size = _UDim2, tag = CgResultEntry6 }, {
			Content = p1.children,
			ActionsDivider = ActionsDivider,
			Actions = Actions
		})
		CgResult[29] = p1.children
		CgResult[30] = Actions
		CgResult[31] = _UDim2
		CgResult[32] = CgResultEntry6
		CgResult[33] = ActionsDivider
		CgResult[34] = CgResultEntry7
	end
	return CgResultEntry7
end

return DateTimePickerPanel