local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local DevPagesModule = require(Parent.DevPages.DevPages)
local FoundationModule = require(Parent.Foundation)
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local FirstFrameLayoutModule = require(script.Parent.firstFrameLayout)
local GridShowMoreFocusHarnessModule = require(script.Parent.gridShowMoreFocusHarness)
local ActFunction = ReactTestingLibraryModule.act
local v2 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local Callback1 = require(Parent.Dev.HostDev.createSettleWithAct)(ActFunction)
local InstallFunction = v1.install
local Callback2 = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local _Vector2 = Vector2.new(800, 600)
local Vectors = { Vector2.new(800, 600), Vector2.new(1920, 1080) }
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), GuiService (copy), ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	GuiService.SelectedCoreObject = nil
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function oneRowPerReveal(Response)
	-- upvalues: HttpService (copy)
	local Data = HttpService:JSONDecode(Response)
	
	for _, template in Data.templates do
		local CollectionGrid = template.template.collectionGrid
		
		if CollectionGrid ~= nil then
			CollectionGrid.props.visibleRowsPerReveal = { literal = 1 }
		end
	end
	return HttpService:JSONEncode(Data)
end

local function mount(LoadResult, Tbl, ReactResult, p1)
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), _Vector2 (ref), PageOfModule (copy), Callback1 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), v2 (copy)
	local v3 = nil
	local Copy = table.clone(Tbl)
	
	function Copy.defaultFocusRef(p2)
		-- upvalues: v3 (ref)
		v3 = p2
	end
	
	local CallbackResult = Callback(LoadResult, Copy)
	local Root = nil
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Window = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
			ref = function(p2)
				-- upvalues: Root (ref)
				Root = p2
			end
		}, { Page = CallbackResult.element(ReactResult, {}) })
	}))
	local ScrollStore = PageOfModule(CallbackResult.viewModel).scrollStore
	local ScrollingFrame = nil
	Callback1(function()
		-- upvalues: ScrollingFrame (ref), ScrollStore (copy), ExpectFunction (upval), p1 (copy)
		ScrollingFrame = ScrollStore.getScrollingFrame(false)
		ExpectFunction(ScrollingFrame).never.toBeNil()
		ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y > 0).toBe(true)
		
		if p1 then
			ExpectFunction(ScrollingFrame.AbsoluteCanvasSize.Y > 0).toBe(true)
			
			return
		else
			ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y < ScrollingFrame.AbsoluteCanvasSize.Y).toBe(true)
		end
	end)
	WaitForStableCanvasModule(ScrollingFrame, v2, { requireContent = not p1 })
	
	return {
		root = Root,
		scroller = ScrollingFrame,
		defaultTarget = function()
			-- upvalues: v3 (ref)
			return v3
		end,
		queryTiles = function()
			-- upvalues: RenderResult (copy), ScrollingFrame (ref)
			local List = {}
			local t = {}
			local Parent = nil
			
			for _, value in RenderResult.queryAllByText(function(Text: string): boolean
				return string.match(Text, "^Synthetic game %d+$") ~= nil or string.match(Text, "^Item %d+$") ~= nil
			end, {}) do
				Parent = value
				while Parent ~= nil and Parent ~= ScrollingFrame do
					if Parent.Selectable ~= true then
						Parent = Parent.Parent
						continue
					elseif not t[Parent] then
						t[Parent] = true
						table.insert(List, Parent)
						break
					else
						break
					end
				end
			end
			return List
		end
	}
end

