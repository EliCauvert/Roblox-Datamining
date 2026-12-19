local BreakpointModule = require(script:FindFirstAncestor("FoundationChrome").Parent.AppComposition.Breakpoint)
local FoundationBreakpointModule = require(script.Parent.foundationBreakpoint)

local function _(Large, p1)
	-- upvalues: BreakpointModule (copy)
	return if Large == BreakpointModule.XLarge or Large == BreakpointModule.XXLarge then p1.Size.Size_1800 elseif Large == BreakpointModule.Medium or Large == BreakpointModule.Large then p1.Size.Size_1600 else p1.Size.Size_1400
end

return function(p1, p2)
	-- upvalues: FoundationBreakpointModule (copy), BreakpointModule (copy)
	local FoundationBreakpointModuleResult = FoundationBreakpointModule(p1)
	
	return if FoundationBreakpointModuleResult == BreakpointModule.XLarge or FoundationBreakpointModuleResult == BreakpointModule.XXLarge then p2.Size.Size_1800 elseif FoundationBreakpointModuleResult == BreakpointModule.Medium or FoundationBreakpointModuleResult == BreakpointModule.Large then p2.Size.Size_1600 else p2.Size.Size_1400
end