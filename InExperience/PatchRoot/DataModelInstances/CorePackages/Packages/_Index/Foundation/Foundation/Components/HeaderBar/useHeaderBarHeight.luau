-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Enums.Breakpoint)
local ConstantsModule = require(Foundation.Components.HeaderBar.constants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UseViewportBreakpointModule = require(Foundation.Providers.Responsive.Hooks.useViewportBreakpoint)

return function()
	-- upvalues: UseTokensModule (copy), UseViewportBreakpointModule (copy), ConstantsModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local UseViewportBreakpointModuleResult = UseViewportBreakpointModule()
	
	return UseTokensModuleResult.Size[`Size_{ConstantsModule.SIZE_BY_BREAKPOINT[UseViewportBreakpointModuleResult]}`]
end