local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DiscoveryGridDiagnosticsModule = require(DiscoveryAnalytics.discoveryGridDiagnostics)
local DiscoveryEventErrorTelemetryModule = require(DiscoveryAnalytics.Generated.DiscoveryEventErrorTelemetry)
local NxmApportioningTelemetryModule = require(DiscoveryAnalytics.Generated.NxmApportioningTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)

local function _()
	-- upvalues: v1 (ref)
	local EventNames = {}
	
	for _, value in v1.recorded.telemetry do
		table.insert(EventNames, value.config.eventName)
	end
	return EventNames
end

DescribeFunction("gridDiagnostics", function()
	-- upvalues: ItFunction (copy), DiscoveryGridDiagnosticsModule (copy), ExpectFunction (copy), v1 (ref), NxmApportioningTelemetryModule (copy), DiscoveryEventErrorTelemetryModule (copy)
	ItFunction("SHOULD send lua-apps' diagnostic and error events", function()
		-- upvalues: DiscoveryGridDiagnosticsModule (upval), ExpectFunction (upval), v1 (upval), NxmApportioningTelemetryModule (upval), DiscoveryEventErrorTelemetryModule (upval)
		DiscoveryGridDiagnosticsModule.reportDiagnostic("GridFull", { row = 2 })
		DiscoveryGridDiagnosticsModule.reportError("SpanAwareGridsInvalidInput", "bad input", { column = 1 })
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			NxmApportioningTelemetryModule.eventNames.NxmApportioningDiagnostic,
			DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorCounter,
			DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails
		})
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual({ row = 2, eventKind = "GridFull" })
		ExpectFunction(v1.recorded.telemetry[2].method).toBe("LogCounter")
		ExpectFunction(v1.recorded.telemetry[2].data.customFields).toEqual({ errorType = "SpanAwareGridsInvalidInput" })
		ExpectFunction(v1.recorded.telemetry[3].data.customFields).toEqual({
			column = 1,
			errorType = "SpanAwareGridsInvalidInput",
			errorMessage = "bad input"
		})
	end)
end)