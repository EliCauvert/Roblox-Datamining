local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local Components = Foundation.Components
local IconModule = require(Components.Icon)
local IconButtonModule = require(Components.IconButton)
local InputFieldModule = require(Components.InputField)
local InternalTextInputModule = require(Components.InternalTextInput)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Components.View)
local UseTextInputVariantsModule = require(Foundation.Components.TextInput.useTextInputVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Enums.InputVariant)
local GetInputTextSizeModule = require(Foundation.Utility.getInputTextSize)
local _ = require(Foundation.Enums.ControlState)
local config = {
	testId = "--foundation-text-input",
	size = require(Foundation.Enums.InputSize).Large
}

local function TextInput(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), TextInput (copy), WithDefaultsModule (copy), config (copy), UseTextInputVariantsModule (copy), UseTokensModule (copy), GetInputTextSizeModule (copy), ReactModule (copy), InternalTextInputModule (copy), ViewModule (copy), IconModule (copy), IconButtonModule (copy), WithCommonPropsModule (copy), InputFieldModule (copy)
	local Gui = nil
	local UseTextInputVariantsModuleResult1 = nil
	local CgResult = ReactCompilerRuntimeModule.cg(26, TextInput)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Gui = WithDefaultsModuleResult
	local UseTextInputVariantsModuleResult = UseTextInputVariantsModule(UseTokensModule(), Gui.size, Gui.variant)
	UseTextInputVariantsModuleResult1 = UseTextInputVariantsModuleResult
	local Width = Gui.width
	local Label = Gui.label
	local InputTextSizeModule = GetInputTextSizeModule(Gui.size)
	local IsRequired = Gui.isRequired
	local IsDisabled = Gui.isDisabled
	local HasError = Gui.hasError
	local Hint = Gui.hint
	local TextBoxRef = Gui.textBoxRef
	local NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown
	local NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft
	local NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
	local NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp
	local Selectable = WithDefaultsModuleResult.Selectable
	local FocusBehavior = WithDefaultsModuleResult.focusBehavior
	local HasClearButton = WithDefaultsModuleResult.hasClearButton
	local HasError1 = WithDefaultsModuleResult.hasError
	local IconTrailing = WithDefaultsModuleResult.iconTrailing
	local InputRef = WithDefaultsModuleResult.inputRef
	local IsDisabled1 = WithDefaultsModuleResult.isDisabled
	local LeadingIcon = WithDefaultsModuleResult.leadingIcon
	local OnChanged = WithDefaultsModuleResult.onChanged
	local OnFocusGained = WithDefaultsModuleResult.onFocusGained
	local OnFocusLost = WithDefaultsModuleResult.onFocusLost
	local OnReturnPressed = WithDefaultsModuleResult.onReturnPressed
	local Placeholder = WithDefaultsModuleResult.placeholder
	local Size = WithDefaultsModuleResult.size
	local TestId = WithDefaultsModuleResult.testId
	local Text = WithDefaultsModuleResult.text
	local TextInputType = WithDefaultsModuleResult.textInputType
	local Variant = WithDefaultsModuleResult.variant
	local CgResultEntry: (any) -> any = CgResult[24]
	
	if CgResult[1] ~= NextSelectionDown or CgResult[2] ~= NextSelectionLeft or CgResult[3] ~= NextSelectionRight or CgResult[4] ~= NextSelectionUp or CgResult[5] ~= Selectable or CgResult[6] ~= FocusBehavior or CgResult[7] ~= HasClearButton or CgResult[8] ~= HasError1 or CgResult[9] ~= IconTrailing or CgResult[10] ~= InputRef or CgResult[11] ~= IsDisabled1 or CgResult[12] ~= LeadingIcon or CgResult[13] ~= OnChanged or CgResult[14] ~= OnFocusGained or CgResult[15] ~= OnFocusLost or CgResult[16] ~= OnReturnPressed or CgResult[17] ~= Placeholder or CgResult[18] ~= Size or CgResult[19] ~= TestId or CgResult[20] ~= Text or CgResult[21] ~= TextInputType or CgResult[22] ~= Variant or CgResult[23] ~= UseTextInputVariantsModuleResult then
		CgResultEntry = function(Ref)
			-- upvalues: ReactModule (upval), InternalTextInputModule (upval), Gui (ref), UseTextInputVariantsModuleResult1 (ref), ViewModule (upval), IconModule (upval), IconButtonModule (upval)
			return ReactModule.createElement(InternalTextInputModule, {
				ref = Ref,
				inputRef = Gui.inputRef,
				hasError = Gui.hasError,
				isDisabled = Gui.isDisabled,
				hasClearButton = Gui.hasClearButton,
				text = Gui.text,
				textInputType = Gui.textInputType,
				focusBehavior = Gui.focusBehavior,
				size = Gui.size,
				variant = Gui.variant,
				Selectable = Gui.Selectable,
				NextSelectionUp = Gui.NextSelectionUp,
				NextSelectionDown = Gui.NextSelectionDown,
				NextSelectionLeft = Gui.NextSelectionLeft,
				NextSelectionRight = Gui.NextSelectionRight,
				horizontalPadding = {
					left = UseTextInputVariantsModuleResult1.container.horizontalPadding,
					right = UseTextInputVariantsModuleResult1.container.horizontalPadding
				},
				onChanged = Gui.onChanged,
				onFocus = Gui.onFocusGained,
				onFocusLost = Gui.onFocusLost,
				onReturnPressed = Gui.onReturnPressed,
				placeholder = Gui.placeholder,
				leadingElement = if Gui.leadingIcon then ReactModule.createElement(ViewModule, { tag = "row align-y-center size-0-full auto-x" }, ReactModule.createElement(IconModule, {
					name = Gui.leadingIcon,
					style = UseTextInputVariantsModuleResult1.icon.style,
					size = UseTextInputVariantsModuleResult1.icon.size
				})) else nil,
				trailingElement = if Gui.iconTrailing then ReactModule.createElement(ViewModule, { tag = "row align-y-center size-0-full auto-x" }, if type(Gui.iconTrailing) == "table" and Gui.iconTrailing.onActivated then ReactModule.createElement(IconButtonModule, {
					onActivated = Gui.iconTrailing.onActivated,
					isDisabled = Gui.isDisabled,
					size = UseTextInputVariantsModuleResult1.icon.size,
					icon = Gui.iconTrailing.name,
					testId = `{Gui.testId}--trailing-icon-button`
				}) else ReactModule.createElement(IconModule, {
					name = if type(Gui.iconTrailing) == "table" then Gui.iconTrailing.name else Gui.iconTrailing,
					style = UseTextInputVariantsModuleResult1.icon.style,
					size = UseTextInputVariantsModuleResult1.icon.size
				})) else nil,
				testId = `{Gui.testId}--internal-text-input`
			})
		end
		
		CgResult[1] = NextSelectionDown
		CgResult[2] = NextSelectionLeft
		CgResult[3] = NextSelectionRight
		CgResult[4] = NextSelectionUp
		CgResult[5] = Selectable
		CgResult[6] = FocusBehavior
		CgResult[7] = HasClearButton
		CgResult[8] = HasError1
		CgResult[9] = IconTrailing
		CgResult[10] = InputRef
		CgResult[11] = IsDisabled1
		CgResult[12] = LeadingIcon
		CgResult[13] = OnChanged
		CgResult[14] = OnFocusGained
		CgResult[15] = OnFocusLost
		CgResult[16] = OnReturnPressed
		CgResult[17] = Placeholder
		CgResult[18] = Size
		CgResult[19] = TestId
		CgResult[20] = Text
		CgResult[21] = TextInputType
		CgResult[22] = Variant
		CgResult[23] = UseTextInputVariantsModuleResult
		CgResult[24] = CgResultEntry
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(Gui, {
		width = Width,
		ref = Ref,
		label = Label,
		size = InputTextSizeModule,
		isRequired = IsRequired,
		isDisabled = IsDisabled,
		hasError = HasError,
		hint = Hint,
		textBoxRef = TextBoxRef,
		input = CgResultEntry
	})
	local CgResultEntry1 = CgResult[26]
	
	if CgResult[25] ~= WithCommonPropsModuleResult then
		CgResultEntry1 = ReactModule.createElement(InputFieldModule, WithCommonPropsModuleResult)
		CgResult[25] = WithCommonPropsModuleResult
		CgResult[26] = CgResultEntry1
	end
	return CgResultEntry1
end

return ReactModule.memo(ReactModule.forwardRef(TextInput))