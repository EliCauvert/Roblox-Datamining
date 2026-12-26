-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local TelemetryService = game:GetService("TelemetryService")
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local Config = {
	eventName = "AdDisclosureMenuToggledCounter",
	description = "\t\tCounts the number of times the ad disclosure menu is toggled. \n\t\tCustom field \"isOpened\" indicates whether the menu was opened (true) or closed (false).\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 1, 13 }
}
local Config1 = {
	eventName = "AdDisclosureWhyThisAdToggledCounter",
	description = "\t\tCounts the number of times the \"Why This Ad\" modal is toggled. \n\t\tCustom field \"isOpened\" indicates whether the modal was opened (true) or closed (false).\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 1, 13 }
}
local Config2 = {
	eventName = "AdPreferencesLinkClickedCounter",
	description = "\t\tCounts the number of times the ad preferences link is clicked.\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 1, 13 }
}

return {
	logAdDisclosureMenuToggled = function(IsOpened)
		-- upvalues: TelemetryService (copy), Config (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config, {
			standardizedFields = StandardizedFields,
			customFields = { isOpened = IsOpened }
		}, 1)
	end,
	logAdDisclosureWhyThisAdToggled = function(IsOpened)
		-- upvalues: TelemetryService (copy), Config1 (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config1, {
			standardizedFields = StandardizedFields,
			customFields = { isOpened = IsOpened }
		}, 1)
	end,
	logAdPreferencesLinkClicked = function()
		-- upvalues: TelemetryService (copy), Config2 (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config2, {
			standardizedFields = StandardizedFields,
			customFields = {}
		}, 1)
	end
}