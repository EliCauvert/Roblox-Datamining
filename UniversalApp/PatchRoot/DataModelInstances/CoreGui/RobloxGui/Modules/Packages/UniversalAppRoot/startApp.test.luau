local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
JestGlobalsModule.jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local WatchStartupModule = require(Parent.ErrorRecovery.watchStartup)
local StartAppModule = require(script.Parent.startApp)
local PagesRootModule = require(Parent.Pages.PagesRoot)
local PagesStringsModule = require(Parent.Pages.PagesStrings)
local ErrorRecoveryTelemetryModule = require(Parent.ErrorRecovery.Generated.ErrorRecoveryTelemetry)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function fatalErrorKinds(p1)
	-- upvalues: ErrorRecoveryTelemetryModule (copy)
	local Kinds = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == ErrorRecoveryTelemetryModule.eventNames.LuaAppStartupFatalError then
			table.insert(Kinds, value.data.customFields.kind)
		end
	end
	return Kinds
end

ItFunction("catches a bootstrap throw, restarts once, and counts root_error on the next launch", function()
	-- upvalues: StartAppModule (copy), Callback (copy), PagesRootModule (copy), PagesStringsModule (copy), ExpectFunction (copy), fatalErrorKinds (copy), WatchStartupModule (copy)
	local v2 = nil
	local v3 = assert(v2)
	ExpectFunction((StartAppModule(function()
		-- upvalues: v2 (ref), Callback (upval)
		v2 = Callback()
		error("seeded startup throw")
	end, {
		registry = PagesRootModule,
		pageStrings = PagesStringsModule
	}))).toBeNil()
	local HasFoundAt = false
	
	for _, call in v3.calls do
		if call.hostInterface == "analytics" and call.method == "reportError" then
			HasFoundAt = string.find(tostring(call.arguments[1]), "seeded startup throw", 1, true) ~= nil
		end
	end
	ExpectFunction(HasFoundAt).toBe(true)
	ExpectFunction(#v3.takeReportedErrors()).toBe(1)
	ExpectFunction((fatalErrorKinds(v3))).toEqual({})
	v3.advance(2)
	ExpectFunction(v3.restarts).toBe(1)
	local CallbackResult = Callback()
	
	for i, storageValue in v3.storageValues do
		CallbackResult.storageValues[i] = storageValue
	end
	WatchStartupModule(function()
		return function() end
	end)
	ExpectFunction((fatalErrorKinds(CallbackResult))).toEqual({ "root_error" })
end)
ItFunction("stops the starter's watch when the build throws", function()
	-- upvalues: WatchStartupModule (copy), StartAppModule (copy), Callback (copy), PagesRootModule (copy), PagesStringsModule (copy), ExpectFunction (copy)
	local WatchStartupModuleResult = WatchStartupModule(function()
		return function() end
	end)
	local v4 = nil
	StartAppModule(function()
		-- upvalues: v4 (ref), Callback (upval)
		v4 = Callback()
		error("seeded startup throw")
	end, {
		sduiRegistrations = nil,
		registry = PagesRootModule,
		pageStrings = PagesStringsModule,
		startupWatch = WatchStartupModuleResult
	})
	ExpectFunction(WatchStartupModuleResult.isWatching()).toBe(false)
	ExpectFunction(#assert(v4).takeReportedErrors()).toBe(1)
end)