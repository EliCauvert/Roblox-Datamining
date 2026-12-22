local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local StringifyBooleansModule = require(ServerConfiguredEvents.stringifyBooleans)
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function customAnalyticsEventConfig(EventName)
	return {
		throttlingPercentage = 10000,
		eventName = EventName,
		backends = table.freeze({ "EventIngest" }),
		lastUpdated = table.freeze({ 26, 11, 12 }),
		description = `SDUI CustomAnalyticsEvent: {EventName}`
	}
end

return {
	logCustomAnalyticsEvent = function(EventName, EventContext, CustomFields)
		-- upvalues: GetRuntimeHostFunction (copy), StringifyBooleansModule (copy), customAnalyticsEventConfig (copy), Frozen (copy), GetPlatformTargetModule (copy)
		local Analytics = GetRuntimeHostFunction().analytics
		StringifyBooleansModule(CustomFields)
		Analytics.logEvent(customAnalyticsEventConfig(EventName), {
			eventContext = EventContext,
			customFields = CustomFields,
			standardizedFields = Frozen,
			legacyOverrideTargetForEventIngest = GetPlatformTargetModule()
		})
	end
}