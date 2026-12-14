local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local Components = Foundation.Components
local InputFieldModule = require(Components.InputField)
local InternalTextInputModule = require(Components.InternalTextInput)
local _ = require(Foundation.Components.Types)
local GetInputTextSizeModule = require(Foundation.Utility.getInputTextSize)
local UseTextInputVariantsModule = require(Components.TextInput.useTextInputVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Enums.InputVariant)
local _ = require(Foundation.Enums.ControlState)
local config = {
	numLines = 3,
	testId = "--foundation-text-area",
	size = require(Foundation.Enums.InputSize).Medium
}

local function TextArea(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), TextArea (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseTextInputVariantsModule (copy), GetInputTextSizeModule (copy), ReactModule (copy), InternalTextInputModule (copy), WithCommonPropsModule (copy), InputFieldModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseTokensModuleResult1 = nil
	local UseTextInputVariantsModuleResult1 = nil
	local CgResult = ReactCompilerRuntimeModule.cg(19, TextArea)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseTextInputVariantsModuleResult = UseTextInputVariantsModule(UseTokensModuleResult1, WithDefaultsModuleResult1.size, WithDefaultsModuleResult1.variant)
	UseTextInputVariantsModuleResult1 = UseTextInputVariantsModuleResult
	local Width = if WithDefaultsModuleResult1.width then WithDefaultsModuleResult1.width else nil
	local Label = WithDefaultsModuleResult1.label
	local InputTextSizeModule = GetInputTextSizeModule(WithDefaultsModuleResult1.size)
	local Hint = WithDefaultsModuleResult1.hint
	local HasError = WithDefaultsModuleResult1.hasError
	local IsDisabled = WithDefaultsModuleResult1.isDisabled
	local IsRequired = WithDefaultsModuleResult1.isRequired
	local FocusBehavior = WithDefaultsModuleResult.focusBehavior
	local HasClearButton = WithDefaultsModuleResult.hasClearButton
	local HasError1 = WithDefaultsModuleResult.hasError
	local InputRef = WithDefaultsModuleResult.inputRef
	local IsDisabled1 = WithDefaultsModuleResult.isDisabled
	local NumLines = WithDefaultsModuleResult.numLines
	local OnChanged = WithDefaultsModuleResult.onChanged
	local OnFocusGained = WithDefaultsModuleResult.onFocusGained
	local OnFocusLost = WithDefaultsModuleResult.onFocusLost
	local Placeholder = WithDefaultsModuleResult.placeholder
	local Size = WithDefaultsModuleResult.size
	local TestId = WithDefaultsModuleResult.testId
	local Text = WithDefaultsModuleResult.text
	local Variant = WithDefaultsModuleResult.variant
	local CgResultEntry: (any) -> any = CgResult[17]
	
	if CgResult[1] ~= FocusBehavior or CgResult[2] ~= HasClearButton or CgResult[3] ~= HasError1 or CgResult[4] ~= InputRef or CgResult[5] ~= IsDisabled1 or CgResult[6] ~= NumLines or CgResult[7] ~= OnChanged or CgResult[8] ~= OnFocusGained or CgResult[9] ~= OnFocusLost or CgResult[10] ~= Placeholder or CgResult[11] ~= Size or CgResult[12] ~= TestId or CgResult[13] ~= Text or CgResult[14] ~= Variant or CgResult[15] ~= UseTokensModuleResult or CgResult[16] ~= UseTextInputVariantsModuleResult then
		CgResultEntry = function(Ref)
			-- upvalues: ReactModule (upval), InternalTextInputModule (upval), WithDefaultsModuleResult1 (ref), UseTextInputVariantsModuleResult1 (ref), UseTokensModuleResult1 (ref)
			return ReactModule.createElement(InternalTextInputModule, {
				LayoutOrder = 2,
				inputRef = WithDefaultsModuleResult1.inputRef,
				size = WithDefaultsModuleResult1.size,
				variant = WithDefaultsModuleResult1.variant,
				numLines = WithDefaultsModuleResult1.numLines,
				focusBehavior = WithDefaultsModuleResult1.focusBehavior,
				onFocus = WithDefaultsModuleResult1.onFocusGained,
				onFocusLost = WithDefaultsModuleResult1.onFocusLost,
				onChanged = WithDefaultsModuleResult1.onChanged,
				text = WithDefaultsModuleResult1.text,
				hasError = WithDefaultsModuleResult1.hasError,
				isDisabled = WithDefaultsModuleResult1.isDisabled,
				hasClearButton = WithDefaultsModuleResult1.hasClearButton,
				placeholder = WithDefaultsModuleResult1.placeholder,
				horizontalPadding = {
					left = UseTextInputVariantsModuleResult1.container.horizontalPadding,
					right = UseTextInputVariantsModuleResult1.container.horizontalPadding - UDim.new(0, UseTokensModuleResult1.Size.Size_150)
				},
				ref = Ref,
				testId = `{WithDefaultsModuleResult1.testId}--input`
			})
		end
		
		CgResult[1] = FocusBehavior
		CgResult[2] = HasClearButton
		CgResult[3] = HasError1
		CgResult[4] = InputRef
		CgResult[5] = IsDisabled1
		CgResult[6] = NumLines
		CgResult[7] = OnChanged
		CgResult[8] = OnFocusGained
		CgResult[9] = OnFocusLost
		CgResult[10] = Placeholder
		CgResult[11] = Size
		CgResult[12] = TestId
		CgResult[13] = Text
		CgResult[14] = Variant
		CgResult[15] = UseTokensModuleResult
		CgResult[16] = UseTextInputVariantsModuleResult
		CgResult[17] = CgResultEntry
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
		width = Width,
		label = Label,
		size = InputTextSizeModule,
		hint = Hint,
		hasError = HasError,
		isDisabled = IsDisabled,
		isRequired = IsRequired,
		input = CgResultEntry,
		textBoxRef = WithDefaultsModuleResult1.textBoxRef,
		ref = Ref
	})
	local CgResultEntry1 = CgResult[19]
	
	if CgResult[18] ~= WithCommonPropsModuleResult then
		CgResultEntry1 = ReactModule.createElement(InputFieldModule, WithCommonPropsModuleResult)
		CgResult[18] = WithCommonPropsModuleResult
		CgResult[19] = CgResultEntry1
	end
	return CgResultEntry1
end

return ReactModule.memo(ReactModule.forwardRef(TextArea))