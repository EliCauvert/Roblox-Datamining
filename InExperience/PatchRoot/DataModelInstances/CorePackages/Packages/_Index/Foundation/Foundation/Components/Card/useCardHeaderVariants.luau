-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local BadgeSizeModule = require(Foundation.Enums.BadgeSize)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local IconSizeModule = require(Foundation.Enums.IconSize)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(p1)
	-- upvalues: CardHeaderSizeModule (copy), BadgeSizeModule (copy), IconSizeModule (copy)
	local ScaledFontSize = p1.Typography.BodySmall.FontSize * p1.Typography.BodySmall.LineHeight
	local ScaledFontSize1 = p1.Typography.BodyMedium.FontSize * p1.Typography.BodyMedium.LineHeight
	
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
			title = {
				tag = "shrink auto-xy text-wrap text-align-x-left content-emphasis"
			},
			description = {
				tag = "size-full-0 auto-y padding-bottom-xxsmall text-wrap text-align-x-left content-default"
			}
		},
		headerSizes = {
			[CardHeaderSizeModule.XXSmall] = {
				badge = {
					tag = "padding-bottom-small",
					size = BadgeSizeModule.XSmall
				},
				eyebrow = { tag = "text-body-small" },
				description = { tag = "text-body-small", lineHeight = ScaledFontSize },
				title = { tag = "text-title-medium" },
				titleRow = { tag = "gap-xsmall" },
				icon = { size = IconSizeModule.Medium }
			},
			[CardHeaderSizeModule.XSmall] = {
				badge = {
					tag = "padding-bottom-small",
					size = BadgeSizeModule.XSmall
				},
				eyebrow = { tag = "text-body-small" },
				description = { tag = "text-body-small", lineHeight = ScaledFontSize },
				title = { tag = "text-title-large" },
				titleRow = { tag = "gap-xsmall" },
				icon = { size = IconSizeModule.Medium }
			},
			[CardHeaderSizeModule.Small] = {
				badge = {
					tag = "padding-bottom-medium",
					size = BadgeSizeModule.Small
				},
				eyebrow = { tag = "text-body-medium" },
				description = { tag = "text-body-medium", lineHeight = ScaledFontSize1 },
				title = { tag = "text-heading-small" },
				titleRow = { gap = p1.Size.Size_150 },
				icon = { size = IconSizeModule.Large }
			},
			[CardHeaderSizeModule.Medium] = {
				badge = {
					tag = "padding-bottom-medium",
					size = BadgeSizeModule.Small
				},
				eyebrow = { tag = "text-body-medium" },
				description = { tag = "text-body-medium", lineHeight = ScaledFontSize1 },
				title = { tag = "text-heading-medium" },
				titleRow = { tag = "gap-small" },
				icon = { size = IconSizeModule.Large }
			},
			[CardHeaderSizeModule.Large] = {
				badge = {
					tag = "padding-bottom-medium",
					size = BadgeSizeModule.Small
				},
				eyebrow = { tag = "text-body-medium" },
				description = { tag = "text-body-medium", lineHeight = ScaledFontSize1 },
				title = { tag = "text-heading-large" },
				titleRow = { tag = "gap-small" },
				icon = { size = IconSizeModule.Large }
			}
		},
		singleLine = {
			[true] = { header = { tag = "align-y-center" } },
			[false] = { header = { tag = "align-y-top" } }
		}
	}
end

return function(p1, p2, p3)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local CardHeader = VariantsContextModule.useVariants("CardHeader", variantsFactory, p1)
	
	return ComposeStyleVariantModule(CardHeader.common, CardHeader.headerSizes[p2], CardHeader.singleLine[p3])
end