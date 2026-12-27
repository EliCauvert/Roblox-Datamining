local TelemetryService = game:GetService("TelemetryService")
local config = {
	eventName = "ExpChatWindowLayoutApplied",
	description = "The chat window layout was picked, once on join and then each time a different rule is picked. customFields: layout (the rule name, or none).",
	links = "",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 20 }
}
local config1 = {
	eventName = "ExpChatWindowLayoutFailed",
	description = "Part of a layout rule threw: a matcher or isActive (the rule was skipped) or applyLayout (the chat fell back to the defaults), once per rule and stage per session. customFields: layout (the rule name), stage (match/isActive/applyLayout).",
	links = "",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 20 }
}

local function _(Config, CustomFields)
	-- upvalues: TelemetryService (copy)
	TelemetryService:LogCounter(Config, { customFields = CustomFields }, 1)
end

return {
	reportApplied = function(Layout)
		-- upvalues: config (copy), TelemetryService (copy)
		TelemetryService:LogCounter(config, { customFields = { layout = Layout } }, 1)
	end,
	reportFailed = function(Layout, Stage)
		-- upvalues: config1 (copy), TelemetryService (copy)
		TelemetryService:LogCounter(config1, { customFields = { layout = Layout, stage = Stage } }, 1)
	end
}