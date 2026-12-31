local Foundation = script:FindFirstAncestor("Foundation")
local InputSizeModule = require(Foundation.Enums.InputSize)
local FlagsModule = require(Foundation.Utility.Flags)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(Foundation.Components.Types)
local IconSizeModule = require(Foundation.Enums.IconSize)

local function variantsMap(p1)
	-- upvalues: FlagsModule (copy), InputSizeModule (copy), IconSizeModule (copy)
	return {
		common = {
			container = { tag = "" },
			descriptionContainer = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "size-full-0 auto-xy" } else nil,
			textStack = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "col flex-x-fill fill auto-xy" } else nil,
			description = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "auto-y text-wrap text-align-x-left content-muted" } else nil,
			descriptionCheck = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "content-emphasis" } else nil,
			icon = {
				tag = "radius-small content-emphasis",
				style = p1.Color.Content.Emphasis
			},
			text = {
				tag = "fill auto-xy text-align-x-left text-truncate-end content-emphasis"
			},
			title = {
				tag = "fill auto-xy text-align-x-left text-truncate-end content-default"
			},
			check = {
				tag = "content-emphasis",
				style = p1.Color.Content.Emphasis
			},
			slotAlign = { tag = "align-x-center align-y-center" },
			submenuContent = { tag = "stroke-standard stroke-default radius-medium" }
		},
		sizes = {
			[InputSizeModule.XSmall] = {
				container = {
					tag = "size-full-600 radius-small",
					paddingLeftWithCheck = 0,
					paddingLeftWithoutCheck = p1.Padding.Small,
					paddingRight = p1.Padding.Small
				},
				descriptionContainer = if FlagsModule.FoundationBaseMenuItemDescription then {
					tag = "radius-small",
					paddingY = p1.Padding.XSmall,
					minHeight = p1.Size.Size_600,
					slotHeight = p1.Size.Size_400
				} else nil,
				textStack = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "gap-xxsmall" } else nil,
				description = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "text-body-small" } else nil,
				descriptionCheck = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "size-500-400" } else nil,
				wrapper = { gap = p1.Size.Size_150 },
				icon = { tag = "size-400", size = IconSizeModule.XSmall },
				text = { tag = "text-body-small" },
				title = {
					tag = "text-caption-small",
					checkColumnWidth = p1.Size.Size_500
				},
				check = { tag = "size-500-400", size = p1.Size.Size_400 },
				chevron = { size = IconSizeModule.Small },
				groupPadding = { size = p1.Padding.XSmall }
			},
			[InputSizeModule.Small] = {
				container = {
					tag = "size-full-800 radius-small",
					paddingLeftWithCheck = 0,
					paddingLeftWithoutCheck = p1.Padding.Small,
					paddingRight = p1.Padding.Small
				},
				descriptionContainer = if FlagsModule.FoundationBaseMenuItemDescription then {
					tag = "radius-small",
					paddingY = p1.Size.Size_150,
					minHeight = p1.Size.Size_800,
					slotHeight = p1.Size.Size_500
				} else nil,
				textStack = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "gap-xxsmall" } else nil,
				description = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "text-body-small" } else nil,
				descriptionCheck = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "size-600-500" } else nil,
				wrapper = { gap = p1.Size.Size_150 },
				icon = { tag = "size-500", size = IconSizeModule.Small },
				text = { tag = "text-body-small" },
				title = {
					tag = "text-caption-small",
					checkColumnWidth = p1.Size.Size_600
				},
				check = { tag = "size-600-400", size = p1.Size.Size_400 },
				chevron = { size = IconSizeModule.Small },
				groupPadding = { size = p1.Padding.Small }
			},
			[InputSizeModule.Medium] = {
				container = {
					tag = "size-full-1000 radius-medium",
					paddingLeftWithCheck = 0,
					paddingLeftWithoutCheck = p1.Size.Size_250,
					paddingRight = p1.Size.Size_250
				},
				descriptionContainer = if FlagsModule.FoundationBaseMenuItemDescription then {
					tag = "radius-medium",
					paddingY = p1.Size.Size_250,
					minHeight = p1.Size.Size_1000,
					slotHeight = p1.Size.Size_500
				} else nil,
				textStack = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "gap-xsmall" } else nil,
				description = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "text-body-small" } else nil,
				descriptionCheck = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "size-700-500" } else nil,
				wrapper = { gap = p1.Size.Size_150 },
				icon = { tag = "size-500", size = IconSizeModule.Medium },
				text = { tag = "text-body-medium" },
				title = {
					tag = "text-caption-medium",
					checkColumnWidth = p1.Size.Size_700
				},
				check = { tag = "size-700-500", size = p1.Size.Size_500 },
				chevron = { size = IconSizeModule.Medium },
				groupPadding = { size = p1.Padding.Small }
			},
			[InputSizeModule.Large] = {
				container = {
					tag = "size-full-1200 radius-medium",
					paddingLeftWithCheck = 0,
					paddingLeftWithoutCheck = p1.Size.Size_350,
					paddingRight = p1.Size.Size_350
				},
				descriptionContainer = if FlagsModule.FoundationBaseMenuItemDescription then {
					tag = "radius-medium",
					paddingY = p1.Padding.Medium,
					minHeight = p1.Size.Size_1200,
					slotHeight = p1.Size.Size_600
				} else nil,
				textStack = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "gap-xsmall" } else nil,
				description = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "text-body-medium" } else nil,
				descriptionCheck = if FlagsModule.FoundationBaseMenuItemDescription then { tag = "size-800-600" } else nil,
				wrapper = { gap = p1.Padding.Small },
				icon = { tag = "size-600", size = IconSizeModule.Large },
				text = { tag = "text-body-large" },
				title = {
					tag = "text-caption-large",
					checkColumnWidth = p1.Size.Size_800
				},
				check = { tag = "size-800-600", size = p1.Size.Size_600 },
				chevron = { size = IconSizeModule.Large },
				groupPadding = { size = p1.Padding.Small }
			}
		},
		isScrollable = {
			[false] = { submenuContent = { tag = "col auto-xy" } },
			[true] = { submenuContent = { tag = "" } }
		},
		defaultSize = { container = { tag = "auto-x" } }
	}
end

return function(p1, p2, p3)
	-- upvalues: VariantsContextModule (copy), variantsMap (copy), ComposeStyleVariantModule (copy)
	local BaseMenuItem = VariantsContextModule.useVariants("BaseMenuItem", variantsMap, p1)
	
	return ComposeStyleVariantModule(BaseMenuItem.common, BaseMenuItem.sizes[p2], BaseMenuItem.defaultSize, BaseMenuItem.isScrollable[p3])
end