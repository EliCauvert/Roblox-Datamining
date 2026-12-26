-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Config = {
	eventName = "followSuccess",
	throttlingPercentage = 10000,
	description = "Fires after a user successfully follows another user",
	backends = { "EventIngest" },
	lastUpdated = { 2026, 11, 5 }
}

return function(Callback)
	-- upvalues: Config (copy)
	return function(p1)
		-- upvalues: Callback (copy), Config (upval)
		Callback(Config, {
			eventContext = "SocialFollow",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = { surface = p1.surface, source = p1.source or p1.surface }
		})
	end
end