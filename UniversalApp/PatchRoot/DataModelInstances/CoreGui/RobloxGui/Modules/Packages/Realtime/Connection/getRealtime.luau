local Parent = script:FindFirstAncestor("Realtime").Parent
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local HostScopedModule = require(Parent.Host.hostScoped)
local CreateRealtimeModule = require(script.Parent.createRealtime)
local RealtimeErrorsModule = require(script.Parent.Parent.Generated.RealtimeErrors)
local RealtimeRealtime = HostScopedModule("Realtime.realtime", function(_)
	-- upvalues: CreateRealtimeModule (copy), GetAppActiveModule (copy), RealtimeErrorsModule (copy)
	return CreateRealtimeModule(game:GetService("NotificationService"), GetAppActiveModule(), function(p1, p2)
		-- upvalues: RealtimeErrorsModule (upval)
		RealtimeErrorsModule.report("subscriberHandler", p1, p2)
	end)
end)

return function()
	-- upvalues: RealtimeRealtime (copy)
	return RealtimeRealtime.get()
end