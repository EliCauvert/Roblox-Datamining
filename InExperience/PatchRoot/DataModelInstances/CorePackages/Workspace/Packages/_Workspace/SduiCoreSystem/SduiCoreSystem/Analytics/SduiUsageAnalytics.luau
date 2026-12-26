-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Config = {
	eventName = "sdui_type_usage",
	description = "Per-page-load delta of SDUI component types and action types observed for a given (page, version). `components` and `actions` are comma-joined strings convertible to `repeated string` server-side.",
	throttlingPercentage = 10000,
	lastUpdated = { 26, 4, 24 },
	backends = { "Points", "EventIngest" }
}
local Config1 = {
	eventName = "sdui_param_usage",
	description = "Per-page-load delta of SDUI component-prop and action-param names observed for a given (page, version). `props` and `actionParams` are comma-joined strings convertible to `repeated string` server-side; each entry is shaped `componentType.propName` or `actionType.paramName`.",
	throttlingPercentage = 10000,
	lastUpdated = { 26, 4, 24 },
	backends = { "Points", "EventIngest" }
}

local function joinSet(ActionParams): string
	local List = {}
	
	for i, _ in ActionParams do
		table.insert(List, i)
	end
	table.sort(List)
	
	return table.concat(List, ",")
end

return {
	sendTypeUsageEvent = function(p1)
		-- upvalues: TelemetryService (copy), Config (copy), joinSet (copy)
		TelemetryService:LogEvent(Config, {
			customFields = {
				page = p1.page,
				version = p1.version,
				components = joinSet(p1.componentTypes),
				actions = joinSet(p1.actionTypes)
			},
			standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
		})
	end,
	sendParamUsageEvent = function(p1)
		-- upvalues: TelemetryService (copy), Config1 (copy), joinSet (copy)
		TelemetryService:LogEvent(Config1, {
			customFields = {
				page = p1.page,
				version = p1.version,
				props = joinSet(p1.props),
				actionParams = joinSet(p1.actionParams)
			},
			standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
		})
	end
}