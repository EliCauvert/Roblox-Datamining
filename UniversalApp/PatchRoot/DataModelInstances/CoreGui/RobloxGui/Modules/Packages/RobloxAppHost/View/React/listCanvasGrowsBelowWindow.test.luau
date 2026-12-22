local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
require(Parent.Dev.JestGlobals).jest.mock(Parent.PageRuntime.View.React.PageFrame, function()
	-- upvalues: Parent (copy)
	return require(Parent.Dev.PageRuntimeDev.View.React.pageFrameMock).pageFrameMock(require(Parent.Dev.JestGlobals).jest.requireActual(Parent.PageRuntime.View.React.PageFrame))
end)
local FirstFrameLayoutModule = require(script.Parent.firstFrameLayout)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateScrollProbeModule = require(Parent.Dev.PageRuntimeDev.View.React.createScrollProbe)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local ListMountsOfModule = require(Parent.PageRuntime.listMountsOf)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local ReactResult = require(Parent.Charts.ChartsPage).react()
local ReactResult1 = require(Parent.ChartsSortDetail.ChartsSortDetailPage).react()
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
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
local config = {
	charts = {
		page = "Charts",
		route = "Games",
		fixture = "responseList",
		view = ReactResult,
		routeParameters = {}
	},
	sortDetail = {
		page = "ChartsSortDetail",
		route = "GamesList",
		fixture = "response",
		view = ReactResult1,
		routeParameters = { sortId = "top-playing-now" }
	}
}

local function mountPage(p1, X, p2)
	-- upvalues: PageFixturesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), CreateTestDisplayStoreModule (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ListMountsOfModule (copy), PageOfModule (copy), WaitUntilModule (copy), Callback1 (copy)
	local _Vector2 = Vector2.new(X, 200)
	local Fixtures = PageFixturesModule[p1.page].fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			[p1.page] = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Fixtures (copy), p1 (copy)
						return { response = Fixtures.load()[p1.fixture] }
					end
				}
			}
		})
	})
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate(p1.route, p1.routeParameters)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local CallbackResult = Callback(PageFixturesModule[p1.page].load(), { name = p1.route, routeParameters = p1.routeParameters })
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Window = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y) }, { Page = CallbackResult.element(p1.view, {}) })
		})
	}))
	
	if p2 ~= nil then
		p2.watchMounts((ListMountsOfModule(CallbackResult.viewModel)))
	end
	local ScrollStore = PageOfModule(CallbackResult.viewModel).scrollStore
	local v1 = nil
	WaitUntilModule(function(): boolean
		-- upvalues: ScrollStore (copy), v1 (ref)
		local ScrollingFrame = ScrollStore.getScrollingFrame(false)
		
		if ScrollingFrame == nil or ScrollingFrame.AbsoluteWindowSize.Y <= 0 or ScrollingFrame.AbsoluteWindowSize.Y >= ScrollingFrame.AbsoluteCanvasSize.Y or not ScrollStore.getIsContentSettled(false) then
			return false
		else
			v1 = ScrollingFrame
			
			return true
		end
	end, "the page's list shown", 120, Callback1)
	
	return v1
end

local _, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")
local IsPlatformFlagsAllOnProbe = PlatformFlagsAllOnProbe2 == true

local function run(Message, Callback, p1)
	-- upvalues: IsPlatformFlagsAllOnProbe (copy), ItFunction (copy)
	if IsPlatformFlagsAllOnProbe then
		ItFunction(Message, function()
			-- upvalues: Callback (copy)
			Callback()
		end, p1)
		
		return
	else
		ItFunction.skip(Message, function()
			-- upvalues: Callback (copy)
			Callback()
		end, p1)
	end
end

