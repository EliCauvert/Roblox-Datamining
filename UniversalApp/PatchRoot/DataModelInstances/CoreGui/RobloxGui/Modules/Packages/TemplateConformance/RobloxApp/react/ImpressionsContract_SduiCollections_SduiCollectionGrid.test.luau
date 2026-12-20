local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }), function() end
	end
end)
local v1 = 0
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy), v1 (ref)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), v1 (upval)
		return SignalsModule.createSignal(v1), function() end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	return function()
		return function()
			return { bottom = 0, right = 0 }
		end, function() end
	end
end)
local v2 = nil
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), v2 (ref)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return (setmetatable({
		FoundationProvider = function(Tbl)
			-- upvalues: v2 (upval), TypedReactModule (copy), RequireActualResult (copy)
			local Copy = table.clone(Tbl)
			Copy.overlayGui = Copy.overlayGui or v2
			local Copy1 = table.clone(Copy.preferences or {})
			Copy1.reducedMotion = true
			Copy.preferences = Copy1
			
			return TypedReactModule.createElement(RequireActualResult.FoundationProvider, Copy)
		end
	}, { __index = RequireActualResult }))
end)
Jest.mock(Parent.Squads.getSquadsFacade, function()
	-- upvalues: Parent (copy)
	return function()
		-- upvalues: Parent (upval)
		return require(Parent.Dev.SquadsDev.createFakeSquads)()
	end
end)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsWithDisplayModule: (any) -> () = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local FoundationModule = require(Parent.Foundation)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local PagesModule = require(Parent.Pages.Pages)
local ActFunction = ReactTestingLibraryModule.act
local list = {
	{ name = "compact 500x900", size = Vector2.new(500, 900) },
	{ name = "wide 1200x800", size = Vector2.new(1200, 800) }
}
local List = {}
local List1 = {}
local Size = list[2].size
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())

local function createRobloxAppHost(p1)
	-- upvalues: AllOnHostFlagsModuleResult (copy), RecordedFixturesModule (ref), PagesModule (copy), CreateTestDisplayStoreModule (copy), Size (ref), List1 (copy), CreateTestRobloxAppHostModule (copy), List (copy)
	local Copy = table.clone(p1 or {})
	Copy.flags = AllOnHostFlagsModuleResult
	Copy.transport = nil
	Copy.fixtures = Copy.fixtures or RecordedFixturesModule(PagesModule)
	
	function Copy.createDisplayStore()
		-- upvalues: CreateTestDisplayStoreModule (upval), Size (upval), List1 (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({
			viewport = Size,
			guiService = game:GetService("GuiService")
		})
		table.insert(List1, TestDisplayStoreModule)
		
		return TestDisplayStoreModule
	end
	
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule(Copy)
	table.insert(List, TestRobloxAppHostModule2)
	
	return TestRobloxAppHostModule
end

Jest.mock(Parent.RobloxAppHost.createRobloxAppHost, function()
	-- upvalues: createRobloxAppHost (copy)
	return function(p1)
		-- upvalues: createRobloxAppHost (upval)
		return (createRobloxAppHost(p1))
	end
end)

local function launch()
	-- upvalues: createRobloxAppHost (copy), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), TypedReactModule (copy), AppModule (copy)
	local RobloxAppHost = createRobloxAppHost({})
	RuntimeHostModule.setRuntimeHost(RobloxAppHost)
	AwaitFontsPreloadedModule(RobloxAppHost.getDisplayStore(), RobloxAppHost)
	local AppModule1 = CreateAppModule({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = require(Parent.Pages.PagesRoot),
		pageStrings = require(Parent.Pages.PagesStrings)
	})
	
	return {
		app = AppModule1,
		element = TypedReactModule.createElement(AppModule, { app = AppModule1 }),
		destroy = AppModule1.destroy
	}
end

