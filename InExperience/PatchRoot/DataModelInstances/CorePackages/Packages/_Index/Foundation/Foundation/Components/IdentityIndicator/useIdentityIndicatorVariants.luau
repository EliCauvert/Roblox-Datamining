-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local IconSizeModule = require(Foundation.Enums.IconSize)
local IdentityIndicatorSizeModule = require(Foundation.Enums.IdentityIndicatorSize)
local _ = require(Foundation.Components.Types)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(p1)
	-- upvalues: IdentityIndicatorSizeModule (copy), IconSizeModule (copy)
	return {
		common = {
			container = { tag = "row align-y-center auto-xy" },
			icon = { style = p1.Color.Content.Emphasis }
		},
		sizes = {
			[IdentityIndicatorSizeModule.Small] = {
				container = { padding = { left = UDim.new(0, p1.Stroke.Standard) } },
				icon = { size = IconSizeModule.XSmall }
			},
			[IdentityIndicatorSizeModule.Medium] = {
				container = { padding = { left = UDim.new(0, p1.Stroke.Standard) } },
				icon = { size = IconSizeModule.Small }
			},
			[IdentityIndicatorSizeModule.Large] = {
				container = { padding = { left = UDim.new(0, p1.Size.Size_50) } },
				icon = { size = IconSizeModule.Medium }
			},
			[IdentityIndicatorSizeModule.XLarge] = {
				container = { padding = { left = UDim.new(0, p1.Size.Size_50) } },
				icon = { size = IconSizeModule.Large }
			},
			[IdentityIndicatorSizeModule.XXLarge] = {
				container = { padding = { left = UDim.new(0, p1.Size.Size_50) } },
				icon = { size = IconSizeModule.XLarge }
			}
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local IdentityIndicator = VariantsContextModule.useVariants("IdentityIndicator", variantsFactory, p1)
	
	return ComposeStyleVariantModule(IdentityIndicator.common, IdentityIndicator.sizes[p2])
end