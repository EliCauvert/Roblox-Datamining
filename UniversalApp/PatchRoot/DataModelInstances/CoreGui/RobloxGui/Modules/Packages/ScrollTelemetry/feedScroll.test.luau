local Parent = script:FindFirstAncestor("ScrollTelemetry").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FeedScrollModule = require(script.Parent.feedScroll)
local FeedScrollTelemetryModule = require(script.Parent.Generated.FeedScrollTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function sentFields(p1)
	-- upvalues: FeedScrollTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == FeedScrollTelemetryModule.eventNames.feedScroll then
			table.insert(List, value.data.customFields)
		end
	end
	return List
end

local function reportedErrors(p2)
	local Arguments = {}
	
	for _, call in p2.calls do
		if call.hostInterface == "analytics" and call.method == "reportError" then
			table.insert(Arguments, call.arguments[1])
		end
	end
	return Arguments
end

local function _()
	return {
		distance = 120,
		screenSizeX = 800,
		screenSizeY = 600,
		scrollAreaSize = 2400,
		scrollDepth = 3,
		startDepth = 1,
		startPos = 40,
		scrollDuration = 1.5
	}
end

DescribeFunction("feedScroll", function()
	-- upvalues: ItFunction (copy), Callback (copy), FeedScrollModule (copy), ExpectFunction (copy), sentFields (copy), reportedErrors (copy), TelemetrySinkCheckModule (copy)
	ItFunction("sends a vertical scroll with the direction word added", function()
		-- upvalues: Callback (upval), FeedScrollModule (upval), ExpectFunction (upval), sentFields (upval)
		local CallbackResult = Callback()
		FeedScrollModule("feed", Enum.ScrollingDirection.Y, {
			distance = 120,
			screenSizeX = 800,
			screenSizeY = 600,
			scrollAreaSize = 2400,
			scrollDepth = 3,
			startDepth = 1,
			startPos = 40,
			scrollDuration = 1.5
		})
		ExpectFunction(#CallbackResult.recorded.telemetry).toBe(1)
		local TelemetryEntry = CallbackResult.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.backends).toEqual({ "EventIngest" })
		local Data = TelemetryEntry.data
		ExpectFunction(Data.eventContext).toBe("feed")
		ExpectFunction(Data.legacyOverrideTargetForEventIngest).toEqual(ExpectFunction.any("string"))
		ExpectFunction(Data.standardizedFields).toEqual({
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		})
		ExpectFunction((sentFields(CallbackResult))).toEqual({
			{
				distance = 120,
				screenSizeX = 800,
				screenSizeY = 600,
				scrollAreaSize = 2400,
				scrollDepth = 3,
				startDepth = 1,
				startPos = 40,
				scrollDuration = 1.5,
				direction = "vertical"
			}
		})
	end)
	ItFunction("sends a horizontal scroll with its extra fields", function()
		-- upvalues: Callback (upval), FeedScrollModule (upval), sentFields (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		FeedScrollModule("carousel", Enum.ScrollingDirection.X, {
			distance = 120,
			screenSizeX = 800,
			screenSizeY = 600,
			scrollAreaSize = 2400,
			scrollDepth = 3,
			startDepth = 1,
			startPos = 40,
			scrollDuration = 1.5,
			sortPos = 2,
			gameSetTypeId = "Popular"
		})
		local SentFieldsResultEntry = sentFields(CallbackResult)[1]
		ExpectFunction(SentFieldsResultEntry.direction).toBe("horizontal")
		ExpectFunction(SentFieldsResultEntry.sortPos).toBe(2)
		ExpectFunction(SentFieldsResultEntry.gameSetTypeId).toBe("Popular")
	end)
	ItFunction("sends valid fields without reporting", function()
		-- upvalues: Callback (upval), FeedScrollModule (upval), ExpectFunction (upval), reportedErrors (upval)
		local CallbackResult = Callback()
		FeedScrollModule("feed", Enum.ScrollingDirection.Y, {
			distance = 120,
			screenSizeX = 800,
			screenSizeY = 600,
			scrollAreaSize = 2400,
			scrollDepth = 3,
			startDepth = 1,
			startPos = 40,
			scrollDuration = 1.5
		})
		ExpectFunction(#reportedErrors(CallbackResult)).toBe(0)
	end)
	ItFunction("reports invalid fields and still sends", function()
		-- upvalues: Callback (upval), TelemetrySinkCheckModule (upval), FeedScrollModule (upval), ExpectFunction (upval), sentFields (upval)
		local CallbackResult = Callback()
		local config = {
			distance = 120,
			screenSizeX = 800,
			screenSizeY = 600,
			scrollAreaSize = 2400,
			scrollDepth = 3,
			startDepth = 1,
			startPos = 40,
			scrollDuration = 1.5
		}
		config.distance = "far"
		TelemetrySinkCheckModule.allow("feedScroll", "this test sends an invalid interface on purpose, to see it reported and still sent")
		FeedScrollModule("feed", Enum.ScrollingDirection.Y, config)
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toEqual(ExpectFunction.stringContaining("distance"))
		ExpectFunction(#sentFields(CallbackResult)).toBe(1)
	end)
	ItFunction("still sends, as unknown, for an unsupported direction, reporting both lua-apps muted errors", function()
		-- upvalues: Callback (upval), FeedScrollModule (upval), ExpectFunction (upval), sentFields (upval)
		local CallbackResult = Callback()
		FeedScrollModule("feed", Enum.ScrollingDirection.XY, {
			distance = 120,
			screenSizeX = 800,
			screenSizeY = 600,
			scrollAreaSize = 2400,
			scrollDepth = 3,
			startDepth = 1,
			startPos = 40,
			scrollDuration = 1.5
		})
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({
			"Direction XY is an unsupported option for feedScroll event",
			"Missing interface for unknown direction XY to type check feedScroll event parameters"
		})
		local SentFieldsResult = sentFields(CallbackResult)
		ExpectFunction(#SentFieldsResult).toBe(1)
		ExpectFunction(SentFieldsResult[1].direction).toBe("unknown")
	end)
	ItFunction("reports each muted error unkeyed, as lua-apps' mutedError passes no key", function()
		-- upvalues: Callback (upval), FeedScrollModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		FeedScrollModule("feed", Enum.ScrollingDirection.XY, {
			distance = 120,
			screenSizeX = 800,
			screenSizeY = 600,
			scrollAreaSize = 2400,
			scrollDepth = 3,
			startDepth = 1,
			startPos = 40,
			scrollDuration = 1.5
		})
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "analytics" and call.method == "reportError" then
				ExpectFunction(call.arguments[2]).toEqual({ muted = true })
			end
		end
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(2)
	end)
end)