local List2 = {}
local List3 = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List2 (copy), List3 (copy), List (copy), List1 (copy), v1 (ref), RuntimeHostModule (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List2 do
		pcall(value.launched.destroy)
	end
	table.clear(List2)
	
	for _, value1 in List3 do
		value1:Destroy()
	end
	table.clear(List3)
	
	for _, value2 in List do
		value2.stop()
	end
	table.clear(List)
	table.clear(List1)
	v1 = 0
	RuntimeHostModule.setRuntimeHost(nil)
end)
FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function mountAt(Vector, p1)
	-- upvalues: Size (ref), List3 (copy), v2 (ref), launch (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), List1 (copy), ReactTestingLibraryModule (copy), List2 (copy)
	Size = Vector
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List3, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Vector.X, Vector.Y)
	Frame.BackgroundTransparency = 1
	Frame.ClipsDescendants = true
	Frame.Parent = ScreenGui
	local Frame1 = if p1 == nil or p1.overlay == nil then Frame else p1.overlay
	v2 = Frame1
	local LaunchResult = launch()
	local Element = TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame1 }, {
		OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = Frame1 }),
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Vector.X, Vector.Y)
		}, { App = LaunchResult.element })
	})
	local v3 = nil
	v3 = {
		result = nil,
		launched = LaunchResult,
		holder = Frame,
		root = Frame:FindFirstChild("Root"),
		store = List1[#List1],
		headerFitOf = function(p2)
			-- upvalues: LaunchResult (copy)
			local Items = {}
			
			for _, value in LaunchResult.app.chrome.headerFitOf(p2).items(false) do
				table.insert(Items, {
					drawn = true,
					id = value.id,
					widths = { min = value.width, max = value.width }
				})
			end
			return { items = Items }
		end,
		render = function()
			-- upvalues: v3 (ref), ReactTestingLibraryModule (upval), Element (copy), Frame (copy)
			v3.result = ReactTestingLibraryModule.render(Element, { container = Frame })
			v3.root = Frame:FindFirstChild("Root")
		end
	}
	table.insert(List2, v3)
	
	if p1 == nil or not p1.isRenderDeferred then
		v3.render()
	end
	return v3
end

local PageContractModule: (any, any, any) -> () = require(Parent.Dev.ImpressionsDev.View.React.pageContract)
local SwapFixtureIdsModule = require(Parent.Dev.ImpressionsDev.swapFixtureIds)
local ImpressionsConstantsModule = require(Parent.Impressions.ImpressionsConstants)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local List4 = {}
Jest.mock(Parent.Impressions.attachImpressions, function()
	-- upvalues: Jest (copy), Parent (copy), List4 (copy)
	local RequireActualResult = Jest.requireActual(Parent.Impressions.attachImpressions)
	
	return function(p2, p3, Tbl)
		-- upvalues: RequireActualResult (copy), List4 (upval)
		if p3.debugName == "SduiCollections.SduiCollectionGrid" then
			local Copy = table.clone(Tbl)
			
			function Copy.send(...)
				-- upvalues: Tbl (copy), List4 (upval)
				local SendResult = Tbl.send(...)
				
				return function(Tbl1)
					-- upvalues: Tbl (upval), List4 (upval), SendResult (copy)
					local ImpressionsTagResult = Tbl.impressionsTag(false)
					table.insert(List4, {
						surface = if ImpressionsTagResult == nil then "SduiCollections.SduiCollectionGrid" else `SduiCollections.SduiCollectionGrid#{ImpressionsTagResult}`,
						indexes = table.clone(Tbl1)
					})
					SendResult(Tbl1)
				end
			end
			
			return RequireActualResult(p2, p3, Copy)
		else
			return RequireActualResult(p2, p3, Tbl)
		end
	end
end)
AfterEachFunction(function()
	-- upvalues: List4 (copy)
	table.clear(List4)
end)
local config = {
	path = "/charts-api/v1/charts-sort-detail",
	proto = {
		package = "apppageplatform.charts.charts_page",
		response = "GetChartsSortDetailResponse",
		streamed = false
	},
	load = function()
		-- upvalues: Parent (copy)
		return (require(Parent.Dev.ChartsSortDetailDev.ChartsSortDetailDev))
	end
}
local Tbl = {}
local List5 = {}

local function serve(ChartsSortDetailDevModuleEntry)
	-- upvalues: config (copy), PageFixturesModule (copy), Tbl (copy), List5 (copy)
	for i, value in PageFixturesModule({
		ChartsSortDetail = {
			fixtures = {
				path = config.path,
				proto = config.proto,
				load = function()
					-- upvalues: ChartsSortDetailDevModuleEntry (copy)
					return { response = ChartsSortDetailDevModuleEntry }
				end
			}
		}
	}) do
		Tbl[i] = value
		
		for _, value1 in List5 do
			value1[i] = value
		end
	end
end

local Callback = RecordedFixturesModule

RecordedFixturesModule = function(PagesModule)
	-- upvalues: Callback (copy), Tbl (copy), List5 (copy)
	local Copy = table.clone(Callback(PagesModule))
	
	for i, value in Tbl do
		Copy[i] = value
	end
	table.insert(List5, Copy)
	
	return Copy
end

local function settleScan(p2)
	-- upvalues: RuntimeHostModule (copy), ImpressionsConstantsModule (copy), ActFunction (copy)
	local Clock = RuntimeHostModule.getRuntimeHost().clock
	local NewNowResult = Clock.now() + (if p2 then ImpressionsConstantsModule.SCAN_INTERVAL_SEC else 0)
	local Count = 0
	while Count < 40 or Clock.now() < NewNowResult do
		ActFunction(function() end)
		task.wait()
		Count += 1
	end
end

local function pageHandleOf()
	-- upvalues: PageOfModule (copy), GetFunction (copy)
	local function walk(Children)
		-- upvalues: PageOfModule (upval), walk (copy)
		local WalkResult = nil
		local PageOfModuleResult = nil
		for _, child in Children do
			PageOfModuleResult = if child.viewModel == nil then nil else PageOfModule(child.viewModel)
			
			if PageOfModuleResult ~= nil then
				return PageOfModuleResult
			end
			WalkResult = walk(child.children or {})
			
			if WalkResult ~= nil then
				return WalkResult
			end
		end
		return nil
	end
	local WalkResult = nil
	
	for _, value in GetFunction().roots() do
		if value.name == "ChartsSortDetail" then
			WalkResult = walk({ value })
			
			if WalkResult ~= nil then
				return WalkResult
			end
		end
	end
	return nil
end

PageContractModule(JestGlobalsModule, {
	package = "SduiCollections",
	component = "SduiCollectionGrid",
	page = "charts-sort-detail:response",
	dataVersion = "source",
	modes = { "scroll", "list" }
}, function(p3)
	-- upvalues: Parent (copy), Tbl (copy), List5 (copy), serve (copy), mountAt (copy), list (copy), ActFunction (copy), settleScan (copy), List4 (copy), SwapFixtureIdsModule (copy), pageHandleOf (copy)
	local ResponseList: string = if p3 == "list" then "responseList" else "response"
	local ChartsSortDetailDevModuleEntry = require(Parent.Dev.ChartsSortDetailDev.ChartsSortDetailDev)[ResponseList]
	assert(ChartsSortDetailDevModuleEntry ~= nil, `ChartsSortDetail has no fixture {ResponseList} for the {p3} mode`)
	table.clear(Tbl)
	table.clear(List5)
	serve(ChartsSortDetailDevModuleEntry)
	local MountAtResult = mountAt(list[2].size)
	ActFunction(function()
		-- upvalues: MountAtResult (copy)
		MountAtResult.launched.app.shell.commands.navigate("GamesList", { sortId = "sample" })
	end)
	settleScan()
	
	return {
		sent = function()
			-- upvalues: List4 (upval)
			return List4
		end,
		swapData = function()
			-- upvalues: ChartsSortDetailDevModuleEntry (ref), SwapFixtureIdsModule (upval), serve (upval), pageHandleOf (upval), ActFunction (upval), settleScan (upval)
			ChartsSortDetailDevModuleEntry = SwapFixtureIdsModule(ChartsSortDetailDevModuleEntry)
			serve(ChartsSortDetailDevModuleEntry)
			local PageHandleOfResult = pageHandleOf()
			assert(PageHandleOfResult ~= nil, "ChartsSortDetail has no mounted page entry")
			ActFunction(function()
				-- upvalues: PageHandleOfResult (copy)
				PageHandleOfResult.pullToRefresh.dispatch("refresh")
			end)
			settleScan(true)
		end
	}
end)