local function mountSortDetail()
	-- upvalues: DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule (copy), GridShowMoreFocusHarnessModule (copy), oneRowPerReveal (copy), CreateTestDisplayStoreModule (copy), _Vector2 (ref), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), mount (copy)
	local Fixtures = DevPagesModule.MockSortDetailList.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule({
			MockSortDetailList = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: GridShowMoreFocusHarnessModule (upval), oneRowPerReveal (upval), Fixtures (copy)
						return {
							response = GridShowMoreFocusHarnessModule.poolBackedFeed(oneRowPerReveal(Fixtures.load().response))
						}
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
	TestRobloxAppHostModule.navigation.navigate("MockSortDetailList", { sortId = "top-playing-now" })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	
	return (mount(DevPagesModule.MockSortDetailList.load(), {
		name = "MockSortDetailList",
		routeParameters = { sortId = "top-playing-now" }
	}, require(Parent.MockSortDetailList.MockSortDetailListPage).react(), true))
end

local function mountListContent()
	-- upvalues: Callback2 (copy), _Vector2 (ref), mount (copy), DevPagesModule (copy), Parent (copy)
	Callback2({ viewport = _Vector2 })
	
	return (mount(DevPagesModule.MockListPage.load(), { name = "MockListPage" }, require(Parent.MockListPage.MockListPage).react()))
end

local function snapshot(ScrollFrame): string
	-- upvalues: GridShowMoreFocusHarnessModule (copy), GuiService (copy)
	local DrawnShowMoreResult = GridShowMoreFocusHarnessModule.drawnShowMore(ScrollFrame)
	
	return table.concat({
		tostring(ScrollFrame.CanvasPosition),
		tostring(ScrollFrame.AbsoluteCanvasSize),
		GridShowMoreFocusHarnessModule.describe(GuiService.SelectedCoreObject),
		tostring(GridShowMoreFocusHarnessModule.lastShownItem(ScrollFrame)),
		if DrawnShowMoreResult then tostring(DrawnShowMoreResult.AbsolutePosition) else "-"
	}, " ")
end

local function _(ScrollFrame)
	-- upvalues: Callback1 (copy), snapshot (copy), ExpectFunction (copy)
	local v4 = nil
	local v5 = 0
	Callback1(function()
		-- upvalues: snapshot (upval), ScrollFrame (copy), v4 (ref), v5 (ref), ExpectFunction (upval)
		local v6 = snapshot(ScrollFrame)
		
		if v6 == v4 then
			v5 += 1
		else
			v5 = 0
			v4 = v6
		end
		ExpectFunction(v5 >= 1).toBe(true)
	end)
end

local _ = function(ScrollFrame): number
	return (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y))
end

local function scrollTo(ScrollFrame, Value: number)
	-- upvalues: ActFunction (copy), Callback1 (copy), snapshot (copy), ExpectFunction (copy)
	for _ = 1, 3 do
		local ClampedValue = math.clamp(Value, 0, (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)))
		ActFunction(function()
			-- upvalues: ScrollFrame (copy), ClampedValue (copy)
			ScrollFrame.CanvasPosition = Vector2.new(0, ClampedValue)
		end)
		local v4 = nil
		local v5 = 0
		Callback1(function()
			-- upvalues: snapshot (upval), ScrollFrame (copy), v4 (ref), v5 (ref), ExpectFunction (upval)
			local v6 = snapshot(ScrollFrame)
			
			if v6 == v4 then
				v5 += 1
			else
				v5 = 0
				v4 = v6
			end
			ExpectFunction(v5 >= 1).toBe(true)
		end)
		
		if math.abs(ScrollFrame.CanvasPosition.Y - ClampedValue) < 1 then break end
	end
end

local _ = function(Frame, Frame1: Frame): boolean
	local YDelta = Frame1.AbsolutePosition.Y - Frame.AbsolutePosition.Y
	
	return YDelta >= 0 and YDelta <= Frame.AbsoluteWindowSize.Y - Frame1.AbsoluteSize.Y
end

