local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ShowMoreClickEventModule = require(script.Parent.showMoreClickEvent)
local DiscoveryEventErrorTelemetryModule = require(script.Parent.Parent.Generated.DiscoveryEventErrorTelemetry)
local ShowMoreClickTelemetryModule = require(script.Parent.Parent.Generated.ShowMoreClickTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
local CustomFields = {
	topicId = "recommended-for-you",
	sortIndex = 4,
	previousVisibleRows = 1,
	newVisibleRows = 2,
	visibleRowsPerReveal = 1,
	totalNumberOfRows = 4
}
DescribeFunction("showMoreClickEvent", function()
	-- upvalues: ItFunction (copy), TelemetrySinkCheckModule (copy), ShowMoreClickEventModule (copy), CustomFields (copy), ExpectFunction (copy), v1 (ref), ShowMoreClickTelemetryModule (copy), DiscoveryEventErrorTelemetryModule (copy)
	ItFunction("SHOULD send showMoreClick with lua-apps' config, context and fields", function()
		-- upvalues: TelemetrySinkCheckModule (upval), ShowMoreClickEventModule (upval), CustomFields (upval), ExpectFunction (upval), v1 (upval)
		TelemetrySinkCheckModule.markInput()
		ShowMoreClickEventModule.showMoreClickEvent("Home", CustomFields)
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.method).toBe("LogEvent")
		ExpectFunction(TelemetryEntry.data).toEqual({
			eventContext = "Home",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = CustomFields
		})
	end)
	ItFunction("SHOULD report ShowMoreClickEventInvalidInterface for invalid fields and still send", function()
		-- upvalues: CustomFields (upval), TelemetrySinkCheckModule (upval), ShowMoreClickTelemetryModule (upval), ShowMoreClickEventModule (upval), v1 (upval), ExpectFunction (upval), DiscoveryEventErrorTelemetryModule (upval)
		local Copy = table.clone(CustomFields)
		Copy.sortIndex = "4"
		TelemetrySinkCheckModule.allow(ShowMoreClickTelemetryModule.eventNames.showMoreClick, "this test sends an invalid interface on purpose, to see it reported and still sent")
		TelemetrySinkCheckModule.markInput()
		ShowMoreClickEventModule.showMoreClickEvent("Home", Copy)
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorCounter,
			DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails,
			ShowMoreClickTelemetryModule.eventNames.showMoreClick
		})
		ExpectFunction(v1.recorded.telemetry[1].data.customFields.errorType).toBe("ShowMoreClickEventInvalidInterface")
	end)
end)