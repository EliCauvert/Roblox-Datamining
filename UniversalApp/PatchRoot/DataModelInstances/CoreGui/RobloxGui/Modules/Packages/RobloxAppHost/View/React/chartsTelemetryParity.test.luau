local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local HttpService = game:GetService("HttpService")
local RecordedChartsFeedModule = require(Parent.RobloxAppHost.recordedChartsFeed)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local SduiDeferredItemStubModule = require(Parent.SduiBuilder.PropBuilder.SduiDeferredItemStub)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local ReactResult = require(Parent.Charts.ChartsPage).react()
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local v1 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local ParsePageEntriesFromResponse = GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse
local MakeStubFunction = SduiDeferredItemStubModule.makeStub
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), ReactTestingLibraryModule (copy), GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (copy), SetRuntimeHostFunction (copy), Jest (copy), SduiDeferredItemStubModule (copy), MakeStubFunction (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
	ReactTestingLibraryModule.cleanup()
	GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse = ParsePageEntriesFromResponse
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
	SduiDeferredItemStubModule.makeStub = MakeStubFunction
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function record(p1)
	-- upvalues: SduiDeferredItemStubModule (copy), MakeStubFunction (copy), PageFixturesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), List (copy), CreateTestDisplayStoreModule (copy), Jest (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), PageOfModule (copy), Callback1 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), v1 (copy), WaitForLayoutModule (copy), ActFunction (copy), DeliverSignalsModule (copy)
	local config = { made = 0, materialized = 0 }
	
	function SduiDeferredItemStubModule.makeStub(...)
		-- upvalues: MakeStubFunction (upval), config (copy)
		local Stub = MakeStubFunction(...)
		config.made += 1
		local Meta = getmetatable(Stub)
		local IndexFunction = Meta.__index
		
		function Meta.__index(p2, p3)
			-- upvalues: config (upval), IndexFunction (copy)
			config.materialized += 1
			
			return IndexFunction(p2, p3)
		end
		
		return Stub
	end
	
	local Fixtures = PageFixturesModule.Charts.fixtures
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Fixtures (copy), p1 (copy)
						return { response = Fixtures.load()[p1] }
					end
				}
			}
		})
	})
	table.insert(List, TestRobloxAppHostModule2.stop)
	local NowFunction = TestRobloxAppHostModule2.now
	
	function TestRobloxAppHostModule2.now(): number
		-- upvalues: NowFunction (copy)
		return math.round(NowFunction() * 60) * 0.0165
	end
	
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1024, 758) })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	local List1 = {}
	
	for _, Method in { "logEvent", "logCounter", "logStat" } do
		local Analytic = TestRobloxAppHostModule.analytics[Method]
		Jest.spyOn(TestRobloxAppHostModule.analytics, Method).mockImplementation(function(p2, Data, Value)
			-- upvalues: List1 (copy), Method (copy), Analytic (copy)
			table.insert(List1, {
				method = Method,
				eventName = p2.eventName,
				data = Data,
				value = Value
			})
			
			return Analytic(p2, Data, Value)
		end)
	end
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate("Games")
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local CallbackResult = Callback(PageFixturesModule.Charts.load(), {})
	local v2 = nil
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Window = TypedReactModule.createElement("Frame", {
				Size = UDim2.fromOffset(390, 400),
				ref = function(p2)
					-- upvalues: v2 (ref)
					v2 = p2
				end
			}, { Page = CallbackResult.element(ReactResult, {}) })
		})
	}))
	local ScrollStore = PageOfModule(CallbackResult.viewModel).scrollStore
	Callback1(function()
		-- upvalues: ExpectFunction (upval), ScrollStore (copy)
		ExpectFunction(ScrollStore.getScrollingFrame(false)).never.toBeNil()
	end)
	local ScrollingFrame = ScrollStore.getScrollingFrame(false)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), ScrollingFrame (copy)
		ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y > 0).toBe(true)
		ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y < ScrollingFrame.AbsoluteCanvasSize.Y).toBe(true)
	end)
	WaitForStableCanvasModule(ScrollingFrame, v1)
	ExpectFunction(v2).never.toBeNil()
	WaitForLayoutModule(v2)
	
	local function scrollTo(Y)
		-- upvalues: ActFunction (upval), ScrollingFrame (copy), DeliverSignalsModule (upval), TestRobloxAppHostModule2 (copy)
		ActFunction(function()
			-- upvalues: ScrollingFrame (upval), Y (copy)
			ScrollingFrame.CanvasPosition = Vector2.new(0, Y)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: TestRobloxAppHostModule2 (upval)
			TestRobloxAppHostModule2.advance(1.2)
		end)
	end
	
	scrollTo(1)
	scrollTo(120)
	scrollTo(260)
	scrollTo(ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteWindowSize.Y)
	local Refresh = PageOfModule(CallbackResult.viewModel).registrations.getRefresh(false)
	ExpectFunction(Refresh).never.toBeNil()
	ActFunction(function()
		-- upvalues: Refresh (copy)
		Refresh.handler("pull")
	end)
	ReactTestingLibraryModule.cleanup()
	
	return List1, config
