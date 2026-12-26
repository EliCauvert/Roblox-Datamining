-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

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
local Data = {
	isTrusted = false,
	isVerified = false,
	isPlus = false,
	isBuilder = false,
	testId = "--foundation-identity-indicator",
	size = IdentityIndicatorSizeModule.Medium
}
local List = {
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
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseIdentityIndicatorVariantsModule (copy), List (copy), ReactModule (copy), IconModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseIdentityIndicatorVariantsModuleResult = UseIdentityIndicatorVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size)
	local Data1 = {
		Trusted = WithDefaultsModuleResult.isTrusted == true,
		Verified = WithDefaultsModuleResult.isVerified == true,
		Plus = WithDefaultsModuleResult.isPlus == true,
		Builder = WithDefaultsModuleResult.isBuilder == true
	}
	local Elements = {}
	
	for LayoutOrder, Value in List do
		if Data1[Value.key] then
			Elements[Value.key] = ReactModule.createElement(IconModule, {
				name = Value.icon,
				size = UseIdentityIndicatorVariantsModuleResult.icon.size,
				style = UseIdentityIndicatorVariantsModuleResult.icon.style,
				LayoutOrder = LayoutOrder,
				testId = `{WithDefaultsModuleResult.testId}--{Value.testIdSuffix}`
			})
		end
	end
	if next(Elements) == nil then
		return nil
	else
		return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseIdentityIndicatorVariantsModuleResult.container.tag,
			padding = UseIdentityIndicatorVariantsModuleResult.container.padding,
			ref = Ref
		}), Elements)
	end
end))