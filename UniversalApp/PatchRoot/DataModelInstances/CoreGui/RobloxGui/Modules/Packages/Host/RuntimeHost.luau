local HostScopeModule = require(script.Parent.HostScope)
local HostRuntimeHost = HostScopeModule.declare("Host.runtimeHost", function()
	return { host = nil, changeListeners = {} }
end)

return {
	getRuntimeHost = function()
		-- upvalues: HostRuntimeHost (copy)
		local Host = HostRuntimeHost.get().host
		
		if Host == nil then
			error("getRuntimeHost: no runtime host is set. The app, preview or test bootstrap must call Host.setRuntimeHost(host) first (tests: HostDev.fakeRuntimeHosts(afterEach))", 2)
		end
		return Host
	end,
	peekRuntimeHost = function()
		-- upvalues: HostRuntimeHost (copy)
		return HostRuntimeHost.get().host
	end,
	setRuntimeHost = function(Host)
		-- upvalues: HostRuntimeHost (copy), HostScopeModule (copy)
		local GetResult = HostRuntimeHost.get()
		
		if Host == GetResult.host then return end
		local Host1 = GetResult.host
		
		if Host1 ~= nil then
			local ReportError = if Host1.analytics == nil then nil else Host1.analytics.reportError
			HostScopeModule.disposeAll(function(p1, HostScope)
				-- upvalues: ReportError (copy), Host1 (copy)
				if ReportError == nil then
					Host1.log({
						level = "Warning",
						tag = "HostScope",
						message = `dispose of "{HostScope}" failed: {tostring(p1)}`,
						context = { hostScope = HostScope }
					})
					
					return
				else
					ReportError(p1, { hostScope = HostScope })
				end
			end)
			HostRuntimeHost.provide(GetResult)
		end
		GetResult.host = Host
		
		for i in table.clone(GetResult.changeListeners) do
			i()
		end
	end,
	isRuntimeHost = function(Host): boolean
		-- upvalues: HostRuntimeHost (copy)
		return HostRuntimeHost.get().host == Host
	end,
	onRuntimeHostChanged = function(Key)
		-- upvalues: HostRuntimeHost (copy)
		local ChangeListeners = HostRuntimeHost.get().changeListeners
		ChangeListeners[Key] = true
		
		return function()
			-- upvalues: ChangeListeners (copy), Key (copy)
			ChangeListeners[Key] = nil
		end
	end
}