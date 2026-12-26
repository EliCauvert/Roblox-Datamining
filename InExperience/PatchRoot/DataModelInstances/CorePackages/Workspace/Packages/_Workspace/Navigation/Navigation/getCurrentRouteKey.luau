-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.types)
local GetCurrentRouteStateModule = require(script.Parent.getCurrentRouteState)

return function(p1)
	-- upvalues: GetCurrentRouteStateModule (copy)
	local CurrentRouteStateModule = GetCurrentRouteStateModule(p1)
	
	return if CurrentRouteStateModule then CurrentRouteStateModule.key else nil
end