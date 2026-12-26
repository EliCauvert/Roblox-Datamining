-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local IconModule = require(Foundation.Components.Icon)
local ReactModule = require(Parent.React)
local InputSizeModule = require(Foundation.Enums.InputSize)
local Icon = BuilderIconsModule.Icon
local IconVariant = BuilderIconsModule.IconVariant
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ConstantsModule = require(Foundation.Constants)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseActionAffordanceVariantsModule = require(script.Parent.useActionAffordanceVariants)
local Data = {
	isDisabled = false,
	isCircular = false,
	testId = "--foundation-action-affordance",
	size = InputSizeModule.Medium,
	variant = ActionAffordanceVariantModule.OverMedia,
	action = ActionAffordanceActionModule.Dismiss
}
local Map = {
	[ActionAffordanceActionModule.Dismiss] = Icon.X,
	[ActionAffordanceActionModule.Overflow] = Icon.ThreeDotsHorizontal
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), UseActionAffordanceVariantsModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), ConstantsModule (copy), IconModule (copy), Map (copy), IconVariant (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UseActionAffordanceVariantsModuleResult = UseActionAffordanceVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, UsePresentationContextFunction().colorNamespace, WithDefaultsModuleResult.isCircular)
	local _UDim = UDim.new(0, UseActionAffordanceVariantsModuleResult.container.radius)
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = UseActionAffordanceVariantsModuleResult.container.size,
		onActivated = WithDefaultsModuleResult.onActivated,
		selection = {
			Selectable = not WithDefaultsModuleResult.isDisabled and WithDefaultsModuleResult.Selectable,
			NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft,
			NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
		},
		isDisabled = WithDefaultsModuleResult.isDisabled,
		padding = UseActionAffordanceVariantsModuleResult.container.padding,
		cornerRadius = _UDim,
		stateLayer = UseActionAffordanceVariantsModuleResult.container.stateLayer,
		cursor = ReactModule.useMemo(function()
			-- upvalues: _UDim (copy), UseTokensModuleResult (copy)
			return {
				radius = _UDim,
				offset = UseTokensModuleResult.Size.Size_150,
				borderWidth = UseTokensModuleResult.Stroke.Thicker
			}
		end, { UseTokensModuleResult, _UDim }),
		tag = UseActionAffordanceVariantsModuleResult.container.tag,
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		ref = Ref
	}), {
		Icon = ReactModule.createElement(IconModule, {
			name = Map[WithDefaultsModuleResult.action],
			variant = IconVariant.Regular,
			size = UseActionAffordanceVariantsModuleResult.content.iconSize,
			style = UseActionAffordanceVariantsModuleResult.content.style,
			testId = `{WithDefaultsModuleResult.testId}--icon`
		})
	})
end))