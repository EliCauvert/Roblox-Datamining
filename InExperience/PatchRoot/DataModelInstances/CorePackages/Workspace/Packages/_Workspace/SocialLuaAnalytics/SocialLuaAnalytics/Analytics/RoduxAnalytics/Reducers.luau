-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Rodux = require(script.Parent.Parent.Parent.dependencies).Rodux
local _ = require(script.Parent.AnalyticsTypes)
local BySessionKeyModule = require(script.bySessionKey)

return function(p1)
	-- upvalues: Rodux (copy), BySessionKeyModule (copy)
	return Rodux.combineReducers({ bySessionKey = BySessionKeyModule(p1) })
end