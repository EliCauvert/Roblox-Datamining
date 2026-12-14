local Foundation = script:FindFirstAncestor("Foundation")
local BannerLogoAspectRatioModule = require(Foundation.Enums.BannerLogoAspectRatio)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local ConstantsModule = require(Foundation.Components.Card.constants)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(p1)
	-- upvalues: CardHeaderSizeModule (copy), ConstantsModule (copy), BannerLogoAspectRatioModule (copy)
	return {
		common = {
			root = { tag = "col gap-large size-full-0 auto-y" },
			content = { tag = "col grow auto-y" }
		},
		heights = {
			[true] = { root = { tag = "flex-y-between grow" } },
			[false] = {}
		},
		headerSizes = {
			[CardHeaderSizeModule.XXSmall] = {
				content = {
					tag = ConstantsModule.HEADER_SIZE_GAP[CardHeaderSizeModule.XXSmall]
				}
			},
			[CardHeaderSizeModule.XSmall] = {
				content = {
					tag = ConstantsModule.HEADER_SIZE_GAP[CardHeaderSizeModule.XSmall]
				}
			},
			[CardHeaderSizeModule.Small] = {
				content = {
					tag = ConstantsModule.HEADER_SIZE_GAP[CardHeaderSizeModule.Small]
				}
			},
			[CardHeaderSizeModule.Medium] = {
				content = {
					tag = ConstantsModule.HEADER_SIZE_GAP[CardHeaderSizeModule.Medium]
				}
			},
			[CardHeaderSizeModule.Large] = {
				content = {
					tag = ConstantsModule.HEADER_SIZE_GAP[CardHeaderSizeModule.Large]
				}
			}
		},
		logoFrames = {
			[false] = {
				[BannerLogoAspectRatioModule.Ratio1x1] = { logo = { Size = UDim2.fromOffset(70, 70) } },
				[BannerLogoAspectRatioModule.Ratio2x1] = { logo = { Size = UDim2.fromOffset(102, 51) } },
				[BannerLogoAspectRatioModule.Ratio3x1] = { logo = { Size = UDim2.fromOffset(102, 34) } }
			},
			[true] = {
				[BannerLogoAspectRatioModule.Ratio1x1] = {
					logo = {
						Size = UDim2.fromOffset(p1.Size.Size_1200, p1.Size.Size_1200)
					}
				},
				[BannerLogoAspectRatioModule.Ratio2x1] = {
					logo = {
						Size = UDim2.fromOffset(p1.Size.Size_1800, p1.Size.Size_900)
					}
				},
				[BannerLogoAspectRatioModule.Ratio3x1] = {
					logo = {
						Size = UDim2.fromOffset(p1.Size.Size_1800, p1.Size.Size_600)
					}
				}
			}
		}
	}
end

return function(p1, p2, p3, Ratio2x, Enabled)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), BannerLogoAspectRatioModule (copy), ComposeStyleVariantModule (copy)
	local BannerBackgroundMediaContent = VariantsContextModule.useVariants("Banner.BackgroundMediaContent", variantsFactory, p1)
	
	return ComposeStyleVariantModule(BannerBackgroundMediaContent.common, BannerBackgroundMediaContent.heights[Enabled == true], BannerBackgroundMediaContent.headerSizes[p3], BannerBackgroundMediaContent.logoFrames[p2][if Ratio2x == BannerLogoAspectRatioModule.Ratio2x1 or Ratio2x == BannerLogoAspectRatioModule.Ratio3x1 then Ratio2x else BannerLogoAspectRatioModule.Ratio1x1])
end