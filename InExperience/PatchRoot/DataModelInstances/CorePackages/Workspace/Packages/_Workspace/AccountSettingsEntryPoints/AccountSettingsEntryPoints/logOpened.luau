-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script.Parent.AccountSettingsPage)
local Config = {
	eventName = "AccountSettingsEntryPointOpened",
	description = "An account settings page opened from AccountSettingsEntryPoints.openAccountSettings, by calling surface (surface_key), page and presentation (Webview, QrCode or ExternalBrowser).",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 12, 10 }
}

return function(Page, p1, Presentation, p2)
	-- upvalues: Config (copy)
	(p2 or game:GetService("TelemetryService")):LogCounter(Config, {
		customFields = {
			surface_key = if type(p1) == "string" and p1 ~= "" then p1 else "None",
			page = Page,
			presentation = Presentation
		}
	})
end