local function selectShowMore(ScrollFrame, p2)
	-- upvalues: Callback1 (copy), snapshot (copy), ExpectFunction (copy), GridShowMoreFocusHarnessModule (copy), ActFunction (copy), GuiService (copy), scrollTo (copy)
	local v6 = nil
	local v7 = 0
	Callback1(function()
		-- upvalues: snapshot (upval), ScrollFrame (copy), v6 (ref), v7 (ref), ExpectFunction (upval)
		local v8 = snapshot(ScrollFrame)
		
		if v8 == v6 then
			v7 += 1
		else
			v7 = 0
			v6 = v8
		end
		ExpectFunction(v7 >= 1).toBe(true)
	end)
	local DrawnShowMoreResult = nil
	
	for _ = 1, p2 do
		DrawnShowMoreResult = GridShowMoreFocusHarnessModule.drawnShowMore(ScrollFrame)
		
		if DrawnShowMoreResult ~= nil then
			local YDelta = DrawnShowMoreResult.AbsolutePosition.Y - ScrollFrame.AbsolutePosition.Y
			local v8: boolean = YDelta >= 0 and YDelta <= ScrollFrame.AbsoluteWindowSize.Y - DrawnShowMoreResult.AbsoluteSize.Y
			
			if v8 then
				ActFunction(function()
					-- upvalues: GuiService (upval), DrawnShowMoreResult (copy)
					GuiService.SelectedCoreObject = DrawnShowMoreResult
				end)
				v8 = nil
				local v9 = 0
				Callback1(function()
					-- upvalues: snapshot (upval), ScrollFrame (copy), v8 (ref), v9 (ref), ExpectFunction (upval)
					local v10 = snapshot(ScrollFrame)
					
					if v10 == v8 then
						v9 += 1
					else
						v9 = 0
						v8 = v10
					end
					ExpectFunction(v9 >= 1).toBe(true)
				end)
				
				if DrawnShowMoreResult.Parent ~= nil then
					local YDelta1 = DrawnShowMoreResult.AbsolutePosition.Y - ScrollFrame.AbsolutePosition.Y
					
					if YDelta1 >= 0 and YDelta1 <= ScrollFrame.AbsoluteWindowSize.Y - DrawnShowMoreResult.AbsoluteSize.Y then
						return DrawnShowMoreResult
					end
					continue
				end
				continue
			end
		end
		if DrawnShowMoreResult == nil then
			if math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y) - 1 <= ScrollFrame.CanvasPosition.Y then
				return nil
			end
			scrollTo(ScrollFrame, ScrollFrame.CanvasPosition.Y + ScrollFrame.AbsoluteWindowSize.Y / 2)
		else
			scrollTo(ScrollFrame, ScrollFrame.CanvasPosition.Y + (DrawnShowMoreResult.AbsolutePosition.Y - ScrollFrame.AbsolutePosition.Y) - ScrollFrame.AbsoluteWindowSize.Y / 2)
		end
	end
	return nil
end

local VirtualInputManager = game:GetService("VirtualInputManager")

local _ = function(KeyCode)
	-- upvalues: VirtualInputManager (copy)
	VirtualInputManager:SendKeyEvent(true, KeyCode, false, game)
	task.wait()
	VirtualInputManager:SendKeyEvent(false, KeyCode, false, game)
	task.wait()
end

local function openPageScope(p3)
	-- upvalues: InstallFunction (copy), GetFocusManagerFunction (copy), List (copy)
	local InstallResult = InstallFunction()
	InstallResult.setPreferredInput("Directional")
	InstallResult.setLastInputMode("Focus")
	table.insert(List, GetFocusManagerFunction().openScope({
		autoFocus = true,
		root = p3.root,
		targets = function()
			-- upvalues: p3 (copy)
			local DefaultTargetResult = p3.defaultTarget()
			
			return if DefaultTargetResult then { DefaultTargetResult, p3.root } else { p3.root }
		end
	}).close)
end

local _ = function(ScrollFrame, Frame: Frame)
	-- upvalues: scrollTo (copy)
	scrollTo(ScrollFrame, ScrollFrame.CanvasPosition.Y - (ScrollFrame.AbsolutePosition.Y + ScrollFrame.AbsoluteWindowSize.Y - (Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y)) + 8)
end

