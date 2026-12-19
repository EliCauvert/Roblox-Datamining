local _ = script:FindFirstAncestor("AppComposition").Parent
local GetCompositionLayoutModule = require(script.Parent.getCompositionLayout)

return function(p1): boolean
	-- upvalues: GetCompositionLayoutModule (copy)
	local Breakpoint = GetCompositionLayoutModule().getBreakpoint(p1)
	
	return Breakpoint == "XSmall" or Breakpoint == "Small"
end