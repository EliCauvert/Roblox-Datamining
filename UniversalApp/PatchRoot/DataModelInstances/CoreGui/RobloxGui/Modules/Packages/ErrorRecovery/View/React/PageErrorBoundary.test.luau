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
local PageErrorBoundaryModule = require(Parent.ErrorRecovery.View.React.PageErrorBoundary)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function Thrower()
	error("seeded page render throw")
end

local function caughtRoutes(p1)
	-- upvalues: ErrorRecoveryTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == ErrorRecoveryTelemetryModule.eventNames.LuaAppErrorRecovery_PageBoundaryCaught then
			table.insert(List, value.data.customFields.route)
		end
	end
	return List
end

ItFunction("renders nothing for a throwing page, counts it with its route and reports it", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), PageErrorBoundaryModule (copy), Thrower (copy), ExpectFunction (copy), caughtRoutes (copy)
	local CallbackResult = Callback()
	ExpectFunction(#ReactTestingLibraryModule.render(TypedReactModule.createElement(PageErrorBoundaryModule, { route = "Charts" }, TypedReactModule.createElement(Thrower))).container:GetChildren()).toBe(0)
	ExpectFunction((caughtRoutes(CallbackResult))).toEqual({ "Charts" })
	local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
	ExpectFunction(#TakeReportedErrorsResult).toBe(1)
	ExpectFunction(TakeReportedErrorsResult[1]).toContain("seeded page render throw")
end)