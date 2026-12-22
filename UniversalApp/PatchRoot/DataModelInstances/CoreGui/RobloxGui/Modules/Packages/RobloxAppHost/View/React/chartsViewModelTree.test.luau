local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local _Vector2 = Vector2.new(1024, 758)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local RecordedChartsFeedModule = require(Parent.RobloxAppHost.recordedChartsFeed)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local PageFixturesModule1 = require(Parent.PageFixtures.PageFixtures)
local ReactResult = PageFixturesModule1.Charts.load().react()
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function fixtureItemCounts()
	-- upvalues: HttpService (copy), PageFixturesModule1 (copy), RecordedChartsFeedModule (copy)
	local Data = HttpService:JSONDecode(PageFixturesModule1.Charts.fixtures.load().response)
	local v1 = 0
	
	for _, template in Data.templates do
		if template.roblox_component == "ChartsFeed" then
			v1 = template.template.kind.value.props.initial_num_to_render.kind.value
		end
	end
	local FeedOfResult = RecordedChartsFeedModule.feedOf(Data)
	local ItemCarouselsResult = RecordedChartsFeedModule.itemCarousels(Data)
	local List = {}
	
	for i = 1, v1 do
		local ItemCarouselsResultEntry = ItemCarouselsResult[FeedOfResult.entry_order[i]]
		
		if ItemCarouselsResultEntry ~= nil then
			table.insert(List, #ItemCarouselsResultEntry.universe_items)
		end
	end
	return List
end

local function itemCarousels(p1, List)
	-- upvalues: itemCarousels (copy)
	for _, child in p1.children do
		itemCarousels(child, List)
	end
	if p1.name == "CollectionCarousel" then
		local MountedItemsFunction = p1.viewModel.mountedItems
		
		if MountedItemsFunction ~= nil and MountedItemsFunction(false)(false).itemRecords.count > 0 then
			table.insert(List, p1)
		end
	end
	return List
end

local function openCharts(p2)
	-- upvalues: PageFixturesModule1 (copy), CreateTestRobloxAppHostModule (copy), Flags (copy), CreateTestDisplayStoreModule (copy), _Vector2 (copy), PageFixturesModule (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), fixtureItemCounts (copy), WaitUntilModule (copy), GetFunction (copy), itemCarousels (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	local Fixtures = PageFixturesModule1.Charts.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = Flags,
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval), _Vector2 (upval)
			return CreateTestDisplayStoreModule({ viewport = _Vector2 })
		end,
		fixtures = PageFixturesModule({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Fixtures (copy)
						return { response = Fixtures.load().response }
					end
				}
			}
		})
	})
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local CallbackResult = Callback(PageFixturesModule1.Charts.load(), {})
	local v2 = nil
	
	if p2 then
		return TestRobloxAppHostModule, CallbackResult, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, { Page = CallbackResult.element(ReactResult) })
		})))
	else
		local Count = #fixtureItemCounts()
		WaitUntilModule(function(): boolean
			-- upvalues: GetFunction (upval), itemCarousels (upval), Count (copy)
			local t = {}
			
			for _, value in GetFunction().roots() do
				itemCarousels(value, t)
			end
			return Count <= #t
		end, "the page's item carousels")
		
		return TestRobloxAppHostModule, CallbackResult, v2
	end
end

local function shapeOf(p3)
	-- upvalues: shapeOf (copy)
	local Children = {}
	
	for _, child in p3.children do
		table.insert(Children, shapeOf(child))
	end
	return {
		name = p3.name,
		key = string.gsub(p3.key, "%d+", "#"),
		children = Children
	}
end

local function treeShape()
	-- upvalues: GetFunction (copy), shapeOf (copy)
	local List = {}
	
	for _, value in GetFunction().roots() do
		table.insert(List, (shapeOf(value)))
	end
	return List
end

