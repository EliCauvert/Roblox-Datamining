-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local PluginContextModule = require(script.Parent.PluginContext)

return function(p1)
	-- upvalues: ReactModule (copy), PluginContextModule (copy)
	return ReactModule.createElement(PluginContextModule.Provider, { value = p1.plugin or ReactModule.None }, p1.children)
end