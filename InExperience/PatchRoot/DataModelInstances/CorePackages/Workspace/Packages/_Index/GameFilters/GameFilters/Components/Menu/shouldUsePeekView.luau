-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ResponsiveModule = require(script:FindFirstAncestor("GameFilters").Parent.Responsive)
local UseBreakpointXOrSmallerFunction = ResponsiveModule.useBreakpointXOrSmaller

return function()
	-- upvalues: UseBreakpointXOrSmallerFunction (copy), ResponsiveModule (copy)
	return UseBreakpointXOrSmallerFunction(ResponsiveModule.Keys.Small)
end