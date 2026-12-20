local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local OnLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).onLayoutFrames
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
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local GuiService = game:GetService("GuiService")
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local FirstFrameLayoutModule = require(script.Parent.firstFrameLayout)
local Callback1 = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
local InstallFunction = v1.install
local _Vector2 = Vector2.new(800, 600)
local _Vector2_1 = Vector2.new(500, 600)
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

local function tileTitles(ResponseList)
	local t = {}
	local Data = game:GetService("HttpService"):JSONDecode(ResponseList)
	
	local function collect(PageEntries)
		-- upvalues: Data (copy), t (copy), collect (copy)
		if type(PageEntries) ~= "table" then return end
		if type(PageEntries.universe_items) == "table" then
			for _, universeItem in PageEntries.universe_items do
				local UniverseEntry = Data.hydration_data.universe[universeItem.universe_id]
				
				if UniverseEntry ~= nil then
					t[UniverseEntry.name] = true
				end
			end
		end
		for _, pageEntry in PageEntries do
			collect(pageEntry)
		end
	end
	
	collect(Data.page_entries)
	
	return t
end

local function responseOf(ResponseList, p1)
	if p1 then
		local HttpService = game:GetService("HttpService")
		
		local function strip(PageEntries)
			-- upvalues: strip (copy)
			if type(PageEntries) ~= "table" then return end
			if type(PageEntries.universe_items) == "table" then
				PageEntries.universe_items = {}
			end
			for _, pageEntry in PageEntries do
				strip(pageEntry)
			end
		end
		
		local Data = HttpService:JSONDecode(ResponseList)
		strip(Data.page_entries)
		
		return HttpService:JSONEncode(Data)
	else
		return ResponseList
	end
end

local function mountCharts(p2, Vector, Callback1)
	-- upvalues: _Vector2 (copy), PageFixturesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), responseOf (copy), CreateTestDisplayStoreModule (copy), SetRuntimeHostFunction (copy), AwaitFontsPreloadedModule (copy), InstallFunction (copy), Parent (copy), SignalsModule (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local Vector1 = Vector or _Vector2
	local Fixtures = PageFixturesModule.Charts.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: responseOf (upval), Fixtures (copy), p2 (copy)
						return { response = responseOf(Fixtures.load().responseList, p2) }
					end
				}
			}
		})
	})
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector1 })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	AwaitFontsPreloadedModule(TestDisplayStoreModule, TestRobloxAppHostModule)
	local InstallResult = InstallFunction()
	InstallResult.setPreferredInput("Directional")
	InstallResult.setLastInputMode("Focus")
	TestRobloxAppHostModule.navigation.navigate("Charts", {})
	require(Parent.AppSdui.View.React.registerAppSdui)()
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local v2 = nil
	InstallAppSduiModule()
	
	return function(Enabled)
		-- upvalues: Signal (copy), v2 (ref)
		return if Enabled == false then v2 else Signal(Enabled)
	end, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Window = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Vector1.X, Vector1.Y)
		}, {
			Page = Callback(PageFixturesModule.Charts.load(), {
				name = "Charts",
				defaultFocusRef = function(p3)
					-- upvalues: v2 (ref), Signal2 (copy), Callback1 (copy)
					local v3: boolean = v2 == nil and p3 ~= nil
					v2 = p3
					Signal2(p3)
					
					if v3 and Callback1 then
						Callback1(p3)
					end
				end
			}).element(require(Parent.Charts.ChartsPage).react(), {})
		})
	})))
end

local function openShellScopeOf(Callback, p2)
	-- upvalues: SignalsModule (copy), GetFocusManagerFunction (copy), List (copy)
	local Window = p2.container:FindFirstChild("Window")
	table.insert(List, GetFocusManagerFunction().openScope({
		autoFocus = true,
		root = p2.container:FindFirstAncestorOfClass("ScreenGui") or p2.container,
		targets = SignalsModule.createComputed(function(p3)
			-- upvalues: Callback (copy), Window (copy)
			local List = {}
			local CallbackResult = Callback(p3)
			
			if CallbackResult ~= nil then
				table.insert(List, CallbackResult)
			end
			table.insert(List, Window)
			
			return List
		end)
	}).close)