local function pressProblems(MountResult)
	-- upvalues: openPageScope (copy), RunService (copy), GridShowMoreFocusHarnessModule (copy), GuiService (copy), List (copy), selectShowMore (copy), scrollTo (copy), VirtualInputManager (copy), Callback1 (copy), ExpectFunction (copy), WaitForLayoutModule (copy), snapshot (copy)
	openPageScope(MountResult)
	local List1 = {}
	local RenderSteppedConnection = RunService.RenderStepped:Connect(function()
		-- upvalues: List1 (copy), GridShowMoreFocusHarnessModule (upval), GuiService (upval)
		table.insert(List1, GridShowMoreFocusHarnessModule.describe(GuiService.SelectedCoreObject))
	end)
	table.insert(List, function()
		-- upvalues: RenderSteppedConnection (copy)
		RenderSteppedConnection:Disconnect()
	end)
	local Scroller = MountResult.scroller
	local List2 = {}
	local Count = 0
	
	for i = 1, 12 do
		local SelectShowMoreResult = selectShowMore(Scroller, if i == 1 then 100 else 6)
		
		if SelectShowMoreResult == nil then break end
		scrollTo(Scroller, Scroller.CanvasPosition.Y - (Scroller.AbsolutePosition.Y + Scroller.AbsoluteWindowSize.Y - (SelectShowMoreResult.AbsolutePosition.Y + SelectShowMoreResult.AbsoluteSize.Y)) + 8)
		local LastShownItemResult = GridShowMoreFocusHarnessModule.lastShownItem(Scroller)
		local DescribeResult = GridShowMoreFocusHarnessModule.describe(GuiService.SelectedCoreObject)
		table.clear(List1)
		local Return = Enum.KeyCode.Return
		VirtualInputManager:SendKeyEvent(true, Return, false, game)
		task.wait()
		VirtualInputManager:SendKeyEvent(false, Return, false, game)
		task.wait()
		Count += 1
		local TileName: string = `tile {LastShownItemResult}`
		Callback1(function()
			-- upvalues: ExpectFunction (upval), GridShowMoreFocusHarnessModule (upval), Scroller (copy), LastShownItemResult (copy)
			ExpectFunction(GridShowMoreFocusHarnessModule.itemDrawn(Scroller, LastShownItemResult + 1)).toBe(true)
		end)
		WaitForLayoutModule(Scroller)
		local FoundIndex: number? = table.find(List1, TileName)
		local Flag = true
		
		for i1, value in List1 do
			if if FoundIndex == nil or FoundIndex > i1 then value ~= DescribeResult else value ~= TileName then
				Flag = false
			end
		end
		if FoundIndex == nil or not Flag then
			table.insert(List2, `press {i}: expected frames to show the button, then {TileName}; frames [{table.concat(List1, ", ")}]`)
		end
		local v10 = nil
		local v11 = 0
		Callback1(function()
			-- upvalues: snapshot (upval), Scroller (copy), v10 (ref), v11 (ref), ExpectFunction (upval)
			local v12 = snapshot(Scroller)
			
			if v12 == v10 then
				v11 += 1
			else
				v11 = 0
				v10 = v12
			end
			ExpectFunction(v11 >= 1).toBe(true)
		end)
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if GridShowMoreFocusHarnessModule.describe(SelectedCoreObject) == TileName then
			local YDelta = SelectedCoreObject.AbsolutePosition.Y - Scroller.AbsolutePosition.Y
			
			if YDelta < 0 or YDelta > Scroller.AbsoluteWindowSize.Y - SelectedCoreObject.AbsoluteSize.Y then
				table.insert(List2, `press {i}: {TileName} rests outside the window`)
			end
		else
			table.insert(List2, `press {i}: at rest the selection is {GridShowMoreFocusHarnessModule.describe(SelectedCoreObject)}, expected {TileName}`)
		end
		if i == 2 then
			local v12 = nil
			local v13 = 0
			Callback1(function()
				-- upvalues: snapshot (upval), Scroller (copy), v12 (ref), v13 (ref), ExpectFunction (upval)
				local v14 = snapshot(Scroller)
				
				if v14 == v12 then
					v13 += 1
				else
					v13 = 0
					v12 = v14
				end
				ExpectFunction(v13 >= 1).toBe(true)
			end)
			local Y = Scroller.CanvasPosition.Y
			local Y1: number = Scroller.AbsoluteWindowSize.Y
			scrollTo(Scroller, 0)
			scrollTo(Scroller, Y + 3 * Y1)
			scrollTo(Scroller, Y)
		end
	end
	return List2, Count
