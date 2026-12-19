local BreakpointModule = require(script:FindFirstAncestor("FoundationChrome").Parent.AppComposition.Breakpoint)
local list = {
	{ maxWidth = 360, breakpoint = BreakpointModule.XSmall },
	{ maxWidth = 600, breakpoint = BreakpointModule.Small },
	{ maxWidth = 1140, breakpoint = BreakpointModule.Medium },
	{ maxWidth = 1520, breakpoint = BreakpointModule.Large },
	{ maxWidth = 1920, breakpoint = BreakpointModule.XLarge }
}

return function(p1)
	-- upvalues: list (copy), BreakpointModule (copy)
	for _, value in list do
		if p1 <= value.maxWidth then
			return value.breakpoint
		end
	end
	return BreakpointModule.XXLarge
end