end

local function canon(List): string
	-- upvalues: canon (copy)
	if type(List) == "number" then
		return "N"
	end
	if type(List) ~= "table" then
		return (tostring(List))
	end
	local List1 = {}
	
	for i in List do
		table.insert(List1, (tostring(i)))
	end
	table.sort(List1)
	local List2 = {}
	
	for _, value in List1 do
		table.insert(List2, `{value}={canon(List[value] or List[tonumber(value)])}`)
	end
	return "{" .. table.concat(List2, ",") .. "}"
end

local function parityEvents(List)
	-- upvalues: canon (copy)
	local List1 = {}
	
	for _, value in List do
		local EventName: string = value.eventName
		
		if EventName == "sduiFeedImpressions" then
			local CustomFields = value.data.customFields
			local Parts = string.split(CustomFields.feedCollectionIds, ",")
			local Parts1 = string.split(CustomFields.feedComponentTypes, ",")
			local List2 = {}
			
			for i, value1 in string.split(CustomFields.feedItemPositions, ",") do
				table.insert(List2, `{value1}:{Parts[i]}:{Parts1[i]}`)
			end
			table.sort(List2)
			local Copy = table.clone(CustomFields)
			Copy.feedItemPositions = nil
			Copy.feedCollectionIds = nil
			Copy.feedComponentTypes = nil
			table.insert(List1, `{value.method}:{EventName} {table.concat(List2, ";")} {canon(Copy)}`)
			continue
		else
			if EventName ~= "filterImpressions" then
				if EventName == "Sdui_PageLoadTimer" or string.find(EventName, "LuaApp_Charts_Scroll", 1, true) ~= nil or EventName == "luaIntervalPerformanceTrackerTelemetry" or EventName == "robloxFPSMetrics" or string.sub(EventName, 1, 11) == "luaScroll" then
					table.insert(List1, `{value.method}:{EventName} {canon(value.data)} {canon(value.value)}`)
					continue
				end
				continue
			end
			local CustomFields = value.data.customFields
			local list = {
				"absPositions",
				"filterIds",
				"selectedOptionIds",
				"selectedOptionContextTags"
			}
			local t = {}
			
			for _, value2 in list do
				t[value2] = string.split(CustomFields[value2], ",")
			end
			local List3 = {}
			
			for i1, absPosition in t.absPositions do
				table.insert(List3, `{absPosition}:{t.filterIds[i1]}:{t.selectedOptionIds[i1]}:{t.selectedOptionContextTags[i1]}`)
			end
			table.sort(List3)
			local Copy = table.clone(CustomFields)
			
			for _, value3 in list do
				Copy[value3] = nil
			end
			table.insert(List1, `{value.method}:{EventName} {table.concat(List3, ";")} {canon(Copy)}`)
		end
	end
	table.sort(List1)
	
	return List1
