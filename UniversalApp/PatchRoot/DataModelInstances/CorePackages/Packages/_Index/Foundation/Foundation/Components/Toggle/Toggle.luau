local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local OtterModule = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local Components = Foundation.Components
local InternalInputModule = require(Components.InternalInput)
local KnobModule = require(Components.Knob)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local _ = require(Components.Types)
local UseUncontrolledStateModule = require(Components.InternalInput.useUncontrolledState)
local BuilderIconsModule = require(Parent.BuilderIcons)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local _ = require(Foundation.Enums.ControlState)
local UseToggleVariantsModule = require(script.Parent.useToggleVariants)
local InputSizeModule = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Enums.InputLabelSize)
local InputPlacementModule = require(Foundation.Enums.InputPlacement)
local UseInputGroupDefaultsModule = require(Components.InternalInputGroup.useInputGroupDefaults)
local config = { frequency = 4 }
local config1 = {
	Selectable = true,
	testId = "--foundation-toggle",
	size = InputSizeModule.Medium,
	placement = InputPlacementModule.Start
}
local config2 = { colorNamespace = ColorNamespaceModule.Color }
local list = { false }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseInputGroupDefaultsModule (copy), config1 (copy), UseToggleVariantsModule (copy), UseTokensModule (copy), UseUncontrolledStateModule (copy), InputSizeModule (copy), ReactModule (copy), OtterModule (copy), config (copy), ConstantsModule (copy), WithCommonPropsModule (copy), list (copy), config2 (copy), BuilderIconsModule (copy), KnobModule (copy), PresentationContextModule (copy), InternalInputModule (copy)
	local UseToggleVariantsModuleResult1 = nil
	local UseUncontrolledStateModuleResult = nil
	local v1 = nil
	local Callback = nil
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(16)
	local UseInputGroupDefaultsModuleResult = UseInputGroupDefaultsModule(p1, config1)
	local UseToggleVariantsModuleResult = UseToggleVariantsModule(UseTokensModule(), UseInputGroupDefaultsModuleResult.size)
	UseToggleVariantsModuleResult1 = UseToggleVariantsModuleResult
	local UseUncontrolledStateModuleResult2
	UseUncontrolledStateModuleResult, UseUncontrolledStateModuleResult2 = UseUncontrolledStateModule(UseInputGroupDefaultsModuleResult.isChecked, UseInputGroupDefaultsModuleResult.onActivated)
	local Medium = if UseInputGroupDefaultsModuleResult.size == InputSizeModule.Large then InputSizeModule.Medium else UseInputGroupDefaultsModuleResult.size
	v1 = UseUncontrolledStateModuleResult and 1 or 0
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(v1)
	Callback = UseBindingResult2
	UseRefResult = ReactModule.useRef(nil)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= UseToggleVariantsModuleResult then
		CResultEntry = UseBindingResult.map(UseBindingResult, function(Alpha)
			-- upvalues: UseToggleVariantsModuleResult1 (ref)
			return UseToggleVariantsModuleResult1.knob.offPosition:Lerp(UseToggleVariantsModuleResult1.knob.onPosition, Alpha)
		end)
		CResult[1] = UseToggleVariantsModuleResult
		CResult[2] = CResultEntry
	end
	ReactModule.useEffect(function()
		-- upvalues: OtterModule (upval), v1 (ref), UseRefResult (ref), Callback (ref)
		local SingleMotor = OtterModule.createSingleMotor(v1)
		UseRefResult.current = SingleMotor
		SingleMotor:start()
		SingleMotor:onStep(function(p2)
			-- upvalues: Callback (upval)
			Callback(p2)
		end)
		
		return function()
			-- upvalues: SingleMotor (copy)
			SingleMotor:destroy()
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseUncontrolledStateModuleResult (ref), UseRefResult (ref), OtterModule (upval), config (upval)
		local v2: number = if UseUncontrolledStateModuleResult then 1 else 0
		
		if UseRefResult.current then
			UseRefResult.current:setGoal(OtterModule.spring(v2, config))
		end
	end, { UseUncontrolledStateModuleResult })
	local IsDisabled = UseInputGroupDefaultsModuleResult.isDisabled
	local Label = UseInputGroupDefaultsModuleResult.label
	local INPUTPLACEMENTTOLABELALIGNMENTEntry = ConstantsModule.INPUT_PLACEMENT_TO_LABEL_ALIGNMENT[UseInputGroupDefaultsModuleResult.placement]
	local Hint = UseInputGroupDefaultsModuleResult.hint
	local CResultEntry1 = CResult[6]
	
	if CResult[3] ~= Hint or CResult[4] ~= Label or CResult[5] ~= INPUTPLACEMENTTOLABELALIGNMENTEntry then
		CResultEntry1 = {
			text = Label,
			position = INPUTPLACEMENTTOLABELALIGNMENTEntry,
			hint = Hint
		}
		CResult[3] = Hint
		CResult[4] = Label
		CResult[5] = INPUTPLACEMENTTOLABELALIGNMENTEntry
		CResult[6] = CResultEntry1
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(UseInputGroupDefaultsModuleResult, {
		isChecked = UseUncontrolledStateModuleResult,
		isDisabled = IsDisabled,
		onActivated = UseUncontrolledStateModuleResult2,
		label = CResultEntry1,
		customVariantProps = UseToggleVariantsModuleResult1.input,
		size = UseInputGroupDefaultsModuleResult.size,
		Selectable = UseInputGroupDefaultsModuleResult.Selectable,
		NextSelectionUp = UseInputGroupDefaultsModuleResult.NextSelectionUp,
		NextSelectionDown = UseInputGroupDefaultsModuleResult.NextSelectionDown,
		NextSelectionLeft = UseInputGroupDefaultsModuleResult.NextSelectionLeft,
		NextSelectionRight = UseInputGroupDefaultsModuleResult.NextSelectionRight,
		ref = Ref
	})
	local Entry = list[1]
	
	if Entry == false then
		Entry = { value = config2 }
		list[1] = Entry
	end
	local _Vector2 = Vector2.new(0, 0.5)
	local Icon = nil
	
	if UseUncontrolledStateModuleResult then
		local CResultEntry2 = CResult[8]
		
		if CResult[7] ~= true then
			CResultEntry2 = {
				name = BuilderIconsModule.Icon.Check,
				variant = BuilderIconsModule.IconVariant.Regular
			}
			CResult[7] = true
			CResult[8] = CResultEntry2
		end
		Icon = CResultEntry2
	else
		Icon = nil
	end
	local Text = ("" .. tostring(UseInputGroupDefaultsModuleResult.testId)) .. "--knob"
	local _ = CResult[14]
	local _ = CResult[15]
	local CResultEntry2 = CResult[16]
	
	if CResult[9] ~= Medium or CResult[10] ~= CResultEntry or CResult[11] ~= WithCommonPropsModuleResult or CResult[12] ~= Icon or CResult[13] ~= Text then
		local JsxResult = ReactCompilerRuntimeModule.jsx(KnobModule, {
			hasShadow = false,
			size = Medium,
			AnchorPoint = _Vector2,
			Position = CResultEntry,
			icon = Icon,
			testId = Text
		})
		local Element = ReactModule.createElement(PresentationContextModule.Provider, Entry, { Knob = JsxResult })
		CResultEntry2 = ReactModule.createElement(InternalInputModule, WithCommonPropsModuleResult, Element)
		CResult[9] = Medium
		CResult[10] = CResultEntry
		CResult[11] = WithCommonPropsModuleResult
		CResult[12] = Icon
		CResult[13] = Text
		CResult[14] = JsxResult
		CResult[15] = Element
		CResult[16] = CResultEntry2
	end
	return CResultEntry2
end))