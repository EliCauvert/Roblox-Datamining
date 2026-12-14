local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local Components = Foundation.Components
local IconModule = require(Components.Icon)
local InternalTextInputModule = require(Components.InternalTextInput)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local ConstantsModule = require(Foundation.Constants)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTextInputVariantsModule = require(Foundation.Components.TextInput.useTextInputVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local RadiusModule = require(Foundation.Enums.Radius)
local SearchInputShapeModule = require(Foundation.Enums.SearchInputShape)
local config = {
	[SearchInputShapeModule.Pill] = RadiusModule.Circle,
	[SearchInputShapeModule.Box] = RadiusModule.None
}
local config1 = {
	hasClearButton = true,
	testId = "--foundation-search-input",
	size = InputSizeModule.Medium,
	variant = InputVariantModule.Standard,
	shape = SearchInputShapeModule.Pill
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), UseTokensModule (copy), UseTextInputVariantsModule (copy), UseScaledValueModule (copy), ConstantsModule (copy), ReactModule (copy), WithCommonPropsModule (copy), config (copy), TranslatorModule (copy), IconModule (copy), BuilderIconsModule (copy), ViewModule (copy), InternalTextInputModule (copy)
	local UseTokensModuleResult = nil
	local UseTextInputVariantsModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(28)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	UseTokensModuleResult = UseTokensModule()
	local UseTextInputVariantsModuleResult = UseTextInputVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant)
	UseTextInputVariantsModuleResult1 = UseTextInputVariantsModuleResult
	local UseScaledValueModuleResult = UseScaledValueModule(ConstantsModule.DEFAULT_INPUT_FIELD_WIDTH_PIXELS)
	local UseMemoResult = ReactModule.useMemo(function(): UDim2
		-- upvalues: UseTextInputVariantsModuleResult1 (ref), UseTokensModuleResult (ref)
		return UDim2.fromOffset(0, (UseTextInputVariantsModuleResult1.container.minHeight - UseTokensModuleResult.Stroke.Standard) / 2)
	end, {
		UseTextInputVariantsModuleResult1.container.minHeight,
		UseTokensModuleResult.Stroke.Standard
	})
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= WithDefaultsModuleResult or CResult[2] ~= UseScaledValueModuleResult then
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = "auto-y",
			Size = if WithDefaultsModuleResult.width then UDim2.new(WithDefaultsModuleResult.width, UDim.new(0, 0)) else UDim2.new(UDim.new(0, UseScaledValueModuleResult), UDim.new(0, 0))
		})
		CResult[1] = WithDefaultsModuleResult
		CResult[2] = UseScaledValueModuleResult
		CResult[3] = CResultEntry
	end
	local HasError = WithDefaultsModuleResult.hasError
	local IsDisabled = WithDefaultsModuleResult.isDisabled
	local HasClearButton = WithDefaultsModuleResult.hasClearButton
	local Text = WithDefaultsModuleResult.text
	local Size = WithDefaultsModuleResult.size
	local Entry = config[WithDefaultsModuleResult.shape]
	local Variant = WithDefaultsModuleResult.variant
	local HorizontalPadding = UseTextInputVariantsModuleResult1.container.horizontalPadding
	local HorizontalPadding1 = UseTextInputVariantsModuleResult1.container.horizontalPadding
	local HorizontalPadding2 = UseTextInputVariantsModuleResult.container.horizontalPadding
	local CResultEntry1 = CResult[5]
	
	if CResult[4] ~= HorizontalPadding2 then
		CResultEntry1 = { left = HorizontalPadding, right = HorizontalPadding1 }
		CResult[4] = HorizontalPadding2
		CResult[5] = CResultEntry1
	end
	local OnChanged = WithDefaultsModuleResult.onChanged
	local OnFocusGained = WithDefaultsModuleResult.onFocusGained
	local OnFocusLost = WithDefaultsModuleResult.onFocusLost
	local Placeholder = if WithDefaultsModuleResult.placeholder then WithDefaultsModuleResult.placeholder else TranslatorModule.FormatByKey(TranslatorModule, "CommonUI.Controls.Action.Search")
	local Size1 = WithDefaultsModuleResult.size
	local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--search-icon"
	local _ = CResult[9]
	local CResultEntry2 = CResult[10]
	
	if CResult[6] ~= Size1 or CResult[7] ~= UseMemoResult or CResult[8] ~= Text1 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(IconModule, {
			name = BuilderIconsModule.Icon.MagnifyingGlass,
			size = Size1,
			testId = Text1
		})
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "anchor-center-left auto-xy",
			Position = UseMemoResult
		}, { Icon = JsxResult })
		CResult[6] = Size1
		CResult[7] = UseMemoResult
		CResult[8] = Text1
		CResult[9] = JsxResult
		CResult[10] = CResultEntry2
	end
	local Text2 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--input"
	local _ = CResult[27]
	local Element = CResult[28]
	
	if CResult[11] ~= Ref or CResult[12] ~= HasClearButton or CResult[13] ~= HasError or CResult[14] ~= IsDisabled or CResult[15] ~= OnChanged or CResult[16] ~= OnFocusGained or CResult[17] ~= OnFocusLost or CResult[18] ~= Size1 or (CResult[19] ~= Text or CResult[20] ~= Variant or CResult[21] ~= CResultEntry or CResult[22] ~= Entry or CResult[23] ~= CResultEntry1 or CResult[24] ~= Placeholder or CResult[25] ~= CResultEntry2 or CResult[26] ~= Text2) then
		local JsxResult = ReactCompilerRuntimeModule.jsx(InternalTextInputModule, {
			ref = Ref,
			hasError = HasError,
			isDisabled = IsDisabled,
			hasClearButton = HasClearButton,
			text = Text,
			size = Size,
			radius = Entry,
			variant = Variant,
			horizontalPadding = CResultEntry1,
			onChanged = OnChanged,
			onFocus = OnFocusGained,
			onFocusLost = OnFocusLost,
			placeholder = Placeholder,
			leadingElement = CResultEntry2,
			testId = Text2
		})
		Element = ReactModule.createElement(ViewModule, CResultEntry, { Input = JsxResult })
		CResult[11] = Ref
		CResult[12] = HasClearButton
		CResult[13] = HasError
		CResult[14] = IsDisabled
		CResult[15] = OnChanged
		CResult[16] = OnFocusGained
		CResult[17] = OnFocusLost
		CResult[18] = Size1
		CResult[19] = Text
		CResult[20] = Variant
		CResult[21] = CResultEntry
		CResult[22] = Entry
		CResult[23] = CResultEntry1
		CResult[24] = Placeholder
		CResult[25] = CResultEntry2
		CResult[26] = Text2
		CResult[27] = JsxResult
		CResult[28] = Element
	end
	return Element
end))