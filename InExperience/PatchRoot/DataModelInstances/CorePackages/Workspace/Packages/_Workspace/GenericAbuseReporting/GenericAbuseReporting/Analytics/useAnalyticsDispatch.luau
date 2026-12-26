-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.React)
local AnalyticsDispatchContextModule = require(script.Parent.AnalyticsDispatchContext)

return function()
	-- upvalues: ReactModule (copy), AnalyticsDispatchContextModule (copy)
	return (ReactModule.useContext(AnalyticsDispatchContextModule))
end