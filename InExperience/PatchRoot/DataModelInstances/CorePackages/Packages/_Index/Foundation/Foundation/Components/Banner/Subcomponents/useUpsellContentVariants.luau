-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Components.Types)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local _ = require(script.Parent.Thumbnail)

local function variantsFactory(p1)
	-- upvalues: CardDensityModule (copy)
	local BodySmall = p1.Typography.BodySmall
	
	local function descriptionSizeConstraint(Scale)
		-- upvalues: BodySmall (copy)
		return {
			MaxSize = Vector2.new(math.huge, BodySmall.FontSize * BodySmall.LineHeight * Scale)
		}
	end
	
	return {
		common = {
			container = { tag = "row align-y-center gap-medium size-full-0 auto-y" },
			content = { tag = "col fill auto-y" },
			title = {
				tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis"
			},
			description = {
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis"
			}
		},
		densities = {
			[CardDensityModule.Compact] = {
				description = {
					sizeConstraint = {
						MaxSize = Vector2.new(math.huge, BodySmall.FontSize * BodySmall.LineHeight * 1)
					}
				}
			},
			[CardDensityModule.Default] = {
				description = {
					sizeConstraint = {
						MaxSize = Vector2.new(math.huge, BodySmall.FontSize * BodySmall.LineHeight * 2)
					}
				}
			}
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local BannerUpsellContent = VariantsContextModule.useVariants("Banner.UpsellContent", variantsFactory, p1)
	
	return ComposeStyleVariantModule(BannerUpsellContent.common, BannerUpsellContent.densities[p2])
end