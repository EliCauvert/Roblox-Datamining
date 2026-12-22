local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DiffLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayout
local OnLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).onLayoutFrames
local SampleLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).sampleLayout
local DiffLayoutPairedFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayoutPaired
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local CollectionService = game:GetService("CollectionService")
local DevPagesModule = require(Parent.DevPages.DevPages)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local GridShowMoreFocusHarnessModule = require(script.Parent.gridShowMoreFocusHarness)
local ReactResult = require(Parent.MockSortDetailList.MockSortDetailListPage).react()
local ActFunction = ReactTestingLibraryModule.act
local v1 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local Callback1 = require(Parent.Dev.HostDev.createSettleWithAct)(ActFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	for i = #List, 1, -1 do
		List[i]()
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

local function mountListPage(Viewport)
	-- upvalues: DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule (copy), GridShowMoreFocusHarnessModule (copy), CreateTestDisplayStoreModule (copy), SetRuntimeHostFunction (copy), AwaitFontsPreloadedModule (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), PageOfModule (copy), Callback1 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), v1 (copy)
	local Fixtures = DevPagesModule.MockSortDetailList.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule({
			MockSortDetailList = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: GridShowMoreFocusHarnessModule (upval), Fixtures (copy)
						return {
							response = GridShowMoreFocusHarnessModule.poolBackedFeed(Fixtures.load().response)
						}
					end
				}
			}
		})
	})
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Viewport })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	AwaitFontsPreloadedModule(TestDisplayStoreModule, TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate("MockSortDetailList", { sortId = "top-playing-now" })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local CallbackResult = Callback(DevPagesModule.MockSortDetailList.load(), {
		name = "MockSortDetailList",
		routeParameters = { sortId = "top-playing-now" }
	})
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Window = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(Viewport.X, Viewport.Y) }, { Page = CallbackResult.element(ReactResult, {}) })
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
	
	return ScrollingFrame
end

local function _(p1: number): number
	return math.round(p1 * 1000) / 1000
end

local function rectOf(Frame: Frame)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	
	return {
		x = math.round(AbsolutePosition.X * 1000) / 1000,
		y = math.round(AbsolutePosition.Y * 1000) / 1000,
		width = math.round(AbsoluteSize.X * 1000) / 1000,
		height = math.round(AbsoluteSize.Y * 1000) / 1000
	}
end

local _ = function(p1, p2): boolean
	return math.round(p1.x * 1000) / 1000 == math.round(p2.x * 1000) / 1000 and math.round(p1.width * 1000) / 1000 == math.round(p2.width * 1000) / 1000
end

local _ = function(Vector): string
	return `{Vector.x},{Vector.y} {Vector.width}x{Vector.height}`
end

local _ = function(p1, p2): boolean
	for i in p2.byInstance do
		if p1.byInstance[i] == nil then
			return true
		end
	end
	return false
end

local function watchNewRows(ScrollFrame)
	-- upvalues: OnLayoutFramesFunction (copy), CollectionService (copy), SampleLayoutFunction (copy), rectOf (copy), List (copy)
	local List1 = {}
	local Firsts = {}
	table.insert(List, (OnLayoutFramesFunction(function()
		-- upvalues: CollectionService (upval), ScrollFrame (copy), SampleLayoutFunction (upval), Firsts (copy), List1 (copy), rectOf (upval)
		local Flag = nil
		for _, Entry in CollectionService:GetTagged("data-testid=PageListEntry") do
			if Entry:IsDescendantOf(ScrollFrame) then
				local SampleLayoutResult = SampleLayoutFunction(Entry)
				local First = Firsts[Entry]
				Firsts[Entry] = SampleLayoutResult
				
				if First ~= nil then
					Flag = false
					
					for i in SampleLayoutResult.byInstance do
						if First.byInstance[i] == nil then
							Flag = true
							break
						end
					end
					if not Flag then
						continue
					end
				end
				table.insert(List1, {
					entry = Entry,
					first = SampleLayoutResult,
					root = rectOf(Entry)
				})
			end
		end
	end)))
	
	return List1
end

