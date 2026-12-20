local Parent = script:FindFirstAncestor("RobloxApp").Parent
local StartAppModule = require(Parent.UniversalAppRoot.startApp)
local HostScopeModule = require(Parent.Host.HostScope)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local CreateRequestInternalNetworkModule = require(Parent.RobloxAppHost.createRequestInternalNetwork)
local CreateRobloxAppHostModule = require(Parent.RobloxAppHost.createRobloxAppHost)
local ReadEngineLocalPlayerModule = require(Parent.RobloxAppHost.readEngineLocalPlayer)

return function(p1)
	-- upvalues: StartAppModule (copy), CreateRobloxAppHostModule (copy), CreateRequestInternalNetworkModule (copy), ReadEngineLocalPlayerModule (copy), RuntimeHostModule (copy), HostScopeModule (copy)
	local v1 = nil
	local StartAppModuleResult = StartAppModule(function()
		-- upvalues: CreateRobloxAppHostModule (upval), CreateRequestInternalNetworkModule (upval), ReadEngineLocalPlayerModule (upval), RuntimeHostModule (upval), v1 (ref)
		local HasLocalPlayer = game:GetService("Players").LocalPlayer ~= nil
		local RobloxAppHostModule = CreateRobloxAppHostModule({
			transport = CreateRequestInternalNetworkModule(),
			localUserId = if HasLocalPlayer then ReadEngineLocalPlayerModule.readUserId else nil,
			localUser = if HasLocalPlayer then ReadEngineLocalPlayerModule.readUser else nil
		})
		RuntimeHostModule.setRuntimeHost(RobloxAppHostModule)
		v1 = RobloxAppHostModule
	end, p1)
	
	return {
		app = StartAppModuleResult,
		destroy = function()
			-- upvalues: StartAppModuleResult (copy), v1 (ref), RuntimeHostModule (upval), HostScopeModule (upval)
			if StartAppModuleResult then
				StartAppModuleResult.destroy()
			end
			if v1 ~= nil and RuntimeHostModule.isRuntimeHost(v1) then
				local ReportErrorFunction = v1.analytics.reportError
				HostScopeModule.disposeAll(function(p2, HostScope)
					-- upvalues: ReportErrorFunction (copy)
					ReportErrorFunction(p2, { hostScope = HostScope })
				end)
			end
		end
	}
end