end

local function _(p2, p3)
	-- upvalues: openShellScopeOf (copy)
	openShellScopeOf(function()
		-- upvalues: p2 (copy)
		return p2
	end, p3)
end

ItFunction("selects the first tile, not the first Selectable in the tree", function()
	-- upvalues: mountCharts (copy), Callback1 (copy), ExpectFunction (copy), openShellScopeOf (copy), GuiService (copy), tileTitles (copy), PageFixturesModule (copy)
	local MountChartsResult, MountChartsResult2 = mountCharts(false)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), MountChartsResult (copy)
		ExpectFunction(MountChartsResult(false)).never.toBeNil()
	end)
	local MountChartsResultResult = MountChartsResult(false)
	openShellScopeOf(function()
		-- upvalues: MountChartsResultResult (copy)
		return MountChartsResultResult
	end, MountChartsResult2)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), GuiService (upval)
		ExpectFunction(GuiService.SelectedCoreObject).never.toBeNil()
	end)
	local SelectedCoreObject = GuiService.SelectedCoreObject
	ExpectFunction(SelectedCoreObject).toBe(MountChartsResultResult)
	local Flag = false
	
	for i in tileTitles(PageFixturesModule.Charts.fixtures.load().responseList) do
		for _, value in MountChartsResult2.queryAllByText(i, {}) do
			if value:IsDescendantOf(SelectedCoreObject) then
				Flag = true
			end
		end
	end
	ExpectFunction(Flag).toBe(true)
end, 30000)
ItFunction("falls back to the engine's pick on the page frame when no component declares a target", function()
	-- upvalues: mountCharts (copy), Callback1 (copy), ExpectFunction (copy), openShellScopeOf (copy), GuiService (copy)
	local MountChartsResult, MountChartsResult2 = mountCharts(true)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), MountChartsResult2 (copy)
		ExpectFunction(MountChartsResult2.container:FindFirstChild("Window")).never.toBeNil()
	end)
	ExpectFunction(MountChartsResult(false)).toBeNil()
	local Window = MountChartsResult2.container:FindFirstChild("Window")
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.fromOffset(100, 50)
	Button.Selectable = true
	Button.Parent = Window
	local v2 = nil
	openShellScopeOf(function()
		-- upvalues: v2 (copy)
		return v2
	end, MountChartsResult2)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), GuiService (upval)
		ExpectFunction(GuiService.SelectedCoreObject).never.toBeNil()
	end)
	ExpectFunction(GuiService.SelectedCoreObject:IsDescendantOf(Window)).toBe(true)
end, 30000)
ItFunction("keeps the first carousel at X 0 with its first tile selected", function()
	-- upvalues: mountCharts (copy), _Vector2_1 (copy), openShellScopeOf (copy), Callback1 (copy), ExpectFunction (copy), GuiService (copy)
	local MountChartsResult, MountChartsResult2 = mountCharts(false, _Vector2_1)
	openShellScopeOf(MountChartsResult, MountChartsResult2)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), MountChartsResult (copy)
		ExpectFunction(MountChartsResult(false)).never.toBeNil()
	end)
	local X = nil
	local Count = 0
	Callback1(function()
		-- upvalues: MountChartsResult (copy), ExpectFunction (upval), GuiService (upval), X (ref), Count (ref)
		local MountChartsResultResult = MountChartsResult(false)
		ExpectFunction(MountChartsResultResult).never.toBeNil()
		ExpectFunction(GuiService.SelectedCoreObject).toBe(MountChartsResultResult)
		local ScrollingFrame = MountChartsResultResult:FindFirstAncestorWhichIsA("ScrollingFrame")
		
		if ScrollingFrame.CanvasPosition.X == X then
			Count += 1
		else
			Count = 0
			X = ScrollingFrame.CanvasPosition.X
		end
		ExpectFunction(Count >= 5).toBe(true)
	end)
	local ScrollingFrame = MountChartsResult(false):FindFirstAncestorWhichIsA("ScrollingFrame")
	ExpectFunction(ScrollingFrame.ScrollingEnabled).toBe(true)
	ExpectFunction(ScrollingFrame.CanvasPosition.X).toBe(0)
