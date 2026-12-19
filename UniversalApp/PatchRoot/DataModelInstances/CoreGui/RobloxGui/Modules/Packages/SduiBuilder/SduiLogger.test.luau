local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local SduiLoggerTelemetryModule = require(script.Parent.Generated.SduiLoggerTelemetry)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local t = {}
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), InstallTestEnvironmentModule (copy), t (ref), SduiLoggerModule (copy)
	v1 = Callback()
	local _, InstallTestEnvironmentModuleResult2 = InstallTestEnvironmentModule()
	t = InstallTestEnvironmentModuleResult2
	SduiLoggerModule.clearSeenErrors()
end)
DescribeFunction("SduiLogger.reportError", function()
	-- upvalues: ItFunction (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), ExpectFunction (copy), v1 (ref), SduiLoggerTelemetryModule (copy), t (ref)
	ItFunction("SHOULD log the error counter and details once per error key, and nothing else", function()
		-- upvalues: SduiLoggerModule (upval), SduiErrorsModule (upval), ExpectFunction (upval), v1 (upval), SduiLoggerTelemetryModule (upval), t (upval)
		local config = {
			name = "Tile",
			componentType = "View",
			propName = "text",
			message = "bad"
		}
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, "Home")
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, config, "Home")
		ExpectFunction(#v1.recorded.telemetry).toBe(2)
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.method).toBe("LogCounter")
		ExpectFunction(TelemetryEntry.config.eventName).toBe(SduiLoggerTelemetryModule.eventNames.DiscoverySdui_ErrorCounter)
		ExpectFunction(TelemetryEntry.data.customFields).toEqual({
			name = "Tile",
			componentType = "View",
			propName = "text",
			page = "Home",
			errorType = SduiErrorsModule.SduiErrorType.FailedToParseProp
		})
		local TelemetryEntry1 = v1.recorded.telemetry[2]
		ExpectFunction(TelemetryEntry1.method).toBe("LogEvent")
		ExpectFunction(TelemetryEntry1.config.eventName).toBe(SduiLoggerTelemetryModule.eventNames.DiscoverySdui_ErrorDetails)
		ExpectFunction(TelemetryEntry1.data.customFields.message).toBe("bad")
		ExpectFunction(TelemetryEntry1.data.eventContext).toBe("Home")
		ExpectFunction(#t).toBe(0)
		ExpectFunction(#v1.takeReportedErrors()).toBe(0)
	end)
end)
DescribeFunction("SduiLogger.reportError value", function()
	-- upvalues: ItFunction (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), ExpectFunction (copy), v1 (ref)
	ItFunction("SHOULD send a scalar value raw and no field for a table value", function()
		-- upvalues: SduiLoggerModule (upval), SduiErrorsModule (upval), ExpectFunction (upval), v1 (upval)
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, { name = "Tile", message = "bad", value = 3 }, "Home")
		SduiLoggerModule.clearSeenErrors()
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToParseProp, { name = "Tile", message = "bad", value = { count = 1 } }, "Home")
		ExpectFunction(v1.recorded.telemetry[2].data.customFields.value).toBe(3)
		ExpectFunction(v1.recorded.telemetry[4].data.customFields.value).toBeNil()
	end)
end)
DescribeFunction("SduiLogger.reportCounter", function()
	-- upvalues: ItFunction (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), ExpectFunction (copy), v1 (ref), t (ref)
	ItFunction("SHOULD log a named counter, informational or not, and report nothing", function()
		-- upvalues: SduiLoggerModule (upval), SduiErrorsModule (upval), ExpectFunction (upval), v1 (upval), t (upval)
		SduiLoggerModule.reportCounter(SduiErrorsModule.SduiCounterName.ExecutedInvalidAction, { name = "Link" })
		SduiLoggerModule.reportCounter("Informational", nil, true)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(`DiscoverySdui_Counter_{SduiErrorsModule.SduiCounterName.ExecutedInvalidAction}`)
		ExpectFunction(v1.recorded.telemetry[1].data.customFields.name).toBe("Link")
		ExpectFunction(v1.recorded.telemetry[2].data).toBeNil()
		ExpectFunction(#v1.recorded.telemetry).toBe(2)
		ExpectFunction(#t).toBe(0)
		ExpectFunction(#v1.takeReportedErrors()).toBe(0)
	end)
end)
DescribeFunction("SduiLogger.reportSduiV2FeedStats", function()
	-- upvalues: ItFunction (copy), SduiLoggerModule (copy), v1 (ref), ExpectFunction (copy), SduiLoggerTelemetryModule (copy)
	ItFunction("SHOULD log DiscoverySdui_FeedStats with per-topic fields", function()
		-- upvalues: SduiLoggerModule (upval), v1 (upval), ExpectFunction (upval), SduiLoggerTelemetryModule (upval)
		SduiLoggerModule.reportSduiV2FeedStats({ topicA = { itemCount = 3, position = 1 } }, "Home", "request-1", nil, true)
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(SduiLoggerTelemetryModule.eventNames.DiscoverySdui_FeedStats)
		local CustomFields = TelemetryEntry.data.customFields
		ExpectFunction(CustomFields.topicA_item_count).toBe(3)
		ExpectFunction(CustomFields.topicA_is_sdui).toBe(1)
		ExpectFunction(CustomFields.topicA_position).toBe(1)
		ExpectFunction(CustomFields.feedSource).toBe("SduiV2FullPage")
		ExpectFunction(CustomFields.sduiResponseRequestId).toBe("request-1")
	end)
end)