end

local function drawnTiles(p3)
	-- upvalues: GridShowMoreFocusHarnessModule (copy)
	local List = {}
	
	for _, value in p3.queryTiles() do
		local ItemNumberResult = GridShowMoreFocusHarnessModule.itemNumber(value)
		
		if ItemNumberResult ~= nil and GridShowMoreFocusHarnessModule.itemDrawn(value, ItemNumberResult) then
			table.insert(List, value)
		end
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: GridShowMoreFocusHarnessModule (upval)
		return GridShowMoreFocusHarnessModule.itemNumber(A) < GridShowMoreFocusHarnessModule.itemNumber(B)
	end)
	
	return List
end

local _ = function(ScrollFrame, SelectedCoreObject)
	-- upvalues: ActFunction (copy), GuiService (copy), Callback1 (copy), snapshot (copy), ExpectFunction (copy)
	ActFunction(function()
		-- upvalues: GuiService (upval), SelectedCoreObject (copy)
		GuiService.SelectedCoreObject = SelectedCoreObject
	end)
	local v14 = nil
	local v15 = 0
	Callback1(function()
		-- upvalues: snapshot (upval), ScrollFrame (copy), v14 (ref), v15 (ref), ExpectFunction (upval)
		local v16 = snapshot(ScrollFrame)
		
		if v16 == v14 then
			v15 += 1
		else
			v15 = 0
			v14 = v16
		end
		ExpectFunction(v15 >= 1).toBe(true)
	end)
end

