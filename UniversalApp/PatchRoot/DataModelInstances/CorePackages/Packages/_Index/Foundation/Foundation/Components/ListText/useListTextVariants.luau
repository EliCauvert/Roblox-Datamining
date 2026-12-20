local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local IconSizeModule = require(Foundation.Enums.IconSize)
local ListTextSizeModule = require(Foundation.Enums.ListTextSize)
local _ = require(Foundation.Components.Types)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local _ = require(Foundation.Providers.Style.Tokens)

local function variantsFactory(p1)
	-- upvalues: ListTextSizeModule (copy), IconSizeModule (copy)
	return {
		common = {
			container = { tag = "col gap-small size-full-0 auto-y" },
			item = { tag = "size-full-0 auto-y", gap = p1.Gap.Small },
			text = {
				tag = "fill auto-y text-wrap text-align-x-left text-align-y-top content-emphasis"
			},
			marker = { tag = "row align-x-center align-y-center" },
			bullet = {
				size = UDim2.fromOffset(p1.Size.Size_100, p1.Size.Size_100),
				backgroundStyle = p1.Color.Content.Emphasis
			},
			hollowBullet = {
				stroke = {
					Color = p1.Color.Content.Emphasis.Color3,
					Transparency = p1.Color.Content.Emphasis.Transparency,
					Thickness = p1.Stroke.Standard,
					LineJoinMode = Enum.LineJoinMode.Miter,
					BorderStrokePosition = Enum.BorderStrokePosition.Inner
				}
			},
			number = {
				tag = "text-align-x-center text-align-y-center content-emphasis"
			},
			widenedNumber = {
				tag = "text-align-x-right text-align-y-center content-emphasis"
			}
		},
		sizes = {
			[ListTextSizeModule.Small] = {
				item = { gap = p1.Size.Size_150, indent = p1.Size.Size_600 },
				text = {
					tag = "text-body-small",
					fontStyle = p1.Typography.BodySmall
				},
				number = { tag = "text-body-small" },
				widenedNumber = { tag = "text-body-small" },
				bullet = {
					size = UDim2.fromOffset(p1.Size.Size_100 * 0.75, p1.Size.Size_100 * 0.75)
				},
				icon = { size = IconSizeModule.XSmall }
			},
			[ListTextSizeModule.Medium] = {
				item = { indent = p1.Size.Size_700 },
				text = {
					tag = "text-body-medium",
					fontStyle = p1.Typography.BodyMedium
				},
				number = { tag = "text-body-medium" },
				widenedNumber = { tag = "text-body-medium" },
				icon = { size = IconSizeModule.Small }
			},
			[ListTextSizeModule.Large] = {
				item = { indent = p1.Size.Size_800 },
				text = {
					tag = "text-body-large",
					fontStyle = p1.Typography.BodyLarge
				},
				number = { tag = "text-body-large" },
				widenedNumber = { tag = "text-body-large" },
				icon = { size = IconSizeModule.Medium }
			}
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ReactModule (copy), ComposeStyleVariantModule (copy)
	local ListText = VariantsContextModule.useVariants("ListText", variantsFactory, p1)
	
	return ReactModule.useMemo(function()
		-- upvalues: ComposeStyleVariantModule (upval), ListText (copy), p2 (copy)
		return ComposeStyleVariantModule(ListText.common, ListText.sizes[p2])
	end, { ListText, p2 })
end