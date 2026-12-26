-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ChipGroupVariantModule = require(Foundation.Enums.ChipGroupVariant)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local _ = require(Foundation.Enums.ChipVariant)
local _ = require(Foundation.Components.Chip.Accessory)
local ChipModule = require(Foundation.Components.Chip)
local OverflowScrollContainerModule = require(Foundation.Components.OverflowScrollContainer)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseChipGroupVariantsModule = require(Foundation.Components.ChipGroup.useChipGroupVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	testId = "--foundation-chip-group",
	size = ChipSizeModule.Medium,
	variant = ChipGroupVariantModule.Row
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseChipGroupVariantsModule (copy), ReactModule (copy), ChipModule (copy), ViewModule (copy), WithCommonPropsModule (copy), OverflowScrollContainerModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseChipGroupVariantsModuleResult = UseChipGroupVariantsModule(UseTokensModule(), WithDefaultsModuleResult.variant, WithDefaultsModuleResult.size)
	local Size = WithDefaultsModuleResult.size
	local Elements = {}
	
	for LayoutOrder, Chip in WithDefaultsModuleResult.chips do
		Elements[`Chip{LayoutOrder}`] = ReactModule.createElement(ChipModule, {
			text = Chip.text,
			leading = Chip.leading,
			trailing = Chip.trailing,
			onActivated = Chip.onActivated,
			isChecked = Chip.isChecked,
			variant = Chip.variant,
			size = Size,
			LayoutOrder = LayoutOrder,
			testId = `{WithDefaultsModuleResult.testId}--chip-{LayoutOrder}`
		})
	end
	local Element = ReactModule.createElement(ViewModule, {
		tag = "auto-xy",
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, UseChipGroupVariantsModuleResult.gap),
			Wraps = UseChipGroupVariantsModuleResult.isWrapped
		}
	}, Elements)
	
	if UseChipGroupVariantsModuleResult.isWrapped then
		return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, { tag = "size-full-0 auto-y", ref = Ref }), { ChipContainer = Element })
	else
		return ReactModule.createElement(OverflowScrollContainerModule, WithCommonPropsModule(WithDefaultsModuleResult, { size = WithDefaultsModuleResult.size, ref = Ref }), { ChipContainer = Element })
	end
end))