local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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
local config = {
	testId = "--foundation-banner-context",
	variant = BannerContextVariantModule.Standard,
	presentation = BannerContextPresentationModule.Inline
}

local function BannerContext(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), BannerContext (copy), WithDefaultsModule (copy), config (copy), UseBannerContextVariantsModule (copy), UseTokensModule (copy), ReactModule (copy), InternalNoticeModule (copy), WithCommonPropsModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(4, BannerContext)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseBannerContextVariantsModuleResult = UseBannerContextVariantsModule(UseTokensModule(), WithDefaultsModuleResult.presentation, WithDefaultsModuleResult.variant)
	local CgResultEntry = CgResult[4]
	
	if CgResult[1] ~= Ref or CgResult[2] ~= WithDefaultsModuleResult or CgResult[3] ~= UseBannerContextVariantsModuleResult then
		CgResultEntry = ReactModule.createElement(InternalNoticeModule, (WithCommonPropsModule(WithDefaultsModuleResult, {
			truncation = true,
			text = WithDefaultsModuleResult.text,
			icon = WithDefaultsModuleResult.icon,
			link = WithDefaultsModuleResult.link,
			onClose = WithDefaultsModuleResult.onClose,
			variantProps = UseBannerContextVariantsModuleResult,
			ref = Ref
		})))
		CgResult[1] = Ref
		CgResult[2] = WithDefaultsModuleResult
		CgResult[3] = UseBannerContextVariantsModuleResult
		CgResult[4] = CgResultEntry
	end
	return CgResultEntry
end

return ReactModule.memo(ReactModule.forwardRef(BannerContext))