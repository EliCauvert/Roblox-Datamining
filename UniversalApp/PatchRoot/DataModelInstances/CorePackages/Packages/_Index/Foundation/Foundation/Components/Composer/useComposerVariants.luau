local Foundation = script:FindFirstAncestor("Foundation")
local ComposerDensityModule = require(Foundation.Enums.ComposerDensity)
local InputSizeModule = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(Foundation.Components.Types)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function computeDensityProps(p1, DensityProps)
	local Small: number = p1.Padding.Small
	local NewMinInputHeight = DensityProps.minInputHeight + Small * 2
	
	return {
		inputSize = DensityProps.inputSize,
		fontStyle = DensityProps.fontStyle,
		actionInset = Small,
		inlineHeight = NewMinInputHeight,
		inlineRadius = math.ceil(NewMinInputHeight / 2),
		stackedRadius = DensityProps.stackedRadius,
		extraStackedTextInsetY = math.max(0, DensityProps.contentInset - math.max(0, (math.floor((DensityProps.minInputHeight - math.ceil(DensityProps.fontStyle.FontSize * DensityProps.fontStyle.LineHeight)) / 2)))),
		stackedTextInsetX = math.max(0, DensityProps.contentInset - Small - p1.Stroke.Standard),
		leadingGapTag = DensityProps.leadingGapTag,
		footerPadding = {
			left = UDim.new(0, Small),
			right = UDim.new(0, Small),
			bottom = UDim.new(0, Small)
		}
	}
end

local function variantsFactory(p1)
	-- upvalues: ComposerDensityModule (copy), computeDensityProps (copy), InputSizeModule (copy)
	return {
		densities = {
			[ComposerDensityModule.Default] = computeDensityProps(p1, {
				leadingGapTag = "row align-y-center gap-small auto-xy",
				inputSize = InputSizeModule.Small,
				minInputHeight = p1.Size.Size_800,
				fontStyle = p1.Typography.BodyMedium,
				contentInset = p1.Padding.Large,
				stackedRadius = p1.Size.Size_500
			}),
			[ComposerDensityModule.Compact] = computeDensityProps(p1, {
				leadingGapTag = "row align-y-center gap-xsmall auto-xy",
				inputSize = InputSizeModule.XSmall,
				minInputHeight = p1.Size.Size_600,
				fontStyle = p1.Typography.BodySmall,
				contentInset = p1.Padding.Medium,
				stackedRadius = p1.Radius.Large
			})
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy)
	return VariantsContextModule.useVariants("Composer", variantsFactory, p1).densities[p2]
end