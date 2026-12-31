local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ButtonModule = require(Foundation.Components.Button)
local CardModule = require(Foundation.Components.Card)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local BannerActionVariantModule = require(Foundation.Enums.BannerActionVariant)
local BannerDensityModule = require(Foundation.Enums.BannerDensity)
local _ = require(Foundation.Enums.BannerLogoAspectRatio)
local _ = require(Foundation.Enums.BannerMediaPlacement)
local _ = require(Foundation.Enums.BannerSideAspectRatio)
local BannerSizeModule = require(Foundation.Enums.BannerSize)
local BannerVariantModule = require(Foundation.Enums.BannerVariant)
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local CardHeightModule = require(Foundation.Enums.CardHeight)
local CardVariantModule = require(Foundation.Enums.CardVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(script.Parent.constants)
local DevAssertModule = require(Foundation.Utility.devAssert)
local ResolveBannerMediaModule = require(script.Parent.resolveBannerMedia)
local UseBannerVariantsModule = require(script.Parent.useBannerVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UseViewportBreakpointModule = require(Foundation.Providers.Responsive.Hooks.useViewportBreakpoint)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local BackgroundMediaContentModule = require(script.Parent.Subcomponents.BackgroundMediaContent)
local SmallBannerContentModule = require(script.Parent.Subcomponents.SmallBannerContent)
local _ = require(script.Parent.Subcomponents.Thumbnail)

local function _(p1, p2): boolean
	local HasTop: boolean = p2 ~= nil and (p2.top ~= nil or p2.bottom ~= nil)
	
	return p1 ~= nil or HasTop
end

local LineClamp = { title = 2, description = 2 }
local config = { title = 3, description = 3 }
local config1 = {
	[CardDensityModule.Compact] = { description = 2 },
	[CardDensityModule.Default] = { description = 3 }
}
local config2 = {
	[BannerVariantModule.Standard] = CardVariantModule.Standard,
	[BannerVariantModule.Emphasis] = CardVariantModule.Emphasis
}
local config3 = {
	[BannerDensityModule.Compact] = CardDensityModule.Compact,
	[BannerDensityModule.Default] = CardDensityModule.Default
}
local config4 = {
	[BannerActionVariantModule.Standard] = ButtonVariantModule.Standard,
	[BannerActionVariantModule.SoftEmphasis] = ButtonVariantModule.SoftEmphasis
}
local config5 = {
	testId = "--foundation-banner",
	size = BannerSizeModule.Medium,
	variant = BannerVariantModule.Emphasis,
	density = if FlagsModule.FoundationCardBannerRefresh then BannerDensityModule.Auto else BannerDensityModule.Default
}

local function SecondaryButton(p1)
	-- upvalues: FlagsModule (copy), BannerActionVariantModule (copy), config4 (copy), ButtonVariantModule (copy), ReactModule (copy), ButtonModule (copy)
	local SecondaryAction = p1.secondaryAction
	local Variant = SecondaryAction.variant
	
	return ReactModule.createElement(ButtonModule, {
		LayoutOrder = 1,
		text = SecondaryAction.text,
		onActivated = SecondaryAction.onActivated,
		variant = config4[if Variant == nil then if FlagsModule.FoundationCardBannerRefresh then BannerActionVariantModule.Auto else BannerActionVariantModule.SoftEmphasis else Variant] or (if p1.isBackgroundMedia then ButtonVariantModule.Standard else ButtonVariantModule.SoftEmphasis),
		size = p1.actionSize,
		testId = `{p1.testId}--secondary-action`
	})
end

local function SmallBanner(p2)
	-- upvalues: WithDefaultsModule (copy), config5 (copy), FlagsModule (copy), DevAssertModule (copy), config3 (copy), CardDensityModule (copy), ReactModule (copy), ResolveBannerMediaModule (copy), CardVariantModule (copy), config2 (copy), CardHeightModule (copy), CardModule (copy), WithCommonPropsModule (copy), SmallBannerContentModule (copy), LineClamp (copy)
	local BannerProps = p2.bannerProps
	local WithDefaultsModuleResult = WithDefaultsModule(BannerProps, config5)
	local Primary = if BannerProps.actions then BannerProps.actions.primary else nil
	
	if FlagsModule.FoundationCardBannerRefresh then
		DevAssertModule(Primary ~= nil, "Banner: pass `actions.primary` on Small.")
	end
	local Entry = config3[WithDefaultsModuleResult.density] or CardDensityModule.Compact
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ResolveBannerMediaModule (upval), BannerProps (copy)
		local ResolveBannerMediaModuleResult, ResolveBannerMediaModuleResult2 = ResolveBannerMediaModule(BannerProps.media, true)
		
		return {
			cardMedia = ResolveBannerMediaModuleResult,
			isBackgroundMedia = ResolveBannerMediaModuleResult2
		}
	end, { BannerProps.media })
	local IsBackgroundMedia = UseMemoResult.isBackgroundMedia
	local OnActivated = if Primary then Primary.onActivated else nil
	local NoOnClose: boolean = FlagsModule.FoundationCardBannerRefresh and BannerProps.onClose == nil
	
	return ReactModule.createElement(CardModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		variant = if IsBackgroundMedia then CardVariantModule.Standard else config2[WithDefaultsModuleResult.variant],
		density = Entry,
		height = CardHeightModule.Fit,
		onActivated = OnActivated,
		media = UseMemoResult.cardMedia,
		ref = p2.cardRef
	}), {
		SmallBannerContent = ReactModule.createElement(SmallBannerContentModule, {
			density = Entry,
			title = WithDefaultsModuleResult.title,
			description = WithDefaultsModuleResult.description,
			lineClamp = LineClamp,
			thumbnail = if IsBackgroundMedia then nil else BannerProps.thumbnail,
			onActivated = OnActivated,
			onClose = if FlagsModule.FoundationCardBannerRefresh then BannerProps.onClose elseif OnActivated then nil else BannerProps.onClose,
			onOverflow = if NoOnClose then BannerProps.onOverflow else nil,
			overflowRef = if NoOnClose then BannerProps.overflowRef else nil,
			testId = WithDefaultsModuleResult.testId
		})
	})
