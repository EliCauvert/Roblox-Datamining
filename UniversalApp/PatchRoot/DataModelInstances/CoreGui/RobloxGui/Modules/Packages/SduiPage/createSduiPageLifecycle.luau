local Parent = script:FindFirstAncestor("SduiPage").Parent
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetSduiPageAnalyticsFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiPageAnalytics
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local ResolveIsStubModule = require(script.Parent.resolveIsStub)
local config = {
	Loading = "NotReady",
	Resolved = "Ready",
	Error = "Failed"
}

return function(p1)
	-- upvalues: GetAppActiveModule (copy), ResolveIsStubModule (copy), GetSduiRetryPolicyFunction (copy), GetRuntimeHostFunction (copy), GetSduiPageAnalyticsFunction (copy), config (copy), SignalsModule (copy), TypedTutilsModule (copy)
	local SduiFunction = p1.sdui
	local HasRootFunction = p1.hasRoot
	local AppActiveModule = GetAppActiveModule()
	
	local function _(p2)
		-- upvalues: HasRootFunction (copy), ResolveIsStubModule (upval), p1 (copy), SduiFunction (copy)
		return if HasRootFunction(p2) or ResolveIsStubModule(p1.data, p1.routeParameters(p2)) then nil else SduiFunction(p2).configKey
	end
	
	local DelayResult: (() -> ())? = nil
	
	local function stopWaiting()
		-- upvalues: DelayResult (ref)
		if DelayResult ~= nil then
			DelayResult()
			DelayResult = nil
		end
	end
	
	local ConfigKey = nil
	local Flag = false
	local ConfigKey1 = nil
	local v1 = false
	p1.entry.scope.effect(function(p2)
		-- upvalues: HasRootFunction (copy), ResolveIsStubModule (upval), p1 (copy), SduiFunction (copy), AppActiveModule (copy), Flag (ref), ConfigKey1 (ref), v1 (ref), DelayResult (ref), ConfigKey (ref), GetSduiRetryPolicyFunction (upval), GetRuntimeHostFunction (upval), GetSduiPageAnalyticsFunction (upval), config (upval)
		local ConfigKey2 = if HasRootFunction(p2) or ResolveIsStubModule(p1.data, p1.routeParameters(p2)) then nil else SduiFunction(p2).configKey
		local AppActiveModuleResult = AppActiveModule(p2)
		
		if Flag and ConfigKey2 == ConfigKey1 and AppActiveModuleResult == v1 then return end
		Flag = true
		ConfigKey1 = ConfigKey2
		v1 = AppActiveModuleResult
		
		if DelayResult ~= nil then
			DelayResult()
			DelayResult = nil
		end
		if ConfigKey2 ~= ConfigKey then
			ConfigKey = nil
		end
		if ConfigKey2 ~= nil and AppActiveModuleResult and ConfigKey == nil then
			DelayResult = GetRuntimeHostFunction().clock.delay(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2, function()
				-- upvalues: DelayResult (upval), ConfigKey (upval), ConfigKey2 (copy), SduiFunction (upval), GetSduiPageAnalyticsFunction (upval), config (upval)
				DelayResult = nil
				ConfigKey = ConfigKey2
				local Resource = SduiFunction(false).resource
				GetSduiPageAnalyticsFunction().sendMissingRoot(ConfigKey2, config[Resource.uiStatus(false)], Resource.isInFlight())
			end)
			
			return
		end
	end)
	p1.entry.scope.onDispose(stopWaiting)
	local v2 = nil
	
	return {
		componentReady = SignalsModule.createComputed(function(p2)
			-- upvalues: SduiFunction (copy), p1 (copy), HasRootFunction (copy)
			local DataResult = SduiFunction(p2).resource.data(p2)
			local LoadTimer = if DataResult then DataResult.loadTimer else nil
			local Reentry = SduiFunction(p2).resource.pageTimerOf(p1.entry.key)(p2)
			
			return if LoadTimer == nil or not HasRootFunction(p2) then nil else table.freeze({ timer = LoadTimer, reentry = Reentry })
		end, TypedTutilsModule.shallowEqual),
		reportCommitted = function(p2)
			-- upvalues: v2 (ref)
			if p2 ~= v2 then
				v2 = p2
				p2.timer.logComponentReady()
				
				return
			end
		end
	}
end