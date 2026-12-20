local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local ChartsSortDetailListHarnessModule = require(script.Parent.chartsSortDetailListHarness)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local GridTilesFunction = require(Parent.Dev.CollectionViewsDev.stackingProblems).gridTiles
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local DevPagesModule = require(Parent.DevPages.DevPages)

local function _(p1)
	-- upvalues: PageFixturesModule (copy), DevPagesModule (copy)
	return PageFixturesModule[p1] or DevPagesModule[p1]
end

local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local ReactResult = require(Parent.ChartsSortDetail.ChartsSortDetailPage).react()
local ReactResult1 = require(Parent.MockSortDetailList.MockSortDetailListPage).react()

local function pageFor(Fixture)
	-- upvalues: ReactResult1 (copy), ReactResult (copy)
	return if Fixture == "responseList" then {
		page = "MockSortDetailList",
		route = "MockSortDetailList",
		fixture = "responseList",
		view = ReactResult1
	} else {
		page = "ChartsSortDetail",
		route = "GamesList",
		view = ReactResult,
		fixture = Fixture
	}
end

local ActFunction = ReactTestingLibraryModule.act
local v1 = require(script.Parent.concurrentHarness)(ActFunction)
local MountFunction = v1.mount
local SettleFunction = v1.settle
local StepFrameFunction = v1.stepFrame
local ParsePageEntriesFromResponse = GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse
AfterEachFunction(function()
	-- upvalues: v1 (copy), ReactTestingLibraryModule (copy), GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (copy), SetRuntimeHostFunction (copy), Jest (copy)
	v1.cleanup()
	ReactTestingLibraryModule.cleanup()
	GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse = ParsePageEntriesFromResponse
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function forParity(LoadResultEntry, Dwell, Grow, p1, p2: number)
	-- upvalues: HttpService (copy)
	local Data = HttpService:JSONDecode(LoadResultEntry)
	local Value = Data.page_entries[1].input_data.kind.value
	local ExperienceCarousel = if Data.page_entries[1].input_data.kind.type == "option_selector_carousel" then Value.experience_carousel else Value
	local CountUniverseItems = #ExperienceCarousel.universe_items
	local Universe = Data.hydration_data.universe
	
	if p2 > 1 then
		for i1, universeItem in ExperienceCarousel.universe_items do
			local Text = tostring(p2 * 10000 + i1)
			local Copy = table.clone(Universe[universeItem.universe_id])
			Copy.id = tonumber(Text)
			Universe[Text] = Copy
			universeItem.universe_id = Text
		end
	end
	for i = CountUniverseItems + 1, Grow or 0 do
		local NewI = (i - 1) % CountUniverseItems + 1
		local Copy = table.clone(ExperienceCarousel.universe_items[NewI])
		local Text = tostring(i + 10000)
		local Copy1 = table.clone(Universe[ExperienceCarousel.universe_items[NewI].universe_id])
		Copy.universe_id = Text
		Copy1.id = tonumber(Text)
		Universe[Text] = Copy1
		table.insert(ExperienceCarousel.universe_items, Copy)
	end
	if p1 then
		Data.next_content_page_token = "token-2"
	end
	for _, template in Data.templates do
		local Value1 = if template.template.kind.type == "collection_grid" then template.template.kind.value else nil
		
		if Value1 ~= nil then
			Value1.props.initial_feed_visible_rows = nil
			Value1.props.visible_rows_per_reveal = nil
			
			if Dwell then
				Value1.props.dwell_logging_enabled = { kind = { type = "literal", value = true } }
			end
		end
	end
	return HttpService:JSONEncode(Data)
end

local function mountPage(Fixture, Viewport, p3)
	-- upvalues: pageFor (copy), PageFixturesModule (copy), DevPagesModule (copy), PageFixturesModule1 (copy), forParity (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), CreateTestDisplayStoreModule (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), MountFunction (copy), TypedReactModule (copy), FoundationModule (copy), PageOfModule (copy), SettleFunction (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), StepFrameFunction (copy)
	local PageForResult = pageFor(Fixture)
	local Page = PageForResult.page
	local Fixtures = (PageFixturesModule[Page] or DevPagesModule[Page]).fixtures
	
	local function recordPage(p4)
		-- upvalues: PageFixturesModule1 (upval), PageForResult (copy), Fixtures (copy), PageFixturesModule (upval), forParity (upval), p3 (copy)
		return PageFixturesModule1({
			[PageForResult.page] = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: PageFixturesModule (upval), PageForResult (upval), forParity (upval), p3 (upval), p4 (copy)
						return {
							response = forParity(PageFixturesModule.ChartsSortDetail.fixtures.load()[PageForResult.fixture], p3 ~= nil and p3.dwell, p3 and p3.grow, p3 ~= nil and (p3.nextPage == true and p4 == 1), p4)
						}
					end
				}
			}
		})
	end
	
	local RecordPageResult = recordPage(1)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = RecordPageResult
	})
	
	if p3 ~= nil and p3.nextPage then
		local RecordPageResult1 = recordPage(2)
		local RequestFunction = TestRobloxAppHostModule.transport.request
		local Count = 0
		
		function TestRobloxAppHostModule.transport.request(p4, ...)
			-- upvalues: Fixtures (copy), Count (ref), RecordPageResult (copy), RecordPageResult1 (copy), RequestFunction (copy)
			if string.find(p4.url, Fixtures.path, 1, true) then
				Count += 1
				
				if Count > 1 then
					RecordPageResult[Fixtures.path] = RecordPageResult1[Fixtures.path]
				end
			end
			return RequestFunction(p4, ...)
		end
	end
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Viewport })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	if p3 then
		p3.prepare(TestRobloxAppHostModule)
	end
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate(PageForResult.route, { sortId = "top-trending" })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local Page1 = PageForResult.page
	local CallbackResult = Callback((PageFixturesModule[Page1] or DevPagesModule[Page1]).load(), {
		name = PageForResult.route,
		routeParameters = { sortId = "top-trending" }
	})
	MountFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Window = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(Viewport.X, Viewport.Y) }, { Page = CallbackResult.element(PageForResult.view, {}) })
		})
	}))
	local ScrollStore = PageOfModule(CallbackResult.viewModel).scrollStore
	SettleFunction(function()
		-- upvalues: ExpectFunction (upval), ScrollStore (copy)
		ExpectFunction(ScrollStore.getScrollingFrame(false)).never.toBeNil()
	end)
	local ScrollingFrame = ScrollStore.getScrollingFrame(false)
	SettleFunction(function()
		-- upvalues: ExpectFunction (upval), ScrollingFrame (copy)
		ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y > 0).toBe(true)
		ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y < ScrollingFrame.AbsoluteCanvasSize.Y).toBe(true)
	end)
	WaitForStableCanvasModule(ScrollingFrame, StepFrameFunction)
	
	return CallbackResult.viewModel, ScrollingFrame
