local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local config = {
	eventName = "sdui_param_usage",
	throttlingPercentage = 10000,
	description = "Per-page-load delta of SDUI component-prop and action-param names observed for a given (page, version). `props` and `actionParams` are comma-joined strings convertible to `repeated string` server-side; each entry is shaped `componentType.propName` or `actionType.paramName`.",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 26, 4, 24 })
}
local config1 = {
	eventName = "sdui_type_usage",
	throttlingPercentage = 10000,
	description = "Per-page-load delta of SDUI component types and action types observed for a given (page, version). `components` and `actions` are comma-joined strings convertible to `repeated string` server-side.",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 26, 4, 24 })
}
local Frozen = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })
local Frozen1 = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })

return table.freeze({
	sendSdui_param_usage = function(CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, { standardizedFields = Frozen, customFields = CustomFields })
	end,
	sendSdui_type_usage = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			standardizedFields = Frozen1,
			customFields = CustomFields
		})
	end,
	eventNames = table.freeze({
		sdui_param_usage = "sdui_param_usage",
		sdui_type_usage = "sdui_type_usage"
	})
})