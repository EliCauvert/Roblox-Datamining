local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local IdentityIndicatorSizeModule = require(Foundation.Enums.IdentityIndicatorSize)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseIdentityIndicatorVariantsModule = require(script.Parent.useIdentityIndicatorVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Icon = BuilderIconsModule.Icon
local config = {
	isTrusted = false,
	isVerified = false,
	isPlus = false,
	isBuilder = false,
	testId = "--foundation-identity-indicator",
	size = IdentityIndicatorSizeModule.Medium
}
local list = {
	{
		key = "Trusted",
		testIdSuffix = "trusted",
		icon = Icon.IndicatorCircleStar
	},
	{
		key = "Verified",
		testIdSuffix = "verified",
		icon = Icon.IndicatorVerifiedMono
	},
	{
		key = "Plus",
		testIdSuffix = "plus",
		icon = Icon.IndicatorRobloxPlus
	},
	{
		key = "Builder",
		testIdSuffix = "builder",
		icon = Icon.IndicatorTilt
	}
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseIdentityIndicatorVariantsModule (copy), list (copy), ReactModule (copy), IconModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseIdentityIndicatorVariantsModuleResult = UseIdentityIndicatorVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size)
	local config1 = {
		Trusted = WithDefaultsModuleResult.isTrusted == true,
		Verified = WithDefaultsModuleResult.isVerified == true,
		Plus = WithDefaultsModuleResult.isPlus == true,
		Builder = WithDefaultsModuleResult.isBuilder == true
	}
	local Elements = {}
	
	for LayoutOrder, value in list do
		if config1[value.key] then
			Elements[value.key] = ReactModule.createElement(IconModule, {
				name = value.icon,
				size = UseIdentityIndicatorVariantsModuleResult.icon.size,
				style = UseIdentityIndicatorVariantsModuleResult.icon.style,
				LayoutOrder = LayoutOrder,
				testId = `{WithDefaultsModuleResult.testId}--{value.testIdSuffix}`
			})
		end
	end
	return if next(Elements) == nil then nil else ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseIdentityIndicatorVariantsModuleResult.container.tag,
		padding = UseIdentityIndicatorVariantsModuleResult.container.padding,
		ref = Ref
	}), Elements)
end))