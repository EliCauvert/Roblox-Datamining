-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	dependencies = require(script.dependencies),
	Events = require(script.Events),
	EventStreamConstants = require(script.Constants.EventStreamConstants),
	LoginType = require(script.Constants.LoginType),
	authTimingUtil = require(script.Utils.authTimingUtil),
	TelemetryConfigs = require(script.RobloxTelemetry.TelemetryConfigs),
	RobloxTelemetry = require(script.RobloxTelemetry),
	Flags = {
		FFlagEnableTimeToLoginMetrics = require(script.Flags.FFlagEnableTimeToLoginMetrics),
		FFlagRestartTimeToLoginOnHumanInteractionRetry = require(script.Flags.FFlagRestartTimeToLoginOnHumanInteractionRetry)
	},
	["jest.config"] = script["jest.config"]
}