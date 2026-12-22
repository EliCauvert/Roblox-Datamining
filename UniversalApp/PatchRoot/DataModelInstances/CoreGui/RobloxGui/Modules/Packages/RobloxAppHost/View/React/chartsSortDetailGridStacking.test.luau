local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FirstFrameLayoutModule = require(script.Parent.firstFrameLayout)
local GridTilesFunction = require(Parent.Dev.CollectionViewsDev.stackingProblems).gridTiles
local StackingProblemsFunction = require(Parent.Dev.CollectionViewsDev.stackingProblems).stackingProblems
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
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

local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local v1 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local ParsePageEntriesFromResponse = GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (copy), SetRuntimeHostFunction (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse = ParsePageEntriesFromResponse
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function forParity(LoadResultEntry, Dwell)
	-- upvalues: HttpService (copy)
	local Data = HttpService:JSONDecode(LoadResultEntry)
	
	for _, template in Data.templates do
		local Value = if template.template.kind.type == "collection_grid" then template.template.kind.value else nil
		
		if Value ~= nil then
			Value.props.initial_feed_visible_rows = nil
			Value.props.visible_rows_per_reveal = nil
			
			if Dwell then
				Value.props.dwell_logging_enabled = { kind = { type = "literal", value = true } }
			end
		end
	end
	return HttpService:JSONEncode(Data)
end

local function mountPage(Fixture, Vector, p1)
	-- upvalues: pageFor (copy), PageFixturesModule (copy), DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), forParity (copy), CreateTestDisplayStoreModule (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageOfModule (copy), Callback1 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), v1 (copy)
	local PageForResult = pageFor(Fixture)
	local Page = PageForResult.page
	local Fixtures = (PageFixturesModule[Page] or DevPagesModule[Page]).fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			[PageForResult.page] = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: PageFixturesModule (upval), PageForResult (copy), forParity (upval), p1 (copy)
						return {
							response = forParity(PageFixturesModule.ChartsSortDetail.fixtures.load()[PageForResult.fixture], p1 ~= nil and p1.dwell)
						}
					end
				}
			}
		})
	})
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	if p1 then
		p1.prepare(TestRobloxAppHostModule)
	end
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate(PageForResult.route, { sortId = "top-playing-now" })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local Page1 = PageForResult.page
	local CallbackResult = Callback((PageFixturesModule[Page1] or DevPagesModule[Page1]).load(), {
		name = PageForResult.route,
		routeParameters = { sortId = "top-playing-now" }
	})
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Window = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(Vector.X, Vector.Y) }, { Page = CallbackResult.element(PageForResult.view, {}) })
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
	
	return CallbackResult.viewModel, ScrollingFrame
end

local _ = function(ScrollFrame, Y)
	-- upvalues: ActFunction (copy), DeliverSignalsModule (copy)
	ActFunction(function()
		-- upvalues: ScrollFrame (copy), Y (copy)
		ScrollFrame.CanvasPosition = Vector2.new(0, Y)
	end)
	ActFunction(function()
		-- upvalues: DeliverSignalsModule (upval)
		DeliverSignalsModule()
	end)
end

local _ = function(List, List1)
	for _, value in List1 do
		table.insert(List, value)
	end
end

local function problemsAt(ScrollFrame, DownName)
	-- upvalues: GridTilesFunction (copy), FirstFrameLayoutModule (copy), StackingProblemsFunction (copy)
	local List = {}
	
	for _, value in GridTilesFunction(ScrollFrame) do
		if FirstFrameLayoutModule.isRendered(value) then
			table.insert(List, value)
		end
	end
	local List1 = {}
	
	if #List < 2 then
		table.insert(List1, `{DownName}: fewer than two tiles mounted`)
	end
	for _, value1 in StackingProblemsFunction(ScrollFrame, List) do
		table.insert(List1, `{DownName}: {value1}`)
	end
	return List1
end

local _, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")
local IsPlatformFlagsAllOnProbe = PlatformFlagsAllOnProbe2 == true
for _, value in {
	{ name = "List content", fixture = "responseList" },
	{ name = "Scroll content", fixture = "response" }
} do
	ItFunction(`SHOULD stack every grid tile above the tiles after it, at mount and after the rows recycle ({value.name})`, function()
		-- upvalues: mountPage (copy), value (copy), FirstFrameLayoutModule (copy), problemsAt (copy), ActFunction (copy), DeliverSignalsModule (copy), ExpectFunction (copy), IsPlatformFlagsAllOnProbe (copy)
		local _, MountPageResult2 = mountPage(value.fixture, Vector2.new(800, 600))
		local t = {}
		local WatchShownResult = FirstFrameLayoutModule.watchShown(MountPageResult2, t)
		local Mount = problemsAt(MountPageResult2, "mount")
		local Total = 0
		local List = {}
		local Smallest = -1
		
		for _ = 1, 40 do
			local Smallest1 = math.min(MountPageResult2.CanvasPosition.Y + MountPageResult2.AbsoluteWindowSize.Y * 0.75, MountPageResult2.AbsoluteCanvasSize.Y - MountPageResult2.AbsoluteWindowSize.Y)
			
			if Smallest1 == Smallest then break end
			Smallest = Smallest1
			table.insert(List, Smallest1)
			ActFunction(function()
				-- upvalues: MountPageResult2 (copy), Smallest1 (copy)
				MountPageResult2.CanvasPosition = Vector2.new(0, Smallest1)
			end)
			ActFunction(function()
				-- upvalues: DeliverSignalsModule (upval)
				DeliverSignalsModule()
			end)
			Total += WatchShownResult()
			
			for _, value1 in problemsAt(MountPageResult2, `down {math.floor(Smallest1)}`) do
				table.insert(Mount, value1)
			end
		end
		ExpectFunction(#List > 1).toBe(true)
		
		for i = #List - 1, 1, -1 do
			local Entry = List[i]
			ActFunction(function()
				-- upvalues: MountPageResult2 (copy), Entry (copy)
				MountPageResult2.CanvasPosition = Vector2.new(0, Entry)
			end)
			ActFunction(function()
				-- upvalues: DeliverSignalsModule (upval)
				DeliverSignalsModule()
			end)
			Total += WatchShownResult()
			
			for _, value2 in problemsAt(MountPageResult2, `up {math.floor(List[i])}`) do
				table.insert(Mount, value2)
			end
		end
		local Y = 0
		ActFunction(function()
			-- upvalues: MountPageResult2 (copy), Y (copy)
			MountPageResult2.CanvasPosition = Vector2.new(0, Y)
		end)
		ActFunction(function()
			-- upvalues: DeliverSignalsModule (upval)
			DeliverSignalsModule()
		end)
		local NewTotal = Total + WatchShownResult()
		
		for _, value3 in problemsAt(MountPageResult2, "top again") do
			table.insert(Mount, value3)
		end
		for _, value4 in t do
			value4()
		end
		if IsPlatformFlagsAllOnProbe then
			ExpectFunction(NewTotal > 0).toBe(true)
		end
		ExpectFunction(table.concat(Mount, "\n", 1, (math.min(#Mount, 20)))).toBe("")
	end, 60000)
end