end

local function scrollTo(ScrollFrame, Y)
	-- upvalues: ActFunction (copy), DeliverSignalsModule (copy), StepFrameFunction (copy)
	ActFunction(function()
		-- upvalues: ScrollFrame (copy), Y (copy)
		ScrollFrame.CanvasPosition = Vector2.new(0, Y)
	end)
	ActFunction(function()
		-- upvalues: DeliverSignalsModule (upval)
		DeliverSignalsModule()
	end)
	StepFrameFunction()
end

local _Vector2 = Vector2.new(800, 600)

local function noPrepare(_) end

ItFunction("SHOULD mount no more tiles at the top than lua-apps' grid, from the page's List default", function()
	-- upvalues: mountPage (copy), _Vector2 (copy), noPrepare (copy), GridTilesFunction (copy), ExpectFunction (copy)
	local _, Response2 = mountPage("response", _Vector2, { dwell = false, grow = 100, prepare = noPrepare })
	local Count = #GridTilesFunction(Response2)
	ExpectFunction(Count > 0).toBe(true)
	ExpectFunction(Count <= 48).toBe(true)
end, 30000)
ItFunction("SHOULD load the next page once the List canvas settles at the end", function()
	-- upvalues: mountPage (copy), _Vector2 (copy), Jest (copy), SettleFunction (copy), scrollTo (copy), ExpectFunction (copy)
	local Count = 0
	local _, Response2 = mountPage("response", _Vector2, {
		dwell = false,
		nextPage = true,
		prepare = function(p3)
			-- upvalues: Jest (upval), Count (ref)
			local RequestFunction = p3.transport.request
			Jest.spyOn(p3.transport, "request").mockImplementation(function(p4, ...)
				-- upvalues: Count (upval), RequestFunction (copy)
				if string.find(p4.url, "/charts-api/v1/charts-sort-detail", 1, true) then
					Count += 1
				end
				return RequestFunction(p4, ...)
			end)
		end
	})
	local Count1: number = Count
	SettleFunction(function()
		-- upvalues: scrollTo (upval), Response2 (copy), ExpectFunction (upval), Count (ref), Count1 (copy)
		scrollTo(Response2, (math.max(0, Response2.AbsoluteCanvasSize.Y - Response2.AbsoluteWindowSize.Y)))
		ExpectFunction(Count1 < Count).toBe(true)
	end)
end, 30000)

