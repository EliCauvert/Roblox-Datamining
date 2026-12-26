-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local InputSizeModule = require(Foundation.Enums.InputSize)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Components.Types)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local GetKnobSizeModule = require(script.Parent.getKnobSize)
local IconSizeModule = require(Foundation.Enums.IconSize)

local function computeProps(p1)
	return { knob = { size = p1.size, iconSize = p1.iconSize } }
end

local function variantsFactory(p1)
	-- upvalues: InputSizeModule (copy), IconSizeModule (copy), GetKnobSizeModule (copy)
	local XSmall = InputSizeModule.XSmall
	local Data = {
		iconSize = IconSizeModule.XSmall,
		size = GetKnobSizeModule(p1, InputSizeModule.XSmall)
	}
	local Data1 = { knob = { size = Data.size, iconSize = Data.iconSize } }
	local Small = InputSizeModule.Small
	local Data2 = {
		iconSize = IconSizeModule.Small,
		size = GetKnobSizeModule(p1, InputSizeModule.Small)
	}
	local Data21 = { knob = { size = Data2.size, iconSize = Data2.iconSize } }
	local Medium = InputSizeModule.Medium
	local Data3 = {
		iconSize = IconSizeModule.Small,
		size = GetKnobSizeModule(p1, InputSizeModule.Medium)
	}
	local Data31 = { knob = { size = Data3.size, iconSize = Data3.iconSize } }
	local Large = InputSizeModule.Large
	local Data4 = {
		iconSize = IconSizeModule.Small,
		size = GetKnobSizeModule(p1, InputSizeModule.Large)
	}
	
	return {
		common = {
			knob = {
				tag = "align-x-center align-y-center position-center-center anchor-center-center auto-xy radius-circle"
			}
		},
		sizes = {
			[XSmall] = Data1,
			[Small] = Data21,
			[Medium] = Data31,
			[Large] = { knob = { size = Data4.size, iconSize = Data4.iconSize } }
		},
		isInverse = {
			[false] = {
				knob = { style = p1.Color.Content.Emphasis },
				iconContainer = { backgroundStyle = p1.Inverse.Content.Emphasis }
			},
			[true] = {
				knob = { style = p1.Inverse.Content.Emphasis },
				iconContainer = { backgroundStyle = p1.Color.Content.Emphasis }
			}
		}
	}
end

return function(p1, p2, p3)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local Knob = VariantsContextModule.useVariants("Knob", variantsFactory, p1)
	
	return ComposeStyleVariantModule(Knob.common, Knob.sizes[p2], Knob.isInverse[p3])
end