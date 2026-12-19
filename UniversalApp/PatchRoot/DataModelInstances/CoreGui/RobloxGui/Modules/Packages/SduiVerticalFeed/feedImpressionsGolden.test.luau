local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local SduiFeedImpressionsTelemetryModule = require(Parent.ServerConfiguredEvents.Generated.SduiFeedImpressionsTelemetry)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GoldenSurfaceImpressionsModule = require(Parent.Dev.GameTileDev.Generated.GoldenSurfaceImpressions)
local GoldenSurfaceModule = require(Parent.Dev.ImpressionsDev.goldenSurface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SduiFeedImpressionsAnalyticsModule = require(Parent.ServerConfiguredEvents.SduiFeedImpressionsAnalytics)
local SendFeedImpressionsModule = require(script.Parent.sendFeedImpressions)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)

local function _(p1)
	-- upvalues: SduiFeedImpressionsAnalyticsModule (copy)
	local Input = p1.input
	SduiFeedImpressionsAnalyticsModule.sendSduiFeedImpressions(Input.positions, Input.ids, Input.types, Input.pageContext)
end

local function errorTypes()
	-- upvalues: GoldenSurfaceModule (copy), v1 (ref)
	local ErrorTypes = {}
	
	for _, value in GoldenSurfaceModule.recordedEvents(v1) do
		if value.customFields.errorType ~= nil then
			table.insert(ErrorTypes, value.customFields.errorType)
		end
	end
	return ErrorTypes
end

DescribeFunction("sduiFeedImpressions golden", function()
	-- upvalues: ItFunction (copy), GoldenSurfaceImpressionsModule (copy), SduiFeedImpressionsAnalyticsModule (copy), ExpectFunction (copy), GoldenSurfaceModule (copy), v1 (ref), errorTypes (copy), SduiFeedImpressionsTelemetryModule (copy), Jest (copy), SendFeedImpressionsModule (copy)
	ItFunction("SHOULD send the feed event as lua-apps does", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), SduiFeedImpressionsAnalyticsModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local Input = GoldenSurfaceImpressionsModule["feed-three"].input
		SduiFeedImpressionsAnalyticsModule.sendSduiFeedImpressions(Input.positions, Input.ids, Input.types, Input.pageContext)
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(GoldenSurfaceImpressionsModule["feed-three"]))
	end)
	ItFunction("SHOULD send nothing for no positions", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), SduiFeedImpressionsAnalyticsModule (upval), ExpectFunction (upval), v1 (upval)
		local Input = GoldenSurfaceImpressionsModule["feed-empty"].input
		SduiFeedImpressionsAnalyticsModule.sendSduiFeedImpressions(Input.positions, Input.ids, Input.types, Input.pageContext)
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD report the length mismatch error type of lua-apps and send no feed event", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), SduiFeedImpressionsAnalyticsModule (upval), ExpectFunction (upval), errorTypes (upval), GoldenSurfaceModule (upval), v1 (upval), SduiFeedImpressionsTelemetryModule (upval)
		local Input = GoldenSurfaceImpressionsModule["feed-length-mismatch"].input
		SduiFeedImpressionsAnalyticsModule.sendSduiFeedImpressions(Input.positions, Input.ids, Input.types, Input.pageContext)
		ExpectFunction((errorTypes())).toContain(GoldenSurfaceImpressionsModule["feed-length-mismatch"].calls[1].errorType)
		
		for _, value in GoldenSurfaceModule.recordedEvents(v1) do
			ExpectFunction(value.eventName).never.toBe(SduiFeedImpressionsTelemetryModule.eventNames.sduiFeedImpressions)
		end
	end)
	ItFunction("SHOULD map detected feed rows to the feed-three event", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), Jest (upval), SendFeedImpressionsModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local Input = GoldenSurfaceImpressionsModule["feed-three"].input
		local t = {}
		
		for i, id in Input.ids do
			t[i] = {
				componentType = "ignored",
				analyticsData = { collectionId = id, componentType = Input.types[i] }
			}
		end
		SendFeedImpressionsModule(Input.positions, t, {
			appPage = Input.pageContext,
			dependencies = { logger = { reportError = Jest.fn() } }
		})
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(GoldenSurfaceImpressionsModule["feed-three"]))
	end)
end)