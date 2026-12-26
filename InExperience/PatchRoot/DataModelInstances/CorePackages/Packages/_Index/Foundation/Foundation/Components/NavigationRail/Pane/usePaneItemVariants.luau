-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(Foundation.Components.Types)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function depthIndents(p1)
	return { p1.Size.Size_300, p1.Size.Size_800, p1.Size.Size_1300 }
end

local function variantsFactory(p1)
	local function indent(Offset)
		-- upvalues: p1 (copy)
		return {
			container = {
				padding = {
					left = UDim.new(0, Offset),
					right = UDim.new(0, p1.Size.Size_300)
				}
			}
		}
	end
	
	local Common = {
		container = {
			tag = "row align-y-center gap-small size-full-1000 radius-medium clip"
		},
		text = {
			tag = "fill auto-y text-body-medium text-align-x-left text-truncate-end"
		}
	}
	local Depths = {}
	
	for i, Value in { p1.Size.Size_300, p1.Size.Size_800, p1.Size.Size_1300 } do
		Depths[i - 1] = indent(Value)
	end
	return {
		common = Common,
		depths = Depths,
		active = {
			[false] = { text = { tag = "content-default" } },
			[true] = {
				container = { tag = "bg-shift-200" },
				text = { tag = "content-emphasis" }
			}
		}
	}
end

return function(p2, Value: number, p3)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local NavigationRailPaneItem = VariantsContextModule.useVariants("NavigationRailPaneItem", variantsFactory, p2)
	
	return ComposeStyleVariantModule(NavigationRailPaneItem.common, NavigationRailPaneItem.depths[math.clamp(Value, 0, #{ p2.Size.Size_300, p2.Size.Size_800, p2.Size.Size_1300 } - 1)], NavigationRailPaneItem.active[p3])
end