local function firstFrameShifts(p3, p4)
	-- upvalues: Callback1 (copy), SampleLayoutFunction (copy), DiffLayoutFunction (copy), ExpectFunction (copy), rectOf (copy), DiffLayoutPairedFunction (copy)
	local t = {}
	local v2 = 0
	Callback1(function()
		-- upvalues: p4 (copy), p3 (copy), SampleLayoutFunction (upval), t (copy), DiffLayoutFunction (upval), v2 (ref), ExpectFunction (upval)
		local Flag = false
		
		for i = p4, #p3 do
			local Entry = p3[i].entry
			local SampleLayoutResult = SampleLayoutFunction(Entry)
			local Entry1 = t[Entry]
			
			if Entry1 == nil or #DiffLayoutFunction(Entry1, SampleLayoutResult, "order") > 0 or Entry1.count ~= SampleLayoutResult.count then
				Flag = true
			end
			t[Entry] = SampleLayoutResult
		end
		v2 = if Flag then 0 else v2 + 1
		ExpectFunction(v2 >= 5).toBe(true)
	end)
	local List = {}
	
	for i = p4, #p3 do
		local v3 = p3[i]
		local RectOfResult = rectOf(v3.entry)
		
		if RectOfResult.width ~= 0 or RectOfResult.height ~= 0 then
			local Root = v3.root
			
			if math.round(Root.x * 1000) / 1000 ~= math.round(RectOfResult.x * 1000) / 1000 or math.round(Root.width * 1000) / 1000 ~= math.round(RectOfResult.width * 1000) / 1000 then
				local Root1 = v3.root
				table.insert(List, `row {i} root: {`{Root1.x},{Root1.y} {Root1.width}x{Root1.height}`} -> {`{RectOfResult.x},{RectOfResult.y} {RectOfResult.width}x{RectOfResult.height}`}`)
			end
			local DiffLayoutPairedResult = DiffLayoutPairedFunction(v3.first, t[v3.entry])
			
			for _, change in DiffLayoutPairedResult.changes do
				if change.path == "/Content" then
					local From = change.from
					local To = change.to
					
					if math.round(From.x * 1000) / 1000 ~= math.round(To.x * 1000) / 1000 or math.round(From.width * 1000) / 1000 ~= math.round(To.width * 1000) / 1000 then
						local From1 = change.from
						local To1 = change.to
						table.insert(List, `row {i} {change.path}: {`{From1.x},{From1.y} {From1.width}x{From1.height}`} -> {`{To1.x},{To1.y} {To1.width}x{To1.height}`}`)
					end
				end
			end
			for _, value in DiffLayoutPairedResult.unpaired do
				table.insert(List, `row {i} {value}: unpaired`)
			end
		end
	end
	return List
end

local _ = function(ScrollFrame, Y)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: ScrollFrame (copy), Y (copy)
		ScrollFrame.CanvasPosition = Vector2.new(0, Y)
	end)
end

local _ = function(ScrollFrame): number
	return (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y))
end

