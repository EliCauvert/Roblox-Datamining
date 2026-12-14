local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Components = Foundation.Components
local _ = require(Components.BaseMenu)
local ViewModule = require(Components.View)
local ConstantsModule = require(Foundation.Constants)
local IconModule = require(Components.Icon)
local InputFieldModule = require(Components.InputField)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local TextModule = require(Components.Text)
local _ = require(Foundation.Components.Types)
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local GetInputTextSizeModule = require(Foundation.Utility.getInputTextSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseDropdownVariantsModule = require(script.Parent.useDropdownVariants)
local ControlStateModule = require(Foundation.Enums.ControlState)
local _ = require(Foundation.Enums.CursorType)
local _ = require(Foundation.Enums.InputSize)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local BuilderIconsModule = require(Parent.BuilderIcons)
local ChevronLargeUp = BuilderIconsModule.Icon.ChevronLargeUp
local ChevronLargeDown = BuilderIconsModule.Icon.ChevronLargeDown
local config = {
	isMenuOpen = false,
	placeholder = "",
	Selectable = true,
	variant = InputVariantModule.Standard
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ReactModule (copy), ControlStateModule (copy), UseDropdownVariantsModule (copy), GetInputTextSizeModule (copy), ViewModule (copy), StateLayerAffordanceModule (copy), BlendTransparenciesModule (copy), ConstantsModule (copy), TextModule (copy), IconModule (copy), ChevronLargeUp (copy), ChevronLargeDown (copy), WithCommonPropsModule (copy), InputFieldModule (copy)
	local Gui = nil
	local UseTokensModuleResult1 = nil
	local OnStateChanged = nil
	local UseDropdownVariantsModuleResult1 = nil
	local Cursor = nil
	local CResult = ReactCompilerRuntimeModule.c(18)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Gui = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(ControlStateModule.Initialize)
	OnStateChanged = UseStateResult2
	local UseDropdownVariantsModuleResult = UseDropdownVariantsModule(UseTokensModuleResult1, Gui.size, Gui.variant, UseStateResult, Gui.item == nil, Gui.hasError or false, Gui.isMenuOpen, UseStateResult == ControlStateModule.Hover)
	UseDropdownVariantsModuleResult1 = UseDropdownVariantsModuleResult
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult1 (ref)
		return {
			radius = UDim.new(0, UseTokensModuleResult1.Radius.Small),
			offset = UseTokensModuleResult1.Size.Size_200,
			borderWidth = UseTokensModuleResult1.Stroke.Thicker
		}
	end, { UseTokensModuleResult1 })
	Cursor = UseMemoResult
	local InputTextSizeModule = GetInputTextSizeModule(Gui.size)
	local HasError = Gui.hasError
	local IsDisabled = Gui.isDisabled
	local Label = Gui.label
	local Hint = Gui.hint
	local Width = Gui.width
	local NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown
	local NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft
	local NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
	local NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp
	local Selectable = WithDefaultsModuleResult.Selectable
	local InputRef = WithDefaultsModuleResult.inputRef
	local IsDisabled1 = WithDefaultsModuleResult.isDisabled
	local IsMenuOpen = WithDefaultsModuleResult.isMenuOpen
	local Item = WithDefaultsModuleResult.item
	local OnActivated = WithDefaultsModuleResult.onActivated
	local Placeholder = WithDefaultsModuleResult.placeholder
	local TestId = WithDefaultsModuleResult.testId
	local CResultEntry: (any) -> any = CResult[16]
	
	if CResult[1] ~= NextSelectionDown or CResult[2] ~= NextSelectionLeft or CResult[3] ~= NextSelectionRight or CResult[4] ~= NextSelectionUp or CResult[5] ~= Selectable or CResult[6] ~= InputRef or CResult[7] ~= IsDisabled1 or CResult[8] ~= IsMenuOpen or CResult[9] ~= Item or CResult[10] ~= OnActivated or CResult[11] ~= Placeholder or CResult[12] ~= TestId or CResult[13] ~= UseTokensModuleResult or CResult[14] ~= UseDropdownVariantsModuleResult or CResult[15] ~= UseMemoResult then
		CResultEntry = function(_)
			-- upvalues: ReactModule (upval), ViewModule (upval), OnStateChanged (ref), Gui (ref), Cursor (ref), StateLayerAffordanceModule (upval), UseDropdownVariantsModuleResult1 (ref), BlendTransparenciesModule (upval), ConstantsModule (upval), TextModule (upval), IconModule (upval), ChevronLargeUp (upval), ChevronLargeDown (upval), UseTokensModuleResult1 (ref)
			return ReactModule.createElement(ViewModule, {
				onStateChanged = OnStateChanged,
				isDisabled = Gui.isDisabled,
				onActivated = Gui.onActivated,
				selection = {
					Selectable = not Gui.isDisabled and Gui.Selectable,
					NextSelectionUp = Gui.NextSelectionUp,
					NextSelectionDown = Gui.NextSelectionDown,
					NextSelectionLeft = Gui.NextSelectionLeft,
					NextSelectionRight = Gui.NextSelectionRight
				},
				cursor = Cursor,
				stateLayer = { affordance = StateLayerAffordanceModule.None },
				backgroundStyle = if UseDropdownVariantsModuleResult1.container.bgStyle then {
					Color3 = UseDropdownVariantsModuleResult1.container.bgStyle.Color3,
					Transparency = if Gui.isDisabled then BlendTransparenciesModule(UseDropdownVariantsModuleResult1.container.bgStyle.Transparency, ConstantsModule.DISABLED_TRANSPARENCY) else UseDropdownVariantsModuleResult1.container.bgStyle.Transparency
				} else nil,
				stroke = if UseDropdownVariantsModuleResult1.container.strokeStyle then {
					Color = UseDropdownVariantsModuleResult1.container.strokeStyle.Color3,
					Transparency = if Gui.isDisabled then BlendTransparenciesModule(UseDropdownVariantsModuleResult1.container.strokeStyle.Transparency, ConstantsModule.DISABLED_TRANSPARENCY) else UseDropdownVariantsModuleResult1.container.strokeStyle.Transparency,
					Thickness = UseDropdownVariantsModuleResult1.container.strokeThickness,
					BorderStrokePosition = Enum.BorderStrokePosition.Inner
				} else nil,
				tag = UseDropdownVariantsModuleResult1.container.tag,
				ref = Gui.inputRef,
				testId = `{Gui.testId}--control`
			}, {
				Text = ReactModule.createElement(TextModule, {
					LayoutOrder = 1,
					Text = if Gui.item then Gui.item.text else Gui.placeholder,
					tag = UseDropdownVariantsModuleResult1.text.tag
				}),
				Arrow = ReactModule.createElement(IconModule, {
					LayoutOrder = 2,
					name = if Gui.isMenuOpen then ChevronLargeUp else ChevronLargeDown,
					size = UseDropdownVariantsModuleResult1.arrow.size,
					style = if Gui.isDisabled then UseTokensModuleResult1.Color.Content.Muted else nil,
					tag = UseDropdownVariantsModuleResult1.text.tag,
					testId = `{Gui.testId}--arrow`
				})
			})
		end
		
		CResult[1] = NextSelectionDown
		CResult[2] = NextSelectionLeft
		CResult[3] = NextSelectionRight
		CResult[4] = NextSelectionUp
		CResult[5] = Selectable
		CResult[6] = InputRef
		CResult[7] = IsDisabled1
		CResult[8] = IsMenuOpen
		CResult[9] = Item
		CResult[10] = OnActivated
		CResult[11] = Placeholder
		CResult[12] = TestId
		CResult[13] = UseTokensModuleResult
		CResult[14] = UseDropdownVariantsModuleResult
		CResult[15] = UseMemoResult
		CResult[16] = CResultEntry
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(Gui, {
		size = InputTextSizeModule,
		hasError = HasError,
		isDisabled = IsDisabled,
		label = Label,
		hint = Hint,
		ref = Ref,
		width = Width,
		input = CResultEntry
	})
	local CResultEntry1 = CResult[18]
	
	if CResult[17] ~= WithCommonPropsModuleResult then
		CResultEntry1 = ReactModule.createElement(InputFieldModule, WithCommonPropsModuleResult)
		CResult[17] = WithCommonPropsModuleResult
		CResult[18] = CResultEntry1
	end
	return CResultEntry1
end))