local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local OnLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).onLayoutFrames
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local ListMountsOfModule = require(Parent.PageRuntime.listMountsOf)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local RecordedChartsFeedModule = require(Parent.RobloxAppHost.recordedChartsFeed)
local FirstFrameLayoutModule = require(script.Parent.firstFrameLayout)
local ReactResult = require(Parent.Charts.ChartsPage).react()
local v1 = require(Parent.Dev.HostDev.createStepFrame)(ReactTestingLibraryModule.act)
Jest.isolateModules(function()
	-- upvalues: Parent (copy)
	require(Parent.ViewRecyclerReact)
end)
local ViewRecyclerReact08 = game:SetFastFlagForTesting("ViewRecyclerReact08", true)
local ViewRecyclerReact084 = game:SetFastFlagForTesting("ViewRecyclerReact084", true)
AfterAllFunction(function()
	-- upvalues: ViewRecyclerReact08 (copy), ViewRecyclerReact084 (copy)
	game:SetFastFlagForTesting("ViewRecyclerReact08", ViewRecyclerReact08)
	game:SetFastFlagForTesting("ViewRecyclerReact084", ViewRecyclerReact084)
end)
local Tbl = {}

local function _()
	-- upvalues: Tbl (copy), ReactTestingLibraryModule (copy)
	for i = #Tbl, 1, -1 do
		Tbl[i]()
	end
	table.clear(Tbl)
	ReactTestingLibraryModule.cleanup()
end

AfterEachFunction(function()
	-- upvalues: Tbl (copy), ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	for i = #Tbl, 1, -1 do
		Tbl[i]()
	end
	table.clear(Tbl)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function measure(Vector)
	-- upvalues: PageFixturesModule (copy), CreateTestRobloxAppHostModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), CreateTestDisplayStoreModule (copy), Tbl (copy), SetRuntimeHostFunction (copy), AwaitFontsPreloadedModule (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ListMountsOfModule (copy), ExpectFunction (copy), OnLayoutFramesFunction (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), PageOfModule (copy), WaitUntilModule (copy), v1 (copy), FirstFrameLayoutModule (copy)
	local Fixtures = PageFixturesModule.Charts.fixtures
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({
		flags = DefaultHostFlagsModule(),
		fixtures = PageFixturesModule1({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Fixtures (copy)
						return { response = Fixtures.load().responseList }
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
	
	table.insert(Tbl, TestRobloxAppHostModule2.stop)
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	AwaitFontsPreloadedModule(TestDisplayStoreModule, TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate("Games", {})
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local CallbackResult = Callback(PageFixturesModule.Charts.load(), {})
	local t = {}
	local Count = 0
	local t1 = {}
	local ListMountsOfModuleResult = ListMountsOfModule(CallbackResult.viewModel)
	ExpectFunction(ListMountsOfModuleResult).never.toBeNil()
	local MountFunction = ListMountsOfModuleResult.mount
	
	function ListMountsOfModuleResult.mount(Key)
		-- upvalues: t (copy), t1 (copy), Count (ref), MountFunction (copy)
		t[Key] = (t[Key] or 0) + 1
		t1[Key] = true
		
		if t[Key] == 1 then
			Count += 1
		end
		local MountResult = MountFunction(Key)
		
		return function()
			-- upvalues: t (upval), Key (copy), Count (upval), MountResult (copy)
			t[Key] -= 1
			
			if t[Key] == 0 then
				t[Key] = nil
				Count -= 1
			end
			MountResult()
		end
	end
	
	local function boundKeys(): string
		-- upvalues: t (copy)
		local List = {}
		
		for i in t do
			table.insert(List, i)
		end
		table.sort(List)
		
		return table.concat(List, ",")
	end
	
	local v2 = nil
	table.insert(Tbl, OnLayoutFramesFunction(function()
		-- upvalues: v2 (ref), Count (ref), boundKeys (copy)
		if v2 == nil and Count > 0 then
			v2 = boundKeys()
		end
	end))
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Window = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Vector.X, Vector.Y)
		}, { Page = CallbackResult.element(ReactResult, {}) })
	}))
	local ScrollStore = PageOfModule(CallbackResult.viewModel).scrollStore
	local Count1 = -1
	local Count2 = 0
	WaitUntilModule(function()
		-- upvalues: ScrollStore (copy), v2 (ref), Count (ref), Count1 (ref), Count2 (ref)
		if ScrollStore.getScrollingFrame(false) == nil or v2 == nil then
			return false
		end
		if Count == Count1 then
			Count2 += 1
		else
			Count2 = 0
			Count1 = Count
		end
		return Count2 >= 5 and ScrollStore.getIsContentSettled(false)
	end, "the page's bound rows settled", 240, v1)
	local List = {}
	
	for i in t1 do
		table.insert(List, i)
	end
	table.sort(List)
	
	return v2, boundKeys(), table.concat(List, ","), #FirstFrameLayoutModule.visibleRowYs(ScrollStore.getScrollingFrame(false))
end

local function fixtureEntryCount(): number
	-- upvalues: PageFixturesModule (copy), RecordedChartsFeedModule (copy)
	local Count = 0
	
	for _ in RecordedChartsFeedModule.feedOf((game:GetService("HttpService"):JSONDecode(PageFixturesModule.Charts.fixtures.load().responseList))).entry_map do
		Count += 1
	end
	return Count
end

local Heights = {
	300,
	500,
	700,
	900,
	1400
}
ItFunction("SHOULD bind on the first frame exactly the rows the settled frame keeps at each viewport height", function()
	-- upvalues: Heights (copy), measure (copy), Tbl (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), fixtureEntryCount (copy), PageFixturesModule (copy)
	for _, height in Heights do
		local MeasureResult, MeasureResult2, MeasureResult3, MeasureResult4 = measure(Vector2.new(800, height))
		local config = { height = height, rows = math.min(MeasureResult4 + 1, 28) }
		
		for i = #Tbl, 1, -1 do
			Tbl[i]()
		end
		table.clear(Tbl)
		ReactTestingLibraryModule.cleanup()
		local _, Replaced2 = string.gsub(MeasureResult2, ",", "")
		ExpectFunction({ height = config.height, rows = Replaced2 + 1 }).toEqual(config)
		ExpectFunction({ height = config.height, first = MeasureResult }).toEqual({ height = config.height, first = MeasureResult2 })
		ExpectFunction({ height = config.height, ever = MeasureResult3 }).toEqual({ height = config.height, ever = MeasureResult2 })
		ExpectFunction(Replaced2 + 1 <= 28).toBe(true)
	end
	ExpectFunction((fixtureEntryCount())).toBe(28)
	local Count = 0
	
	for _, template in game:GetService("HttpService"):JSONDecode(PageFixturesModule.Charts.fixtures.load().response).templates do
		if template.roblox_component == "ChartsFeed" then
			Count += 1
			ExpectFunction(template.template.kind.value.props.progressive_fill_on_scroll).toBeNil()
		end
	end
	ExpectFunction(Count > 0).toBe(true)
end, 90000)