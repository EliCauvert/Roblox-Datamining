local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Components.ActionAffordance)
local _ = require(Foundation.Components.Types)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local FlagsModule = require(Foundation.Utility.Flags)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local _ = require(script.Parent.Parent.constants)

local function variantsFactory(p1)
	-- upvalues: CardDensityModule (copy), FlagsModule (copy), CardHeaderSizeModule (copy), InputSizeModule (copy)
	local BodySmall = p1.Typography.BodySmall
	
	local function _(p2)
		-- upvalues: BodySmall (copy)
		return {
			MaxSize = Vector2.new(1e999, BodySmall.FontSize * BodySmall.LineHeight * p2)
		}
	end
	
	return {
		common = {
			container = { tag = "row align-y-center gap-medium size-full-0 auto-y" },
			content = { tag = "col fill auto-y" },
			thumbnailImage = { tag = "size-full" },
			title = {
				tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis"
			},
			description = {
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis"
			}
		},
		densities = {
			[CardDensityModule.Compact] = {
				thumbnail = {
					size = if FlagsModule.FoundationCardBannerRefresh then p1.Size.Size_1400 else p1.Size.Size_1200
				},
				thumbnailImage = {
					tag = if FlagsModule.FoundationCardBannerRefresh then "radius-small" else "radius-medium"
				},
				sizing = {
					headerSize = CardHeaderSizeModule.XXSmall,
					actionSize = if FlagsModule.FoundationCardBannerRefresh then InputSizeModule.XSmall else InputSizeModule.Small
				},
				description = {
					sizeConstraint = {
						MaxSize = Vector2.new(1e999, BodySmall.FontSize * BodySmall.LineHeight * 1)
					}
				}
			},
			[CardDensityModule.Default] = {
				thumbnail = {
					size = if FlagsModule.FoundationCardBannerRefresh then p1.Size.Size_1400 else p1.Size.Size_1600
				},
				thumbnailImage = { tag = "radius-medium" },
				sizing = {
					headerSize = CardHeaderSizeModule.XXSmall,
					actionSize = InputSizeModule.Small
				},
				description = {
					sizeConstraint = {
						MaxSize = Vector2.new(1e999, BodySmall.FontSize * BodySmall.LineHeight * 2)
					}
				}
			}
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local BannerSmallBannerContent = VariantsContextModule.useVariants("Banner.SmallBannerContent", variantsFactory, p1)
	
	return ComposeStyleVariantModule(BannerSmallBannerContent.common, BannerSmallBannerContent.densities[p2])
end