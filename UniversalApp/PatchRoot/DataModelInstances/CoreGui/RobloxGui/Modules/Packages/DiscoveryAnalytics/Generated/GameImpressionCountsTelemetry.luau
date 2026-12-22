local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent

local function gameImpsConfig(EventName)
	return {
		throttlingPercentage = 10000,
		description = "Game impressions sent, by platform and context",
		eventName = EventName,
		backends = table.freeze({ "RobloxTelemetryCounter" }),
		lastUpdated = table.freeze({ 26, 11, 11 })
	}
end

return table.freeze({
	gameImpsConfig = gameImpsConfig,
	sendGameImps = function(EventName, p1)
		-- upvalues: Parent (copy), gameImpsConfig (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(gameImpsConfig(EventName), nil, p1)
	end
})