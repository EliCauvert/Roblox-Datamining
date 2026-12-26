-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.AnalyticsTypes)
local GetSessionIdByKeyModule = require(script.getSessionIdByKey)

return function(p1)
	-- upvalues: GetSessionIdByKeyModule (copy)
	return { getSessionIdByKey = GetSessionIdByKeyModule(p1) }
end