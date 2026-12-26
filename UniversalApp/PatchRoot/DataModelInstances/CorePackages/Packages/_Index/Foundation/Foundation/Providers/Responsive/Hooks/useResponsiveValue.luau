-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Enums.Breakpoint)
local _ = require(Foundation.Providers.Responsive.ResponsiveContext)
local _ = require(Foundation.Components.Types)
local UseBreakpointModule = require(script.Parent.useBreakpoint)
local UseResponsiveModule = require(Foundation.Providers.Responsive.useResponsive)

return function(p1, p2)
	-- upvalues: UseBreakpointModule (copy), UseResponsiveModule (copy)
	local UseBreakpointModuleResult = UseBreakpointModule(p1)
	
	return p2[UseResponsiveModule().config.breakpoint.shortNames[UseBreakpointModuleResult]]
end