-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ResponsiveModule = require(script:FindFirstAncestor("AccountUpgrade").Parent.Responsive)

return function()
	-- upvalues: ResponsiveModule (copy)
	return (ResponsiveModule.useBreakpointXOrSmaller(ResponsiveModule.Keys.Small))
end