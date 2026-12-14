local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local StatusIndicatorModule = require(Foundation.Components.StatusIndicator)
local _ = require(Foundation.Components.Types)
local BlendColorsModule = require(Foundation.Utility.blendColors)
local GetStateLayerStyleModule = require(Foundation.Components.Interactable.getStateLayerStyle)
local GetStatusIndicatorMaskWidthModule = require(Foundation.Components.StatusIndicator.getStatusIndicatorMaskWidth)
local GetStatusIndicatorSizeModule = require(Foundation.Components.StatusIndicator.getStatusIndicatorSize)
local JoinBindablesModule = require(Foundation.Utility.joinBindables)
local UseIconButtonIndicatorVariantsModule = require(script.Parent.useIconButtonIndicatorVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local _ = require(Foundation.Enums.ControlState)
local IconButtonIndicatorTypeModule = require(Foundation.Enums.IconButtonIndicatorType)
local InputSizeModule = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Enums.StateLayerMode)
local StatusIndicatorVariantModule = require(Foundation.Enums.StatusIndicatorVariant)

return ReactModule.memo(function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ButtonVariantModule (copy), IconButtonIndicatorTypeModule (copy), InputSizeModule (copy), UseIconButtonIndicatorVariantsModule (copy), GetStatusIndicatorSizeModule (copy), GetStatusIndicatorMaskWidthModule (copy), ReactModule (copy), JoinBindablesModule (copy), BlendColorsModule (copy), GetStateLayerStyleModule (copy), StatusIndicatorModule (copy), StatusIndicatorVariantModule (copy)
	local UseTokensModuleResult = nil
	local ControlState = nil
	local Mask = nil
	local CResult = ReactCompilerRuntimeModule.c(12)
	UseTokensModuleResult = UseTokensModule()
	local Indicator = p1.indicator
	local IsNotButtonVariantMatch = p1.buttonVariant ~= ButtonVariantModule.Utility
	local IsButtonVariantMatch = if Indicator.isOverMedia == nil then p1.buttonVariant == ButtonVariantModule.OverMedia else Indicator.isOverMedia
	local Type = Indicator.type or IconButtonIndicatorTypeModule.Activity
	local IsTypeMatch = Type == IconButtonIndicatorTypeModule.Activity
	local IsButtonSizeMatch: boolean = if IsTypeMatch then p1.buttonSize == InputSizeModule.Medium or p1.buttonSize == InputSizeModule.Large else IsTypeMatch
	local Value = if IsButtonSizeMatch then Indicator.value else nil
	local UseIconButtonIndicatorVariantsModuleResult = UseIconButtonIndicatorVariantsModule(UseTokensModuleResult, p1.buttonSize, IsNotButtonVariantMatch, p1.isCircular, Type, Value ~= nil, IsButtonVariantMatch)
	local Rounded = math.round(UseIconButtonIndicatorVariantsModuleResult.offset)
	local NewStatusIndicatorSizeModule = GetStatusIndicatorSizeModule(UseTokensModuleResult, UseIconButtonIndicatorVariantsModuleResult.size, Value ~= nil) / 2 + GetStatusIndicatorMaskWidthModule(UseTokensModuleResult)
	local Smallest = math.min(p1.buttonRadius, p1.buttonHalfSize)
	local NewButtonHalfSize = 1.4142135623730951 * (p1.buttonHalfSize - Smallest) + Smallest
	local IsRoundedBelow: boolean = Rounded + NewStatusIndicatorSizeModule <= p1.buttonHalfSize and 1.4142135623730951 * Rounded + NewStatusIndicatorSizeModule <= NewButtonHalfSize
	ControlState = if not IsNotButtonVariantMatch and IsRoundedBelow then p1.controlState else nil
	Mask = if IsButtonVariantMatch then nil else Indicator.mask or UseTokensModuleResult.Color.Surface.Surface_0
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Mask (ref), ControlState (ref), JoinBindablesModule (upval), p1 (copy), BlendColorsModule (upval), GetStateLayerStyleModule (upval), UseTokensModuleResult (ref)
		return if Mask == nil or ControlState == nil then Mask else JoinBindablesModule({
			mask = Mask,
			state = ControlState,
			mode = p1.stateLayerMode
		}, function(p2)
			-- upvalues: BlendColorsModule (upval), GetStateLayerStyleModule (upval), UseTokensModuleResult (upval)
			return BlendColorsModule(p2.mask, GetStateLayerStyleModule(UseTokensModuleResult, p2.mode, p2.state))
		end)
	end, {
		UseTokensModuleResult,
		Mask,
		ControlState,
		p1.stateLayerMode
	})
	local _Vector2 = Vector2.new(0.5, 0.5)
	local _UDim2 = UDim2.new(0.5, Rounded, 0.5, Rounded * UseIconButtonIndicatorVariantsModuleResult.verticalDirection)
	local Text = ("" .. tostring(p1.testId)) .. "--indicator"
	local JsxResult1 = nil
	
	if Value == nil then
		local Size = UseIconButtonIndicatorVariantsModuleResult.size
		local JsxResult = CResult[5]
		
		if CResult[1] ~= Size or (CResult[2] ~= UseMemoResult or CResult[3] ~= _UDim2 or CResult[4] ~= Text) then
			JsxResult = ReactCompilerRuntimeModule.jsx(StatusIndicatorModule, {
				ZIndex = 2,
				variant = StatusIndicatorVariantModule.Emphasis,
				size = Size,
				mask = UseMemoResult,
				AnchorPoint = _Vector2,
				Position = _UDim2,
				testId = Text
			})
			CResult[1] = Size
			CResult[2] = UseMemoResult
			CResult[3] = _UDim2
			CResult[4] = Text
			CResult[5] = JsxResult
		end
		JsxResult1 = JsxResult
	else
		local Max = Indicator.max
		local Size = UseIconButtonIndicatorVariantsModuleResult.size
		local Max1 = p1.indicator.max
		local JsxResult = CResult[12]
		
		if CResult[6] ~= Max1 or CResult[7] ~= Value or (CResult[8] ~= Size or CResult[9] ~= UseMemoResult or (CResult[10] ~= _UDim2 or CResult[11] ~= Text)) then
			JsxResult = ReactCompilerRuntimeModule.jsx(StatusIndicatorModule, {
				ZIndex = 2,
				value = Value,
				max = Max,
				variant = StatusIndicatorVariantModule.Emphasis,
				size = Size,
				mask = UseMemoResult,
				AnchorPoint = _Vector2,
				Position = _UDim2,
				testId = Text
			})
			CResult[6] = Max1
			CResult[7] = Value
			CResult[8] = Size
			CResult[9] = UseMemoResult
			CResult[10] = _UDim2
			CResult[11] = Text
			CResult[12] = JsxResult
		end
		JsxResult1 = JsxResult
	end
	return JsxResult1
end)