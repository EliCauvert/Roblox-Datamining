-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DashModule = require(Foundation.Parent.Dash)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local InputSizeModule = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Components.Types)
local IconSizeModule = require(Foundation.Enums.IconSize)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local ConstantsModule = require(Foundation.Constants)
local GetSharedVariantsModule = require(Foundation.Components.Button.getSharedVariants)

local function v12(p1)
	-- upvalues: GetSharedVariantsModule (copy), InputSizeModule (copy), IconSizeModule (copy), ActionAffordanceVariantModule (copy), DashModule (copy), ColorNamespaceModule (copy), ConstantsModule (copy)
	local SharedVariantsModule = GetSharedVariantsModule(p1)
	
	local function squareSize(p2): UDim2
		-- upvalues: SharedVariantsModule (copy)
		local Height = SharedVariantsModule.sizes[p2].container.height
		
		return UDim2.fromOffset(Height, Height)
	end
	
	local XSmall = InputSizeModule.XSmall
	local Height = SharedVariantsModule.sizes[InputSizeModule.XSmall].container.height
	local Data = {
		container = {
			size = UDim2.fromOffset(Height, Height),
			padding = UDim.new(0, p1.Size.Size_100)
		},
		content = { iconSize = IconSizeModule.Small }
	}
	local Small = InputSizeModule.Small
	local Height1 = SharedVariantsModule.sizes[InputSizeModule.Small].container.height
	local Data1 = {
		container = {
			size = UDim2.fromOffset(Height1, Height1),
			padding = UDim.new(0, p1.Size.Size_150)
		},
		content = { iconSize = IconSizeModule.Medium }
	}
	local Height2 = SharedVariantsModule.sizes[InputSizeModule.Medium].container.height
	local Map = {
		[true] = {
			[XSmall] = Data,
			[Small] = Data1,
			[InputSizeModule.Medium] = {
				container = {
					size = UDim2.fromOffset(Height2, Height2),
					padding = UDim.new(0, p1.Size.Size_200)
				},
				content = { iconSize = IconSizeModule.Large }
			}
		},
		[false] = {
			[InputSizeModule.XSmall] = { content = { iconSize = IconSizeModule.XSmall } },
			[InputSizeModule.Small] = { content = { iconSize = IconSizeModule.Small } },
			[InputSizeModule.Medium] = { content = { iconSize = IconSizeModule.Large } }
		}
	}
	local OverMedia = ActionAffordanceVariantModule.OverMedia
	local MapResult = DashModule.map(ColorNamespaceModule, function()
		-- upvalues: p1 (copy)
		return {
			container = { tag = "bg-over-media-0" },
			content = { style = p1.Color.Content.Emphasis }
		}
	end)
	local MapResult1 = DashModule.map(ColorNamespaceModule, function(p2)
		-- upvalues: ConstantsModule (upval), p1 (copy)
		return {
			container = {
				stateLayer = {
					mode = ConstantsModule.COLOR_NAMESPACE_TO_STATE_LAYER_MODE[false][p2]
				}
			},
			content = { style = p1[p2].Content.Emphasis }
		}
	end)
	
	return {
		common = {
			container = { tag = "row align-x-center align-y-center auto-xy clip" }
		},
		types = {
			[OverMedia] = MapResult,
			[ActionAffordanceVariantModule.Utility] = MapResult1,
			[ActionAffordanceVariantModule.UtilityCompact] = MapResult1
		},
		sizes = Map,
		padding = {
			[true] = { container = { radius = p1.Radius.Medium } },
			[false] = { container = { radius = p1.Radius.XSmall } }
		},
		circular = {
			[true] = { container = { radius = p1.Radius.Circle } },
			[false] = {}
		}
	}
end

return function(p1, p2, OverMedia, p3, p4)
	-- upvalues: VariantsContextModule (copy), v12 (copy), ActionAffordanceVariantModule (copy), ComposeStyleVariantModule (copy), ColorNamespaceModule (copy)
	local ActionAffordance = VariantsContextModule.useVariants("ActionAffordance", v12, p1)
	local IsNotOverMediaMatch = OverMedia ~= ActionAffordanceVariantModule.UtilityCompact
	
	return ComposeStyleVariantModule(ActionAffordance.common, ActionAffordance.types[OverMedia][p3 or ColorNamespaceModule.Color], ActionAffordance.sizes[IsNotOverMediaMatch][p2], ActionAffordance.padding[IsNotOverMediaMatch], ActionAffordance.circular[OverMedia == ActionAffordanceVariantModule.OverMedia or p4])
end