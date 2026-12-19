local _ = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local SendNxmApportioningDiagnosticFunction = require(script.Parent.Parent.Generated.NxmApportioningTelemetry).sendNxmApportioningDiagnostic

return {
	log = function(EventKind, p1)
		-- upvalues: SendNxmApportioningDiagnosticFunction (copy)
		SendNxmApportioningDiagnosticFunction({ eventKind = EventKind }, p1)
	end
}