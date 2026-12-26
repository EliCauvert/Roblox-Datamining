-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("ServerTriggeredModals").Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local Data = {
	eventName = "ServerTriggeredModals_NetworkLatency",
	description = "Response latency from server triggered modals request",
	backends = { LoggingProtocolModule.TelemetryBackends.Stats },
	lastUpdated = { 25, 8, 29 }
}

return function(Endpoint_name, p1, Status_code, Default1)
	-- upvalues: Default (copy), Data (copy)
	if Default1 == nil then
		Default1 = Default
	end
	assert(Default1, "loggingProtocol must exists")
	Default1:logRobloxTelemetryStat(Data, p1, { endpoint_name = Endpoint_name, status_code = Status_code })
end