local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local Components = Foundation.Components
local HintTextModule = require(Components.HintText)
local InputLabelModule = require(Components.InputLabel)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ConstantsModule = require(Foundation.Constants)
local config = {
	testId = "--foundation-input-field",
	size = require(Foundation.Enums.InputLabelSize).Small
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseScaledValueModule (copy), ConstantsModule (copy), ReactModule (copy), WithCommonPropsModule (copy), InputLabelModule (copy), ViewModule (copy), HintTextModule (copy)
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(15)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseScaledValueModuleResult = UseScaledValueModule(ConstantsModule.DEFAULT_INPUT_FIELD_WIDTH_PIXELS)
	UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (ref)
		if UseRefResult.current and not UseRefResult.current.getIsFocused() then
			UseRefResult.current.focus()
		end
	end, {})
	ReactModule.useImperativeHandle(WithDefaultsModuleResult.textBoxRef, function()
		-- upvalues: UseRefResult (ref)
		return if UseRefResult.current then {
			focus = UseRefResult.current.focus,
			releaseFocus = UseRefResult.current.releaseFocus,
			getIsFocused = UseRefResult.current.getIsFocused,
			getCursorPosition = UseRefResult.current.getCursorPosition,
			getSelectionStart = UseRefResult.current.getSelectionStart,
			setCursorPosition = UseRefResult.current.setCursorPosition,
			setSelectionStart = UseRefResult.current.setSelectionStart
		} else nil
	end, {})
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = "col gap-small auto-y",
		Size = if WithDefaultsModuleResult.width then UDim2.new(WithDefaultsModuleResult.width, UDim.new(0, 0)) else UDim2.fromOffset(UseScaledValueModuleResult, 0),
		ref = Ref
	})
	local JsxResult = if #WithDefaultsModuleResult.label > 0 then ReactCompilerRuntimeModule.jsx(InputLabelModule, {
		LayoutOrder = 1,
		Text = WithDefaultsModuleResult.label,
		size = WithDefaultsModuleResult.size,
		isRequired = WithDefaultsModuleResult.isRequired,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		onActivated = UseResult,
		testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--label"
	}) else nil
	local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--input-wrapper"
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= Text then
		CResultEntry = {
			tag = "size-full-0 auto-y",
			LayoutOrder = 2,
			testId = Text
		}
		CResult[1] = Text
		CResult[2] = CResultEntry
	end
	local InputResult = WithDefaultsModuleResult.input(UseRefResult)
	local CResultEntry1 = CResult[5]
	
	if CResult[3] ~= CResultEntry or CResult[4] ~= InputResult then
		CResultEntry1 = ReactModule.createElement(ViewModule, CResultEntry, { Input = InputResult })
		CResult[3] = CResultEntry
		CResult[4] = InputResult
		CResult[5] = CResultEntry1
	end
	local Hint1 = nil
	if WithDefaultsModuleResult.hint then
		local Hint = WithDefaultsModuleResult.hint
		local HasError = WithDefaultsModuleResult.hasError
		local IsDisabled = WithDefaultsModuleResult.isDisabled
		local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--hint"
		local CResultEntry2 = CResult[10]
		
		if CResult[6] ~= HasError or CResult[7] ~= Hint or CResult[8] ~= IsDisabled or CResult[9] ~= Text1 then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(HintTextModule, {
				LayoutOrder = 3,
				text = Hint,
				hasError = HasError,
				isDisabled = IsDisabled,
				testId = Text1
			})
			CResult[6] = HasError
			CResult[7] = Hint
			CResult[8] = IsDisabled
			CResult[9] = Text1
			CResult[10] = CResultEntry2
		end
		Hint1 = CResultEntry2
	else
		Hint1 = nil
	end
	local Element = CResult[15]
	
	if CResult[11] ~= WithCommonPropsModuleResult or CResult[12] ~= JsxResult or CResult[13] ~= CResultEntry1 or CResult[14] ~= Hint1 then
		Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, {
			Label = JsxResult,
			InputWrapper = CResultEntry1,
			Hint = Hint1
		})
		CResult[11] = WithCommonPropsModuleResult
		CResult[12] = JsxResult
		CResult[13] = CResultEntry1
		CResult[14] = Hint1
		CResult[15] = Element
	end
	return Element
end))