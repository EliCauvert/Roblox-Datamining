-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent.LoggingProtocol)

return function(p1, p2, p3)
	-- upvalues: LoggingProtocolModule (copy)
	LoggingProtocolModule.default:logRobloxTelemetryCounter(p1, p2 or 1, p3 or {})
end