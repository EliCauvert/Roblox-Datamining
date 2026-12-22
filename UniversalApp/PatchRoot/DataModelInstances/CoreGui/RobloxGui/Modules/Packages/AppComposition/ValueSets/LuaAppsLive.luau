local BreakpointModule = require(script.Parent.Parent.Breakpoint)
local list = {
	{ maxWidth = 360, breakpoint = BreakpointModule.XSmall },
	{ maxWidth = 600, breakpoint = BreakpointModule.Small },
	{ maxWidth = 1140, breakpoint = BreakpointModule.Medium },
	{ maxWidth = 1520, breakpoint = BreakpointModule.Large },
	{ maxWidth = 1920, breakpoint = BreakpointModule.XLarge }
}
local List = {}

for i = 2, #list + 1 do
	local Entry = list[i]
	local config = {
		breakpoint = if Entry then Entry.breakpoint else BreakpointModule.XXLarge
	}
	config.width = list[i - 1].maxWidth
	table.insert(List, config)
end
return {
	compactMaxWidth = 600,
	resolveBreakpoint = function(p1)
		-- upvalues: list (copy), BreakpointModule (copy)
		for _, value in list do
			if p1 <= value.maxWidth then
				return value.breakpoint
			end
		end
		return BreakpointModule.XXLarge
	end,
	breakpointStarts = table.freeze(List),
	resolveBreakpointY = function(p2)
		-- upvalues: list (copy), BreakpointModule (copy)
		for _, value in list do
			if p2 <= value.maxWidth then
				return value.breakpoint
			end
		end
		return BreakpointModule.XXLarge
	end,
	getBaseConfig = function(Large, p3)
		-- upvalues: BreakpointModule (copy)
		if Large == BreakpointModule.XSmall then
			local Size300: number = p3.Size.Size_300
			
			return {
				columns = 3,
				margin = Size300,
				gutter = p3.Gutter.Small,
				carouselPeek = 2 * Size300
			}
		elseif Large == BreakpointModule.Small then
			local Small: number = p3.Margin.Small
			
			return {
				columns = 6,
				margin = Small,
				gutter = p3.Gutter.Medium,
				carouselPeek = 2 * Small
			}
		else
			return if Large == BreakpointModule.Medium or Large == BreakpointModule.Large then {
				columns = 12,
				carouselPeek = 0,
				margin = p3.Size.Size_800,
				gutter = p3.Gutter.Large
			} else {
				columns = 12,
				carouselPeek = 0,
				margin = p3.Size.Size_1600,
				gutter = p3.Gutter.XLarge
			}
		end
	end,
	maxWidths = table.freeze({ discovery = 1920, detail = 848 }),
	supportRegion = table.freeze({ widthScale = 0.33, minWidth = 355 }),
	splitPane = table.freeze({ minWidth = 800, collapsedBelow = BreakpointModule.Large }),
	transientWidths = table.freeze({
		sheetWidthMedium = 480,
		sheetWidthLarge = 640,
		drawerWidthMedium = 320
	})
}