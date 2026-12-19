local Parent = script:FindFirstAncestor("SduiPage").Parent
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local SignalsModule = require(Parent.Signals)
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateEntryScopeModule = require(Parent.AppShell.createEntryScope)
local CreateSduiPageLifecycleModule = require(script.Parent.createSduiPageLifecycle)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function _(): number
	-- upvalues: GetSduiRetryPolicyFunction (copy)
	return GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2
end

local function sentMissingRoots(p1)
	-- upvalues: SduiPageTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == SduiPageTelemetryModule.eventNames.Sdui_MissingRoot then
			local CustomFields = value.data.customFields
			table.insert(List, {
				CustomFields.surface,
				CustomFields.status,
				CustomFields.inFlight == "true"
			})
		end
	end
	return List
end

local function page()
	-- upvalues: SignalsModule (copy), CreateEntryScopeModule (copy), CreateSduiPageLifecycleModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Signal4, Signal2_3 = SignalsModule.createSignal({})
	local State = { status = "Loading", isRequestInFlight = false }
	local Resource = {
		data = Signal,
		pageTimerOf = function(_)
			-- upvalues: Signal1 (copy)
			return Signal1
		end,
		uiStatus = function()
			-- upvalues: State (copy)
			return State.status
		end,
		isInFlight = function()
			-- upvalues: State (copy)
			return State.isRequestInFlight
		end
	}
	local EntryScopeModule, EntryScopeModule2 = CreateEntryScopeModule()
	local Definition = {
		name = "LifecyclePage",
		sduiPage = { surfaceKey = "LifecycleSurface" }
	}
	
	return {
		lifecycle = CreateSduiPageLifecycleModule({
			definition = Definition,
			data = {
				isStub = function(p2): boolean
					return p2.tab == "stub"
				end
			},
			entry = { key = "entry-1", name = "Page", scope = EntryScopeModule },
			routeParameters = Signal4,
			sdui = SignalsModule.createComputed(function()
				-- upvalues: Resource (copy), Definition (copy)
				return {
					configKey = "LifecycleSurface",
					resource = Resource,
					definition = Definition
				}
			end),
			hasRoot = Signal3
		}),
		state = State,
		setData = Signal2,
		setReentry = Signal2_1,
		setRoot = Signal2_2,
		setParameters = Signal2_3,
		dispose = EntryScopeModule2
	}
end

local _ = function()
	local LoadTimer = { ready = 0 }
	
	function LoadTimer.logComponentReady()
		-- upvalues: LoadTimer (copy)
		LoadTimer.ready += 1
	end
	
	return LoadTimer
end

