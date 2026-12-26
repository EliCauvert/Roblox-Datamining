-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("DiscoveryUtils").Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local Data = {
	eventName = "DiscoveryResponse_Error",
	description = "Response errors for discovery network requests",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = game:DefineFastInt("DiscoveryResponseErrorEventHundredthsPercent", 0),
	lastUpdated = { 24, 12, 2 }
}

local function getStatusCode(p1) --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	return (if typeof(p1) == "table" then tostring(p1.StatusCode) else nil) or "unknown"
end

return function(Endpoint_name, p1, Default1)
	-- upvalues: Default (copy), Data (copy), getStatusCode (copy)
	if Default1 == nil then
		Default1 = Default
	end
	assert(Default1, "LoggingProtocol must exist")
	Default1:logRobloxTelemetryCounter(Data, 1, {
		endpoint_name = Endpoint_name,
		status_code = getStatusCode(p1)
	})
end