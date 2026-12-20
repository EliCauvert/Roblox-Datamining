local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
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
local SduiFeedImpressionsTelemetryModule = require(Parent.ServerConfiguredEvents.Generated.SduiFeedImpressionsTelemetry)
local FoundationModule = require(Parent.Foundation)

local function _()
	-- upvalues: InstallAppSduiModule (copy)
	return InstallAppSduiModule({})
end

local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ReactResult = require(Parent.Charts.ChartsPage).react()
local GetChartsPageRequest = require(Parent.ServiceContractsProto).apppageplatform.charts.charts_page.GetChartsPageRequest

local _ = function(p1)
	-- upvalues: GetChartsPageRequest (copy)
	return GetChartsPageRequest.decode(if type(p1) == "string" then buffer.fromstring(p1) else p1)
end

local Fixtures = require(Parent.PageFixtures.PageFixtures).Charts.fixtures
local Path = Fixtures.path

local function served(Response)
	-- upvalues: PageFixturesModule (copy), Path (copy), Fixtures (copy)
	return PageFixturesModule({
		Charts = {
			fixtures = {
				path = Path,
				proto = Fixtures.proto,
				load = function()
					-- upvalues: Response (copy)
					return { response = Response }
				end
			}
		}
	})[Path]
end

local function pageCalls(p1)
	-- upvalues: Path (copy)
	local List = {}
	
	for _, call in p1.mock.calls do
		if string.find(call[1].url, Path, 1, true) ~= nil then
			table.insert(List, call)
		end
	end
	return List
end

local function withTemplates(PlaceholdersNextPage)
	-- upvalues: HttpService (copy), ChartsDevFixturesModule (copy)
	local Data = HttpService:JSONDecode(ChartsDevFixturesModule.response)
	Data.page_entries = HttpService:JSONDecode(PlaceholdersNextPage).page_entries
	
	return HttpService:JSONEncode(Data)
end

local function feedPage(p2)
	-- upvalues: HttpService (copy), ChartsDevFixturesModule (copy)
	local Data = HttpService:JSONDecode(ChartsDevFixturesModule.placeholdersFirstPage)
	local Value = Data.page_entries[1].input_data.kind.value
	local TopPlayingNow = Value.entry_map["top-playing-now"]
	local TopRising = Value.entry_map["top-rising"]
	local Entry_map = {}
	local Entry_order = {}
	
	for i = 1, 29 do
		local Data1 = HttpService:JSONDecode(HttpService:JSONEncode(if i <= p2 then TopPlayingNow else TopRising))
		local Value1 = Data1.input_data.kind.value
		local Text: string = `row-{i}`
		Value1.sort_id = Text
		Value1.primary_sort_id = i
		Value1.secondary_sort_id = i
		local UniverseItems = Value1.universe_items or {}
		for i1, universeItem in UniverseItems do
			universeItem.universe_id = tostring(i * 100 + i1)
			universeItem.place_id = tostring(i * 100 + i1)
		end
		Entry_map[Text] = Data1
		table.insert(Entry_order, Text)
	end
	Value.entry_map = Entry_map
	Value.entry_order = Entry_order
	
	return HttpService:JSONEncode(Data)
end

local List = {}

local _ = function(FFlagSduiChartsPlaceholderMergeStrategySupport)
	-- upvalues: AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy)
	local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
	AllOnHostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders = FFlagSduiChartsPlaceholderMergeStrategySupport
	AllOnHostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport = FFlagSduiChartsPlaceholderMergeStrategySupport
	
	return AllOnHostFlagsModuleResult
end

AfterEachFunction(function()
	-- upvalues: List (copy), ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)
local Value = HttpService:JSONDecode(ChartsDevFixturesModule.response).templates["charts-feed-2026-08-07"].template.kind.value.props.threshold_from_end.kind.value
local ActFunction = ReactTestingLibraryModule.act
local StepFrameModule = CreateStepFrameModule(ActFunction)

