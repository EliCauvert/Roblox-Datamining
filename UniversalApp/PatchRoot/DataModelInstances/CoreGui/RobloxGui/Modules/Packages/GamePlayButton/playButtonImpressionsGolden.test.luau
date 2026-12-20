local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GoldenSurfaceImpressionsModule = require(Parent.Dev.GameTileDev.Generated.GoldenSurfaceImpressions)
local GoldenSurfaceModule = require(Parent.Dev.ImpressionsDev.goldenSurface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GamePlayButtonAnalyticsModule = require(script.Parent.GamePlayButtonAnalytics)
local GamePlayButtonTelemetryModule = require(script.Parent.Generated.GamePlayButtonTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)

local function _(p1)
	-- upvalues: GamePlayButtonAnalyticsModule (copy)
	local Input = p1.input
	GamePlayButtonAnalyticsModule.sendPlayButtonContextualMessageImpression(Input.eventContext, Input.params)
end

local _ = function()
	-- upvalues: GoldenSurfaceModule (copy), v1 (ref)
	local EventNames = {}
	
	for _, value in GoldenSurfaceModule.recordedEvents(v1) do
		table.insert(EventNames, value.eventName)
	end
	return EventNames
end

DescribeFunction("playButtonContextualMessageImpression golden", function()
	-- upvalues: ItFunction (copy), GoldenSurfaceImpressionsModule (copy), GamePlayButtonAnalyticsModule (copy), ExpectFunction (copy), GoldenSurfaceModule (copy), v1 (ref), GamePlayButtonTelemetryModule (copy)
	ItFunction("SHOULD send the event as lua-apps does", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), GamePlayButtonAnalyticsModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local Input = GoldenSurfaceImpressionsModule["play-button-message"].input
		GamePlayButtonAnalyticsModule.sendPlayButtonContextualMessageImpression(Input.eventContext, Input.params)
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(GoldenSurfaceImpressionsModule["play-button-message"]))
	end)
	ItFunction("SHOULD send without a playability status as lua-apps does", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), GamePlayButtonAnalyticsModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local Input = GoldenSurfaceImpressionsModule["play-button-message-no-status"].input
		GamePlayButtonAnalyticsModule.sendPlayButtonContextualMessageImpression(Input.eventContext, Input.params)
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(GoldenSurfaceImpressionsModule["play-button-message-no-status"]))
	end)
	ItFunction("SHOULD report the invalid interface and still send, as lua-apps does", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), GamePlayButtonAnalyticsModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval), GamePlayButtonTelemetryModule (upval)
		local Input = GoldenSurfaceImpressionsModule["play-button-message-invalid"].input
		GamePlayButtonAnalyticsModule.sendPlayButtonContextualMessageImpression(Input.eventContext, Input.params)
		local ErrorType = GoldenSurfaceImpressionsModule["play-button-message-invalid"].calls[1].errorType
		local EventNames = {}
		
		for _, value in GoldenSurfaceModule.recordedEvents(v1) do
			table.insert(EventNames, value.eventName)
		end
		ExpectFunction(EventNames).toContain(GamePlayButtonTelemetryModule.eventNames.playButtonContextualMessageImpression)
		local Flag = false
		
		for _, value1 in GoldenSurfaceModule.recordedEvents(v1) do
			if value1.customFields.errorType == ErrorType then
				Flag = true
			end
		end
		ExpectFunction(Flag).toBe(true)
	end)
end)