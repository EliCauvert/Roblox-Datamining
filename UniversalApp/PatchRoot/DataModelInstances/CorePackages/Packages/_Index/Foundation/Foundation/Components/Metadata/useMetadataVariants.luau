-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local AvatarIconSizeModule = require(Foundation.Enums.AvatarIconSize)
local IconSizeModule = require(Foundation.Enums.IconSize)
local MetadataSizeModule = require(Foundation.Enums.MetadataSize)
local _ = require(Foundation.Components.Types)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local _ = require(Foundation.Providers.Style.Tokens)

local function variantsFactory(p1)
	-- upvalues: IconSizeModule (copy), AvatarIconSizeModule (copy), MetadataSizeModule (copy)
	local FontStyle = {
		Font = p1.Typography.BodySmall.Font,
		FontSize = p1.Typography.CaptionSmall.FontSize,
		LineHeight = p1.Typography.CaptionSmall.LineHeight
	}
	local Map = {
		[MetadataSizeModule.Medium] = {
			text = {
				tag = "text-body-medium",
				fontStyle = p1.Typography.BodyMedium
			},
			truncatedText = { tag = "text-body-medium" },
			wrappedText = { tag = "text-body-medium" },
			item = { tag = "gap-xsmall", gap = p1.Gap.XSmall },
			truncatedItem = { tag = "gap-xsmall" }
		},
		[MetadataSizeModule.Small] = {
			text = {
				tag = "text-body-small",
				fontStyle = p1.Typography.BodySmall
			},
			truncatedText = { tag = "text-body-small" },
			wrappedText = { tag = "text-body-small" },
			item = { tag = "gap-xsmall", gap = p1.Gap.XSmall },
			truncatedItem = { tag = "gap-xsmall" }
		},
		[MetadataSizeModule.XSmall] = {
			text = { fontStyle = FontStyle, fontStyleOverride = FontStyle },
			item = { tag = "gap-xxsmall", gap = p1.Gap.XXSmall },
			truncatedItem = { tag = "gap-xxsmall" },
			accessory = {
				iconSize = IconSizeModule.XSmall,
				avatarSize = AvatarIconSizeModule.XSmall,
				width = p1.Size.Size_300,
				avatarWidth = p1.Size.Size_300 + p1.Padding.XXSmall
			}
		}
	}
	local Map1 = {
		[true] = { container = { tag = "gap-small" } },
		[false] = { container = { tag = "gap-xsmall" } }
	}
	
	return {
		common = {
			container = { tag = "row align-y-center auto-xy" },
			item = { tag = "row align-y-center auto-xy" },
			truncatedItem = { tag = "row align-y-center shrink auto-xy" },
			text = {
				tag = "auto-xy content-default",
				openTypeFeatures = "zero, ss03"
			},
			truncatedText = {
				tag = "shrink auto-xy text-truncate-split content-default"
			},
			wrappedText = {
				tag = "shrink auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split content-default"
			},
			accessory = {
				avatarTag = "auto-xy padding-right-xxsmall",
				iconSize = IconSizeModule.Small,
				avatarSize = AvatarIconSizeModule.Small,
				style = p1.Color.Content.Default,
				width = p1.Size.Size_400,
				avatarWidth = p1.Size.Size_400 + p1.Padding.XXSmall
			}
		},
		sizes = Map,
		spacing = {
			[MetadataSizeModule.Medium] = Map1,
			[MetadataSizeModule.Small] = Map1,
			[MetadataSizeModule.XSmall] = {
				[true] = { container = { tag = "gap-xsmall" } },
				[false] = { container = { tag = "gap-xxsmall" } }
			}
		}
	}
end

return function(p1, p2, p3)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local Metadata = VariantsContextModule.useVariants("Metadata", variantsFactory, p1)
	
	return ComposeStyleVariantModule(Metadata.common, Metadata.sizes[p2], Metadata.spacing[p2][p3])
end