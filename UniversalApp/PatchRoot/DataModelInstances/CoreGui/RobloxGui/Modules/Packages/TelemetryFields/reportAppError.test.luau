local Parent = script:FindFirstAncestor("TelemetryFields").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ReportAppErrorModule = require(script.Parent.reportAppError)
local ShellErrorTelemetryModule = require(script.Parent.Generated.ShellErrorTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
ItFunction("counts the error by area and kind and reports it to the host", function()
	-- upvalues: Callback (copy), ReportAppErrorModule (copy), ExpectFunction (copy), ShellErrorTelemetryModule (copy)
	local CallbackResult = Callback()
	ReportAppErrorModule("PageRuntime", "child", "boom", { source = "PageRuntime.child" })
	local TelemetryEntry = CallbackResult.recorded.telemetry[#CallbackResult.recorded.telemetry]
	ExpectFunction(TelemetryEntry.config.eventName).toBe(ShellErrorTelemetryModule.eventNames.LuaAppShell_Error)
	ExpectFunction(TelemetryEntry.data and TelemetryEntry.data.customFields).toEqual({ area = "PageRuntime", errorKind = "child" })
	local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
	ExpectFunction(#TakeReportedErrorsResult).toBe(1)
	ExpectFunction(TakeReportedErrorsResult[1]).toBe("boom")
end)