local function mount(FFlagSduiChartsPlaceholderMergeStrategySupport, First, p3, p4, Enabled)
	-- upvalues: Path (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), List (copy), CreateTestDisplayStoreModule (copy), GetChartsPageRequest (copy), Jest (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), Callback1 (copy), ExpectFunction (copy)
	local Nexts = { [Path] = First }
	local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
	AllOnHostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders = FFlagSduiChartsPlaceholderMergeStrategySupport
	AllOnHostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport = FFlagSduiChartsPlaceholderMergeStrategySupport
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({ flags = AllOnHostFlagsModuleResult, fixtures = Nexts })
	table.insert(List, TestRobloxAppHostModule2.stop)
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1024, 758) })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	local config = { current = Enabled == true }
	local config1 = { first = First, next = p3 }
	local RequestFunction = TestRobloxAppHostModule.transport.request
	local config2 = { holding = false, queue = {} }
	
	function TestRobloxAppHostModule.transport.request(p5, p6)
		-- upvalues: GetChartsPageRequest (upval), config (copy), Nexts (copy), Path (upval), config1 (copy), RequestFunction (copy), config2 (copy), Enabled (copy)
		local Current = false
		local Body = p5.body
		
		if GetChartsPageRequest.decode(if type(Body) == "string" then buffer.fromstring(Body) else Body).feed_page_token ~= "" then
			Current = config.current
		end
		local function send()
			-- upvalues: Nexts (upval), Path (upval), Current (copy), config1 (upval), RequestFunction (upval), p5 (copy), p6 (copy)
			Nexts[Path] = if Current then config1.next else config1.first
			
			return RequestFunction(p5, p6)
		end
		
		if config2.holding then
			table.insert(config2.queue, send)
			
			return function() end
		else
			Nexts[Path] = if Current then config1.next else config1.first
			local RequestResult = RequestFunction(p5, p6)
			config2.holding = Enabled == true
			
			return RequestResult
		end
	end
	
	local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
	local LogEvent = Jest.spyOn(TestRobloxAppHostModule.analytics, "logEvent")
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate("Games")
	require(Parent.AppSdui.View.React.registerAppSdui)()
	local _ = InstallAppSduiModule({})
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Window = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(390, p4 or 200) }, {
				Page = Callback(require(Parent.Charts.ChartsPage)).element(ReactResult, {})
			})
		})
	}))
	local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
	Callback1(function()
		-- upvalues: ExpectFunction (upval), PageScrollerByTestId (copy)
		ExpectFunction(PageScrollerByTestId.AbsoluteWindowSize.Y > 0).toBe(true)
	end)
	
	return LogEvent, PageScrollerByTestId, Request, config, RenderResult, TestRobloxAppHostModule2, config2, config1
end

local function gapSpacers(p3)
	local QueryAllByTestIdResult = p3.queryAllByTestId(function(Text: string): boolean
		return string.match(Text, "^VerticalFeed.*_GapAfter$") ~= nil
	end, {})
	table.sort(QueryAllByTestIdResult, function(A, B): boolean
		return A.LayoutOrder < B.LayoutOrder
	end)
	local t = {}
	local Matches = {}
	
	for i, value in QueryAllByTestIdResult do
		t[i] = value
		Matches[i] = string.match(value.Name, "([^_]+)_GapAfter$")
	end
	return t, Matches
end

local function findRealContentEnd(p4, Frame)
	-- upvalues: gapSpacers (copy)
	local GapSpacersResult, GapSpacersResult2 = gapSpacers(p4)
	local Smallest = 1e999
	
	for i, value in GapSpacersResult2 do
		if value == "PlaceholderWrapper" then
			Smallest = math.min(Smallest, i)
		end
	end
	local GapSpacersResultEntry = GapSpacersResult[Smallest - 1]
	
	return if GapSpacersResultEntry == nil or GapSpacersResultEntry.AbsoluteSize.Y == 0 then nil else GapSpacersResultEntry.AbsolutePosition.Y + GapSpacersResultEntry.AbsoluteSize.Y - Frame.AbsolutePosition.Y + Frame.CanvasPosition.Y
