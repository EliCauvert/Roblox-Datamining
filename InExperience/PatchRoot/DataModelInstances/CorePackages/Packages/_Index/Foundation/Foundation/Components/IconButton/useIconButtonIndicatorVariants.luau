-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DashModule = require(Foundation.Parent.Dash)
local IconButtonIndicatorTypeModule = require(Foundation.Enums.IconButtonIndicatorType)
local InputSizeModule = require(Foundation.Enums.InputSize)
local StatusIndicatorSizeModule = require(Foundation.Enums.StatusIndicatorSize)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)
local _ = require(Foundation.Providers.Style.Tokens)

local function v7(p1)
	-- upvalues: InputSizeModule (copy), IconButtonIndicatorTypeModule (copy), StatusIndicatorSizeModule (copy)
	local function buildOffset(Scale)
		-- upvalues: p1 (copy)
		return { offset = Scale * p1.Config.UI.Scale }
	end
	
	local function buildOffsets(Scale, Scale1, Scale2, Scale3)
		-- upvalues: InputSizeModule (upval), p1 (copy)
		return {
			[InputSizeModule.XSmall] = { offset = Scale * p1.Config.UI.Scale },
			[InputSizeModule.Small] = { offset = Scale1 * p1.Config.UI.Scale },
			[InputSizeModule.Medium] = { offset = Scale2 * p1.Config.UI.Scale },
			[InputSizeModule.Large] = { offset = Scale3 * p1.Config.UI.Scale }
		}
	end
	
	local function buildCountOffsets(Scale, Scale1)
		-- upvalues: InputSizeModule (upval), p1 (copy)
		return {
			[InputSizeModule.Medium] = { offset = Scale * p1.Config.UI.Scale },
			[InputSizeModule.Large] = { offset = Scale1 * p1.Config.UI.Scale }
		}
	end
	
	local function buildDots(p2, p3)
		-- upvalues: IconButtonIndicatorTypeModule (upval)
		return {
			[IconButtonIndicatorTypeModule.Activity] = p2,
			[IconButtonIndicatorTypeModule.Status] = p3
		}
	end
	
	local Map = {
		[IconButtonIndicatorTypeModule.Activity] = { verticalDirection = -1 },
		[IconButtonIndicatorTypeModule.Status] = { verticalDirection = 1 }
	}
	local Data = { size = StatusIndicatorSizeModule.Small }
	local Data1 = { size = StatusIndicatorSizeModule.XXSmall }
	local Map1 = {
		[IconButtonIndicatorTypeModule.Activity] = {
			[InputSizeModule.XSmall] = { size = StatusIndicatorSizeModule.XSmall },
			[InputSizeModule.Small] = Data,
			[InputSizeModule.Medium] = Data,
			[InputSizeModule.Large] = Data
		},
		[IconButtonIndicatorTypeModule.Status] = {
			[InputSizeModule.XSmall] = Data1,
			[InputSizeModule.Small] = Data1,
			[InputSizeModule.Medium] = Data1,
			[InputSizeModule.Large] = { size = StatusIndicatorSizeModule.XSmall }
		}
	}
	local Offsets = buildOffsets(7, 9, 10, 11)
	local Offsets1 = buildOffsets(6, 8, 10, 11)
	local Utility = {
		offsets = {
			dots = {
				[IconButtonIndicatorTypeModule.Activity] = Offsets,
				[IconButtonIndicatorTypeModule.Status] = Offsets1
			},
			count = {
				[InputSizeModule.Medium] = { offset = 12 * p1.Config.UI.Scale },
				[InputSizeModule.Large] = { offset = 16 * p1.Config.UI.Scale }
			}
		},
		overMediaOffsets = {
			count = {
				[InputSizeModule.Medium] = { offset = 12 * p1.Config.UI.Scale },
				[InputSizeModule.Large] = { offset = 12 * p1.Config.UI.Scale }
			}
		}
	}
	local Offsets2 = buildOffsets(10, 13, 17, 21)
	local Offsets21 = buildOffsets(10, 14, 18, 21)
	local Offsets3 = {
		dots = {
			[IconButtonIndicatorTypeModule.Activity] = Offsets2,
			[IconButtonIndicatorTypeModule.Status] = Offsets21
		},
		count = {
			[InputSizeModule.Medium] = { offset = 16 * p1.Config.UI.Scale },
			[InputSizeModule.Large] = { offset = 20 * p1.Config.UI.Scale }
		}
	}
	local Offsets4 = buildOffsets(6, 8, 11, 14)
	local Offsets41 = buildOffsets(7, 10, 13, 15)
	local Rounded = {
		offsets = Offsets3,
		overMediaOffsets = {
			dots = {
				[IconButtonIndicatorTypeModule.Activity] = Offsets4,
				[IconButtonIndicatorTypeModule.Status] = Offsets41
			}
		}
	}
	local Offsets5 = buildOffsets(9, 12, 15, 17)
	local Offsets51 = buildOffsets(8, 11, 14, 16)
	
	return {
		types = Map,
		sizes = Map1,
		utility = Utility,
		rounded = Rounded,
		circular = {
			offsets = {
				dots = {
					[IconButtonIndicatorTypeModule.Activity] = Offsets5,
					[IconButtonIndicatorTypeModule.Status] = Offsets51
				},
				count = {
					[InputSizeModule.Medium] = { offset = 15 * p1.Config.UI.Scale },
					[InputSizeModule.Large] = { offset = 18 * p1.Config.UI.Scale }
				}
			},
			overMediaOffsets = {}
		}
	}
end

return function(p1, p2, p3, p4, p5, p6, p7)
	-- upvalues: VariantsContextModule (copy), v7 (copy), DashModule (copy)
	local IconButtonIndicator = VariantsContextModule.useVariants("IconButtonIndicator", v7, p1)
	local Circular = if p3 then if p4 then IconButtonIndicator.circular else IconButtonIndicator.rounded else IconButtonIndicator.utility
	
	local function getOffset(Offsets) --[[ Line: 148 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p6 (copy), p5 (copy), p2 (copy)
		local Count = if p6 then Offsets.count elseif Offsets.dots then Offsets.dots[p5] else nil
		
		return if Count then Count[p2] else {}
	end
	
	local JoinFunction = DashModule.join
	local Type = IconButtonIndicator.types[p5]
	local SizeEntry = IconButtonIndicator.sizes[p5][p2]
	local Offsets = Circular.offsets
	local Offset = getOffset(Offsets)
	local Offset1 = nil
	
	if p7 then
		local OverMediaOffsets = Circular.overMediaOffsets
		Offset1 = getOffset(OverMediaOffsets)
	else
		Offset1 = {}
	end
	return JoinFunction(Type, SizeEntry, Offset, Offset1)
end