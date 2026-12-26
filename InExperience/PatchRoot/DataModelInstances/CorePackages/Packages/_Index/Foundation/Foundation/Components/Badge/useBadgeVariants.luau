-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BadgeVariantModule = require(Foundation.Enums.BadgeVariant)
local DashModule = require(Parent.Dash)
local BadgeShapeModule = require(Foundation.Enums.BadgeShape)
local BadgeSizeModule = require(Foundation.Enums.BadgeSize)
local IconPositionModule = require(Foundation.Enums.IconPosition)
local IconSizeModule = require(Foundation.Enums.IconSize)
local _ = require(Foundation.Components.Types)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

function variantsFactory(p1)
	-- upvalues: BadgeVariantModule (copy), FlagsModule (copy), BadgeSizeModule (copy), IconSizeModule (copy), BadgeShapeModule (copy), IconPositionModule (copy), DashModule (copy)
	return {
		common = {
			container = { tag = "row align-x-center align-y-center auto-xy" },
			text = { tag = "auto-xy text-align-x-left text-truncate-split" }
		},
		variants = {
			[BadgeVariantModule.Alert] = {
				container = {
					backgroundStyle = {
						Transparency = 0.8,
						Color3 = p1.Color.System.Alert.Color3
					}
				},
				content = { style = p1.Color.Content.Emphasis },
				icon = { style = p1.Color.System.Alert }
			},
			[BadgeVariantModule.Success] = {
				container = {
					backgroundStyle = {
						Transparency = 0.8,
						Color3 = p1.Color.System.Success.Color3
					}
				},
				content = { style = p1.Color.Content.Emphasis },
				icon = { style = p1.Color.System.Success }
			},
			[BadgeVariantModule.Warning] = {
				container = {
					backgroundStyle = {
						Transparency = 0.8,
						Color3 = p1.Color.System.Warning.Color3
					}
				},
				content = { style = p1.Color.Content.Emphasis },
				icon = { style = p1.Color.System.Warning }
			},
			[BadgeVariantModule.Contrast] = {
				container = { backgroundStyle = p1.Color.System.Contrast },
				content = { style = p1.Inverse.Content.Emphasis },
				icon = { style = p1.Inverse.Content.Emphasis }
			},
			[BadgeVariantModule.Standard] = {
				container = { backgroundStyle = p1.Color.ActionStandard.Background },
				content = { style = p1.Color.ActionStandard.Foreground },
				icon = { style = p1.Color.ActionStandard.Foreground }
			},
			[BadgeVariantModule.Neutral] = nil,
			[BadgeVariantModule.OverMedia] = {
				container = {
					backgroundStyle = if FlagsModule.FoundationBadgeOverMediaAdaptive then p1.Color.OverMedia.OverMedia_0 else p1.LightMode.Surface.Surface_100,
					stroke = if FlagsModule.FoundationBadgeOverMediaAdaptive then nil else {
						Color = p1.LightMode.Stroke.Default.Color3,
						Transparency = p1.LightMode.Stroke.Default.Transparency
					}
				},
				content = {
					style = if FlagsModule.FoundationBadgeOverMediaAdaptive then p1.Inverse.OverMedia.OverMedia_0 else p1.LightMode.Content.Emphasis
				},
				icon = {
					style = if FlagsModule.FoundationBadgeOverMediaAdaptive then p1.Inverse.OverMedia.OverMedia_0 else p1.LightMode.Content.Emphasis
				}
			},
			[BadgeVariantModule.OverMediaWhite] = {
				container = {
					backgroundStyle = p1.LightMode.Surface.Surface_100,
					stroke = {
						Color = p1.LightMode.Stroke.Default.Color3,
						Transparency = p1.LightMode.Stroke.Default.Transparency
					}
				},
				content = { style = p1.LightMode.Content.Emphasis },
				icon = { style = p1.LightMode.Content.Emphasis }
			},
			[BadgeVariantModule.Emphasis] = {
				container = { backgroundStyle = p1.Color.System.Emphasis },
				content = { style = p1.DarkMode.Content.Emphasis },
				icon = { style = p1.DarkMode.Content.Emphasis }
			}
		},
		shapes = {
			[BadgeShapeModule.Pill] = { container = { tag = "radius-circle" } },
			[BadgeShapeModule.Box] = { container = { tag = "radius-small" } }
		},
		sizes = {
			[BadgeSizeModule.XSmall] = {
				container = { tag = "gap-xxsmall size-0-400 padding-x-xsmall" },
				text = { tag = "text-caption-small" },
				icon = { size = IconSizeModule.XSmall }
			},
			[BadgeSizeModule.Small] = {
				container = { tag = "gap-xsmall size-0-600 padding-x-small" },
				text = { tag = "text-caption-medium" },
				icon = { size = IconSizeModule.XSmall }
			},
			[BadgeSizeModule.Medium] = {
				container = { tag = "gap-xsmall size-0-600 padding-x-small" },
				text = { tag = "text-caption-medium" },
				icon = { size = IconSizeModule.XSmall }
			}
		},
		iconPlacement = {
			[IconPositionModule.Left] = { text = { tag = "padding-right-xsmall" } },
			[IconPositionModule.Right] = { text = { tag = "padding-left-xsmall" } },
			[DashModule.None] = { text = { tag = "padding-x-xsmall" } }
		}
	}
end

return function(p1, p2, p3, p4, p5)
	-- upvalues: VariantsContextModule (copy), ComposeStyleVariantModule (copy), DashModule (copy)
	local Badge = VariantsContextModule.useVariants("Badge", variantsFactory, p1)
	
	return ComposeStyleVariantModule(Badge.common, Badge.variants[p2], Badge.shapes[p3], Badge.sizes[p4], Badge.iconPlacement[if p5 then p5 else DashModule.None])
end