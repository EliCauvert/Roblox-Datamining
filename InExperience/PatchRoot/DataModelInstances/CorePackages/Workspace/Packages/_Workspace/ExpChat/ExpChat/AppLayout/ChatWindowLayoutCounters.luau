-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Config = {
	eventName = "ExpChatWindowLayoutApplied",
	description = "The chat window layout was picked, once on join and then each time a different rule is picked. customFields: layout (the rule name, or none).",
	links = "",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 20 }
}
local Config1 = {
	eventName = "ExpChatWindowLayoutFailed",
	description = "Part of a layout rule threw: a matcher or isActive (the rule was skipped) or applyLayout (the chat fell back to the defaults), once per rule and stage per session. customFields: layout (the rule name), stage (match/isActive/applyLayout).",
	links = "",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 20 }
}

local function logCounter(Config, CustomFields) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TelemetryService (copy)
	TelemetryService:LogCounter(Config, { customFields = CustomFields }, 1)
end

return {
	reportApplied = function(Layout)
		-- upvalues: Config (copy), TelemetryService (copy), logCounter (copy)
		logCounter(Config, { layout = Layout })
	end,
	reportFailed = function(Layout, Stage)
		-- upvalues: Config1 (copy), TelemetryService (copy), logCounter (copy)
		logCounter(Config1, { layout = Layout, stage = Stage })
	end
}