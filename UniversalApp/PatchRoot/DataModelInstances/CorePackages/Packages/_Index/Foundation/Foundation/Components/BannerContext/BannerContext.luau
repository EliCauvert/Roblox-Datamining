-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BannerContextPresentationModule = require(Foundation.Enums.BannerContextPresentation)
local BannerContextVariantModule = require(Foundation.Enums.BannerContextVariant)
local InternalNoticeModule = require(Foundation.Components.InternalNotice)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseBannerContextVariantsModule = require(script.Parent.useBannerContextVariants)
local Data = {
	testId = "--foundation-banner-context",
	variant = BannerContextVariantModule.Standard,
	presentation = BannerContextPresentationModule.Inline
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseBannerContextVariantsModule (copy), ReactModule (copy), InternalNoticeModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	
	return ReactModule.createElement(InternalNoticeModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		truncation = true,
		text = WithDefaultsModuleResult.text,
		icon = WithDefaultsModuleResult.icon,
		link = WithDefaultsModuleResult.link,
		onClose = WithDefaultsModuleResult.onClose,
		variantProps = UseBannerContextVariantsModule(UseTokensModule(), WithDefaultsModuleResult.presentation, WithDefaultsModuleResult.variant),
		ref = Ref
	}))
end))