DescribeFunction("Charts ViewModel tree", function()
	-- upvalues: ItFunction (copy), openCharts (copy), GetFunction (copy), itemCarousels (copy), fixtureItemCounts (copy), ExpectFunction (copy), treeShape (copy), Parent (copy)
	ItFunction("SHOULD list the page's carousels with their item records indexed, and empty once the entry is disposed", function()
		-- upvalues: openCharts (upval), GetFunction (upval), itemCarousels (upval), fixtureItemCounts (upval), ExpectFunction (upval)
		local _, OpenChartsResult2, OpenChartsResult3 = openCharts(true)
		local GetResult = GetFunction()
		local t = {}
		
		for _, value in GetResult.roots() do
			itemCarousels(value, t)
		end
		local FixtureItemCountsResult = fixtureItemCounts()
		ExpectFunction(#t).toBe(#FixtureItemCountsResult)
		local List = {}
		
		for _, value1 in t do
			local List1 = {}
			local ItemRecords = value1.viewModel.mountedItems(false)(false).itemRecords
			
			for i = 1, ItemRecords.count do
				table.insert(List1, ItemRecords.at(i).index)
			end
			table.sort(List1)
			
			for i1, value2 in List1 do
				ExpectFunction(value2).toBe(i1)
			end
			table.insert(List, #List1)
		end
		local Total = 0
		
		local function countTiles(p4)
			-- upvalues: Total (ref), countTiles (copy)
			Total += if p4.name == "GameTile" then 1 else 0
			
			for _, child in p4.children do
				countTiles(child)
			end
		end
		
		for _, value3 in GetResult.roots() do
			Total += if value3.name == "GameTile" then 1 else 0
			
			for _, child in value3.children do
				countTiles(child)
			end
		end
		table.sort(List)
		table.sort(FixtureItemCountsResult)
		local Total1 = 0
		
		for _, value4 in FixtureItemCountsResult do
			Total1 += value4
		end
		ExpectFunction(List).toEqual(FixtureItemCountsResult)
		ExpectFunction(Total1).toBe(195)
		ExpectFunction(Total).toBe(18)
		OpenChartsResult3.unmount()
		OpenChartsResult2.dispose()
		local Count = 0
		
		for _ in GetResult.roots() do
			Count += 1
		end
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD build the same tree with no React as the rendered page has", function()
		-- upvalues: openCharts (upval), treeShape (upval), ExpectFunction (upval)
		local _, OpenChartsResult2 = openCharts(false)
		local TreeShapeResult = treeShape()
		OpenChartsResult2.dispose()
		local _, OpenChartsResult2_1, OpenChartsResult3 = openCharts(true)
		ExpectFunction(TreeShapeResult[1].children).never.toEqual({})
		ExpectFunction(TreeShapeResult).toEqual((treeShape()))
		OpenChartsResult3.unmount()
		OpenChartsResult2_1.dispose()
	end)
	ItFunction("SHOULD dump the tree as one indented line per node, with values on request", function()
		-- upvalues: openCharts (upval), Parent (upval), ExpectFunction (upval)
		local _, OpenChartsResult2 = openCharts(false)
		local DumpViewModelTreeModule = require(Parent.PageRuntime.dumpViewModelTree)
		local Parts = string.split(DumpViewModelTreeModule(), "\n")
		ExpectFunction(Parts[1]).toMatch("^ViewModel tree: %d+ roots$")
		local Count = 0
		
		for _, part in Parts do
			if string.match(part, "^%s+GameTile %[%d+%]  attached$") or string.match(part, "^%s+GameTile %[%d+%]  detached$") then
				Count += 1
			end
		end
		ExpectFunction(Count > 0).toBe(true)
		ExpectFunction((DumpViewModelTreeModule({ values = true }))).toMatch("\n%s+%. on%u%w* = <action>")
		OpenChartsResult2.dispose()
		ExpectFunction(DumpViewModelTreeModule()).toBe("ViewModel tree: 0 roots")
	end)
end)