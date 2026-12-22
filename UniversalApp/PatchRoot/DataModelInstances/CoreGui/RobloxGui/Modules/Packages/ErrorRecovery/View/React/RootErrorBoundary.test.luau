local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
JestGlobalsModule.jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local ErrorRecoveryTelemetryModule = require(script.Parent.Parent.Parent.Generated.ErrorRecoveryTelemetry)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetErrorRecoveryModule = require(Parent.ErrorRecovery.getErrorRecovery)
local WatchStartupModule = require(Parent.ErrorRecovery.watchStartup)
local ReactRobloxModule = require(Parent.ReactRoblox)
local RootErrorBoundaryModule = require(Parent.ErrorRecovery.View.React.RootErrorBoundary)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function Thrower()
	error("seeded shell render throw")
end

local function _()
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), RootErrorBoundaryModule (copy), Thrower (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(RootErrorBoundaryModule, nil, TypedReactModule.createElement(Thrower))).container
end

local function restartCounts(p1)
	-- upvalues: ErrorRecoveryTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == ErrorRecoveryTelemetryModule.eventNames.LuaAppRootErrorBoundaryCaught then
			table.insert(List, value.data.customFields.restart)
		end
	end
	return List
end

ItFunction("blanks the root, reports, restarts once, and stays blank inside the cooldown on the next launch", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), RootErrorBoundaryModule (copy), Thrower (copy), ExpectFunction (copy), restartCounts (copy)
	local CallbackResult = Callback()
	ExpectFunction(#ReactTestingLibraryModule.render(TypedReactModule.createElement(RootErrorBoundaryModule, nil, TypedReactModule.createElement(Thrower))).container:GetChildren()).toBe(0)
	ExpectFunction((restartCounts(CallbackResult))).toEqual({ "claimed" })
	local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
	ExpectFunction(#TakeReportedErrorsResult).toBe(1)
	ExpectFunction(TakeReportedErrorsResult[1]).toContain("seeded shell render throw")
	ExpectFunction(TakeReportedErrorsResult[1]).toContain("[LuaAppRootErrorBoundary]")
	CallbackResult.advance(1)
	ExpectFunction(CallbackResult.restarts).toBe(0)
	CallbackResult.advance(1)
	ExpectFunction(CallbackResult.restarts).toBe(1)
	ReactTestingLibraryModule.cleanup()
	local CallbackResult1 = Callback()
	
	for i, storageValue in CallbackResult.storageValues do
		CallbackResult1.storageValues[i] = storageValue
	end
	CallbackResult1.setWallTimeMillis(60000)
	ExpectFunction(#ReactTestingLibraryModule.render(TypedReactModule.createElement(RootErrorBoundaryModule, nil, TypedReactModule.createElement(Thrower))).container:GetChildren()).toBe(0)
	ExpectFunction((restartCounts(CallbackResult1))).toEqual({ "cooldown" })
	CallbackResult1.advance(10)
	ExpectFunction(CallbackResult1.restarts).toBe(0)
	ExpectFunction(#CallbackResult1.takeReportedErrors()).toBe(1)
end)

local _ = function()
	-- upvalues: WatchStartupModule (copy), GetErrorRecoveryModule (copy)
	local WatchStartupModuleResult = WatchStartupModule(function()
		return function() end
	end)
	GetErrorRecoveryModule().setStartupWatch(WatchStartupModuleResult)
	
	return WatchStartupModuleResult
end

ItFunction("saves root_error for a first-render throw while the starter's watch watches", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), GetErrorRecoveryModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), RootErrorBoundaryModule (copy), Thrower (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	GetErrorRecoveryModule().setStartupWatch((WatchStartupModule(function()
		return function() end
	end)))
	local _ = ReactTestingLibraryModule.render(TypedReactModule.createElement(RootErrorBoundaryModule, nil, TypedReactModule.createElement(Thrower))).container
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBe("root_error")
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
local Flag = false

local function Sometimes()
	-- upvalues: Flag (ref), TypedReactModule (copy)
	if Flag then
		error("seeded later render throw")
	end
	return TypedReactModule.createElement("Frame")
end

ItFunction("ends the watch at the first clean commit, and a later throw saves nothing but still restarts", function()
	-- upvalues: Callback (copy), WatchStartupModule (copy), GetErrorRecoveryModule (copy), Flag (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), RootErrorBoundaryModule (copy), Sometimes (copy), ExpectFunction (copy), restartCounts (copy)
	local CallbackResult = Callback()
	local WatchStartupModuleResult = WatchStartupModule(function()
		return function() end
	end)
	GetErrorRecoveryModule().setStartupWatch(WatchStartupModuleResult)
	Flag = false
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(RootErrorBoundaryModule, nil, TypedReactModule.createElement(Sometimes)))
	ExpectFunction(WatchStartupModuleResult.isWatching()).toBe(true)
	CallbackResult.advance(0)
	ExpectFunction(WatchStartupModuleResult.isWatching()).toBe(false)
	Flag = true
	RenderResult.rerender(TypedReactModule.createElement(RootErrorBoundaryModule, nil, TypedReactModule.createElement(Sometimes)))
	Flag = false
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
	ExpectFunction((restartCounts(CallbackResult))).toEqual({ "claimed" })
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
ItFunction("saves nothing for a throw when no starter watch was handed over", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), RootErrorBoundaryModule (copy), Thrower (copy), ExpectFunction (copy), restartCounts (copy)
	local CallbackResult = Callback()
	local _ = ReactTestingLibraryModule.render(TypedReactModule.createElement(RootErrorBoundaryModule, nil, TypedReactModule.createElement(Thrower))).container
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.storageValues.LuaAppPendingStartupFatalError).toBeNil()
	ExpectFunction((restartCounts(CallbackResult))).toEqual({ "claimed" })
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
ItFunction("render is asynchronous: the root has not mounted when render returns", function()
	-- upvalues: ReactRobloxModule (copy), TypedReactModule (copy), ExpectFunction (copy)
	local Flag = false
	local Root = ReactRobloxModule.createRoot(Instance.new("Folder"))
	Root:render(TypedReactModule.createElement(function()
		-- upvalues: Flag (ref)
		Flag = true
		
		return nil
	end))
	ExpectFunction(Flag).toBe(false)
	Root:unmount()
end)