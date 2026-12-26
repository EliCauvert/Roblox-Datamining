-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local BreakpointConfigModule = require(Foundation.Utility.Responsive.BreakpointConfig)
local OrientationModule = require(Foundation.Enums.Orientation)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local _ = require(Foundation.Components.Types)

local function variantsFactory(p1)
	-- upvalues: OrientationModule (copy), BreakpointConfigModule (copy), BreakpointModule (copy)
	return {
		common = {
			tabContent = { tag = "col align-x-center" },
			media = { tag = "size-600" },
			label = {
				tag = "size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end content-emphasis"
			},
			indicator = { overhang = 0, inset = 0 }
		},
		orientation = {
			[OrientationModule.Horizontal] = { tab = { tag = "fill auto-y" } },
			[OrientationModule.Vertical] = {
				container = { tag = "auto-xy" },
				capsule = {
					tag = "auto-xy padding-y-xxsmall stroke-standard stroke-position-outer stroke-default radius-circle bg-over-media-100"
				},
				tabs = { tag = "col auto-xy padding-y-xxsmall" },
				tab = { tag = "size-1200-0 auto-y" },
				tabContent = { tag = "align-y-center" },
				indicator = {
					tag = "radius-circle",
					backgroundStyle = p1.Color.Shift.Shift_200,
					overhang = p1.Padding.XXSmall,
					inset = p1.Padding.XXSmall
				}
			}
		},
		docked = {
			[true] = {
				container = {
					tag = "size-full-0 auto-y",
					backgroundStyle = p1.Color.Common.NavigationBar
				},
				tabs = {
					tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y margin-x-small",
					sizeConstraint = {
						MaxSize = Vector2.new(BreakpointConfigModule.widths[BreakpointModule.Small], math.huge)
					}
				},
				tabContent = {
					tag = "gap-xxsmall size-full-0 auto-y",
					padding = {
						top = UDim.new(0, p1.Padding.XXSmall + p1.Padding.Small),
						bottom = UDim.new(0, p1.Padding.XXSmall + p1.Padding.Small)
					}
				},
				indicator = {
					tag = "radius-circle bg-system-contrast",
					ZIndex = 3,
					thickness = p1.Size.Size_50
				}
			},
			[false] = {
				container = { tag = "size-full-0 auto-y margin-x-small" },
				capsule = {
					tag = "position-top-center anchor-top-center size-full-0 auto-y padding-x-medium padding-y-xsmall stroke-standard stroke-default radius-circle bg-over-media-100"
				},
				tabs = {
					tag = "size-full-0 auto-y",
					layout = {
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, p1.Size.Size_150),
						SortOrder = Enum.SortOrder.LayoutOrder
					}
				},
				tabContent = { tag = "align-y-center" },
				indicator = {
					tag = "radius-circle",
					backgroundStyle = p1.Color.Shift.Shift_200,
					overhang = p1.Size.Size_200
				}
			}
		},
		labels = {
			[true] = { tabContent = { tag = "gap-xsmall size-full-1400" } },
			[false] = { tabContent = { tag = "size-full-1200" } }
		}
	}
end

return function(p1, Vertical, p2, p3)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), OrientationModule (copy), ComposeStyleVariantModule (copy)
	local NavigationBar = VariantsContextModule.useVariants("NavigationBar", variantsFactory, p1)
	local IsVerticalMatch = Vertical == OrientationModule.Vertical
	
	return ComposeStyleVariantModule(NavigationBar.common, NavigationBar.orientation[Vertical], if IsVerticalMatch then {} else NavigationBar.docked[p2], if IsVerticalMatch or not p2 then NavigationBar.labels[p3 and not IsVerticalMatch] else {})
end