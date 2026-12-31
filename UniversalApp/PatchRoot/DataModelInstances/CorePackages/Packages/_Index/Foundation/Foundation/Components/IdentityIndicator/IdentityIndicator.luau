local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Enums.IconSize)
local IdentityIndicatorSizeModule = require(Foundation.Enums.IdentityIndicatorSize)
local IdentityIndicatorTypeModule = require(Foundation.Enums.IdentityIndicatorType)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseIconSizeModule = require(Foundation.Utility.useIconSize)
local UseIdentityIndicatorVariantsModule = require(script.Parent.useIdentityIndicatorVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Icon = BuilderIconsModule.Icon
local IconVariant = BuilderIconsModule.IconVariant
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
		testIdSuffix = "trusted",
		key = IdentityIndicatorTypeModule.Trusted,
		icon = Icon.IndicatorCircleStar
	},
	{
		testIdSuffix = "verified",
		key = IdentityIndicatorTypeModule.Verified
	},
	{
		testIdSuffix = "plus",
		key = IdentityIndicatorTypeModule.Plus,
		icon = Icon.IndicatorRobloxPlus
	},
	{
		testIdSuffix = "builder",
		key = IdentityIndicatorTypeModule.Builder,
		icon = Icon.IndicatorTilt
	}
}

local function VerifiedBadge(Frame)
	-- upvalues: UseIconSizeModule (copy), ReactModule (copy), ViewModule (copy), IconModule (copy), Icon (copy), IconVariant (copy)
	return ReactModule.createElement(ViewModule, {
		Size = UseIconSizeModule(Frame.size, true),
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	}, {
		Backplate = ReactModule.createElement(IconModule, {
			name = Icon.VerifiedBackplate,
			variant = IconVariant.Filled,
			size = Frame.size,
			style = Frame.backplateStyle,
			testId = `{Frame.testId}--backplate`
		}),
		Check = ReactModule.createElement(IconModule, {
			ZIndex = 2,
			name = Icon.VerifiedCheck,
			variant = IconVariant.Filled,
			size = Frame.size,
			style = Frame.checkStyle,
			testId = `{Frame.testId}--check`
		})
	})
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseIdentityIndicatorVariantsModule (copy), IdentityIndicatorTypeModule (copy), list (copy), ReactModule (copy), IconModule (copy), VerifiedBadge (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseIdentityIndicatorVariantsModuleResult = UseIdentityIndicatorVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size)
	local config1 = {
		[IdentityIndicatorTypeModule.Trusted] = WithDefaultsModuleResult.isTrusted == true,
		[IdentityIndicatorTypeModule.Verified] = WithDefaultsModuleResult.isVerified == true,
		[IdentityIndicatorTypeModule.Plus] = WithDefaultsModuleResult.isPlus == true,
		[IdentityIndicatorTypeModule.Builder] = WithDefaultsModuleResult.isBuilder == true
	}
	local Elements = {}
	
	for LayoutOrder, value in list do
		if config1[value.key] then
			local Text: string = `{WithDefaultsModuleResult.testId}--{value.testIdSuffix}`
			Elements[value.key] = if value.icon then ReactModule.createElement(IconModule, {
				name = value.icon,
				size = UseIdentityIndicatorVariantsModuleResult.icon.size,
				style = UseIdentityIndicatorVariantsModuleResult.icon.style,
				LayoutOrder = LayoutOrder,
				testId = Text
			}) else ReactModule.createElement(VerifiedBadge, {
				size = UseIdentityIndicatorVariantsModuleResult.icon.size,
				backplateStyle = UseIdentityIndicatorVariantsModuleResult.verified.backplateStyle,
				checkStyle = UseIdentityIndicatorVariantsModuleResult.verified.checkStyle,
				LayoutOrder = LayoutOrder,
				testId = Text
			})
		end
	end
	return if next(Elements) == nil then nil else ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseIdentityIndicatorVariantsModuleResult.container.tag,
		padding = UseIdentityIndicatorVariantsModuleResult.container.padding,
		ref = Ref
	}), Elements)
end))