end, 30000)

local _ = function(p2)
	-- upvalues: OnLayoutFramesFunction (copy), List (copy)
	return function(SelectedCoreObject)
		-- upvalues: OnLayoutFramesFunction (upval), p2 (copy), List (upval)
		local Flag = true
		
		local function v67() end
		
		local function _(): boolean
			-- upvalues: Flag (ref), v67 (ref)
			if Flag then
				Flag = false
				v67()
				
				return true
			else
				return false
			end
		end
		
		v67 = OnLayoutFramesFunction(function()
			-- upvalues: Flag (ref), v67 (ref), p2 (upval), SelectedCoreObject (copy)
			local Flag1 = nil
			if Flag then
				Flag = false
				v67()
				Flag1 = true
			else
				Flag1 = false
			end
			if Flag1 then
				p2(SelectedCoreObject:FindFirstAncestorWhichIsA("ScrollingFrame"), SelectedCoreObject)
			end
		end)
		table.insert(List, function()
			-- upvalues: Flag (ref), v67 (ref)
			if Flag then
				Flag = false
				v67()
				
				return
			end
		end)
	end
end

for _, value in { _Vector2, _Vector2_1 } do
	ItFunction(`draws the first carousel at its settled window width from its first frame ({value.X} wide)`, function()
		-- upvalues: mountCharts (copy), value (copy), OnLayoutFramesFunction (copy), List (copy), Callback1 (copy), ExpectFunction (copy)
		local X = nil
		
		local function v71(p2)
			-- upvalues: X (ref)
			X = p2.AbsoluteWindowSize.X
		end
		
		local MountChartsResult = mountCharts(false, value, function(SelectedCoreObject)
			-- upvalues: OnLayoutFramesFunction (upval), v71 (copy), List (upval)
			local Flag = true
			
			local function v67() end
			
			local function _(): boolean
				-- upvalues: Flag (ref), v67 (ref)
				if Flag then
					Flag = false
					v67()
					
					return true
				else
					return false
				end
			end
			
			v67 = OnLayoutFramesFunction(function()
				-- upvalues: Flag (ref), v67 (ref), v71 (upval), SelectedCoreObject (copy)
				local Flag1 = nil
				if Flag then
					Flag = false
					v67()
					Flag1 = true
				else
					Flag1 = false
				end
				if Flag1 then
					v71(SelectedCoreObject:FindFirstAncestorWhichIsA("ScrollingFrame"), SelectedCoreObject)
				end
			end)
			table.insert(List, function()
				-- upvalues: Flag (ref), v67 (ref)
				if Flag then
					Flag = false
					v67()
					
					return
				end
			end)
		end)
		local X1 = nil
		local Count = 0
		Callback1(function()
			-- upvalues: ExpectFunction (upval), X (ref), MountChartsResult (copy), X1 (ref), Count (ref)
			ExpectFunction(X).never.toBeNil()
			local ScrollingFrame = MountChartsResult(false):FindFirstAncestorWhichIsA("ScrollingFrame")
			
			if ScrollingFrame.AbsoluteWindowSize.X == X1 then
				Count += 1
			else
				Count = 0
				X1 = ScrollingFrame.AbsoluteWindowSize.X
			end
			ExpectFunction(Count >= 5).toBe(true)
		end)
		ExpectFunction(X).toBe(X1)
	end, 30000)
