-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TelemetryService = require(script:FindFirstAncestor("AppShortcutBar").Parent.MockableProxyServices).TelemetryService
local Config = {
	eventName = "UnifyShortcutBarExposureLoggedEvent",
	throttlingPercentage = 10000,
	links = "proto-schemas: production/eventstream/console/unify_shortcut_bar_exposure_logged.proto",
	description = "Once per session, right before the shortcut bar calls LogFlagLinkedUserLayerExposure. Sent to ingest_proto.unify_shortcut_bar_exposure_logged.",
	backends = { "EventIngest" },
	lastUpdated = { 26, 11, 11 }
}

return function(Sticky_bar_enabled)
	-- upvalues: TelemetryService (copy), Config (copy)
	TelemetryService:LogEvent(Config, {
		customFields = { sticky_bar_enabled = Sticky_bar_enabled }
	})
end