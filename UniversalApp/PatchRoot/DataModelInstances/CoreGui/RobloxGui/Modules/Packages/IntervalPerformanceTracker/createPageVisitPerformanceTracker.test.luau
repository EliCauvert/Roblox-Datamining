local Parent = script.Parent
local Parent1 = Parent.Parent
local DefaultHostFlagsModule = require(Parent1.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent1.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent1.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreatePageVisitPerformanceTrackerModule = require(Parent.createPageVisitPerformanceTracker)
local IntervalPerformanceTrackerTelemetryModule = require(Parent.Generated.IntervalPerformanceTrackerTelemetry)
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

local function _()
	-- upvalues: t (copy)
	for _, value in t do
		value()
	end
end

local _ = function(p1)
	local EventNames = {}
	
	for _, value in p1.recorded.telemetry do
		table.insert(EventNames, value.config.eventName)
	end
	return EventNames
end

local _ = function(FIntIntervalPerformanceTrackerEventStream)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FIntIntervalPerformanceTrackerEventStream = FIntIntervalPerformanceTrackerEventStream
	
	return Callback({ flags = DefaultHostFlagsModuleResult })
end

DescribeFunction("createPageVisitPerformanceTracker", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), Callback (copy), CreatePageVisitPerformanceTrackerModule (copy), t (copy), ExpectFunction (copy), IntervalPerformanceTrackerTelemetryModule (copy)
	ItFunction("sends the Page_<route> stats and band counters when the next visit starts", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreatePageVisitPerformanceTrackerModule (upval), t (upval), ExpectFunction (upval), IntervalPerformanceTrackerTelemetryModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntIntervalPerformanceTrackerEventStream = 1001
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		local PageVisitPerformanceTrackerModule = CreatePageVisitPerformanceTrackerModule()
		PageVisitPerformanceTrackerModule.visit("Home")
		
		for _ = 1, 4 do
			CallbackResult.advance(0.02)
			
			for _, value in t do
				value()
			end
		end
		PageVisitPerformanceTrackerModule.visit("Games")
		local EventNames = {}
		
		for _, value1 in CallbackResult.recorded.telemetry do
			table.insert(EventNames, value1.config.eventName)
		end
		ExpectFunction(EventNames).toContain("IntervalPerformanceTracker_AverageFPS_Page_Home")
		ExpectFunction(EventNames).toContain("IntervalPerformanceTracker_FramesCount_Page_Home")
		ExpectFunction(EventNames).toContain(IntervalPerformanceTrackerTelemetryModule.eventNames.luaScrollFrameBucket)
		ExpectFunction(EventNames).toContain(IntervalPerformanceTrackerTelemetryModule.eventNames.luaScrollSession)
		local CountEventNames = #EventNames
		CallbackResult.advance(0.02)
		
		for _, value2 in t do
			value2()
		end
		PageVisitPerformanceTrackerModule.stop()
		local EventNames1 = {}
		
		for _, value3 in CallbackResult.recorded.telemetry do
			table.insert(EventNames1, value3.config.eventName)
		end
		ExpectFunction(#EventNames1).toBeGreaterThan(CountEventNames)
	end)
	ItFunction("sends nothing when the global rate does not sample the process", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreatePageVisitPerformanceTrackerModule (upval), t (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntIntervalPerformanceTrackerEventStream = 0
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		local PageVisitPerformanceTrackerModule = CreatePageVisitPerformanceTrackerModule()
		PageVisitPerformanceTrackerModule.visit("Home")
		CallbackResult.advance(0.02)
		
		for _, value in t do
			value()
		end
		PageVisitPerformanceTrackerModule.stop()
		local EventNames = {}
		
		for _, value1 in CallbackResult.recorded.telemetry do
			table.insert(EventNames, value1.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({})
	end)
end)