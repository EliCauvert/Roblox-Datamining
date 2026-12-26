-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	Analytics = require(script.Analytics),
	AnalyticsReporters = require(script.AnalyticsReporters),
	getPlatformTarget = require(script.getPlatformTarget),
	ReportToDiagByCountryCode = require(script.ReportToDiagByCountryCode),
	RequestTimeDiag = require(script.RequestTimeDiag),
	Events = {
		pageHeartbeat = require(script.Events.pageHeartbeat),
		userInteractions = require(script.Events.userInteractions)
	}
}