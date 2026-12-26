-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("AuthCommon").Parent.LoggingProtocol)
game:DefineFastInt("LoginByOtpSSOErrorsThrottleHundrethsPercent", 0)

return {
	eventName = "LoginByOtpSSOErrors",
	description = "Report LoginByOtp SSO error codes to Points with document name \"loginbyotpssoerrors\"",
	backends = { LoggingProtocolModule.TelemetryBackends.Points },
	throttlingPercentage = game:GetFastInt("LoginByOtpSSOErrorsThrottleHundrethsPercent"),
	lastUpdated = { 26, 10, 20 }
}