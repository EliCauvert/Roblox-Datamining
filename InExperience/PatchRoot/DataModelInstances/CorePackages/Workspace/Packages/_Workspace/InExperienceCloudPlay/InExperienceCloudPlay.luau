-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UnsuccessfulJoinModule = require(script.UnsuccessfulJoin)

return {
	markUnsuccessfulJoin = UnsuccessfulJoinModule.markUnsuccessfulJoin,
	consumeUnsuccessfulJoin = UnsuccessfulJoinModule.consumeUnsuccessfulJoin,
	mountCloudPlayUIOverlay = require(script.mountCloudPlayUIOverlay),
	getCloudClientService = require(script.getCloudClientService),
	showUnsupportedFeatureSnackbar = require(script.showUnsupportedFeatureSnackbar),
	CloudPlayTelemetry = require(script.CloudPlayTelemetry),
	["jest.config"] = script["jest.config"]
}