end

local Text = tostring(select(2, next(RecordedChartsFeedModule.itemCarousels(HttpService:JSONDecode(PageFixturesModule.Charts.fixtures.load().response)))).primary_sort_id)
local list = {
	`logEvent:sduiFeedImpressions 1:{Text}:FilterPillsCarousel;2:{Text}:CollectionCarousel;3:{Text}:CollectionCarousel \{pageContext=Games}`,
	`logEvent:sduiFeedImpressions 4:{Text}:CollectionCarousel \{pageContext=Games}`
}

local function withPrefix(List, Segment)
	local List1 = {}
	
	for _, value in List do
		if string.sub(value, 1, #Segment) == Segment then
			table.insert(List1, value)
		end
	end
	return List1
end

local function scrollIntervalRows(List)
	local List1 = {}
	
	for _, value in List do
		if string.find(value, "logEvent:luaIntervalPerformanceTrackerTelemetry", 1, true) == 1 then
			table.insert(List1, value)
		end
	end
	return List1
end

local function expectGolden(p2)
	-- upvalues: ExpectFunction (copy), withPrefix (copy), list (copy), scrollIntervalRows (copy)
	ExpectFunction((withPrefix(p2, "logEvent:sduiFeedImpressions"))).toEqual(list)
	ExpectFunction((withPrefix(p2, "logEvent:filterImpressions"))).toEqual({
		"logEvent:filterImpressions 1:device_filter_v1:computer:My device {gameSetTargetId=N,gameSetTypeId=23,sortPos=N}"
	})
	local ScrollIntervalRowsResult = scrollIntervalRows(p2)
	ExpectFunction(#ScrollIntervalRowsResult).toBe(1)
	ExpectFunction(ScrollIntervalRowsResult[1]).toContain("intervalName=LuaApp_Charts_Scroll")
	ExpectFunction(ScrollIntervalRowsResult[1]).toContain("scroll_type=cold")
end

DescribeFunction("Charts telemetry, Scroll and List", function()
	-- upvalues: ItFunction (copy), record (copy), parityEvents (copy), ExpectFunction (copy), expectGolden (copy), Parent (copy)
	ItFunction("SHOULD send the same impressions, scroll interval and page load timer", function()
		-- upvalues: record (upval), parityEvents (upval), ExpectFunction (upval), expectGolden (upval), Parent (upval)
		local Response, Response2 = record("response")
		local ResponseList, ResponseList2 = record("responseList")
		local ParityEventsResult = parityEvents(Response)
		ExpectFunction(table.concat(ParityEventsResult, "\n")).toContain("logEvent:Sdui_PageLoadTimer")
		ExpectFunction(table.concat(ParityEventsResult, "\n")).toContain("logEvent:sduiFeedImpressions")
		ExpectFunction(table.concat(ParityEventsResult, "\n")).toContain("startSource=loadMore")
		ExpectFunction(table.concat(ParityEventsResult, "\n")).toContain("startSource=refresh")
		expectGolden(ParityEventsResult)
		expectGolden((parityEvents(ResponseList)))
		
		local function loadMores(List): number
			local Total = 0
			
			for _, value in List do
				Total += if string.find(value, "startSource=loadMore", 1, true) == nil then 0 else 1
			end
			return Total
		end
		
		ExpectFunction((loadMores((parityEvents(ResponseList))))).toBe((loadMores(ParityEventsResult)))
		ExpectFunction((parityEvents(ResponseList))).toEqual(ParityEventsResult)
		ExpectFunction(Response2).toEqual({ made = 1656, materialized = 192 })
		local _, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")
		ExpectFunction(ResponseList2).toEqual(if PlatformFlagsAllOnProbe2 == true then { made = 1656, materialized = 192 } else { made = 1235, materialized = 128 })
	end)
end)