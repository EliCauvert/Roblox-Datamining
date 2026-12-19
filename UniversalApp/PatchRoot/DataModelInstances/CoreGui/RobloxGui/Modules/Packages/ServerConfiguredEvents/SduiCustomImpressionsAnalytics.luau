local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local StringifyBooleansModule = require(ServerConfiguredEvents.stringifyBooleans)
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

local function customImpressionsConfig(EventName)
	-- upvalues: HostFlagsModule (copy)
	return {
		eventName = EventName,
		backends = table.freeze({ "EventIngest", "Points" }),
		throttlingPercentage = HostFlagsModule().FIntLuaAppItemImpressionsEventThrottlingHundredthsPercent,
		lastUpdated = table.freeze({ 26, 3, 17 }),
		description = `SDUI custom impression event: {EventName}`
	}
end

return {
	logCustomImpressions = function(EventName, EventContext, CustomFields)
		-- upvalues: GetRuntimeHostFunction (copy), StringifyBooleansModule (copy), customImpressionsConfig (copy), Frozen (copy)
		local Analytics = GetRuntimeHostFunction().analytics
		StringifyBooleansModule(CustomFields)
		Analytics.logEvent(customImpressionsConfig(EventName), {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields
		})
	end
}