end

local function SecondaryActionContainer(p2)
	-- upvalues: FlagsModule (copy), ReactModule (copy), ViewModule (copy)
	return if p2.isFillHeight then ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = if FlagsModule.FoundationCardBannerRefresh and p2.hasHeader then "col align-y-bottom grow size-full-0 auto-y padding-top-xsmall" else "col align-y-bottom grow size-full-0 auto-y"
	}, { Button = p2.secondaryButton }) elseif FlagsModule.FoundationCardBannerRefresh and p2.hasHeader then ReactModule.createElement(ViewModule, {
		tag = "size-full-0 auto-y padding-top-xsmall",
		LayoutOrder = 1
	}, { Button = p2.secondaryButton }) else p2.secondaryButton
end

local function useMediumBannerLayout(Density)
	-- upvalues: FlagsModule (copy), UseViewportBreakpointModule (copy), BreakpointModule (copy), config (copy), LineClamp (copy), UseBannerVariantsModule (copy), UseTokensModule (copy), CardDensityModule (copy), CardHeaderSizeModule (copy), InputSizeModule (copy), config1 (copy)
	local UseViewportBreakpointModuleResult = if FlagsModule.FoundationCardBannerRefresh then UseViewportBreakpointModule() else nil
	local IsUseViewportBreakpointModuleResultMatch: boolean = UseViewportBreakpointModuleResult == BreakpointModule.XSmall or UseViewportBreakpointModuleResult == BreakpointModule.Small
	local Config = if IsUseViewportBreakpointModuleResultMatch then config else LineClamp
	local UseBannerVariantsModuleResult = if FlagsModule.FoundationCardBannerRefresh then UseBannerVariantsModule(UseTokensModule(), IsUseViewportBreakpointModuleResultMatch) else nil
	
	return {
		isSmallViewport = IsUseViewportBreakpointModuleResultMatch,
		headerSize = if FlagsModule.FoundationCardBannerRefresh then UseBannerVariantsModuleResult.sizing.headerSize elseif Density == CardDensityModule.Compact then CardHeaderSizeModule.Small else CardHeaderSizeModule.Medium,
		actionSize = if FlagsModule.FoundationCardBannerRefresh then UseBannerVariantsModuleResult.sizing.actionSize else InputSizeModule.Small,
		descriptionLineClamp = if FlagsModule.FoundationCardBannerRefresh then Config else config1[Density]
	}
end

local function MediumBackgroundBanner(p2)
	-- upvalues: ReactModule (copy), CardModule (copy), BackgroundMediaContentModule (copy)
	local BannerProps = p2.bannerProps
	local NoOnClose: boolean = BannerProps.logo == nil and BannerProps.onClose == nil
	
	return ReactModule.createElement(CardModule, p2.cardProps, {
		BackgroundMediaContent = ReactModule.createElement(BackgroundMediaContentModule, {
			badge = BannerProps.badge,
			description = BannerProps.description,
			headerSize = p2.headerSize,
			isSmallViewport = p2.isSmallViewport,
			lineClamp = p2.lineClamp,
			logo = BannerProps.logo,
			metadata = BannerProps.metadata,
			onClose = if BannerProps.logo == nil then BannerProps.onClose else nil,
			onOverflow = if NoOnClose then BannerProps.onOverflow else nil,
			overflowRef = if NoOnClose then BannerProps.overflowRef else nil,
			isFillHeight = p2.isFillHeight,
			secondaryButton = p2.secondaryButton,
			testId = p2.testId,
			title = BannerProps.title
		})
	})
