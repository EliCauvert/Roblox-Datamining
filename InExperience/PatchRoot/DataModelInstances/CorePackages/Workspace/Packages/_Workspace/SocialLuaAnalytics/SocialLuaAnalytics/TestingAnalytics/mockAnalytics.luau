-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1)
	return {
		Diag = { reportCounter = p1.fn(), reportStats = p1.fn() },
		EventStream = { setRBXEventStream = p1.fn(), sendEventDeferred = p1.fn() },
		Telemetry = {
			logRobloxTelemetryCounter = p1.fn(),
			logRobloxTelemetryEvent = p1.fn(),
			logRobloxTelemetryStat = p1.fn(),
			TelemetryBackends = {
				Points = "Points",
				Stats = "RobloxTelemetryStat",
				Counters = "RobloxTelemetryCounter",
				EventIngest = "EventIngest"
			}
		}
	}
end