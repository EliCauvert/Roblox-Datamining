local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local Components = Foundation.Components
local InternalInputModule = require(Components.InternalInput)
local TextModule = require(Components.Text)
local _ = require(Components.Types)
local UseUncontrolledStateModule = require(Components.InternalInput.useUncontrolledState)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local UseCheckboxVariantsModule = require(script.Parent.useCheckboxVariants)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputPlacementModule = require(Foundation.Enums.InputPlacement)
local UseInputGroupDefaultsModule = require(Components.InternalInputGroup.useInputGroupDefaults)
local config = {
	Selectable = true,
	testId = "--foundation-checkbox",
	size = InputSizeModule.Medium,
	placement = InputPlacementModule.Start
}
local FontStyles = { false }

local function Checkbox(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Checkbox (copy), UseInputGroupDefaultsModule (copy), config (copy), UseCheckboxVariantsModule (copy), UseTokensModule (copy), UseUncontrolledStateModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), BuilderIconsModule (copy), FontStyles (copy), TextModule (copy), ReactModule (copy), InternalInputModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(21, Checkbox)
	local UseInputGroupDefaultsModuleResult = UseInputGroupDefaultsModule(p1, config)
	local UseCheckboxVariantsModuleResult = UseCheckboxVariantsModule(UseTokensModule(), UseInputGroupDefaultsModuleResult.size)
	local UseUncontrolledStateModuleResult, UseUncontrolledStateModuleResult2 = UseUncontrolledStateModule(UseInputGroupDefaultsModuleResult.isChecked, UseInputGroupDefaultsModuleResult.onActivated)
	local IsIndeterminate = UseInputGroupDefaultsModuleResult.isIndeterminate or false
	local Input = UseCheckboxVariantsModuleResult.input
	local CgResultEntry = CgResult[7]
	
	if CgResult[1] ~= Ref or CgResult[2] ~= UseInputGroupDefaultsModuleResult or CgResult[3] ~= Input or CgResult[4] ~= UseUncontrolledStateModuleResult or CgResult[5] ~= UseUncontrolledStateModuleResult2 or CgResult[6] ~= IsIndeterminate then
		local IsDisabled = UseInputGroupDefaultsModuleResult.isDisabled
		local Label = UseInputGroupDefaultsModuleResult.label
		local INPUTPLACEMENTTOLABELALIGNMENTEntry = ConstantsModule.INPUT_PLACEMENT_TO_LABEL_ALIGNMENT[UseInputGroupDefaultsModuleResult.placement]
		local Hint = UseInputGroupDefaultsModuleResult.hint
		local CgResultEntry1 = CgResult[11]
		
		if CgResult[8] ~= Hint or CgResult[9] ~= Label or CgResult[10] ~= INPUTPLACEMENTTOLABELALIGNMENTEntry then
			CgResultEntry1 = {
				text = Label,
				position = INPUTPLACEMENTTOLABELALIGNMENTEntry,
				hint = Hint
			}
			CgResult[8] = Hint
			CgResult[9] = Label
			CgResult[10] = INPUTPLACEMENTTOLABELALIGNMENTEntry
			CgResult[11] = CgResultEntry1
		end
		CgResultEntry = WithCommonPropsModule(UseInputGroupDefaultsModuleResult, {
			isChecked = UseUncontrolledStateModuleResult,
			isIndeterminate = IsIndeterminate,
			isDisabled = IsDisabled,
			onActivated = UseUncontrolledStateModuleResult2,
			label = CgResultEntry1,
			customVariantProps = UseCheckboxVariantsModuleResult.input,
			size = UseInputGroupDefaultsModuleResult.size,
			Selectable = UseInputGroupDefaultsModuleResult.Selectable,
			NextSelectionUp = UseInputGroupDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = UseInputGroupDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = UseInputGroupDefaultsModuleResult.NextSelectionLeft,
			NextSelectionRight = UseInputGroupDefaultsModuleResult.NextSelectionRight,
			ref = Ref
		})
		CgResult[1] = Ref
		CgResult[2] = UseInputGroupDefaultsModuleResult
		CgResult[3] = Input
		CgResult[4] = UseUncontrolledStateModuleResult
		CgResult[5] = UseUncontrolledStateModuleResult2
		CgResult[6] = IsIndeterminate
		CgResult[7] = CgResultEntry
	end
	local Checkmark = nil
	if UseUncontrolledStateModuleResult or IsIndeterminate then
		local Minus = if IsIndeterminate then BuilderIconsModule.Icon.Minus else BuilderIconsModule.Icon.Check
		local BuilderIconsModuleFontEntry = BuilderIconsModule.Font[BuilderIconsModule.IconVariant.Filled]
		local CgResultEntry2 = CgResult[13]
		
		if CgResult[12] ~= BuilderIconsModuleFontEntry then
			CgResultEntry2 = FontStyles[1]
			
			if CgResultEntry2 == false then
				CgResultEntry2 = { Font = BuilderIconsModuleFontEntry }
				FontStyles[1] = CgResultEntry2
			end
			CgResult[12] = BuilderIconsModuleFontEntry
			CgResult[13] = CgResultEntry2
		end
		local Tag = UseCheckboxVariantsModuleResult.checkmark.tag
		local Text = ("" .. tostring(UseInputGroupDefaultsModuleResult.testId)) .. "--checkmark"
		local CgResultEntry3 = CgResult[18]
		
		if CgResult[14] ~= Tag or CgResult[15] ~= Minus or CgResult[16] ~= CgResultEntry2 or CgResult[17] ~= Text then
			CgResultEntry3 = ReactCompilerRuntimeModule.jsx(TextModule, {
				TextScaled = true,
				Text = Minus,
				fontStyle = CgResultEntry2,
				tag = Tag,
				testId = Text
			})
			CgResult[14] = Tag
			CgResult[15] = Minus
			CgResult[16] = CgResultEntry2
			CgResult[17] = Text
			CgResult[18] = CgResultEntry3
		end
		Checkmark = CgResultEntry3
	else
		Checkmark = nil
	end
	local CgResultEntry4 = CgResult[21]
	
	if CgResult[19] ~= CgResultEntry or CgResult[20] ~= Checkmark then
		CgResultEntry4 = ReactModule.createElement(InternalInputModule, CgResultEntry, { Checkmark = Checkmark })
		CgResult[19] = CgResultEntry
		CgResult[20] = Checkmark
		CgResult[21] = CgResultEntry4
	end
	return CgResultEntry4
end

return ReactModule.memo(ReactModule.forwardRef(Checkbox))