for _, value in { Vector2.new(800, 200), Vector2.new(500, 200) } do
	ItFunction(`draws a newly shown row's entry and the loading-more tail at their settled width from the first frame ({value.X} wide)`, function()
		-- upvalues: mountListPage (copy), value (copy), watchNewRows (copy), firstFrameShifts (copy), ActFunction (copy), GridShowMoreFocusHarnessModule (copy), Callback2 (copy), ExpectFunction (copy)
		local MountListPageResult = mountListPage(value)
		local WatchNewRowsResult = watchNewRows(MountListPageResult)
		local List = {}
		
		local function _(p5, p6)
			-- upvalues: firstFrameShifts (upval), WatchNewRowsResult (copy), List (copy)
			for _, value in firstFrameShifts(WatchNewRowsResult, p6) do
				table.insert(List, `{p5}: {value}`)
			end
		end
		
		for _, value1 in firstFrameShifts(WatchNewRowsResult, 1) do
			table.insert(List, `mount: {value1}`)
		end
		local Count = 0
		
		for _ = 1, 20 do
			local Largest = math.max(0, MountListPageResult.AbsoluteCanvasSize.Y - MountListPageResult.AbsoluteWindowSize.Y)
			ActFunction(function()
				-- upvalues: MountListPageResult (copy), Largest (copy)
				MountListPageResult.CanvasPosition = Vector2.new(0, Largest)
			end)
			
			for _, value2 in firstFrameShifts(WatchNewRowsResult, #WatchNewRowsResult + 1) do
				table.insert(List, `scroll to end: {value2}`)
			end
			local DrawnShowMoreResult = GridShowMoreFocusHarnessModule.drawnShowMore(MountListPageResult)
			
			if DrawnShowMoreResult == nil then break end
			Count += 1
			local v4 = #WatchNewRowsResult + 1
			Callback2(DrawnShowMoreResult)
			local RevealName: string = `reveal {Count}`
			
			for _, value3 in firstFrameShifts(WatchNewRowsResult, v4) do
				table.insert(List, `{RevealName}: {value3}`)
			end
		end
		local Y = 0
		ActFunction(function()
			-- upvalues: MountListPageResult (copy), Y (copy)
			MountListPageResult.CanvasPosition = Vector2.new(0, Y)
		end)
		
		for _, value4 in firstFrameShifts(WatchNewRowsResult, #WatchNewRowsResult + 1) do
			table.insert(List, `scroll to top: {value4}`)
		end
		local v5 = #WatchNewRowsResult + 1
		while MountListPageResult.CanvasPosition.Y < math.max(0, MountListPageResult.AbsoluteCanvasSize.Y - MountListPageResult.AbsoluteWindowSize.Y) do
			local Smallest = math.min(MountListPageResult.CanvasPosition.Y + MountListPageResult.AbsoluteWindowSize.Y, (math.max(0, MountListPageResult.AbsoluteCanvasSize.Y - MountListPageResult.AbsoluteWindowSize.Y)))
			local v6 = #WatchNewRowsResult + 1
			ActFunction(function()
				-- upvalues: MountListPageResult (copy), Smallest (copy)
				MountListPageResult.CanvasPosition = Vector2.new(0, Smallest)
			end)
			local ScrollName: string = `scroll to {math.floor(Smallest)}`
			
			for _, value5 in firstFrameShifts(WatchNewRowsResult, v6) do
				table.insert(List, `{ScrollName}: {value5}`)
			end
		end
		ExpectFunction(Count > 0).toBe(true)
		ExpectFunction(v5 <= #WatchNewRowsResult).toBe(true)
		ExpectFunction(table.concat(List, "\n")).toBe("")
	end, 60000)
end
ItFunction("draws every newly shown row with all the elements it settles with on its first frame", function()
	-- upvalues: mountListPage (copy), watchNewRows (copy), firstFrameShifts (copy), ActFunction (copy), rectOf (copy), SampleLayoutFunction (copy), ExpectFunction (copy)
	local MountListPageResult = mountListPage(Vector2.new(800, 200))
	local WatchNewRowsResult = watchNewRows(MountListPageResult)
	
	local function _(p7)
		-- upvalues: firstFrameShifts (upval), WatchNewRowsResult (copy)
		firstFrameShifts(WatchNewRowsResult, p7)
	end
	
	firstFrameShifts(WatchNewRowsResult, 1)
	local v7 = #WatchNewRowsResult + 1
	while MountListPageResult.CanvasPosition.Y < math.max(0, MountListPageResult.AbsoluteCanvasSize.Y - MountListPageResult.AbsoluteWindowSize.Y) do
		local Smallest = math.min(MountListPageResult.CanvasPosition.Y + MountListPageResult.AbsoluteWindowSize.Y, (math.max(0, MountListPageResult.AbsoluteCanvasSize.Y - MountListPageResult.AbsoluteWindowSize.Y)))
		local v8 = #WatchNewRowsResult + 1
		ActFunction(function()
			-- upvalues: MountListPageResult (copy), Smallest (copy)
			MountListPageResult.CanvasPosition = Vector2.new(0, Smallest)
		end)
		firstFrameShifts(WatchNewRowsResult, v8)
	end
	local List = {}
	local Count = 0
	
	for i, value in WatchNewRowsResult do
		local RectOfResult = rectOf(value.entry)
		
		if RectOfResult.width ~= 0 or RectOfResult.height ~= 0 then
			Count += 1
			local SampleLayoutResult = SampleLayoutFunction(value.entry)
			
			if value.first.count < SampleLayoutResult.count and v7 <= i then
				table.insert(List, `row {i}: {value.first.count} elements on the first frame, {SampleLayoutResult.count} settled`)
			end
		end
	end
	ExpectFunction(Count > 0).toBe(true)
	ExpectFunction(table.concat(List, "\n")).toBe("")
end, 60000)