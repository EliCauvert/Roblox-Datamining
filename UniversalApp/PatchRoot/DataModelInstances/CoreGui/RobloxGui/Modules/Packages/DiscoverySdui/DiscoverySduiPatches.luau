local HostFlagsModule = require(script:FindFirstAncestor("DiscoverySdui").Parent.PlatformFlags.hostFlags)

return {
	SduiActionsFireOwnTelemetry = function()
		-- upvalues: HostFlagsModule (copy)
		return HostFlagsModule().FFlagSduiActionsUpdateFiresOwnTelemetry
	end
}