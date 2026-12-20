local BreakpointModule = require(script.Parent.Parent.Breakpoint)
local LuaAppsLiveModule = require(script.Parent.LuaAppsLive)
local list = {
	{ minWidth = 1632, breakpoint = BreakpointModule.XLarge },
	{ minWidth = 1120, breakpoint = BreakpointModule.Large },
	{ minWidth = 608, breakpoint = BreakpointModule.Medium },
	{ minWidth = 352, breakpoint = BreakpointModule.Small }
}
local List = {}

for i = #list, 1, -1 do
	table.insert(List, {
		breakpoint = list[i].breakpoint,
		width = list[i].minWidth
	})
end
return {
	resolveBreakpoint = function(p1)
		-- upvalues: list (copy), BreakpointModule (copy)
		for _, value in list do
			if value.minWidth <= p1 then
				return value.breakpoint
			end
		end
		return BreakpointModule.XSmall
	end,
	breakpointStarts = table.freeze(List),
	resolveBreakpointY = LuaAppsLiveModule.resolveBreakpointY,
	getBaseConfig = function(Large, p2)
		-- upvalues: BreakpointModule (copy)
		return if Large == BreakpointModule.XSmall then {
			columns = 3,
			margin = p2.Size.Size_300,
			gutter = p2.Gutter.Small,
			carouselPeek = p2.Size.Size_900
		} elseif Large == BreakpointModule.Small then {
			columns = 6,
			margin = p2.Margin.Small,
			gutter = p2.Gutter.Medium,
			carouselPeek = p2.Size.Size_1500
		} elseif Large == BreakpointModule.Medium then {
			columns = 12,
			carouselPeek = 0,
			margin = p2.Margin.Medium,
			gutter = p2.Gutter.Medium
		} elseif Large == BreakpointModule.Large then {
			columns = 12,
			carouselPeek = 0,
			margin = p2.Size.Size_800,
			gutter = p2.Gutter.Large
		} else {
			columns = 12,
			carouselPeek = 0,
			margin = p2.Size.Size_1000,
			gutter = p2.Gutter.Large
		}
	end,
	maxWidths = LuaAppsLiveModule.maxWidths,
	supportRegion = LuaAppsLiveModule.supportRegion,
	splitPane = LuaAppsLiveModule.splitPane,
	compactMaxWidth = LuaAppsLiveModule.compactMaxWidth,
	transientWidths = LuaAppsLiveModule.transientWidths
}