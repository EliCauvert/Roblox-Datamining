local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local UseMotionFunction = require(Parent.Motion).useMotion
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local Components = Foundation.Components
local InputLabelModule = require(Components.InputLabel)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local InputHintModule = require(script.Parent.InputHint)
local UseInputMotionStatesModule = require(script.Parent.useInputMotionStates)
local UseInputVariantsModule = require(script.Parent.useInputVariants)
local GetInputTextSizeModule = require(Foundation.Utility.getInputTextSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ConstantsModule = require(Foundation.Constants)
local _ = require(Foundation.Enums.CursorType)
local _ = require(Foundation.Providers.Style.Tokens)
local config = {
	Selectable = true,
	testId = "--foundation-internal-input",
	size = require(Foundation.Enums.InputSize).Medium
}
local list = {
	function()
		-- upvalues: StateLayerAffordanceModule (copy)
		return {
			inset = nil,
			mode = nil,
			affordance = StateLayerAffordanceModule.None
		}
	end,
	function(p1)
		return p1.Color3
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseInputVariantsModule (copy), ReactModule (copy), UseInputMotionStatesModule (copy), UseMotionFunction (copy), ConstantsModule (copy), StateLayerAffordanceModule (copy), list (copy), WithCommonPropsModule (copy), DashModule (copy), ViewModule (copy), GetInputTextSizeModule (copy), InputLabelModule (copy), InputHintModule (copy)
	local Gui = nil
	local HasText = nil
	local UseTokensModuleResult = nil
	local IsChecked = nil
	local UseInputMotionStatesModuleResult = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(3)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Gui = WithDefaultsModuleResult
	local Text = Gui.label.text
	local Position = Gui.label.position or Enum.HorizontalAlignment.Right
	HasText = if typeof(Text) == "string" then #Text > 0 else Text ~= nil
	UseTokensModuleResult = UseTokensModule()
	IsChecked = Gui.isChecked or Gui.isIndeterminate
	local UseInputVariantsModuleResult = UseInputVariantsModule(UseTokensModuleResult, Gui.size, Position)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Gui (ref), UseTokensModuleResult (ref)
		return {
			radius = Gui.customVariantProps.cursorRadius or UDim.new(0, 0),
			offset = UseTokensModuleResult.Size.Size_200,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, {
		UseTokensModuleResult,
		HasText,
		Gui.customVariantProps.cursorRadius
	})
	UseInputMotionStatesModuleResult = UseInputMotionStatesModule(UseTokensModuleResult, Gui.customVariantProps.colors)
	local UseMotionResult, UseMotionResult2 = UseMotionFunction(UseInputMotionStatesModuleResult.Default)
	Callback = UseMotionResult2
	ReactModule.useEffect(function()
		-- upvalues: IsChecked (ref), Callback (ref), UseInputMotionStatesModuleResult (ref)
		if IsChecked then
			Callback(UseInputMotionStatesModuleResult.Checked)
			
			return
		else
			Callback(UseInputMotionStatesModuleResult.Default)
		end
	end, { IsChecked, UseInputMotionStatesModuleResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Gui (ref)
		if not Gui.isDisabled then
			Gui.onActivated(not Gui.isChecked)
			
			return
		end
	end, { Gui.isDisabled, Gui.isChecked, Gui.onActivated })
	local Selection = {
		Selectable = not Gui.isDisabled and Gui.Selectable,
		NextSelectionUp = Gui.NextSelectionUp,
		NextSelectionDown = Gui.NextSelectionDown,
		NextSelectionLeft = Gui.NextSelectionLeft,
		NextSelectionRight = Gui.NextSelectionRight
	}
	local config1 = {
		Active = not Gui.isDisabled,
		GroupTransparency = if Gui.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else 0,
		onActivated = UseResult,
		stateLayer = { affordance = StateLayerAffordanceModule.None },
		selection = if HasText then { Selectable = false } else Selection,
		cursor = if HasText then nil else UseMemoResult,
		isDisabled = Gui.isDisabled,
		ref = Ref
	}
	local HasThickness: boolean = Gui.customVariantProps.stroke and Gui.customVariantProps.stroke.thickness ~= nil
	local Thickness = if HasThickness then Gui.customVariantProps.stroke.thickness else UseInputVariantsModuleResult.input.stroke.thickness
	local StrokeStyle = UseMotionResult.strokeStyle
	local StrokeStyle1 = UseMotionResult.strokeStyle
	local config2 = {
		tag = Gui.customVariantProps.tag,
		Size = Gui.customVariantProps.size - UDim2.fromOffset(Thickness, Thickness),
		backgroundStyle = UseMotionResult.backgroundStyle,
		onActivated = UseResult,
		stateLayer = ReactModule.useMemo(list[1], {}),
		stroke = {
			Color = StrokeStyle.map(StrokeStyle, list[2]),
			Transparency = StrokeStyle1.map(StrokeStyle1, function(p2)
				-- upvalues: Gui (ref), HasText (ref), ConstantsModule (upval)
				return if Gui.isDisabled and not HasText then ConstantsModule.DISABLED_TRANSPARENCY else p2.Transparency
			end),
			Thickness = Thickness,
			BorderStrokePosition = Enum.BorderStrokePosition.Inner
		},
		selection = Selection,
		cursor = if HasText then UseMemoResult else nil,
		LayoutOrder = if HasText then if Position == Enum.HorizontalAlignment.Left then 1 else -1 else nil,
		testId = ("" .. tostring(Gui.testId)) .. "--container"
	}
	
	if HasText then
		local JsxResult = if typeof(Text) == "string" then ReactCompilerRuntimeModule.jsx(InputLabelModule, {
			Text = Text,
			textStyle = UseMotionResult.labelStyle,
			size = GetInputTextSizeModule(Gui.size),
			testId = ("" .. tostring(Gui.testId)) .. "--label"
		}) else Text
		local IsNotHintMatch: boolean = Gui.label.hint ~= nil and Gui.label.hint ~= ""
		
		return ReactModule.createElement(ViewModule, WithCommonPropsModule(Gui, DashModule.union({
			tag = UseInputVariantsModuleResult.container.tag,
			padding = {
				top = UseInputVariantsModuleResult.container.padding,
				bottom = UseInputVariantsModuleResult.container.padding,
				left = if Position == Enum.HorizontalAlignment.Right then UseInputVariantsModuleResult.container.padding else nil,
				right = if Position == Enum.HorizontalAlignment.Left then UseInputVariantsModuleResult.container.padding else nil
			}
		}, config1)), {
			Input = ReactModule.createElement(ViewModule, config2, Gui.children),
			InputLabel = if IsNotHintMatch then ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "col gap-xxsmall auto-xy" }, {
				InputLabel = JsxResult,
				Hint = ReactCompilerRuntimeModule.jsx(InputHintModule, {
					LayoutOrder = 2,
					text = Gui.label.hint,
					size = GetInputTextSizeModule(Gui.size),
					testId = ("" .. tostring(Gui.testId)) .. "--hint"
				})
			}) else JsxResult
		})
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(Gui, DashModule.union(config1, config2))
	local Children = Gui.children
	local Children1 = WithDefaultsModuleResult.children
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Children1 or CResult[2] ~= WithCommonPropsModuleResult then
		CResultEntry = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, Children)
		CResult[1] = Children1
		CResult[2] = WithCommonPropsModuleResult
		CResult[3] = CResultEntry
	end
	return CResultEntry
end))