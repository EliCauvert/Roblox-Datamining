-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local PaginationSizeModule = require(Foundation.Enums.PaginationSize)
local _ = require(Foundation.Providers.Style.Tokens)
local Map = {
	[PaginationSizeModule.Small] = "row align-x-center align-y-center radius-circle size-600-600",
	[PaginationSizeModule.Medium] = "row align-x-center align-y-center radius-circle size-800-800"
}
local Map1 = {
	[PaginationSizeModule.Small] = "text-label-small",
	[PaginationSizeModule.Medium] = "text-label-medium"
}

return {
	getCircularSlotTag = function(p1)
		-- upvalues: Map (copy)
		return Map[p1]
	end,
	getPageLabelTag = function(p1): string
		-- upvalues: Map1 (copy)
		return `auto-xy {Map1[p1]} content-default text-align-x-center text-align-y-center`
	end,
	getPageLabelTextTag = function(p1): string
		-- upvalues: Map1 (copy)
		return `auto-xy {Map1[p1]} text-align-x-center text-align-y-center`
	end,
	getSlotCursor = function(p1)
		return {
			radius = UDim.new(0, p1.Radius.Circle),
			offset = p1.Size.Size_150,
			borderWidth = math.floor(p1.Stroke.Thicker)
		}
	end,
	needsWidePageSlot = function(A: number): boolean
		return A > 999
	end
}