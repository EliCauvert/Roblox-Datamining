-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Default = require(script:FindFirstAncestor("DiscoveryUtils").Parent.LoggingProtocol).default
local Data = {
	eventName = "DiscoveryResponseSize",
	description = "Response body size for discovery network requests",
	links = "",
	backends = { Default.TelemetryBackends.Stats },
	throttlingPercentage = game:DefineFastInt("DiscoveryResponseSizeEventHundredthsPercent", 0),
	lastUpdated = { 24, 8, 2 }
}

return function(Endpoint_name, p1, Default1)
	-- upvalues: Default (copy), Data (copy)
	if Default1 == nil then
		Default1 = Default
	end
	assert(Default1, "LoggingProtocol must exist")
	Default1:logRobloxTelemetryStat(Data, p1.responseSize, { endpoint_name = Endpoint_name })
end