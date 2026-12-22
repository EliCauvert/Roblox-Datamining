local Parent = script:FindFirstAncestor("Sessionization").Parent
local config = {
	eventName = "LuaAppNavigation_AnalyticsUnmapped",
	throttlingPercentage = 10000,
	description = "A Screen or Page reached the analytics route with no row in the route table, so it reports its own route name and sets no session tag (expect 0); route is its name.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 12, 3 })
}

return table.freeze({
	sendLuaAppNavigation_AnalyticsUnmapped = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields })
	end,
	eventNames = table.freeze({
		LuaAppNavigation_AnalyticsUnmapped = "LuaAppNavigation_AnalyticsUnmapped"
	})
})