for _, value in { "charts", "sortDetail" } do
	for _, value1 in { 1200, 500 } do
		run(`SHOULD keep the {value} List's visible rows in place while its canvas grows below the window at {value1}`, function()
			-- upvalues: mountPage (copy), config (copy), value (copy), value1 (copy), FirstFrameLayoutModule (copy), ExpectFunction (copy), ActFunction (copy), Callback1 (copy)
			local MountPageResult = mountPage(config[value], value1)
			local VisibleRowYsResult = FirstFrameLayoutModule.visibleRowYs(MountPageResult)
			local Y = MountPageResult.AbsoluteCanvasSize.Y
			local Y1: number = MountPageResult.AbsoluteWindowSize.Y
			ExpectFunction(Y1 < Y).toBe(true)
			ExpectFunction(#VisibleRowYsResult > 0).toBe(true)
			
			local function goTo(Y2)
				-- upvalues: ActFunction (upval), MountPageResult (copy), Callback1 (upval), ExpectFunction (upval), Y (ref), FirstFrameLayoutModule (upval), VisibleRowYsResult (copy), Y1 (copy)
				ActFunction(function()
					-- upvalues: MountPageResult (upval), Y2 (copy)
					MountPageResult.CanvasPosition = Vector2.new(0, Y2)
				end)
				Callback1()
				Callback1()
				ExpectFunction(Y <= MountPageResult.AbsoluteCanvasSize.Y).toBe(true)
				Y = MountPageResult.AbsoluteCanvasSize.Y
				local t = {}
				
				for _, value in FirstFrameLayoutModule.visibleRowYs(MountPageResult) do
					t[value] = true
				end
				local Y3 = MountPageResult.CanvasPosition.Y
				
				for _, value1 in VisibleRowYsResult do
					if Y3 <= value1 and value1 < Y3 + Y1 then
						ExpectFunction(t[value1]).toBe(true)
					end
				end
			end
			
			local Smallest = 0
			while Smallest < MountPageResult.AbsoluteCanvasSize.Y - Y1 do
				Smallest = math.min(Smallest + Y1 * 0.75, MountPageResult.AbsoluteCanvasSize.Y - Y1)
				goTo(Smallest)
			end
			goTo(0)
			ExpectFunction(FirstFrameLayoutModule.visibleRowYs(MountPageResult)).toEqual(VisibleRowYsResult)
		end, 60000)
	end
end
local function scrollThrough(ScrollFrame, Callback: () -> ())
	-- upvalues: ActFunction (copy), Callback1 (copy)
	local Y: number = ScrollFrame.AbsoluteWindowSize.Y
	
	local function _(Y)
		-- upvalues: ActFunction (upval), ScrollFrame (copy), Callback1 (upval), Callback (copy)
		ActFunction(function()
			-- upvalues: ScrollFrame (upval), Y (copy)
			ScrollFrame.CanvasPosition = Vector2.new(0, Y)
		end)
		Callback1()
		Callback1()
		Callback()
	end
	
	local Y1: number = ScrollFrame.AbsoluteCanvasSize.Y
	local Smallest = 0
	while Smallest < Y1 - Y do
		Smallest = math.min(Smallest + Y * 0.75, Y1 - Y)
		ActFunction(function()
			-- upvalues: ScrollFrame (copy), Smallest (copy)
			ScrollFrame.CanvasPosition = Vector2.new(0, Smallest)
		end)
		Callback1()
		Callback1()
		Callback()
	end
	local Y2 = 0
	ActFunction(function()
		-- upvalues: ScrollFrame (copy), Y2 (copy)
		ScrollFrame.CanvasPosition = Vector2.new(0, Y2)
	end)
	Callback1()
	Callback1()
	Callback()
end

for _, value2 in { "charts", "sortDetail" } do
	for _, value3 in { 1200, 800, 500 } do
		run(`SHOULD NOT change the {value2} List's canvas length as rows below the window measure at {value3}`, function()
			-- upvalues: mountPage (copy), config (copy), value2 (copy), value3 (copy), scrollThrough (copy), ExpectFunction (copy)
			local MountPageResult = mountPage(config[value2], value3)
			local Y = MountPageResult.AbsoluteCanvasSize.Y
			scrollThrough(MountPageResult, function()
				-- upvalues: ExpectFunction (upval), MountPageResult (copy), Y (copy)
				ExpectFunction(MountPageResult.AbsoluteCanvasSize.Y).toBe(Y)
			end)
		end, 60000)
	end
end
for _, value4 in { "charts", "sortDetail" } do
	run(`SHOULD NOT re-render mounted rows when a row is measured on the {value4} List`, function()
		-- upvalues: CreateScrollProbeModule (copy), ActFunction (copy), mountPage (copy), config (copy), value4 (copy), scrollThrough (copy), ExpectFunction (copy)
		local ScrollProbeModule = CreateScrollProbeModule(ActFunction)
		ScrollProbeModule.install()
		scrollThrough(mountPage(config[value4], 800, ScrollProbeModule), function() end)
		local SnapshotResult = ScrollProbeModule.snapshot()
		ScrollProbeModule.uninstall()
		ExpectFunction(SnapshotResult.mounts > 0).toBe(true)
		ExpectFunction(SnapshotResult.rowRenders).toBeLessThanOrEqual(SnapshotResult.mounts)
	end, 60000)
end