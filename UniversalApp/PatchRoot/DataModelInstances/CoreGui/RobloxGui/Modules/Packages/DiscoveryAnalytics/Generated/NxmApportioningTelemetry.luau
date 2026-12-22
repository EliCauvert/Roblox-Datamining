local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local Tbl = {
	eventName = "NxmApportioningDiagnostic",
	description = "Diagnostic events for the NxM apportioning dry-run",
	backends = table.freeze({ "EventIngest", "Points" }),
	lastUpdated = table.freeze({ 26, 7, 7 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})

return table.freeze({
	nxmApportioningDiagnosticConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppNxMApportioningDiagnosticThrottleHundredthsPercent
		
		return Copy
	end,
	sendNxmApportioningDiagnostic = function(CustomFields, p1)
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
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppNxMApportioningDiagnosticThrottleHundredthsPercent
		LogEventFunction(Copy, {
			standardizedFields = Frozen,
			customFields = CustomFields1
		})
	end,
	eventNames = table.freeze({ NxmApportioningDiagnostic = "NxmApportioningDiagnostic" })
})