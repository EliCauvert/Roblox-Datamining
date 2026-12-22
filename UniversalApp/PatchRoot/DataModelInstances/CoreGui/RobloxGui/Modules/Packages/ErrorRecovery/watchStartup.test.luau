local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ErrorRecoveryTelemetryModule = require(script.Parent.Generated.ErrorRecoveryTelemetry)
local GetErrorRecoveryModule = require(Parent.ErrorRecovery.getErrorRecovery)
local WatchStartupModule = require(script.Parent.watchStartup)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local Tbl = {}

local function connect(Key)
	-- upvalues: Tbl (copy)
	Tbl[Key] = true
	
	return function()
		-- upvalues: Tbl (upval), Key (copy)
		Tbl[Key] = nil
	end
end

local function _(p1)
	-- upvalues: Tbl (copy)
	for i in table.clone(Tbl) do
		i(p1, "")
	end
end

AfterEachFunction(function()
	-- upvalues: Tbl (copy)
	table.clear(Tbl)
end)

local _ = function()
	-- upvalues: WatchStartupModule (copy), connect (copy)
	local _, Result = coroutine.resume(coroutine.create(WatchStartupModule), connect)
	
	return Result
end

local function fatalErrorKinds(p2)
	-- upvalues: ErrorRecoveryTelemetryModule (copy)
	local Kinds = {}
	
	for _, value in p2.recorded.telemetry do
		if value.config.eventName == ErrorRecoveryTelemetryModule.eventNames.LuaAppStartupFatalError then
			table.insert(Kinds, value.data.customFields.kind)
		end
	end
	return Kinds
end

ItFunction("saves starter_death when the starter died before the root mounted, and counts it once next launch", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), Tbl (copy), ExpectFunction (copy), fatalErrorKinds (copy)
	local CallbackResult = Callback()
	local _, _ = coroutine.resume(coroutine.create(WatchStartupModule), connect)
	
	for i in table.clone(Tbl) do
		i("seeded module load throw", "")
	end
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBe("starter_death")
	ExpectFunction((fatalErrorKinds(CallbackResult))).toEqual({})
	local CallbackResult1 = Callback()
	
	for i1, storageValue in CallbackResult.storageValues do
		CallbackResult1.storageValues[i1] = storageValue
	end
	WatchStartupModule(connect)
	WatchStartupModule(connect)
	ExpectFunction((fatalErrorKinds(CallbackResult1))).toEqual({ "starter_death" })
	ExpectFunction(CallbackResult1.storageValues.LuaAppPendingStartupFatalError).toBeNil()
end)
ItFunction("clears a stored kind the counter does not declare, warns once and counts nothing", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), ExpectFunction (copy), fatalErrorKinds (copy)
	local CallbackResult = Callback()
	CallbackResult.storageValues.LuaAppPendingStartupFatalError = "other_kind"
	WatchStartupModule(connect)
	ExpectFunction((fatalErrorKinds(CallbackResult))).toEqual({})
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
	ExpectFunction(CallbackResult.recorded.logs).toEqual({
		{
			level = "Warning",
			tag = "ErrorRecovery",
			message = "the pending startup fatal error has an unknown kind: other_kind"
		}
	})
end)
ItFunction("saves nothing for an error after the starter marked the root mounted", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), ExpectFunction (copy), Tbl (copy)
	local CallbackResult = Callback()
	local _, Result = coroutine.resume(coroutine.create(WatchStartupModule), connect)
	Result.markRootMounted()
	ExpectFunction(Result.isWatching()).toBe(true)
	
	for i in table.clone(Tbl) do
		i("a later error", "")
	end
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
end)
ItFunction("saves nothing for a pre-mount error that is not React's while the starter thread is alive", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), Tbl (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local WatchStartupModuleResult = WatchStartupModule(connect)
	
	for i in table.clone(Tbl) do
		i("a non-React error before the root mounts", "")
	end
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
	ExpectFunction(WatchStartupModuleResult.isWatching()).toBe(true)
end)
ItFunction("ends the watch at the root's first commit, not at markRootMounted", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), ExpectFunction (copy), Tbl (copy)
	Callback()
	local WatchStartupModuleResult = WatchStartupModule(connect)
	WatchStartupModuleResult.markRootMounted()
	ExpectFunction(WatchStartupModuleResult.isWatching()).toBe(true)
	WatchStartupModuleResult.rootCommitted()
	ExpectFunction(WatchStartupModuleResult.isWatching()).toBe(false)
	local Count = 0
	
	for _ in Tbl do
		Count += 1
	end
	ExpectFunction(Count).toBe(0)
end)
ItFunction("holds an error from before any host and saves it once the host is set", function()
	-- upvalues: WatchStartupModule (copy), connect (copy), Tbl (copy), Callback (copy), ExpectFunction (copy)
	local _, _ = coroutine.resume(coroutine.create(WatchStartupModule), connect)
	
	for i in table.clone(Tbl) do
		i("seeded throw before the host", "")
	end
	ExpectFunction(Callback().storageValues.LuaAppPendingStartupFatalError).toBe("starter_death")
end)
ItFunction("saves root_error once when the caught root error also reaches the script errors with React's divider", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), GetErrorRecoveryModule (copy), Tbl (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local WatchStartupModuleResult = WatchStartupModule(connect)
	local ErrorRecoveryModule = GetErrorRecoveryModule()
	ErrorRecoveryModule.setStartupWatch(WatchStartupModuleResult)
	ErrorRecoveryModule.rootCaught("seeded first render throw", "\n  in Page")
	
	for i in table.clone(Tbl) do
		i("[LuaAppRootErrorBoundary]\n------ Error caught by React ------\nseeded first render throw", "")
	end
	CallbackResult.advance(0)
	local Count = 0
	
	for _, call in CallbackResult.calls do
		if call.hostInterface == "storage" and call.method == "set" and call.arguments[1] == "LuaAppPendingStartupFatalError" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBe("root_error")
	ExpectFunction(WatchStartupModuleResult.isWatching()).toBe(false)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
ItFunction("saves nothing when a page boundary catches a first-render throw and the app carries on", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), GetErrorRecoveryModule (copy), Tbl (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local WatchStartupModuleResult = WatchStartupModule(connect)
	local ErrorRecoveryModule = GetErrorRecoveryModule()
	ErrorRecoveryModule.setStartupWatch(WatchStartupModuleResult)
	ErrorRecoveryModule.pageCaught("Home", { message = "seeded page throw", stack = "stack" }, "\n  in Page")
	
	for i in table.clone(Tbl) do
		i("[AppPageErrorBoundary]\n------ Error caught by React ------\nseeded page throw", "")
	end
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
ItFunction("keeps watching after a page boundary's report, so a later starter death before the first root commit is still saved", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), connect (copy), GetErrorRecoveryModule (copy), Tbl (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local _, Result = coroutine.resume(coroutine.create(WatchStartupModule), connect)
	local ErrorRecoveryModule = GetErrorRecoveryModule()
	ErrorRecoveryModule.setStartupWatch(Result)
	ErrorRecoveryModule.pageCaught("Home", { message = "seeded page throw", stack = "stack" }, "\n  in Page")
	
	for i in table.clone(Tbl) do
		i("[AppPageErrorBoundary]\n------ Error caught by React ------\nseeded page throw", "")
	end
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
	ExpectFunction(Result.isWatching()).toBe(true)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	
	for i1 in table.clone(Tbl) do
		i1("seeded later throw", "")
	end
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBe("starter_death")
end)