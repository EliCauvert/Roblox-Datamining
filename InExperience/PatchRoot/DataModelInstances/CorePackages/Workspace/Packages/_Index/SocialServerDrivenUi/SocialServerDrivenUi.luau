-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return {
	OpenProfileQRCodePageBridge = require(script.System.OpenProfileQRCodePageBridge),
	PymkNavigationBridge = require(script.System.PymkNavigationBridge),
	SocialSduiComponentWrapper = require(script.Components.SocialSduiComponentWrapper.SocialSduiComponentWrapper),
	registerSocialActions = require(script.Actions.registerSocialActions),
	registerSocialActionTelemetryHandlers = require(script.Actions.TelemetryHandlers.registerSocialActionTelemetryHandlers),
	registerSocialComponents = require(script.System.registerSocialComponents),
	registerSocialImpressions = require(script.Impressions.registerSocialImpressions),
	FFlagSduiCreateSocialTelemetryRegistries = require(script.Flags.FFlagSduiCreateSocialTelemetryRegistries),
	["jest.config"] = script["jest.config"]
}