-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("ServerTriggeredModals").Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local Data = {
	eventName = "ServerTriggeredModals_HttpStatusCode",
	description = "Response status code from server triggered modals request",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 25, 8, 29 }
}

return function(Endpoint_name, p1, Default1)
	-- upvalues: Default (copy), Data (copy)
	if Default1 == nil then
		Default1 = Default
	end
	assert(Default1, "loggingProtocol must exists")
	Default1:logRobloxTelemetryCounter(Data, 1, {
		endpoint_name = Endpoint_name,
		status_code = p1 or "unknown"
	})
end