end
ItFunction("keeps the first carousel at X 0 when its first tile is selected on the carousel's first frame", function()
	-- upvalues: mountCharts (copy), _Vector2_1 (copy), GuiService (copy), OnLayoutFramesFunction (copy), List (copy), Callback1 (copy), ExpectFunction (copy)
	local X = nil
	
	local function v77(ScrollFrame, SelectedCoreObject)
		-- upvalues: GuiService (upval), X (ref)
		GuiService.SelectedCoreObject = SelectedCoreObject
		X = ScrollFrame.CanvasPosition.X
	end
	
	local MountChartsResult = mountCharts(false, _Vector2_1, function(SelectedCoreObject)
		-- upvalues: OnLayoutFramesFunction (upval), v77 (copy), List (upval)
		local Flag = true
		
		local function v67() end
		
		local function _(): boolean
			-- upvalues: Flag (ref), v67 (ref)
			if Flag then
				Flag = false
				v67()
				
				return true
			else
				return false
			end
		end
		
		v67 = OnLayoutFramesFunction(function()
			-- upvalues: Flag (ref), v67 (ref), v77 (upval), SelectedCoreObject (copy)
			local Flag1 = nil
			if Flag then
				Flag = false
				v67()
				Flag1 = true
			else
				Flag1 = false
			end
			if Flag1 then
				v77(SelectedCoreObject:FindFirstAncestorWhichIsA("ScrollingFrame"), SelectedCoreObject)
			end
		end)
		table.insert(List, function()
			-- upvalues: Flag (ref), v67 (ref)
			if Flag then
				Flag = false
				v67()
				
				return
			end
		end)
	end)
	local X1 = nil
	local Count = 0
	Callback1(function()
		-- upvalues: ExpectFunction (upval), X (ref), MountChartsResult (copy), X1 (ref), Count (ref)
		ExpectFunction(X).never.toBeNil()
		local ScrollingFrame = MountChartsResult(false):FindFirstAncestorWhichIsA("ScrollingFrame")
		
		if ScrollingFrame.CanvasPosition.X == X1 then
			Count += 1
		else
			Count = 0
			X1 = ScrollingFrame.CanvasPosition.X
		end
		ExpectFunction(Count >= 5).toBe(true)
	end)
	local ScrollingFrame = MountChartsResult(false):FindFirstAncestorWhichIsA("ScrollingFrame")
	ExpectFunction(ScrollingFrame.ScrollingEnabled).toBe(true)
	ExpectFunction(X).toBe(0)
	ExpectFunction(ScrollingFrame.CanvasPosition.X).toBe(0)
end, 30000)

local _ = function()
	-- upvalues: FirstFrameLayoutModule (copy), List (copy)
	return FirstFrameLayoutModule.watchNewRows(List, function(Object)
		return Object:IsDescendantOf(game:GetService("CoreGui"))
	end)
end

local _ = function(p2, p3)
	-- upvalues: FirstFrameLayoutModule (copy), Callback1 (copy), ExpectFunction (copy)
	return FirstFrameLayoutModule.firstFrameShifts(p2, p3, Callback1, ExpectFunction)
end

local config = { [_Vector2.X] = 4, [_Vector2_1.X] = 4 }

for _, value1 in { _Vector2, _Vector2_1 } do
	ItFunction(`draws every element of the rows mounted with the page at their settled place from their first frame ({value1.X} wide)`, function()
		-- upvalues: mountCharts (copy), value1 (copy), FirstFrameLayoutModule (copy), List (copy), Callback1 (copy), ExpectFunction (copy), config (copy)
		local MountChartsResult = mountCharts(false, value1, function() end)
		local WatchNewRowsResult = FirstFrameLayoutModule.watchNewRows(List, function(Object)
			return Object:IsDescendantOf(game:GetService("CoreGui"))
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountChartsResult (copy), WatchNewRowsResult (copy)
			ExpectFunction(MountChartsResult(false)).never.toBeNil()
			ExpectFunction(#WatchNewRowsResult > 0).toBe(true)
		end)
		local Count = -1
		local v2 = 0
		Callback1(function()
			-- upvalues: v2 (ref), WatchNewRowsResult (copy), Count (ref), ExpectFunction (upval)
			v2 = if #WatchNewRowsResult == Count then v2 + 1 else 0
			Count = #WatchNewRowsResult
			ExpectFunction(v2 >= 5).toBe(true)
		end)
		local Total = 0
		
		for _, value in WatchNewRowsResult do
			Total += if value.inView then 1 else 0
		end
		ExpectFunction(Total).toEqual(config[value1.X])
		ExpectFunction(table.concat(FirstFrameLayoutModule.firstFrameShifts(WatchNewRowsResult, 1, Callback1, ExpectFunction), "\n")).toBe("")
		ExpectFunction(table.concat(FirstFrameLayoutModule.visibleRowsDetached(WatchNewRowsResult), "\n")).toBe("")
	end, 60000)
end