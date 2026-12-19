local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
local SendSduiFeedImpressionsFunction = require(ServerConfiguredEvents.SduiFeedImpressionsAnalytics).sendSduiFeedImpressions
local SduiFeedImpressionsTelemetryModule = require(script.Parent.Generated.SduiFeedImpressionsTelemetry)
DescribeFunction("sendSduiFeedImpressions", function()
	-- upvalues: ItFunction (copy), SendSduiFeedImpressionsFunction (copy), ExpectFunction (copy), v1 (ref), SduiFeedImpressionsTelemetryModule (copy)
	ItFunction("SHOULD send the batch with the page as context and joined fields", function()
		-- upvalues: SendSduiFeedImpressionsFunction (upval), ExpectFunction (upval), v1 (upval), SduiFeedImpressionsTelemetryModule (upval)
		SendSduiFeedImpressionsFunction({ 1, 3 }, { "a", "" }, { "Carousel", "Grid" }, "Games")
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(SduiFeedImpressionsTelemetryModule.eventNames.sduiFeedImpressions)
		ExpectFunction(TelemetryEntry.config.backends).toEqual({ "EventIngest" })
		ExpectFunction(TelemetryEntry.config.throttlingPercentage).toBe(10000)
		local Data = TelemetryEntry.data
		ExpectFunction(Data.eventContext).toBe("Games")
		ExpectFunction(Data.customFields).toEqual({
			pageContext = "Games",
			feedItemPositions = "1,3",
			feedCollectionIds = "a,",
			feedComponentTypes = "Carousel,Grid"
		})
		ExpectFunction(Data.standardizedFields).toEqual({
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		})
	end)
	ItFunction("SHOULD send nothing for an empty batch", function()
		-- upvalues: SendSduiFeedImpressionsFunction (upval), ExpectFunction (upval), v1 (upval)
		SendSduiFeedImpressionsFunction({}, {}, {}, "Games")
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD report SendSduiFeedImpressionsArrayLengthMismatch and send no impressions on mismatched lengths", function()
		-- upvalues: SendSduiFeedImpressionsFunction (upval), v1 (upval), ExpectFunction (upval), SduiFeedImpressionsTelemetryModule (upval)
		SendSduiFeedImpressionsFunction({ 1, 2 }, { "a" }, { "Carousel", "Grid" }, "Games")
		local List = {}
		
		for _, value in v1.recorded.telemetry do
			ExpectFunction(value.config.eventName).never.toBe(SduiFeedImpressionsTelemetryModule.eventNames.sduiFeedImpressions)
			
			if value.method == "LogCounter" then
				table.insert(List, value)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].data.customFields.errorType).toBe("SendSduiFeedImpressionsArrayLengthMismatch")
	end)
end)