local function keyNavigationProblems(MountResult, ContentBelow)
	-- upvalues: openPageScope (copy), selectShowMore (copy), VirtualInputManager (copy), GuiService (copy), GridShowMoreFocusHarnessModule (copy), scrollTo (copy), drawnTiles (copy), ActFunction (copy), Callback1 (copy), snapshot (copy), ExpectFunction (copy)
	openPageScope(MountResult)
	local Scroller = MountResult.scroller
	local SelectShowMoreResult = selectShowMore(Scroller, 100)
	assert(SelectShowMoreResult, "no show-more button")
	local List = {}
	
	if ContentBelow then
		local Down = Enum.KeyCode.Down
		VirtualInputManager:SendKeyEvent(true, Down, false, game)
		task.wait()
		VirtualInputManager:SendKeyEvent(false, Down, false, game)
		task.wait()
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject == nil or SelectedCoreObject == SelectShowMoreResult or SelectedCoreObject.AbsolutePosition.Y <= SelectShowMoreResult.AbsolutePosition.Y then
			table.insert(List, `Down from show-more: {GridShowMoreFocusHarnessModule.describe(SelectedCoreObject)}`)
		end
	end
	scrollTo(Scroller, Scroller.CanvasPosition.Y - Scroller.AbsoluteWindowSize.Y / 2)
	local Frames = {}
	
	for _, Frame in drawnTiles(MountResult) do
		local YDelta = Frame.AbsolutePosition.Y - Scroller.AbsolutePosition.Y
		
		if YDelta >= 0 and YDelta <= Scroller.AbsoluteWindowSize.Y - Frame.AbsoluteSize.Y and Frame.AbsolutePosition.Y < SelectShowMoreResult.AbsolutePosition.Y then
			table.insert(Frames, Frame)
		end
	end
	assert(#Frames >= 4, `only {#Frames} tiles in the window`)
	local Y = Frames[1].AbsolutePosition.Y
	local Frames1 = {}
	local v14 = nil
	
	for _, frame in Frames do
		if frame.AbsolutePosition.Y == Y then
			table.insert(Frames1, frame)
		elseif v14 == nil and frame.AbsolutePosition.X == Frames1[1].AbsolutePosition.X then
			v14 = frame
		end
	end
	assert(#Frames1 >= 2, "a row of one tile")
	local Frame2 = Frames1[1]
	ActFunction(function()
		-- upvalues: GuiService (upval), Frame2 (copy)
		GuiService.SelectedCoreObject = Frame2
	end)
	local v15 = nil
	local v16 = 0
	Callback1(function()
		-- upvalues: snapshot (upval), Scroller (copy), v15 (ref), v16 (ref), ExpectFunction (upval)
		local v17 = snapshot(Scroller)
		
		if v17 == v15 then
			v16 += 1
		else
			v16 = 0
			v15 = v17
		end
		ExpectFunction(v16 >= 1).toBe(true)
	end)
	
	for i = 2, #Frames1 do
		local Right = Enum.KeyCode.Right
		VirtualInputManager:SendKeyEvent(true, Right, false, game)
		task.wait()
		VirtualInputManager:SendKeyEvent(false, Right, false, game)
		task.wait()
		local DescribeResult = GridShowMoreFocusHarnessModule.describe(Frames1[i])
		local DescribeResult1 = GridShowMoreFocusHarnessModule.describe(GuiService.SelectedCoreObject)
		
		if DescribeResult1 ~= DescribeResult then
			table.insert(List, `Right to {DescribeResult}: {DescribeResult1}`)
			local Frame3 = Frames1[i]
			ActFunction(function()
				-- upvalues: GuiService (upval), Frame3 (copy)
				GuiService.SelectedCoreObject = Frame3
			end)
			local v17 = nil
			local v18 = 0
			Callback1(function()
				-- upvalues: snapshot (upval), Scroller (copy), v17 (ref), v18 (ref), ExpectFunction (upval)
				local v19 = snapshot(Scroller)
				
				if v19 == v17 then
					v18 += 1
				else
					v18 = 0
					v17 = v19
				end
				ExpectFunction(v18 >= 1).toBe(true)
			end)
		end
	end
	if v14 ~= nil then
		local Frame1 = Frames1[1]
		ActFunction(function()
			-- upvalues: GuiService (upval), Frame1 (copy)
			GuiService.SelectedCoreObject = Frame1
		end)
		local v19 = nil
		local v20 = 0
		Callback1(function()
			-- upvalues: snapshot (upval), Scroller (copy), v19 (ref), v20 (ref), ExpectFunction (upval)
			local v21 = snapshot(Scroller)
			
			if v21 == v19 then
				v20 += 1
			else
				v20 = 0
				v19 = v21
			end
			ExpectFunction(v20 >= 1).toBe(true)
		end)
		local Down = Enum.KeyCode.Down
		VirtualInputManager:SendKeyEvent(true, Down, false, game)
		task.wait()
		VirtualInputManager:SendKeyEvent(false, Down, false, game)
		task.wait()
		local DescribeResult = GridShowMoreFocusHarnessModule.describe(GuiService.SelectedCoreObject)
		
		if DescribeResult ~= GridShowMoreFocusHarnessModule.describe(v14) then
			table.insert(List, `Down to {GridShowMoreFocusHarnessModule.describe(v14)}: {DescribeResult}`)
		end
	end
	return List
end

for _, value in {
	{
		name = "sort detail (SDUI grid)",
		mount = mountSortDetail
	},
	{ name = "List Content", mount = mountListContent }
} do
	for _, _vector in Vectors do
		ItFunction(`SHOULD move the selection straight to the previous tile on every Return on show more ({value.name}, {_vector.X}x{_vector.Y})`, function()
			-- upvalues: _Vector2 (ref), _vector (copy), pressProblems (copy), value (copy), Vectors (copy), mountListContent (copy), ExpectFunction (copy)
			_Vector2 = _vector
			local PressProblemsResult, PressProblemsResult2 = pressProblems(value.mount())
			
			if PressProblemsResult2 < (if _vector == Vectors[1] or value.mount == mountListContent then 3 else 1) then
				table.insert(PressProblemsResult, `only {PressProblemsResult2} presses`)
			end
			ExpectFunction(table.concat(PressProblemsResult, "\n")).toBe("")
		end, 90000)
	end
end
for _, value1 in {
	{
		name = "sort detail (SDUI grid)",
		contentBelow = false,
		mount = mountSortDetail
	},
	{
		name = "List Content",
		contentBelow = true,
		mount = mountListContent
	}
} do
	ItFunction(`SHOULD move Right along a tile row and Down past show-more with real keys ({value1.name})`, function()
		-- upvalues: _Vector2 (ref), Vectors (copy), ExpectFunction (copy), keyNavigationProblems (copy), value1 (copy)
		_Vector2 = Vectors[1]
		ExpectFunction(table.concat(keyNavigationProblems(value1.mount(), value1.contentBelow), "\n")).toBe("")
	end, 60000)
end
local _ = function(Frame, Frame1: Frame): boolean
	local YDelta = Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y / 2 - Frame.AbsolutePosition.Y
	
	return YDelta >= 0 and YDelta <= Frame.AbsoluteWindowSize.Y
end

ItFunction("SHOULD scroll a selection moved off screen by Down into the viewport (List Content)", function()
	-- upvalues: _Vector2 (ref), Vectors (copy), mountListContent (copy), openPageScope (copy), selectShowMore (copy), drawnTiles (copy), ActFunction (copy), GuiService (copy), Callback1 (copy), snapshot (copy), ExpectFunction (copy), VirtualInputManager (copy), GridShowMoreFocusHarnessModule (copy)
	_Vector2 = Vectors[1]
	local MountListContentResult = mountListContent()
	openPageScope(MountListContentResult)
	local Scroller = MountListContentResult.scroller
	assert(selectShowMore(Scroller, 100), "no show-more button")
	local DrawnTilesResult = drawnTiles(MountListContentResult)
	assert(#DrawnTilesResult > 0, "no tiles")
	local DrawnTilesResultEntry = DrawnTilesResult[1]
	ActFunction(function()
		-- upvalues: GuiService (upval), DrawnTilesResultEntry (copy)
		GuiService.SelectedCoreObject = DrawnTilesResultEntry
	end)
	local v21 = nil
	local v22 = 0
	Callback1(function()
		-- upvalues: snapshot (upval), Scroller (copy), v21 (ref), v22 (ref), ExpectFunction (upval)
		local v23 = snapshot(Scroller)
		
		if v23 == v21 then
			v22 += 1
		else
			v22 = 0
			v21 = v23
		end
		ExpectFunction(v22 >= 1).toBe(true)
	end)
	local List = {}
	local v23 = false
	
	for i = 1, 8 do
		local Y = Scroller.CanvasPosition.Y
		local Down = Enum.KeyCode.Down
		VirtualInputManager:SendKeyEvent(true, Down, false, game)
		task.wait()
		VirtualInputManager:SendKeyEvent(false, Down, false, game)
		task.wait()
		local v24 = nil
		local v25 = 0
		Callback1(function()
			-- upvalues: snapshot (upval), Scroller (copy), v24 (ref), v25 (ref), ExpectFunction (upval)
			local v26 = snapshot(Scroller)
			
			if v26 == v24 then
				v25 += 1
			else
				v25 = 0
				v24 = v26
			end
			ExpectFunction(v25 >= 1).toBe(true)
		end)
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject == nil then
			table.insert(List, `press {i}: nothing selected`)
			break
		else
			v23 = v23 or Scroller.CanvasPosition.Y ~= Y
			local YDelta = SelectedCoreObject.AbsolutePosition.Y + SelectedCoreObject.AbsoluteSize.Y / 2 - Scroller.AbsolutePosition.Y
			
			if YDelta < 0 or YDelta > Scroller.AbsoluteWindowSize.Y then
				table.insert(List, `press {i}: {GridShowMoreFocusHarnessModule.describe(SelectedCoreObject)} is outside the window`)
			end
		end
	end
	if not v23 then
		table.insert(List, "the List never scrolled")
	end
	ExpectFunction(table.concat(List, "\n")).toBe("")
end, 60000)
ItFunction("SHOULD NOT scroll to a selection the engine has already left WHEN its deferred event arrives late (List Content)", function()
	-- upvalues: _Vector2 (ref), Vectors (copy), mountListContent (copy), openPageScope (copy), selectShowMore (copy), List (copy), drawnTiles (copy), ActFunction (copy), GuiService (copy), Callback1 (copy), snapshot (copy), ExpectFunction (copy), WaitUntilModule (copy)
	_Vector2 = Vectors[1]
	local MountListContentResult = mountListContent()
	openPageScope(MountListContentResult)
	local Scroller = MountListContentResult.scroller
	assert(selectShowMore(Scroller, 100), "no show-more button")
	local Frame = Instance.new("Frame")
	Frame.Selectable = true
	Frame.Size = UDim2.fromOffset(10, 10)
	Frame.Parent = MountListContentResult.root
	table.insert(List, function()
		-- upvalues: Frame (copy)
		Frame:Destroy()
	end)
	local SelectedCoreObject = nil
	local v26 = 50
	
	for _, Frame1 in drawnTiles(MountListContentResult) do
		local Magnitude = math.abs(Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y / 2 - Scroller.AbsolutePosition.Y - Scroller.AbsoluteWindowSize.Y / 2)
		
		if v26 < Magnitude then
			v26 = Magnitude
			SelectedCoreObject = Frame1
		end
	end
	assert(SelectedCoreObject, "no tile off the window centre")
	ActFunction(function()
		-- upvalues: GuiService (upval)
		GuiService.SelectedCoreObject = nil
	end)
	local v27 = nil
	local v28 = 0
	Callback1(function()
		-- upvalues: snapshot (upval), Scroller (copy), v27 (ref), v28 (ref), ExpectFunction (upval)
		local v29 = snapshot(Scroller)
		
		if v29 == v27 then
			v28 += 1
		else
			v28 = 0
			v27 = v29
		end
		ExpectFunction(v28 >= 1).toBe(true)
	end)
	local Y = Scroller.CanvasPosition.Y
	ActFunction(function()
		-- upvalues: GuiService (upval), SelectedCoreObject (ref), Frame (copy)
		GuiService.SelectedCoreObject = SelectedCoreObject
		GuiService.SelectedCoreObject = Frame
	end)
	WaitUntilModule(function(): boolean
		-- upvalues: GuiService (upval), Frame (copy)
		return GuiService.SelectedCoreObject == Frame
	end, "the selection settles on the outside frame")
	local v29 = nil
	local v30 = 0
	Callback1(function()
		-- upvalues: snapshot (upval), Scroller (copy), v29 (ref), v30 (ref), ExpectFunction (upval)
		local v31 = snapshot(Scroller)
		
		if v31 == v29 then
			v30 += 1
		else
			v30 = 0
			v29 = v31
		end
		ExpectFunction(v30 >= 1).toBe(true)
	end)
	ExpectFunction(GuiService.SelectedCoreObject).toBe(Frame)
	ExpectFunction(Scroller.CanvasPosition.Y).toBe(Y)
end, 60000)
ItFunction("SHOULD draw every element of the eager grid's rows at their settled place from their first frame (sort detail)", function()
	-- upvalues: _Vector2 (ref), Vectors (copy), FirstFrameLayoutModule (copy), List (copy), mountSortDetail (copy), Callback1 (copy), ExpectFunction (copy)
	_Vector2 = Vectors[1]
	local WatchNewRowsResult = FirstFrameLayoutModule.watchNewRows(List, function(Object)
		return Object:IsDescendantOf(game:GetService("CoreGui"))
	end)
	mountSortDetail()
	Callback1(function()
		-- upvalues: ExpectFunction (upval), WatchNewRowsResult (copy)
		ExpectFunction(#WatchNewRowsResult > 0).toBe(true)
	end)
	ExpectFunction(table.concat(FirstFrameLayoutModule.firstFrameShifts(WatchNewRowsResult, 1, Callback1, ExpectFunction), "\n")).toBe("")
	ExpectFunction(table.concat(FirstFrameLayoutModule.visibleRowsDetached(WatchNewRowsResult), "\n")).toBe("")
end, 60000)