end

local function placeholderIndexes(p5)
	-- upvalues: gapSpacers (copy)
	local t = {}
	
	for i, value in select(2, gapSpacers(p5)) do
		if value == "PlaceholderWrapper" then
			t[i] = true
		end
	end
	return t
end

local function impressedPositions(p6)
	-- upvalues: SduiFeedImpressionsTelemetryModule (copy)
	local List = {}
	
	for _, call in p6.mock.calls do
		if call[1].eventName == SduiFeedImpressionsTelemetryModule.eventNames.sduiFeedImpressions then
			for i in string.gmatch(call[2].customFields.feedItemPositions, "[^,]+") do
				table.insert(List, (tonumber(i)))
			end
		end
	end
	return List
end

local _ = function(ScrollFrame, Y)
	-- upvalues: ActFunction (copy), DeliverSignalsModule (copy)
	ActFunction(function()
		-- upvalues: ScrollFrame (copy), Y (copy)
		ScrollFrame.CanvasPosition = Vector2.new(0, Y)
	end)
	DeliverSignalsModule()
end

local _ = function(p7)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p7 (copy)
		p7.advance(1.2)
	end)
end

local _ = function(p7, Frame)
	-- upvalues: Callback1 (copy), findRealContentEnd (copy), ExpectFunction (copy)
	local v1 = -1
	local v2 = 0
	Callback1(function()
		-- upvalues: findRealContentEnd (upval), p7 (copy), Frame (copy), v2 (ref), v1 (ref), ExpectFunction (upval)
		local NewY = (findRealContentEnd(p7, Frame) or 0) + Frame.AbsoluteCanvasSize.Y * 1000
		v2 = if NewY == v1 then v2 + 1 else 0
		v1 = NewY
		ExpectFunction(v2 >= 3).toBe(true)
	end)
	
	return (findRealContentEnd(p7, Frame))
end

