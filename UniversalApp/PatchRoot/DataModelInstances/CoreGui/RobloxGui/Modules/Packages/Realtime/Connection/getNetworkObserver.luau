local CreateNetworkObserverModule = require(script.Parent.createNetworkObserver)
local GetRealtimeModule = require(script.Parent.getRealtime)
local RealtimeNetworkObserver = require(script:FindFirstAncestor("Realtime").Parent.Host.hostScoped)("Realtime.networkObserver", function(_)
	-- upvalues: CreateNetworkObserverModule (copy), GetRealtimeModule (copy)
	return CreateNetworkObserverModule(GetRealtimeModule().getConnectionState)
end)

return function()
	-- upvalues: RealtimeNetworkObserver (copy)
	return RealtimeNetworkObserver.get()
end