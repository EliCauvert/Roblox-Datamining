local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local _ = DiscoveryAnalytics.Parent

return {
	reportDiagnostic = function(p1, p2)
		-- upvalues: DiscoveryAnalytics (copy)
		require(DiscoveryAnalytics.Telemetry.ApportioningDiagnosticAnalytics).log(p1, p2)
	end,
	reportError = function(p1, p2, p3)
		-- upvalues: DiscoveryAnalytics (copy)
		require(DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError(p1, p2, p3)
	end
}