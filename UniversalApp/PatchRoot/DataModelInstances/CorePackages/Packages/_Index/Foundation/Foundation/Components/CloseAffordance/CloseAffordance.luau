-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local IconModule = require(Foundation.Components.Icon)
local ReactModule = require(Parent.React)
local InputSizeModule = require(Foundation.Enums.InputSize)
local IconVariant = BuilderIconsModule.IconVariant
local _ = require(Foundation.Enums.IconSize)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local _ = require(Foundation.Enums.Radius)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ConstantsModule = require(Foundation.Constants)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseCloseAffordanceVariantsModule = require(script.Parent.useCloseAffordanceVariants)
local Data = {
	isDisabled = false,
	isCircular = false,
	hasPadding = true,
	testId = "--foundation-close-affordance",
	size = InputSizeModule.Medium,
	variant = CloseAffordanceVariantModule.OverMedia
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), UseCloseAffordanceVariantsModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), ConstantsModule (copy), IconModule (copy), BuilderIconsModule (copy), IconVariant (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UseCloseAffordanceVariantsModuleResult = UseCloseAffordanceVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, UsePresentationContextFunction().colorNamespace, WithDefaultsModuleResult.hasPadding, WithDefaultsModuleResult.isCircular)
	local _UDim = UDim.new(0, UseCloseAffordanceVariantsModuleResult.container.radius)
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = UseCloseAffordanceVariantsModuleResult.container.size,
		onActivated = WithDefaultsModuleResult.onActivated,
		selection = {
			Selectable = not WithDefaultsModuleResult.isDisabled and WithDefaultsModuleResult.Selectable,
			NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft,
			NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
		},
		isDisabled = WithDefaultsModuleResult.isDisabled,
		padding = UseCloseAffordanceVariantsModuleResult.container.padding,
		cornerRadius = _UDim,
		stateLayer = UseCloseAffordanceVariantsModuleResult.container.stateLayer,
		cursor = ReactModule.useMemo(function()
			-- upvalues: _UDim (copy), UseTokensModuleResult (copy)
			return {
				radius = _UDim,
				offset = UseTokensModuleResult.Size.Size_150,
				borderWidth = UseTokensModuleResult.Stroke.Thicker
			}
		end, { UseTokensModuleResult, _UDim }),
		tag = UseCloseAffordanceVariantsModuleResult.container.tag,
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		ref = Ref
	}), {
		Icon = ReactModule.createElement(IconModule, {
			name = BuilderIconsModule.Icon.X,
			variant = IconVariant.Regular,
			size = UseCloseAffordanceVariantsModuleResult.content.iconSize,
			style = UseCloseAffordanceVariantsModuleResult.content.style
		})
	})
end))