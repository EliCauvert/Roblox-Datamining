-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local IconSizeModule = require(Foundation.Enums.IconSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local UseTextSizeOffsetModule = require(Foundation.Providers.Style.useTextSizeOffset)

local function variantsFactory(_)
	-- upvalues: InputSizeModule (copy), IconSizeModule (copy)
	return {
		common = {
			title = {
				tag = "auto-xy text-wrap text-align-x-left content-emphasis"
			},
			metadata = { tag = "auto-xy text-align-x-left text-truncate-split" },
			description = { tag = "text-align-x-left" }
		},
		sizes = {
			[InputSizeModule.XSmall] = {
				title = { tag = "text-title-small" },
				metadata = { tag = "text-body-small" },
				description = { tag = "text-body-small" },
				icon = { size = IconSizeModule.XSmall }
			},
			[InputSizeModule.Small] = {
				title = { tag = "text-title-medium" },
				metadata = { tag = "text-body-small" },
				description = { tag = "text-body-small" },
				icon = { size = IconSizeModule.Small }
			},
			[InputSizeModule.Medium] = {
				title = { tag = "text-title-medium" },
				metadata = { tag = "text-body-medium" },
				description = { tag = "text-body-medium" },
				icon = { size = IconSizeModule.Medium }
			},
			[InputSizeModule.Large] = {
				title = { tag = "text-title-large" },
				metadata = { tag = "text-body-medium" },
				description = { tag = "text-body-medium" },
				icon = { size = IconSizeModule.Large }
			}
		},
		descriptionClamp = {
			[true] = {
				description = { tag = "size-full-0 auto-y text-truncate-end" }
			},
			[false] = { description = { tag = "auto-xy text-wrap" } }
		}
	}
end

return function(p1, p2, p3)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), UseTextSizeOffsetModule (copy), ComposeStyleVariantModule (copy)
	local ListItem = VariantsContextModule.useVariants("ListItem", variantsFactory, p1)
	local UseTextSizeOffsetModuleResult: number = UseTextSizeOffsetModule()
	
	return ComposeStyleVariantModule(ListItem.common, ListItem.sizes[p2], ListItem.descriptionClamp[p3 and UseTextSizeOffsetModuleResult <= 0])
end