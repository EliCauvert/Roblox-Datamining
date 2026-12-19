local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local config = {
	eventName = "DiscoveryEventErrorLogger_ErrorCounter",
	description = "Counter related to discovery event errors",
	links = "https://roblox.atlassian.net/browse/CLIGROW-2890",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 25, 10, 14 })
}
local Tbl = {
	eventName = "DiscoveryEventErrorLogger_ErrorDetails",
	description = "Error messages related to discovery events",
	links = "https://roblox.atlassian.net/browse/CLIGROW-2890",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 10, 14 })
}
local Frozen = table.freeze({ Enum.TelemetryStandardizedField.AddSessionInfo })

return table.freeze({
	sendDiscoveryEventErrorLogger_ErrorCounter = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields }, 1)
	end,
	discoveryEventErrorLoggerErrorDetailsConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryEventErrorDetailsHundredthsPercent
		
		return Copy
	end,
	sendDiscoveryEventErrorLogger_ErrorDetails = function(CustomFields, p1)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local CustomFields1 = CustomFields
		
		if p1 ~= nil then
			local t = {}
			
			for _, value in { p1, CustomFields } do
				for i, value1 in value do
					t[i] = value1
				end
			end
			CustomFields1 = t
		end
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryEventErrorDetailsHundredthsPercent
		LogEventFunction(Copy, {
			standardizedFields = Frozen,
			customFields = CustomFields1
		})
	end,
	eventNames = table.freeze({
		DiscoveryEventErrorLogger_ErrorCounter = "DiscoveryEventErrorLogger_ErrorCounter",
		DiscoveryEventErrorLogger_ErrorDetails = "DiscoveryEventErrorLogger_ErrorDetails"
	})
})