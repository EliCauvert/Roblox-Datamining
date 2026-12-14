local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local StatusIndicatorModule = require(Foundation.Components.StatusIndicator)
local StatusIndicatorSizeModule = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariantModule = require(Foundation.Enums.StatusIndicatorVariant)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetStatusIndicatorSizeModule = require(Foundation.Components.StatusIndicator.getStatusIndicatorSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local _Vector2 = Vector2.new(0.8885729807284855, 0.1853398044750813)

local function TileIconIndicator(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), TileIconIndicator (copy), UseTokensModule (copy), StatusIndicatorSizeModule (copy), GetStatusIndicatorSizeModule (copy), _Vector2 (copy), StatusIndicatorVariantModule (copy), StatusIndicatorModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(16, TileIconIndicator)
	local UseTokensModuleResult = UseTokensModule()
	local HasValue = p1.indicator.value ~= nil
	local Medium = if HasValue then if p1.isCompact then StatusIndicatorSizeModule.Medium else StatusIndicatorSizeModule.Large else StatusIndicatorSizeModule.Small
	local StatusIndicatorSizeModule1: number = GetStatusIndicatorSizeModule(UseTokensModuleResult, Medium, HasValue)
	local Mask = p1.indicator.mask or UseTokensModuleResult.Color.Surface.Surface_0
	local Text = ("" .. tostring(p1.testId)) .. "--status-indicator"
	local _UDim2 = UDim2.fromOffset(0, StatusIndicatorSizeModule1)
	local _Vector2_1 = Vector2.new(1, 0.5)
	local _UDim2_1 = UDim2.new(_Vector2.X, StatusIndicatorSizeModule1 / 2, _Vector2.Y, 0)
	local Indicator = nil
	
	if p1.indicator.value == nil then
		local Variant1 = p1.indicator.variant or StatusIndicatorVariantModule.Emphasis
		local CgResultEntry1 = CgResult[5]
		
		if CgResult[1] ~= Medium or CgResult[2] ~= Mask or CgResult[3] ~= Text or CgResult[4] ~= Variant1 then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(StatusIndicatorModule, {
				variant = Variant1,
				size = Medium,
				mask = Mask,
				testId = Text
			})
			CgResult[1] = Medium
			CgResult[2] = Mask
			CgResult[3] = Text
			CgResult[4] = Variant1
			CgResult[5] = CgResultEntry1
		end
		Indicator = CgResultEntry1
	else
		local Variant = p1.indicator.variant or StatusIndicatorVariantModule.Emphasis
		local CgResultEntry = CgResult[12]
		
		if CgResult[6] ~= p1.indicator.max or CgResult[7] ~= p1.indicator.value or CgResult[8] ~= Medium or CgResult[9] ~= Mask or CgResult[10] ~= Text or CgResult[11] ~= Variant then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(StatusIndicatorModule, {
				value = p1.indicator.value,
				max = p1.indicator.max,
				variant = Variant,
				size = Medium,
				mask = Mask,
				testId = Text
			})
			local Value = p1.indicator.value
			CgResult[6] = p1.indicator.max
			CgResult[7] = Value
			CgResult[8] = Medium
			CgResult[9] = Mask
			CgResult[10] = Text
			CgResult[11] = Variant
			CgResult[12] = CgResultEntry
		end
		Indicator = CgResultEntry
	end
	local CgResultEntry = CgResult[16]
	
	if CgResult[13] ~= _UDim2 or CgResult[14] ~= _UDim2_1 or CgResult[15] ~= Indicator then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "auto-x",
			ZIndex = 3,
			Size = _UDim2,
			AnchorPoint = _Vector2_1,
			Position = _UDim2_1
		}, { Indicator = Indicator })
		CgResult[13] = _UDim2
		CgResult[14] = _UDim2_1
		CgResult[15] = Indicator
		CgResult[16] = CgResultEntry
	end
	return CgResultEntry
end

return ReactModule.memo(TileIconIndicator)