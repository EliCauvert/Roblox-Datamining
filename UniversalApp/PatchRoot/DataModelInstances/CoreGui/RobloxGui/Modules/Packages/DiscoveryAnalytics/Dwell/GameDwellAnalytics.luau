local GameDwellTelemetryModule = require(script.Parent.Parent.Generated.GameDwellTelemetry)

return table.freeze({
	sendGameDwellEnd = GameDwellTelemetryModule.sendGameDwellEnd,
	sendGameDwellStart = GameDwellTelemetryModule.sendGameDwellStart
})