DescribeFunction("Charts feed load-more with placeholders", function()
	-- upvalues: ItFunction (copy), mount (copy), served (copy), withTemplates (copy), ChartsDevFixturesModule (copy), Callback1 (copy), ExpectFunction (copy), findRealContentEnd (copy), pageCalls (copy), GetChartsPageRequest (copy), placeholderIndexes (copy), ActFunction (copy), DeliverSignalsModule (copy), impressedPositions (copy), Value (copy), feedPage (copy), Parent (copy), WaitForStableCanvasModule (copy), StepFrameModule (copy)
	ItFunction("SHOULD load more at the last real row, with the placeholder flags on", function()
		-- upvalues: mount (upval), served (upval), withTemplates (upval), ChartsDevFixturesModule (upval), Callback1 (upval), ExpectFunction (upval), findRealContentEnd (upval), pageCalls (upval), GetChartsPageRequest (upval), placeholderIndexes (upval), ActFunction (upval), DeliverSignalsModule (upval), impressedPositions (upval), Value (upval)
		local MountResult, MountResult2, MountResult3, MountResult4, MountResult5, MountResult6 = mount(true, served(withTemplates(ChartsDevFixturesModule.placeholdersFirstPage)), (served(withTemplates(ChartsDevFixturesModule.placeholdersNextPage))))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), findRealContentEnd (upval), MountResult5 (copy), MountResult2 (copy)
			ExpectFunction((findRealContentEnd(MountResult5, MountResult2))).never.toBeNil()
		end)
		local v1 = -1
		local v2 = 0
		Callback1(function()
			-- upvalues: findRealContentEnd (upval), MountResult5 (copy), MountResult2 (copy), v2 (ref), v1 (ref), ExpectFunction (upval)
			local NewY = (findRealContentEnd(MountResult5, MountResult2) or 0) + MountResult2.AbsoluteCanvasSize.Y * 1000
			v2 = if NewY == v1 then v2 + 1 else 0
			v1 = NewY
			ExpectFunction(v2 >= 3).toBe(true)
		end)
		local RealContentEnd = findRealContentEnd(MountResult5, MountResult2)
		local Callback = ExpectFunction
		local Body = pageCalls(MountResult3)[1][1].body
		Callback(GetChartsPageRequest.decode(if type(Body) == "string" then buffer.fromstring(Body) else Body).include_placeholders).toBe(true)
		local Y = MountResult2.AbsoluteWindowSize.Y
		ExpectFunction(RealContentEnd + 50 < MountResult2.AbsoluteCanvasSize.Y).toBe(true)
		local PlaceholderIndexesResult = placeholderIndexes(MountResult5)
		ExpectFunction((next(PlaceholderIndexesResult))).never.toBeNil()
		local Y1 = 1
		ActFunction(function()
			-- upvalues: MountResult2 (copy), Y1 (copy)
			MountResult2.CanvasPosition = Vector2.new(0, Y1)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: MountResult6 (copy)
			MountResult6.advance(1.2)
		end)
		local ImpressedPositionsResult = impressedPositions(MountResult)
		ExpectFunction(#ImpressedPositionsResult > 0).toBe(true)
		
		for _, value in ImpressedPositionsResult do
			ExpectFunction(PlaceholderIndexesResult[value]).toBeNil()
		end
		local Y2 = 0
		ActFunction(function()
			-- upvalues: MountResult2 (copy), Y2 (copy)
			MountResult2.CanvasPosition = Vector2.new(0, Y2)
		end)
		DeliverSignalsModule()
		local Count = #pageCalls(MountResult3)
		MountResult4.current = true
		local RealContentEndDelta = RealContentEnd - Y - Value - 5
		ActFunction(function()
			-- upvalues: MountResult2 (copy), RealContentEndDelta (copy)
			MountResult2.CanvasPosition = Vector2.new(0, RealContentEndDelta)
		end)
		DeliverSignalsModule()
		ExpectFunction(#pageCalls(MountResult3)).toBe(Count)
		local NewRealContentEnd = RealContentEnd - Y - Value + 5
		ActFunction(function()
			-- upvalues: MountResult2 (copy), NewRealContentEnd (copy)
			MountResult2.CanvasPosition = Vector2.new(0, NewRealContentEnd)
		end)
		DeliverSignalsModule()
		ExpectFunction(#pageCalls(MountResult3)).toBe(Count + 1)
		local Callback2 = ExpectFunction
		local Body1 = pageCalls(MountResult3)[Count + 1][1].body
		Callback2(GetChartsPageRequest.decode(if type(Body1) == "string" then buffer.fromstring(Body1) else Body1).feed_page_token ~= "").toBe(true)
		local v3 = -1
		local v4 = 0
		Callback1(function()
			-- upvalues: findRealContentEnd (upval), MountResult5 (copy), MountResult2 (copy), v4 (ref), v3 (ref), ExpectFunction (upval)
			local NewY = (findRealContentEnd(MountResult5, MountResult2) or 0) + MountResult2.AbsoluteCanvasSize.Y * 1000
			v4 = if NewY == v3 then v4 + 1 else 0
			v3 = NewY
			ExpectFunction(v4 >= 3).toBe(true)
		end)
		local _ = findRealContentEnd(MountResult5, MountResult2)
		local Smallest = 1e999
		
		for i in PlaceholderIndexesResult do
			Smallest = math.min(Smallest, i)
		end
		local Y3 = 2
		ActFunction(function()
			-- upvalues: MountResult2 (copy), Y3 (copy)
			MountResult2.CanvasPosition = Vector2.new(0, Y3)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: MountResult6 (copy)
			MountResult6.advance(1.2)
		end)
		local Count1 = 0
		
		for _, value1 in impressedPositions(MountResult) do
			if value1 == Smallest then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
	end, 20000)
	ItFunction("SHOULD request the next page again after a filter refresh brings the placeholders back, with no scroll", function()
		-- upvalues: mount (upval), served (upval), withTemplates (upval), feedPage (upval), pageCalls (upval), GetChartsPageRequest (upval), ActFunction (upval), Callback1 (upval), ExpectFunction (upval), findRealContentEnd (upval), Parent (upval)
		local _, MountResult2, MountResult3, _, MountResult5, _, MountResult7, MountResult8 = mount(true, served(withTemplates(feedPage(5))), served(feedPage(11)), 1300, true)
		
		local function tokenRequests(): number
			-- upvalues: pageCalls (upval), MountResult3 (copy), GetChartsPageRequest (upval)
			local Count = 0
			
			for _, value in pageCalls(MountResult3) do
				local Body = value[1].body
				
				if GetChartsPageRequest.decode(if type(Body) == "string" then buffer.fromstring(Body) else Body).feed_page_token ~= "" then
					Count += 1
				end
			end
			return Count
		end
		
		local function _()
			-- upvalues: MountResult7 (copy), ActFunction (upval)
			local Queue = MountResult7.queue
			MountResult7.queue = {}
			ActFunction(function()
				-- upvalues: Queue (copy)
				for _, value in Queue do
					value()
				end
			end)
		end
		
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountResult7 (copy)
			ExpectFunction(#MountResult7.queue).toBe(1)
		end)
		ExpectFunction((tokenRequests())).toBe(1)
		local Queue = MountResult7.queue
		MountResult7.queue = {}
		ActFunction(function()
			-- upvalues: Queue (copy)
			for _, value in Queue do
				value()
			end
		end)
		local v5 = -1
		local v6 = 0
		Callback1(function()
			-- upvalues: findRealContentEnd (upval), MountResult5 (copy), MountResult2 (copy), v6 (ref), v5 (ref), ExpectFunction (upval)
			local NewY = (findRealContentEnd(MountResult5, MountResult2) or 0) + MountResult2.AbsoluteCanvasSize.Y * 1000
			v6 = if NewY == v5 then v6 + 1 else 0
			v5 = NewY
			ExpectFunction(v6 >= 3).toBe(true)
		end)
		local _ = findRealContentEnd(MountResult5, MountResult2)
		local RefreshSduiPageFromApiModule = require(Parent.SduiPage.refreshSduiPageFromApi)
		local ChartsPage = require(Parent.SduiPage.sduiLoadTimer).create("ChartsPage", { configKey = "ChartsPage" })
		ChartsPage.start("filter_refetch")
		local KenRequests: number = tokenRequests()
		MountResult8.first = served(withTemplates(feedPage(4)))
		ActFunction(function()
			-- upvalues: RefreshSduiPageFromApiModule (copy), ChartsPage (copy)
			RefreshSduiPageFromApiModule({
				configKey = "ChartsPage",
				cause = "refresh",
				loadTimer = ChartsPage
			})
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountResult7 (copy)
			ExpectFunction(#MountResult7.queue).toBe(1)
		end)
		local Queue1 = MountResult7.queue
		MountResult7.queue = {}
		ActFunction(function()
			-- upvalues: Queue1 (copy)
			for _, value in Queue1 do
				value()
			end
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), tokenRequests (copy), KenRequests (copy)
			ExpectFunction((tokenRequests())).toBe(KenRequests + 1)
		end)
		local Queue2 = MountResult7.queue
		MountResult7.queue = {}
		ActFunction(function()
			-- upvalues: Queue2 (copy)
			for _, value in Queue2 do
				value()
			end
		end)
		local v7 = -1
		local v8 = 0
		Callback1(function()
			-- upvalues: findRealContentEnd (upval), MountResult5 (copy), MountResult2 (copy), v8 (ref), v7 (ref), ExpectFunction (upval)
			local NewY = (findRealContentEnd(MountResult5, MountResult2) or 0) + MountResult2.AbsoluteCanvasSize.Y * 1000
			v8 = if NewY == v7 then v8 + 1 else 0
			v7 = NewY
			ExpectFunction(v8 >= 3).toBe(true)
		end)
		local _ = findRealContentEnd(MountResult5, MountResult2)
		ExpectFunction((tokenRequests())).toBe(KenRequests + 1)
	end, 20000)
	ItFunction("SHOULD load more at the real content end, not the canvas end, with the placeholder flags off", function()
		-- upvalues: mount (upval), served (upval), ChartsDevFixturesModule (upval), withTemplates (upval), Callback1 (upval), ExpectFunction (upval), WaitForStableCanvasModule (upval), StepFrameModule (upval), findRealContentEnd (upval), pageCalls (upval), GetChartsPageRequest (upval), ActFunction (upval), DeliverSignalsModule (upval), impressedPositions (upval), Value (upval)
		local MountResult, MountResult2, MountResult3, MountResult4, MountResult5, MountResult6 = mount(false, served(ChartsDevFixturesModule.response), (served(withTemplates(ChartsDevFixturesModule.placeholdersNextPage))))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountResult2 (copy)
			ExpectFunction(MountResult2.AbsoluteWindowSize.Y < MountResult2.AbsoluteCanvasSize.Y).toBe(true)
		end)
		WaitForStableCanvasModule(MountResult2, StepFrameModule)
		local NewY = -1
		local v7 = 0
		Callback1(function()
			-- upvalues: findRealContentEnd (upval), MountResult5 (copy), MountResult2 (copy), v7 (ref), NewY (ref), ExpectFunction (upval)
			local NewY = (findRealContentEnd(MountResult5, MountResult2) or 0) + MountResult2.AbsoluteCanvasSize.Y * 1000
			v7 = if NewY == NewY then v7 + 1 else 0
			NewY = NewY
			ExpectFunction(v7 >= 3).toBe(true)
		end)
		local RealContentEnd = findRealContentEnd(MountResult5, MountResult2)
		local Callback = ExpectFunction
		local Body = pageCalls(MountResult3)[1][1].body
		Callback(GetChartsPageRequest.decode(if type(Body) == "string" then buffer.fromstring(Body) else Body).include_placeholders).toBeNil()
		local Y1 = 1
		ActFunction(function()
			-- upvalues: MountResult2 (copy), Y1 (copy)
			MountResult2.CanvasPosition = Vector2.new(0, Y1)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: MountResult6 (copy)
			MountResult6.advance(1.2)
		end)
		ExpectFunction(#impressedPositions(MountResult) > 0).toBe(true)
		local Y2 = MountResult2.AbsoluteWindowSize.Y
		ExpectFunction(RealContentEnd + Value < MountResult2.AbsoluteCanvasSize.Y).toBe(true)
		local Y = RealContentEnd - Y2 - Value
		local Y3 = 0
		ActFunction(function()
			-- upvalues: MountResult2 (copy), Y3 (copy)
			MountResult2.CanvasPosition = Vector2.new(0, Y3)
		end)
		DeliverSignalsModule()
		local Count = #pageCalls(MountResult3)
		MountResult4.current = true
		local YDelta = Y - 1
		ActFunction(function()
			-- upvalues: MountResult2 (copy), YDelta (copy)
			MountResult2.CanvasPosition = Vector2.new(0, YDelta)
		end)
		DeliverSignalsModule()
		ExpectFunction(#pageCalls(MountResult3)).toBe(Count)
		ActFunction(function()
			-- upvalues: MountResult2 (copy), Y (copy)
			MountResult2.CanvasPosition = Vector2.new(0, Y)
		end)
		DeliverSignalsModule()
		ExpectFunction(#pageCalls(MountResult3)).toBe(Count + 1)
	end)
end)