local Foundation = script:FindFirstAncestor("Foundation")
local BadgeSizeModule = require(Foundation.Enums.BadgeSize)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local IconSizeModule = require(Foundation.Enums.IconSize)
local _ = require(Foundation.Components.Types)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function _(p1): number
	local FontSize = p1.FontSize or 0
	
	return (math.max(0, (math.floor((FontSize * (p1.LineHeight or 1) - FontSize) / 2))))
end

local function variantsFactory(p1)
	-- upvalues: CardHeaderSizeModule (copy), BadgeSizeModule (copy), IconSizeModule (copy)
	local ScaledFontSize = p1.Typography.BodySmall.FontSize * p1.Typography.BodySmall.LineHeight
	local ScaledFontSize1 = p1.Typography.BodyMedium.FontSize * p1.Typography.BodyMedium.LineHeight
	local Typography = p1.Typography
	
	local function _(p2): number
		-- upvalues: p1 (copy)
		local FontSize = p2.FontSize or 0
		
		return math.max(0, (math.floor((FontSize * (p2.LineHeight or 1) - FontSize) / 2))) + p1.Padding.XXSmall
	end
	
	local BodySmall = Typography.BodySmall
	local FontSize = BodySmall.FontSize or 0
	local Description = {
		tag = "text-body-small",
		lineHeight = ScaledFontSize,
		typography = Typography.BodySmall,
		verticalPadding = math.max(0, (math.floor((FontSize * (BodySmall.LineHeight or 1) - FontSize) / 2))) + p1.Padding.XXSmall
	}
	local TitleMedium = Typography.TitleMedium
	local FontSize1 = TitleMedium.FontSize or 0
	local config = {
		badge = {
			tag = "padding-bottom-small",
			size = BadgeSizeModule.XSmall
		},
		eyebrow = { tag = "text-body-small" },
		description = Description,
		title = {
			tag = "text-title-medium",
			typography = Typography.TitleMedium,
			verticalPadding = math.max(0, (math.floor((FontSize1 * (TitleMedium.LineHeight or 1) - FontSize1) / 2))) * 2
		},
		titleRow = { tag = "gap-xsmall" },
		icon = { size = IconSizeModule.Medium }
	}
	local BodySmall1 = Typography.BodySmall
	local FontSize2 = BodySmall1.FontSize or 0
	local Description1 = {
		tag = "text-body-small",
		lineHeight = ScaledFontSize,
		typography = Typography.BodySmall,
		verticalPadding = math.max(0, (math.floor((FontSize2 * (BodySmall1.LineHeight or 1) - FontSize2) / 2))) + p1.Padding.XXSmall
	}
	local TitleLarge = Typography.TitleLarge
	local FontSize3 = TitleLarge.FontSize or 0
	local config1 = {
		badge = {
			tag = "padding-bottom-small",
			size = BadgeSizeModule.XSmall
		},
		eyebrow = { tag = "text-body-small" },
		description = Description1,
		title = {
			tag = "text-title-large",
			typography = Typography.TitleLarge,
			verticalPadding = math.max(0, (math.floor((FontSize3 * (TitleLarge.LineHeight or 1) - FontSize3) / 2))) * 2
		},
		titleRow = { tag = "gap-xsmall" },
		icon = { size = IconSizeModule.Medium }
	}
	local BodyMedium = Typography.BodyMedium
	local FontSize4 = BodyMedium.FontSize or 0
	local Description2 = {
		tag = "text-body-medium",
		lineHeight = ScaledFontSize1,
		typography = Typography.BodyMedium,
		verticalPadding = math.max(0, (math.floor((FontSize4 * (BodyMedium.LineHeight or 1) - FontSize4) / 2))) + p1.Padding.XXSmall
	}
	local HeadingSmall = Typography.HeadingSmall
	local FontSize5 = HeadingSmall.FontSize or 0
	local config2 = {
		badge = {
			tag = "padding-bottom-medium",
			size = BadgeSizeModule.Small
		},
		eyebrow = { tag = "text-body-medium" },
		description = Description2,
		title = {
			tag = "text-heading-small",
			typography = Typography.HeadingSmall,
			verticalPadding = math.max(0, (math.floor((FontSize5 * (HeadingSmall.LineHeight or 1) - FontSize5) / 2))) * 2
		},
		titleRow = { gap = p1.Size.Size_150 },
		icon = { size = IconSizeModule.Large }
	}
	local BodyMedium1 = Typography.BodyMedium
	local FontSize6 = BodyMedium1.FontSize or 0
	local Description3 = {
		tag = "text-body-medium",
		lineHeight = ScaledFontSize1,
		typography = Typography.BodyMedium,
		verticalPadding = math.max(0, (math.floor((FontSize6 * (BodyMedium1.LineHeight or 1) - FontSize6) / 2))) + p1.Padding.XXSmall
	}
	local HeadingMedium = Typography.HeadingMedium
	local FontSize7 = HeadingMedium.FontSize or 0
	local config3 = {
		badge = {
			tag = "padding-bottom-medium",
			size = BadgeSizeModule.Small
		},
		eyebrow = { tag = "text-body-medium" },
		description = Description3,
		title = {
			tag = "text-heading-medium",
			typography = Typography.HeadingMedium,
			verticalPadding = math.max(0, (math.floor((FontSize7 * (HeadingMedium.LineHeight or 1) - FontSize7) / 2))) * 2
		},
		titleRow = { tag = "gap-small" },
		icon = { size = IconSizeModule.Large }
	}
	local BodyMedium2 = Typography.BodyMedium
	local FontSize8 = BodyMedium2.FontSize or 0
	local Description4 = {
		tag = "text-body-medium",
		lineHeight = ScaledFontSize1,
		typography = Typography.BodyMedium,
		verticalPadding = math.max(0, (math.floor((FontSize8 * (BodyMedium2.LineHeight or 1) - FontSize8) / 2))) + p1.Padding.XXSmall
	}
	local HeadingLarge = Typography.HeadingLarge
	local FontSize9 = HeadingLarge.FontSize or 0
	
	return {
		common = {
			header = { tag = "row gap-small size-full-0 auto-y" },
			headerText = { tag = "col fill auto-y" },
			badge = { tag = "auto-xy" },
			eyebrow = {
				tag = "size-full-0 auto-y text-wrap text-align-x-left content-default"
			},
			titleRow = {
				tag = "row align-y-center size-full-0 auto-y padding-y-xxsmall"
			},
			title = { tag = "text-wrap text-align-x-left content-emphasis" },
			description = {
				tag = "size-full-0 auto-y padding-bottom-xxsmall text-wrap text-align-x-left content-default"
			}
		},
		headerSizes = {
			[CardHeaderSizeModule.XXSmall] = config,
			[CardHeaderSizeModule.XSmall] = config1,
			[CardHeaderSizeModule.Small] = config2,
			[CardHeaderSizeModule.Medium] = config3,
			[CardHeaderSizeModule.Large] = {
				badge = {
					tag = "padding-bottom-medium",
					size = BadgeSizeModule.Small
				},
				eyebrow = { tag = "text-body-medium" },
				description = Description4,
				title = {
					tag = "text-heading-large",
					typography = Typography.HeadingLarge,
					verticalPadding = math.max(0, (math.floor((FontSize9 * (HeadingLarge.LineHeight or 1) - FontSize9) / 2))) * 2
				},
				titleRow = { tag = "gap-small" },
				icon = { size = IconSizeModule.Large }
			}
		},
		singleLine = {
			[true] = { header = { tag = "align-y-center" } },
			[false] = { header = { tag = "align-y-top" } }
		},
		titleFit = {
			[true] = { title = { tag = "fill auto-y" } },
			[false] = { title = { tag = "shrink auto-xy" } }
		}
	}
end

return function(p1, p2, p3, Enabled)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local CardHeader = VariantsContextModule.useVariants("CardHeader", variantsFactory, p1)
	
	return ComposeStyleVariantModule(CardHeader.common, CardHeader.headerSizes[p2], CardHeader.singleLine[p3], CardHeader.titleFit[Enabled == true])
end