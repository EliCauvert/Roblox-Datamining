-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)

local function variantsFactory(_)
	return {
		common = {
			backLeading = { tag = "row align-x-center align-y-center size-1000-1000" },
			backRow = {
				tag = "row align-y-center size-full-1000 padding-left-xsmall radius-medium"
			},
			backText = {
				tag = "fill auto-y padding-x-small text-label-medium text-align-x-left text-truncate-end content-emphasis"
			},
			body = { tag = "fill size-full-0" },
			content = { tag = "col size-full-full" },
			fadingContent = { tag = "size-full-full" },
			group = { tag = "col size-full-0 auto-y" },
			groupHeader = {
				tag = "row align-y-center size-full-1000 padding-left-xsmall padding-right-small radius-medium"
			},
			groupHeaderText = {
				tag = "fill auto-y padding-x-small text-body-medium text-align-x-left text-truncate-end content-emphasis"
			},
			groupItems = { tag = "clip" },
			groupRows = { tag = "col gap-xxsmall size-full-0 auto-y" },
			header = { tag = "size-full-1600" },
			headerContent = { tag = "size-full-full padding-medium" },
			headerDivider = {
				tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y padding-x-large"
			},
			list = { tag = "col gap-xsmall size-full-0 auto-y padding-medium" },
			separator = { ZIndex = 2 }
		},
		hasHeader = {
			[false] = { groupItems = { tag = "size-full-0 auto-y" } },
			[true] = { groupRows = { tag = "padding-top-xxsmall" } }
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local NavigationRailPane = VariantsContextModule.useVariants("NavigationRailPane", variantsFactory, p1)
	
	return ComposeStyleVariantModule(NavigationRailPane.common, NavigationRailPane.hasHeader[p2])
end