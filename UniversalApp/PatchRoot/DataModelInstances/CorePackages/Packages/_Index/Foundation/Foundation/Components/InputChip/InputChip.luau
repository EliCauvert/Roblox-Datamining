local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
local ConstantsModule = require(Foundation.Constants)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseInputChipVariantsModule = require(script.Parent.useInputChipVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	isDisabled = false,
	testId = "--foundation-input-chip",
	size = InputSizeModule.Medium
}

local function InputChip(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), InputChip (copy), WithDefaultsModule (copy), config (copy), UseInputChipVariantsModule (copy), UseTokensModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), TextModule (copy), CloseAffordanceModule (copy), InputSizeModule (copy), CloseAffordanceVariantModule (copy), ViewModule (copy), ReactModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(22, InputChip)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseInputChipVariantsModuleResult = UseInputChipVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size)
	local Tag = UseInputChipVariantsModuleResult.container.tag
	local CgResultEntry = CgResult[4]
	
	if CgResult[1] ~= Ref or CgResult[2] ~= WithDefaultsModuleResult or CgResult[3] ~= Tag then
		CgResultEntry = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseInputChipVariantsModuleResult.container.tag,
			GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
			ref = Ref
		})
		CgResult[1] = Ref
		CgResult[2] = WithDefaultsModuleResult
		CgResult[3] = Tag
		CgResult[4] = CgResultEntry
	end
	local Text = WithDefaultsModuleResult.text
	local ContentStyle = UseInputChipVariantsModuleResult.text.contentStyle
	local Tag1 = UseInputChipVariantsModuleResult.text.tag
	local Padding = UseInputChipVariantsModuleResult.text.padding
	local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--text"
	local CgResultEntry1 = CgResult[10]
	
	if CgResult[5] ~= Text or CgResult[6] ~= ContentStyle or CgResult[7] ~= Padding or CgResult[8] ~= Tag1 or CgResult[9] ~= Text1 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 1,
			Text = Text,
			textStyle = ContentStyle,
			tag = Tag1,
			padding = Padding,
			testId = Text1
		})
		CgResult[5] = Text
		CgResult[6] = ContentStyle
		CgResult[7] = Padding
		CgResult[8] = Tag1
		CgResult[9] = Text1
		CgResult[10] = CgResultEntry1
	end
	local Tag2 = UseInputChipVariantsModuleResult.close.tag
	local Padding1 = UseInputChipVariantsModuleResult.close.padding
	local Text2 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--close-container"
	local OnClose = if WithDefaultsModuleResult.isDisabled then nil else WithDefaultsModuleResult.onClose
	local Selectable = not WithDefaultsModuleResult.isDisabled and nil
	local Text21 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--close"
	local _ = CgResult[17]
	local CgResultEntry2 = CgResult[18]
	
	if CgResult[11] ~= Padding1 or CgResult[12] ~= Tag2 or CgResult[13] ~= Text2 or CgResult[14] ~= OnClose or CgResult[15] ~= Selectable or CgResult[16] ~= Text21 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
			hasPadding = false,
			LayoutOrder = 1,
			onActivated = OnClose,
			size = InputSizeModule.XSmall,
			variant = CloseAffordanceVariantModule.Utility,
			Selectable = Selectable,
			testId = Text21
		})
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			tag = Tag2,
			padding = Padding1,
			testId = Text2
		}, { CloseAffordance = JsxResult })
		CgResult[11] = Padding1
		CgResult[12] = Tag2
		CgResult[13] = Text2
		CgResult[14] = OnClose
		CgResult[15] = Selectable
		CgResult[16] = Text21
		CgResult[17] = JsxResult
		CgResult[18] = CgResultEntry2
	end
	local Element = CgResult[22]
	
	if CgResult[19] ~= CgResultEntry or CgResult[20] ~= CgResultEntry1 or CgResult[21] ~= CgResultEntry2 then
		Element = ReactModule.createElement(ViewModule, CgResultEntry, { Text = CgResultEntry1, Close = CgResultEntry2 })
		CgResult[19] = CgResultEntry
		CgResult[20] = CgResultEntry1
		CgResult[21] = CgResultEntry2
		CgResult[22] = Element
	end
	return Element
end

return ReactModule.memo(ReactModule.forwardRef(InputChip))