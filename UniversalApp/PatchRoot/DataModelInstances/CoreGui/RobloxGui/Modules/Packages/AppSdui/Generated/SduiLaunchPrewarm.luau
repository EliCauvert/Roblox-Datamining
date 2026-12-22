local StartSduiLaunchPrewarmModule = require(script:FindFirstAncestor("AppSdui").Parent.SduiPage.startSduiLaunchPrewarm)
local config = {
	request = {
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetSduiTemplates",
		path = "/landing-page-api/v1/templates",
		retry = false,
		shouldSendAnalytics = false
	},
	entries = {
		{
			displayLocation = "DISPLAY_LOCATION_CHARTS",
			surfaceKey = "Games"
		}
	}
}

return function(p1)
	-- upvalues: StartSduiLaunchPrewarmModule (copy), config (copy)
	return StartSduiLaunchPrewarmModule(p1, config)
end