local function tilesHalfWay(p3): number
	-- upvalues: mountPage (copy), _Vector2 (copy), noPrepare (copy), scrollTo (copy), SettleFunction (copy), GridTilesFunction (copy), ExpectFunction (copy)
	local _, MountPageResult2 = mountPage(p3, _Vector2, { dwell = false, grow = 100, prepare = noPrepare })
	scrollTo(MountPageResult2, MountPageResult2.AbsoluteCanvasSize.Y / 2)
	local Count = 0
	SettleFunction(function()
		-- upvalues: Count (ref), GridTilesFunction (upval), MountPageResult2 (copy), ExpectFunction (upval)
		Count = #GridTilesFunction(MountPageResult2)
		ExpectFunction(Count > 0).toBe(true)
	end)
	
	return Count
end

ItFunction("SHOULD mount no more tiles than lua-apps' grid for a genre sort, whose grid sits in the option selector", function()
	-- upvalues: mountPage (copy), _Vector2 (copy), noPrepare (copy), GridTilesFunction (copy), ExpectFunction (copy)
	local _, ResponseGenre2 = mountPage("responseGenre", _Vector2, { dwell = false, grow = 100, prepare = noPrepare })
	local Count = #GridTilesFunction(ResponseGenre2)
	ExpectFunction(Count > 0).toBe(true)
	ExpectFunction(Count <= 48).toBe(true)
end, 30000)
ItFunction("SHOULD window a genre sort's grid wherever the page is scrolled, as the plain variant's", function()
	-- upvalues: tilesHalfWay (copy), v1 (copy), ExpectFunction (copy)
	local Response = tilesHalfWay("response")
	v1.cleanup()
	local ResponseGenre = tilesHalfWay("responseGenre")
	ExpectFunction(ResponseGenre < 100).toBe(true)
	ExpectFunction(ResponseGenre <= Response).toBe(true)
end, 60000)
ItFunction("SHOULD unmount the genre grid while a chip's refresh is pending, clamp the offset and write no scroll position when it lands", function()
	-- upvalues: mountPage (copy), _Vector2 (copy), scrollTo (copy), SettleFunction (copy), ChartsSortDetailListHarnessModule (copy), ExpectFunction (copy), GridTilesFunction (copy), Callback1 (copy), StepFramesModule (copy), StepFrameFunction (copy), ActFunction (copy), WaitUntilModule (copy)
	local v2 = nil
	local Request = nil
	local Count = 0
	local _, ResponseGenre2 = mountPage("responseGenre", _Vector2, {
		dwell = false,
		grow = 100,
		prepare = function(p3)
			-- upvalues: Request (ref), Count (ref), v2 (ref)
			Request = p3.transport.request
			
			function p3.transport.request(Request1, OnComplete)
				-- upvalues: Count (upval), v2 (upval), Request (upval)
				if string.find(Request1.url, "/charts-api/v1/charts-sort-detail", 1, true) then
					Count += 1
					
					if Count > 1 then
						v2 = { request = Request1, onComplete = OnComplete }
						
						return function() end
					end
				end
				return Request(Request1, OnComplete)
			end
		end
	})
	scrollTo(ResponseGenre2, 30)
	local Horror = nil
	SettleFunction(function()
		-- upvalues: Horror (ref), ChartsSortDetailListHarnessModule (upval), ResponseGenre2 (copy), ExpectFunction (upval), GridTilesFunction (upval)
		Horror = ChartsSortDetailListHarnessModule.chipButton(ResponseGenre2, "Horror")
		ExpectFunction(Horror).never.toBeNil()
		ExpectFunction(#GridTilesFunction(ResponseGenre2) > 0).toBe(true)
	end)
	ExpectFunction(ResponseGenre2.CanvasPosition.Y).toBe(30)
	local List = { ResponseGenre2.CanvasPosition.Y }
	local Connection = ResponseGenre2:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		-- upvalues: List (copy), ResponseGenre2 (copy)
		table.insert(List, ResponseGenre2.CanvasPosition.Y)
	end)
	Callback1(Horror)
	StepFramesModule(5, "the sort request held, nothing drawn", { step = StepFrameFunction })
	ExpectFunction(v2).never.toBeNil()
	ExpectFunction(ChartsSortDetailListHarnessModule.drawnTiles(ResponseGenre2)).toBe(0)
	local Y = ResponseGenre2.CanvasPosition.Y
	local v3 = v2
	ActFunction(function()
		-- upvalues: Request (ref), v3 (copy)
		Request(v3.request, v3.onComplete)
	end)
	WaitUntilModule(function(): boolean
		-- upvalues: ChartsSortDetailListHarnessModule (upval), ResponseGenre2 (copy)
		return ChartsSortDetailListHarnessModule.drawnTiles(ResponseGenre2) > 0
	end, "the served sort draws tiles", 5, StepFrameFunction)
	ExpectFunction(ChartsSortDetailListHarnessModule.drawnTiles(ResponseGenre2) > 0).toBe(true)
	Connection:Disconnect()
	
	for i = 2, #List do
		ExpectFunction(List[i] <= List[i - 1]).toBe(true)
	end
	ExpectFunction(ResponseGenre2.CanvasPosition.Y).toBe(Y)
end, 60000)