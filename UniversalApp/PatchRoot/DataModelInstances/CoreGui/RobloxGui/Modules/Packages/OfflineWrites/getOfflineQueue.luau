local Parent = script:FindFirstAncestor("OfflineWrites").Parent
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local HostScopedModule = require(Parent.Host.hostScoped)
local ObserveReachableModule = require(Parent.HttpClient.observeReachable)
local ObserveNetworkModule = require(Parent.Realtime.observeNetwork)
local SignalsModule = require(Parent.Signals)
local OfflineWritesFlagsModule = require(script.Parent.OfflineWritesFlags)
local CreateOfflineQueueModule = require(script.Parent.createOfflineQueue)

local function observeResume(Callback)
	-- upvalues: GetAppActiveModule (copy), SignalsModule (copy)
	local AppActiveModule = GetAppActiveModule()
	local AppActiveModuleResult = AppActiveModule(false)
	
	return SignalsModule.createEffect(function(p1)
		-- upvalues: AppActiveModule (copy), AppActiveModuleResult (ref), Callback (copy)
		local AppActiveModuleResult1 = AppActiveModule(p1)
		
		if AppActiveModuleResult1 and not AppActiveModuleResult then
			Callback()
		end
		AppActiveModuleResult = AppActiveModuleResult1
	end)
end

local OfflineWritesOfflineQueue = HostScopedModule("OfflineWrites.offlineQueue", function(p1)
	-- upvalues: CreateOfflineQueueModule (copy), OfflineWritesFlagsModule (copy), ObserveNetworkModule (copy), observeResume (copy), ObserveReachableModule (copy)
	return CreateOfflineQueueModule(p1, function()
		-- upvalues: OfflineWritesFlagsModule (upval)
		return OfflineWritesFlagsModule.FFlagPlatformOfflineWriteQueue
	end, {
		observeNetwork = ObserveNetworkModule,
		observeResume = observeResume,
		observeReachable = function(p2)
			-- upvalues: ObserveReachableModule (upval), p1 (copy)
			return ObserveReachableModule(p2, p1)
		end
	})
end)

return function()
	-- upvalues: OfflineWritesOfflineQueue (copy)
	return OfflineWritesOfflineQueue.get()
end