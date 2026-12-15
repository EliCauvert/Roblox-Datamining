local _ = require(script.Parent.AccountSettingsPage)
local config = {
	eventName = "AccountSettingsEntryPointOpened",
	description = "An account settings page opened from AccountSettingsEntryPoints.openAccountSettings, by calling surface (surface_key), page and presentation (Webview, QrCode or ExternalBrowser).",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 12, 10 }
}

return function(Page, p1, Presentation, p2)
	-- upvalues: config (copy)
	(p2 or game:GetService("TelemetryService")):LogCounter(config, {
		customFields = {
			surface_key = if type(p1) == "string" and p1 ~= "" then p1 else "None",
			page = Page,
			presentation = Presentation
		}
	})
end