DescribeFunction("createSduiPageLifecycle", function()
	-- upvalues: ItFunction (copy), Callback (copy), page (copy), GetSduiRetryPolicyFunction (copy), ExpectFunction (copy), sentMissingRoots (copy)
	ItFunction("SHOULD send Sdui_MissingRoot once at the deadline, reading status and in-flight then", function()
		-- upvalues: Callback (upval), page (upval), GetSduiRetryPolicyFunction (upval), ExpectFunction (upval), sentMissingRoots (upval)
		local CallbackResult = Callback()
		local PageResult = page()
		CallbackResult.advance(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2 - 0.5)
		ExpectFunction((sentMissingRoots(CallbackResult))).toEqual({})
		PageResult.state.status = "Resolved"
		PageResult.state.isRequestInFlight = true
		CallbackResult.advance(0.5)
		ExpectFunction((sentMissingRoots(CallbackResult))).toEqual({ { "LifecycleSurface", "Ready", true } })
		CallbackResult.advance(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2)
		ExpectFunction(#sentMissingRoots(CallbackResult)).toBe(1)
		PageResult.dispose()
	end)
	ItFunction("SHOULD send none when the root arrives first, for a stub, or after the entry ends", function()
		-- upvalues: Callback (upval), page (upval), GetSduiRetryPolicyFunction (upval), ExpectFunction (upval), sentMissingRoots (upval)
		local CallbackResult = Callback()
		local PageResult = page()
		PageResult.setRoot(true)
		local PageResult1 = page()
		PageResult1.setParameters({ tab = "stub" })
		page().dispose()
		CallbackResult.advance(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2)
		ExpectFunction((sentMissingRoots(CallbackResult))).toEqual({})
		PageResult.dispose()
		PageResult1.dispose()
	end)
	ItFunction("SHOULD send none while the app is paused, and once after a full delay from the resume", function()
		-- upvalues: Callback (upval), page (upval), GetSduiRetryPolicyFunction (upval), ExpectFunction (upval), sentMissingRoots (upval)
		local CallbackResult = Callback()
		CallbackResult.hide()
		local PageResult = page()
		CallbackResult.advance((GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2) * 2)
		ExpectFunction((sentMissingRoots(CallbackResult))).toEqual({})
		CallbackResult.show()
		CallbackResult.advance(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2 - 0.5)
		ExpectFunction((sentMissingRoots(CallbackResult))).toEqual({})
		CallbackResult.advance(0.5)
		ExpectFunction(#sentMissingRoots(CallbackResult)).toBe(1)
		CallbackResult.hide()
		CallbackResult.show()
		CallbackResult.advance(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 2)
		ExpectFunction(#sentMissingRoots(CallbackResult)).toBe(1)
		PageResult.dispose()
	end)
	ItFunction("SHOULD log component ready once per committed mark, not for data under the same timer", function()
		-- upvalues: Callback (upval), page (upval), ExpectFunction (upval)
		Callback()
		local PageResult = page()
		local LoadTimer = { ready = 0 }
		
		function LoadTimer.logComponentReady()
			-- upvalues: LoadTimer (copy)
			LoadTimer.ready += 1
		end
		
		PageResult.setData({ loadTimer = LoadTimer, entries = {} })
		ExpectFunction(PageResult.lifecycle.componentReady(false)).toBeNil()
		PageResult.setRoot(true)
		local ComponentReadyResult = PageResult.lifecycle.componentReady(false)
		ExpectFunction(ComponentReadyResult.timer).toBe(LoadTimer)
		PageResult.lifecycle.reportCommitted(ComponentReadyResult)
		PageResult.lifecycle.reportCommitted(ComponentReadyResult)
		ExpectFunction(LoadTimer.ready).toBe(1)
		PageResult.setData({ loadTimer = LoadTimer, entries = { more = true } })
		ExpectFunction(PageResult.lifecycle.componentReady(false)).toBe(ComponentReadyResult)
		PageResult.setReentry({})
		local ComponentReadyResult1 = PageResult.lifecycle.componentReady(false)
		ExpectFunction(ComponentReadyResult1).never.toBe(ComponentReadyResult)
		PageResult.lifecycle.reportCommitted(ComponentReadyResult1)
		ExpectFunction(LoadTimer.ready).toBe(2)
		local LoadTimer1 = { ready = 0 }
		
		function LoadTimer1.logComponentReady()
			-- upvalues: LoadTimer1 (copy)
			LoadTimer1.ready += 1
		end
		
		PageResult.setData({ loadTimer = LoadTimer1, entries = {} })
		PageResult.lifecycle.reportCommitted((PageResult.lifecycle.componentReady(false)))
		ExpectFunction(LoadTimer1.ready).toBe(1)
		PageResult.dispose()
	end)
end)
DescribeFunction("createSduiPageLifecycle budget", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetAppActiveModule (copy), CountNodesModule (copy), page (copy), ExpectFunction (copy)
	ItFunction("SHOULD make at most 1 computed and 1 effect", function()
		-- upvalues: Callback (upval), GetAppActiveModule (upval), CountNodesModule (upval), page (upval), ExpectFunction (upval)
		Callback()
		local v1 = nil
		GetAppActiveModule()
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v1 (ref), page (upval)
			v1 = page()
		end)
		v1.dispose()
		ExpectFunction(CountNodesModuleResult.computeds - 1).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(1)
	end)
end)