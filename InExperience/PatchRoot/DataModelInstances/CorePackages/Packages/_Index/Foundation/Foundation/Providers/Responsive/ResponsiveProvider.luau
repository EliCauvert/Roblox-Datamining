-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BreakpointConfigModule = require(Foundation.Utility.Responsive.BreakpointConfig)
local GridConfigModule = require(Foundation.Utility.Responsive.GridConfig)
local ResponsiveContextModule = require(script.Parent.ResponsiveContext)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	config = {
		breakpoint = BreakpointConfigModule,
		grid = GridConfigModule
	}
}

return function(p1)
	-- upvalues: ReactModule (copy), WithDefaultsModule (copy), Data (copy), ResponsiveContextModule (copy)
	return ReactModule.createElement(ResponsiveContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: WithDefaultsModule (upval), p1 (copy), Data (upval)
			return {
				config = WithDefaultsModule(p1.config or {}, Data.config)
			}
		end, { p1.config })
	}, p1.children)
end