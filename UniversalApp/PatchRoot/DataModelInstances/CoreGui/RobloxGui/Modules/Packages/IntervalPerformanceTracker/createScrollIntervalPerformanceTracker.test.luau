local Parent = script.Parent
local Parent1 = Parent.Parent
local DefaultHostFlagsModule = require(Parent1.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent1.Dev.HostDev.fakeRuntimeHosts)
local WaitUntilModule = require(Parent1.Dev.HostDev.waitUntil)
local JestGlobalsModule = require(Parent1.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateScrollIntervalPerformanceTrackerModule = require(Parent.createScrollIntervalPerformanceTracker)
local EncodeJsonModule = require(Parent1.HttpClient.encodeJson)
local GetUserAgentFunction = require(Parent1.HttpClient.codecs).getUserAgent
local GetPlatformTargetModule = require(Parent1.TelemetryFields.getPlatformTarget)
local IntervalPerformanceTrackerTelemetryModule = require(script.Parent.Generated.IntervalPerformanceTrackerTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local GetServiceFunction = game.GetService
local t = {}
local Count = 0
local config = {
	RenderStepped = {
		Connect = function(_, p1)
			-- upvalues: Count (ref), t (copy)
			Count += 1
			local Count1: number = Count
			t[Count1] = p1
			
			return {
				Disconnect = function()
					-- upvalues: t (upval), Count1 (copy)
					t[Count1] = nil
				end
			}
		end
	},
	GetRobloxVersion = function(): string
		return "robloxVersion"
	end,
	GetCoreScriptVersion = function(): string
		return "coreScriptVersion"
	end
}
local config1 = {
	GetMessageId = function(_, Text, Text1): string
		return Text .. "." .. Text1
	end,
	Call = function(_, _, _)
		return { maxMemory = "8000" }
	end
}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), config (copy), config1 (copy), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: config (upval), config1 (upval), GetServiceFunction (upval)
		return if p1 == "RunService" then config elseif p1 == "MessageBusService" then config1 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function fireFrame()
	-- upvalues: t (copy)
	local List = {}
	
	for i in t do
		table.insert(List, i)
	end
	table.sort(List)
	
	for _, value in List do
		local Entry: () -> () = t[value]
		
		if Entry then
			Entry()
		end
	end
end

local function _()
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Size = UDim2.fromOffset(100, 100)
	ScrollFrame.CanvasSize = UDim2.fromOffset(100, 5000)
	
	return ScrollFrame
end

local function callsOf(p1, Method, LuaIntervalPerformanceTrackerTelemetry)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.method == Method and value.config.eventName == LuaIntervalPerformanceTrackerTelemetry then
			table.insert(List, value)
		end
	end
	return List
end

local function scrollSession(p2, p3, List)
	-- upvalues: CreateScrollIntervalPerformanceTrackerModule (copy), fireFrame (copy), callsOf (copy), IntervalPerformanceTrackerTelemetryModule (copy), ExpectFunction (copy)
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Size = UDim2.fromOffset(100, 100)
	ScrollFrame.CanvasSize = UDim2.fromOffset(100, 5000)
	local ScrollIntervalPerformanceTrackerModule = CreateScrollIntervalPerformanceTrackerModule(p3, ScrollFrame)
	ScrollIntervalPerformanceTrackerModule.onScrollTick()
	ScrollFrame.CanvasPosition = Vector2.new(0, 60)
	ScrollIntervalPerformanceTrackerModule.onScrollTick()
	
	for i, value in List do
		ScrollFrame.CanvasPosition = Vector2.new(0, i * 100 + 60)
		ScrollIntervalPerformanceTrackerModule.onScrollTick()
		p2.advance(value / 1000)
		fireFrame()
	end
	ScrollIntervalPerformanceTrackerModule.cleanup()
	ScrollFrame:Destroy()
	local LogEvent = callsOf(p2, "LogEvent", IntervalPerformanceTrackerTelemetryModule.eventNames.luaIntervalPerformanceTrackerTelemetry)
	ExpectFunction(#LogEvent).toBe(1)
	
	return LogEvent[1].data.customFields
end

DescribeFunction("createScrollIntervalPerformanceTracker", function()
	-- upvalues: ItFunction (copy), Callback (copy), scrollSession (copy), callsOf (copy), IntervalPerformanceTrackerTelemetryModule (copy), ExpectFunction (copy), EncodeJsonModule (copy), DefaultHostFlagsModule (copy), GetUserAgentFunction (copy), GetPlatformTargetModule (copy), WaitUntilModule (copy), CreateScrollIntervalPerformanceTrackerModule (copy), fireFrame (copy)
	ItFunction("sends the Points row with the Scroll Frame Time metrics and scroll_type", function()
		-- upvalues: Callback (upval), scrollSession (upval), callsOf (upval), IntervalPerformanceTrackerTelemetryModule (upval), ExpectFunction (upval), EncodeJsonModule (upval)
		local CallbackResult = Callback()
		local TestScroll = scrollSession(CallbackResult, "Test_Scroll", { 10, 17, 20, 30 })
		local LogEventEntry = callsOf(CallbackResult, "LogEvent", IntervalPerformanceTrackerTelemetryModule.eventNames.luaIntervalPerformanceTrackerTelemetry)[1]
		ExpectFunction(LogEventEntry.config.backends).toEqual({ "Points" })
		ExpectFunction(LogEventEntry.config.throttlingPercentage).toBe(10000)
		ExpectFunction(TestScroll.intervalName).toBe("Test_Scroll")
		ExpectFunction(TestScroll.scroll_type).toBe("cold")
		ExpectFunction(TestScroll.framesCount).toBe(4)
		ExpectFunction(TestScroll.duration).toBeCloseTo(0.077, 5)
		ExpectFunction(TestScroll.averageFPS).toBeCloseTo(51.94805194805195, 3)
		ExpectFunction(TestScroll.longestFrameTime).toBeCloseTo(0.03, 5)
		ExpectFunction(TestScroll.rawFrameTimesMs).toBe(EncodeJsonModule({ 10, 17, 20, 30 }))
		ExpectFunction(TestScroll.frameTimeAvgMs).toBeCloseTo(19.25, 2)
		ExpectFunction(TestScroll.frameTimeStdDevMs).toBeCloseTo(7.19, 1)
		
		local function expectJsonFields(Text: string, List)
			-- upvalues: ExpectFunction (upval)
			local Count = 0
			
			for _ in string.gmatch(Text, "\"[^\"]+\":") do
				Count += 1
			end
			for i, value in List do
				ExpectFunction((string.find(Text, `"{i}":{value}`, 1, true))).never.toBeNil()
				Count -= 1
			end
			ExpectFunction(Count).toBe(0)
		end
		
		expectJsonFields(TestScroll.frameTimeDistributionMs, { p50 = 17, p95 = 30, p99 = 30 })
		expectJsonFields(TestScroll.frameBuckets, {
			under_16 = 1,
			["16_to_16_7"] = 0,
			["16_7_to_17_5"] = 1,
			["17_5_to_18"] = 0,
			["18_to_21"] = 1,
			["21_to_25"] = 0,
			over_25 = 1
		})
		ExpectFunction(TestScroll.rawScrollPositionSamplesCsv).toBeNil()
		ExpectFunction(TestScroll.standardDeviationFPS).toBeNil()
	end)
	ItFunction("sends the stats with default metadata and the robloxFPSMetrics row with the AverageFPS payload", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), scrollSession (upval), callsOf (upval), ExpectFunction (upval), GetUserAgentFunction (upval), IntervalPerformanceTrackerTelemetryModule (upval), GetPlatformTargetModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagAXFixAverageFPSCasing = false
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		local TestScroll = scrollSession(CallbackResult, "Test_Scroll", { 10, 17, 20, 30 })
		
		local function statOf(Text)
			-- upvalues: callsOf (upval), CallbackResult (copy), ExpectFunction (upval)
			local LogStat = callsOf(CallbackResult, "LogStat", "IntervalPerformanceTracker_" .. Text .. "_Test_Scroll")
			ExpectFunction(#LogStat).toBe(1)
			ExpectFunction(LogStat[1].config.backends).toEqual({ "RobloxTelemetryStat" })
			
			return LogStat[1]
		end
		
		local Platform = nil
		
		local function _(Duration)
			-- upvalues: TestScroll (copy), GetUserAgentFunction (upval), Platform (ref)
			local Copy = table.clone(TestScroll)
			Copy.duration = Duration
			Copy.appVersion = "robloxVersion"
			Copy.userAgent = GetUserAgentFunction()
			Copy.coreScriptVersion = "coreScriptVersion"
			Copy.platform = Platform
			
			return Copy
		end
		
		local AverageFPS = statOf("AverageFPS")
		ExpectFunction((typeof(AverageFPS.data.customFields.platform))).toBe("EnumItem")
		ExpectFunction((tostring(AverageFPS.data.customFields.platform.EnumType))).toBe("Platform")
		Platform = AverageFPS.data.customFields.platform
		ExpectFunction(AverageFPS.value).toBe(TestScroll.averageFPS)
		local ToEqualFunction: (any) -> () = ExpectFunction(AverageFPS.data.customFields).toEqual
		local Copy = table.clone(TestScroll)
		Copy.duration = TestScroll.averageFPS
		Copy.appVersion = "robloxVersion"
		Copy.userAgent = GetUserAgentFunction()
		Copy.coreScriptVersion = "coreScriptVersion"
		Copy.platform = Platform
		ToEqualFunction(Copy)
		local ToEqualFunction2: (any) -> () = ExpectFunction(statOf("FramesCount").data.customFields).toEqual
		local Copy1 = table.clone(TestScroll)
		Copy1.duration = 4
		Copy1.appVersion = "robloxVersion"
		Copy1.userAgent = GetUserAgentFunction()
		Copy1.coreScriptVersion = "coreScriptVersion"
		Copy1.platform = Platform
		ToEqualFunction2(Copy1)
		local ToEqualFunction1: (any) -> () = ExpectFunction(statOf("LongestFrameTime").data.customFields).toEqual
		local Copy2 = table.clone(TestScroll)
		Copy2.duration = TestScroll.longestFrameTime
		Copy2.appVersion = "robloxVersion"
		Copy2.userAgent = GetUserAgentFunction()
		Copy2.coreScriptVersion = "coreScriptVersion"
		Copy2.platform = Platform
		ToEqualFunction1(Copy2)
		local LogEvent = callsOf(CallbackResult, "LogEvent", IntervalPerformanceTrackerTelemetryModule.eventNames.robloxFPSMetrics)
		ExpectFunction(#LogEvent).toBe(1)
		ExpectFunction(LogEvent[1].config.backends).toEqual({ "EventIngest" })
		ExpectFunction(LogEvent[1].data.eventContext).toBe("Test_Scroll")
		ExpectFunction(LogEvent[1].data.legacyOverrideTargetForEventIngest).toBe(GetPlatformTargetModule())
		local ToEqualFunction3: (any) -> () = ExpectFunction(LogEvent[1].data.customFields).toEqual
		local Copy3 = table.clone(TestScroll)
		Copy3.duration = TestScroll.averageFPS
		Copy3.appVersion = "robloxVersion"
		Copy3.userAgent = GetUserAgentFunction()
		Copy3.coreScriptVersion = "coreScriptVersion"
		Copy3.platform = Platform
		ToEqualFunction3(Copy3)
	end)
	ItFunction("adds averageFps and prints the results with FFlagAXFixAverageFPSCasing and the debug print flag on", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), scrollSession (upval), WaitUntilModule (upval), ExpectFunction (upval), callsOf (upval), IntervalPerformanceTrackerTelemetryModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagAXFixAverageFPSCasing = true
		DefaultHostFlagsModuleResult.FFlagDebugPrintIntervalPerformanceTrackerResults = true
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		local List = {}
		local MessageOutConnection = game:GetService("LogService").MessageOut:Connect(function(Text: string)
			-- upvalues: List (copy)
			if string.find(Text, "IntervalPerformanceTracker:", 1, true) or string.find(Text, "\tframesCount = ", 1, true) then
				table.insert(List, Text)
			end
		end)
		local TestScroll = scrollSession(CallbackResult, "Test_Scroll", { 10, 17, 20, 30 })
		WaitUntilModule(function(): boolean
			-- upvalues: List (copy)
			return table.find(List, "\tframesCount = 4") ~= nil
		end, "the log service delivers the last scroll line", 100)
		MessageOutConnection:Disconnect()
		ExpectFunction(#List).toBeGreaterThan(0)
		ExpectFunction(callsOf(CallbackResult, "LogStat", "IntervalPerformanceTracker_AverageFPS_Test_Scroll")[1].data.customFields.averageFps).toBe(TestScroll.averageFPS)
		ExpectFunction(callsOf(CallbackResult, "LogEvent", IntervalPerformanceTrackerTelemetryModule.eventNames.robloxFPSMetrics)[1].data.customFields.averageFps).toBe(TestScroll.averageFPS)
		ExpectFunction(List[1]).toBe("IntervalPerformanceTracker:Test_Scroll logged with results:")
		ExpectFunction(table.find(List, "\tframesCount = 4")).never.toBeNil()
	end)
	ItFunction("sends one frame-band counter per non-zero band and one session counter", function()
		-- upvalues: Callback (upval), scrollSession (upval), callsOf (upval), IntervalPerformanceTrackerTelemetryModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		scrollSession(CallbackResult, "Test_Scroll", { 10, 17, 20, 30 })
		local t = {}
		
		for _, value in callsOf(CallbackResult, "LogCounter", IntervalPerformanceTrackerTelemetryModule.eventNames.luaScrollFrameBucket) do
			ExpectFunction(value.config.backends).toEqual({ "RobloxTelemetryCounter" })
			ExpectFunction(value.data.customFields.intervalName).toBe("Test_Scroll")
			ExpectFunction(value.data.customFields.mem_tier).toBe("HighEnd")
			ExpectFunction(value.data.customFields.scroll_type).toBe("cold")
			t[value.data.customFields.bucket] = value.value
		end
		ExpectFunction(t).toEqual({
			under_16 = 1,
			["16_7_to_17_5"] = 1,
			["18_to_21"] = 1,
			over_25 = 1
		})
		local LogCounter = callsOf(CallbackResult, "LogCounter", IntervalPerformanceTrackerTelemetryModule.eventNames.luaScrollSession)
		ExpectFunction(#LogCounter).toBe(1)
		ExpectFunction(LogCounter[1].value).toBe(1)
		ExpectFunction(LogCounter[1].data.customFields.jank_band).toBe("50_60")
		ExpectFunction(LogCounter[1].data.customFields.bucket).toBeNil()
	end)
	ItFunction("marks the second session of a tracker warm and starts none under 50 px", function()
		-- upvalues: Callback (upval), CreateScrollIntervalPerformanceTrackerModule (upval), fireFrame (upval), ExpectFunction (upval), callsOf (upval), IntervalPerformanceTrackerTelemetryModule (upval)
		local CallbackResult = Callback()
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.Size = UDim2.fromOffset(100, 100)
		ScrollFrame.CanvasSize = UDim2.fromOffset(100, 5000)
		local TestWarm = CreateScrollIntervalPerformanceTrackerModule("Test_Warm", ScrollFrame)
		
		local function session(p4)
			-- upvalues: ScrollFrame (copy), TestWarm (copy), CallbackResult (copy), fireFrame (upval)
			local Y = ScrollFrame.CanvasPosition.Y
			TestWarm.onScrollTick()
			ScrollFrame.CanvasPosition = Vector2.new(0, Y + p4)
			TestWarm.onScrollTick()
			CallbackResult.advance(0.016)
			fireFrame()
			
			for _ = 1, 5 do
				CallbackResult.advance(0.016)
				fireFrame()
			end
		end
		
		session(40)
		ExpectFunction(#CallbackResult.recorded.telemetry).toBe(0)
		session(60)
		session(60)
		TestWarm.cleanup()
		ScrollFrame:Destroy()
		local List = {}
		
		for _, value in callsOf(CallbackResult, "LogEvent", IntervalPerformanceTrackerTelemetryModule.eventNames.luaIntervalPerformanceTrackerTelemetry) do
			table.insert(List, value.data.customFields.scroll_type)
		end
		ExpectFunction(List).toEqual({ "cold", "warm" })
	end)
end)