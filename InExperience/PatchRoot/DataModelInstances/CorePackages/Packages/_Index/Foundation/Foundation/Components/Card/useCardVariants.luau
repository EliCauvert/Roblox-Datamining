local Foundation = script:FindFirstAncestor("Foundation")
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local CardHeightModule = require(Foundation.Enums.CardHeight)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local CardVariantModule = require(Foundation.Enums.CardVariant)
local _ = require(script.Parent.cardMediaLayout)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local ConstantsModule = require(script.Parent.constants)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(_)
	-- upvalues: CardDensityModule (copy), CardHeaderSizeModule (copy), ConstantsModule (copy), CardVariantModule (copy), CardHeightModule (copy), CardMediaPlacementModule (copy)
	local Densities = {
		[CardDensityModule.Compact] = {
			container = { tag = "radius-medium" },
			content = { tag = "padding-medium" },
			actionsPadding = { tag = "padding-medium" }
		},
		[CardDensityModule.Default] = {
			container = { tag = "radius-large" },
			content = { tag = "padding-large" },
			actionsPadding = { tag = "padding-large" }
		},
		[CardDensityModule.Comfortable] = {
			container = { tag = "radius-large" },
			content = { tag = "padding-xlarge" },
			actionsPadding = { tag = "padding-xlarge" }
		}
	}
	local config = { body = { tag = "row" }, content = { tag = "fill" } }
	local config1 = {
		body = { tag = "col" },
		content = { tag = "size-full-0" }
	}
	local BodyByPlacement = {
		[CardMediaPlacementModule.Start] = config,
		[CardMediaPlacementModule.End] = config,
		[CardMediaPlacementModule.Bottom] = config1,
		[CardMediaPlacementModule.Background] = config1
	}
	
	local function buildMediaByPlacement(Comfortable, Tag, Tag1, Tag2)
		-- upvalues: CardMediaPlacementModule (upval), Densities (copy)
		return {
			[CardMediaPlacementModule.Start] = { media = { tag = Tag } },
			[CardMediaPlacementModule.End] = { media = { tag = Tag1 } },
			[CardMediaPlacementModule.Bottom] = { media = { tag = Tag2 } },
			[CardMediaPlacementModule.Background] = {
				media = { tag = `size-full {Densities[Comfortable].container.tag}` }
			}
		}
	end
	
	return {
		common = {
			container = { tag = "clip" },
			content = { tag = "col auto-y" },
			children = { tag = "col gap-large size-full-0 auto-y" },
			actions = { tag = "row gap-small auto-xy" }
		},
		densities = Densities,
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
		variants = {
			[CardVariantModule.Standard] = { container = { tag = "stroke-standard stroke-default" } },
			[CardVariantModule.Emphasis] = { container = { tag = "bg-shift-200" } }
		},
		heights = {
			[CardHeightModule.Fit] = {
				container = { tag = "size-full-0 auto-y" },
				body = { tag = "size-full-0 auto-y" }
			},
			[CardHeightModule.Fill] = {
				container = { tag = "fill self-stretch size-full-0" },
				body = { tag = "size-full" },
				content = { tag = "grow self-stretch" },
				children = { tag = "grow" }
			}
		},
		bodyByPlacement = BodyByPlacement,
		mediaByDensity = {
			[CardDensityModule.Compact] = buildMediaByPlacement(CardDensityModule.Compact, "radius-left-medium", "radius-right-medium", "radius-bottom-medium"),
			[CardDensityModule.Default] = buildMediaByPlacement(CardDensityModule.Default, "radius-left-large", "radius-right-large", "radius-bottom-large"),
			[CardDensityModule.Comfortable] = buildMediaByPlacement(CardDensityModule.Comfortable, "radius-left-large", "radius-right-large", "radius-bottom-large")
		}
	}
end

return function(p1, p2, p3, p4, p5, p6, p7)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), CardMediaPlacementModule (copy), ComposeStyleVariantModule (copy)
	local Card = VariantsContextModule.useVariants("Card", variantsFactory, p1)
	local Density = Card.densities[p3]
	local Placement = if p6 then p6.placement else CardMediaPlacementModule.Bottom
	local ComposeStyleVariantModuleResult = ComposeStyleVariantModule(Card.common, Density, Card.headerSizes[p4], Card.variants[p2], Card.heights[p5], Card.bodyByPlacement[Placement], Card.mediaByDensity[p3][Placement])
	
	if not p7 then
		ComposeStyleVariantModuleResult = ComposeStyleVariantModule(ComposeStyleVariantModuleResult, { actions = Density.actionsPadding })
	end
	return ComposeStyleVariantModuleResult
end