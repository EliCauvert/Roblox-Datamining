-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local IconVariant = require(Parent.BuilderIcons).IconVariant
local ConstantsModule = require(Foundation.Constants)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local AccessoryModule = require(script.Parent.Accessory)
local IconPositionModule = require(Foundation.Enums.IconPosition)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local _ = require(Foundation.Enums.CursorType)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local ChipVariantModule = require(Foundation.Enums.ChipVariant)
local UseChipVariantsModule = require(script.Parent.useChipVariants)
local Data = {
	isChecked = false,
	Selectable = true,
	isDisabled = false,
	testId = "--foundation-chip",
	size = ChipSizeModule.Medium,
	variant = ChipVariantModule.Standard
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), ReactModule (copy), IconPositionModule (copy), IconVariant (copy), UseChipVariantsModule (copy), ColorNamespaceModule (copy), ViewModule (copy), WithCommonPropsModule (copy), StateLayerModeModule (copy), ConstantsModule (copy), PresentationContextModule (copy), AccessoryModule (copy), TextModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), IconPositionModule (upval), IconVariant (upval)
		local Leading = WithDefaultsModuleResult.leading
		local Trailing = WithDefaultsModuleResult.trailing
		
		if WithDefaultsModuleResult.icon ~= nil then
			if typeof(WithDefaultsModuleResult.icon) == "string" then
				Leading = { iconName = WithDefaultsModuleResult.icon }
			else
				local Data = { iconName = WithDefaultsModuleResult.icon.name }
				
				if WithDefaultsModuleResult.icon.position == IconPositionModule.Left then
					Leading = Data
				else
					Trailing = Data
				end
			end
		end
		if typeof(Leading) == "table" and Leading.isCircular then
			Leading.iconVariant = IconVariant.Filled
		end
		if typeof(Trailing) == "table" and Trailing.isCircular then
			Trailing.iconVariant = IconVariant.Filled
		end
		return Leading, Trailing
	end, {
		WithDefaultsModuleResult.leading,
		WithDefaultsModuleResult.icon,
		WithDefaultsModuleResult.trailing
	})
	local IsNotTextMatch: boolean = WithDefaultsModuleResult.text ~= nil and WithDefaultsModuleResult.text ~= ""
	local IsIconOnly: boolean = not IsNotTextMatch and (UseMemoResult == nil) ~= (UseMemoResult2 == nil)
	local UseChipVariantsModuleResult = UseChipVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, WithDefaultsModuleResult.isChecked, UseMemoResult ~= nil, UseMemoResult2 ~= nil)
	local FlooredThicker = math.floor(UseTokensModuleResult.Stroke.Thicker)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), ColorNamespaceModule (upval)
		return {
			isIconSize = true,
			colorNamespace = if WithDefaultsModuleResult.isChecked then ColorNamespaceModule.Inverse else ColorNamespaceModule.Color
		}
	end, { WithDefaultsModuleResult.isChecked })
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		isDisabled = WithDefaultsModuleResult.isDisabled,
		selection = {
			Selectable = not WithDefaultsModuleResult.isDisabled and WithDefaultsModuleResult.Selectable,
			NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft,
			NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
		},
		onActivated = WithDefaultsModuleResult.onActivated,
		stateLayer = if WithDefaultsModuleResult.isChecked then { mode = StateLayerModeModule.Inverse } else nil,
		backgroundStyle = UseChipVariantsModuleResult.chip.backgroundStyle,
		padding = UseChipVariantsModuleResult.chip.padding,
		cursor = {
			radius = UDim.new(0, UseTokensModuleResult.Radius.Circle),
			offset = FlooredThicker * 2,
			borderWidth = FlooredThicker
		},
		tag = UseChipVariantsModuleResult.chip.tag,
		ref = Ref,
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else 0
	}), ReactModule.createElement(PresentationContextModule.Provider, { value = UseMemoResult1 }, {
		Leading = if UseMemoResult then ReactModule.createElement(AccessoryModule, {
			isLeading = true,
			config = UseMemoResult,
			size = WithDefaultsModuleResult.size,
			chipBackgroundStyle = UseChipVariantsModuleResult.chip.backgroundStyle,
			contentStyle = UseChipVariantsModuleResult.text.contentStyle,
			isDisabled = WithDefaultsModuleResult.isDisabled,
			isIconOnly = IsIconOnly,
			testId = `{WithDefaultsModuleResult.testId}--leading-accessory`
		}) else nil,
		Text = if IsNotTextMatch then ReactModule.createElement(TextModule, {
			LayoutOrder = 2,
			Text = WithDefaultsModuleResult.text,
			textStyle = UseChipVariantsModuleResult.text.contentStyle,
			tag = UseChipVariantsModuleResult.text.tag,
			padding = UseChipVariantsModuleResult.text.padding,
			testId = `{WithDefaultsModuleResult.testId}--text`
		}) else nil,
		Trailing = if UseMemoResult2 then ReactModule.createElement(AccessoryModule, {
			isLeading = false,
			config = UseMemoResult2,
			size = WithDefaultsModuleResult.size,
			chipBackgroundStyle = UseChipVariantsModuleResult.chip.backgroundStyle,
			contentStyle = UseChipVariantsModuleResult.text.contentStyle,
			isDisabled = WithDefaultsModuleResult.isDisabled,
			isIconOnly = IsIconOnly,
			testId = `{WithDefaultsModuleResult.testId}--trailing-accessory`
		}) else nil
	}))
end))