end

local function MediumBanner(p2)
	-- upvalues: WithDefaultsModule (copy), config5 (copy), config3 (copy), CardDensityModule (copy), useMediumBannerLayout (copy), ReactModule (copy), ResolveBannerMediaModule (copy), CardHeightModule (copy), SecondaryButton (copy), CardVariantModule (copy), config2 (copy), FlagsModule (copy), MediumBackgroundBanner (copy), WithCommonPropsModule (copy), SecondaryActionContainer (copy), CardModule (copy)
	local BannerProps = p2.bannerProps
	local WithDefaultsModuleResult = WithDefaultsModule(BannerProps, config5)
	local Primary = if BannerProps.actions then BannerProps.actions.primary else nil
	local Secondary = if BannerProps.actions then BannerProps.actions.secondary else nil
	local Entry = config3[WithDefaultsModuleResult.density] or CardDensityModule.Default
	local UseMediumBannerLayoutResult = useMediumBannerLayout(Entry)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ResolveBannerMediaModule (upval), BannerProps (copy)
		local ResolveBannerMediaModuleResult, ResolveBannerMediaModuleResult2 = ResolveBannerMediaModule(BannerProps.media, false)
		
		return {
			cardMedia = ResolveBannerMediaModuleResult,
			isBackgroundMedia = ResolveBannerMediaModuleResult2
		}
	end, { BannerProps.media })
	local IsBackgroundMedia = UseMemoResult.isBackgroundMedia
	local Height = BannerProps.height or CardHeightModule.Fit
	local IsHeightMatch = Height == CardHeightModule.Fill
	local Element = if Secondary then ReactModule.createElement(SecondaryButton, {
		secondaryAction = Secondary,
		isBackgroundMedia = IsBackgroundMedia,
		actionSize = UseMediumBannerLayoutResult.actionSize,
		testId = WithDefaultsModuleResult.testId
	}) else nil
	local config = {
		variant = if IsBackgroundMedia then CardVariantModule.Standard else config2[WithDefaultsModuleResult.variant],
		density = Entry,
		height = Height,
		onActivated = if Primary then Primary.onActivated else nil,
		media = UseMemoResult.cardMedia,
		ref = p2.cardRef
	}
	
	if FlagsModule.FoundationCardBannerRefresh and IsBackgroundMedia then
		local Metadata = BannerProps.metadata
		local HasTop: boolean = Metadata ~= nil and (Metadata.top ~= nil or Metadata.bottom ~= nil)
		
		if BannerProps.logo ~= nil or HasTop then
			return ReactModule.createElement(MediumBackgroundBanner, {
				bannerProps = BannerProps,
				cardProps = WithCommonPropsModule(WithDefaultsModuleResult, config),
				headerSize = UseMediumBannerLayoutResult.headerSize,
				isSmallViewport = UseMediumBannerLayoutResult.isSmallViewport,
				lineClamp = UseMediumBannerLayoutResult.descriptionLineClamp,
				isFillHeight = IsHeightMatch,
				secondaryButton = Element,
				testId = WithDefaultsModuleResult.testId
			})
		end
	end
	if BannerProps.onClose then
		config.onClose = BannerProps.onClose
	elseif BannerProps.onOverflow then
		config.onOverflow = BannerProps.onOverflow
		config.overflowRef = BannerProps.overflowRef
	end
	config.title = WithDefaultsModuleResult.title
	config.description = WithDefaultsModuleResult.description
	config.badge = BannerProps.badge
	config.headerSize = UseMediumBannerLayoutResult.headerSize
	config.lineClamp = UseMediumBannerLayoutResult.descriptionLineClamp
	local HasTitle: boolean = WithDefaultsModuleResult.title ~= nil or WithDefaultsModuleResult.description ~= nil or BannerProps.badge ~= nil
	
	return ReactModule.createElement(CardModule, WithCommonPropsModule(WithDefaultsModuleResult, config), if Element then {
		SecondaryAction = ReactModule.createElement(SecondaryActionContainer, {
			secondaryButton = Element,
			isFillHeight = IsHeightMatch,
			hasHeader = HasTitle
		})
	} else nil)
end

return ReactModule.memo(ReactModule.forwardRef(function(BannerProps, CardRef)
	-- upvalues: ReactModule (copy), BannerSizeModule (copy), SmallBanner (copy), MediumBanner (copy)
	return ReactModule.createElement(if BannerProps.size == BannerSizeModule.Small then SmallBanner else MediumBanner, { bannerProps = BannerProps, cardRef = CardRef })
end))