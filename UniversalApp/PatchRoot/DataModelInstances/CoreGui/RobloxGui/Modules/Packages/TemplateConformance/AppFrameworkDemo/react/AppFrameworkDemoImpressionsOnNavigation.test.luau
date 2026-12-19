local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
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
local AppFrameworkDemoCasesModule = require(script.Parent.Parent.AppFrameworkDemoCases)
local DevPagesModule = require(Parent.DevPages.DevPages)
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
	-- upvalues: AllOnHostFlagsModuleResult (copy), RecordedFixturesModule (copy), DevPagesModule (copy), CreateTestDisplayStoreModule (copy), Size (ref), List1 (copy), CreateTestRobloxAppHostModule (copy), List (copy)
	local Copy = table.clone(p1 or {})
	Copy.flags = AllOnHostFlagsModuleResult
	Copy.transport = nil
	Copy.fixtures = Copy.fixtures or RecordedFixturesModule(DevPagesModule)
	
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
	-- upvalues: createRobloxAppHost (ref)
	return function(p1)
		-- upvalues: createRobloxAppHost (upval)
		return createRobloxAppHost(p1)
	end
end)

local function launch()
	-- upvalues: createRobloxAppHost (ref), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), TypedReactModule (copy), AppModule (copy)
	local RobloxAppHost = createRobloxAppHost({})
	RuntimeHostModule.setRuntimeHost(RobloxAppHost)
	AwaitFontsPreloadedModule(RobloxAppHost.getDisplayStore(), RobloxAppHost)
	local AppModule1 = CreateAppModule({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = require(Parent.DevPages.DevPagesRoot),
		pageStrings = require(Parent.DevPages.DevPagesStrings)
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

local function mountAt(Size1, p1)
	-- upvalues: Size (ref), List3 (copy), v2 (ref), launch (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), List1 (copy), ReactTestingLibraryModule (copy), List2 (copy)
	Size = Size1
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List3, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Size1.X, Size1.Y)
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
			Size = UDim2.fromOffset(Size1.X, Size1.Y)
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

local function open(App, p2)
	-- upvalues: RuntimeHostModule (copy)
	if p2.open == "dialog" then
		RuntimeHostModule.getRuntimeHost().showDialog({ route = p2.route, routeParameters = p2.routeParameters })
		
		return
	else
		App.shell.commands.navigate(p2.route, p2.routeParameters)
	end
end

local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local ImpressionsConstantsModule = require(Parent.Impressions.ImpressionsConstants)
local t = {}

for _, value in require(Parent.SduiBuilder.SduiImpressionEventType) do
	t[value] = true
end
for _, value1 in {
	"filterImpressions",
	"gameImpressions",
	"itemImpressions",
	"sduiFeedImpressions"
} do
	t[value1] = true
end
local SCANINTERVALSEC = ImpressionsConstantsModule.SCAN_INTERVAL_SEC
local config = {
	CheckboxFeedbackFormModal = false,
	DebugSettings = false,
	DemoList = false,
	ExperienceDetail = false,
	FlyoutSidePanel = false,
	GameDetailsSquad = false,
	GameFilterMenuPeekView = false,
	GameSortMenuPeek = false,
	Games = true,
	GamesList = true,
	Home = false,
	Landing = false,
	MockAffixedConditional = false,
	MockAffixedPersistent = false,
	MockAsyncFocus = false,
	MockAsyncFocusDialog = false,
	MockBottomSheet = false,
	MockBundledSduiPage = false,
	MockCallOverlay = false,
	MockCallOverlayCall = false,
	MockCenterSheet = false,
	MockContextualScreen = false,
	MockDialog = false,
	MockDrawer = false,
	MockGameInvite = false,
	MockGameTile = true,
	MockGlobalPage = false,
	MockLeaderboardSeeAll = true,
	MockListPage = false,
	MockNavigationDrawer = false,
	MockNoFocusTarget = false,
	MockNoFocusTargetBare = false,
	MockNonDismissibleDialog = false,
	MockNotification = false,
	MockPageDetail = false,
	MockPageDiscovery = false,
	MockPersistentPanel = false,
	MockProgressivePromotion = false,
	MockPromotedScreen = false,
	MockQueuedTransitions = false,
	MockRegionNavigation = false,
	MockRootDetail = false,
	MockRootDiscovery = false,
	MockSduiPage = false,
	MockSduiSheet = false,
	MockSnackbar = false,
	MockSortDetailList = true,
	MockSubtabs = false,
	MockTemplateApiPage = true,
	MockViewSwitching = false,
	MockViewSwitchingPeer = false,
	PlacesList = false,
	PlayButtonUpsellDialog = false,
	PortPlaceholder = false,
	ProfilePlatform = false,
	SduiDialogRoute = false,
	SduiTemplatePreview = false,
	SearchGamesPage = false,
	SearchLandingPage = false,
	SearchPage = false,
	SearchPeoplePage = false,
	SearchResultsContainer = false,
	Startup = false,
	TextFeedbackFormModal = false
}
local v4 = nil
local v5 = nil

for _, cas in AppFrameworkDemoCasesModule.cases do
	if cas.open == "push" then
		if v4 == nil then
			v4 = cas
		end
		if v5 == nil and config[cas.route] == true then
			v5 = cas
		end
	end
end
local config1 = {
	interactionUuid = true,
	itemsPerRow = true,
	totalNumberOfItems = true
}
local Callback1 = nil

local function columnOf(Text: string)
	-- upvalues: Callback1 (ref)
	if type(Text) == "string" and string.find(Text, ",", 1, true) ~= nil then
		return string.split(Text, ",")
	end
	if type(Text) ~= "table" or #Text <= 0 then
		return nil
	end
	local List = {}
	
	for _, value in Text do
		table.insert(List, Callback1(value))
	end
	return List
end

Callback1 = function(List): string
	-- upvalues: config1 (copy), Callback1 (ref)
	if type(List) ~= "table" then
		return (tostring(List))
	end
	local List1 = {}
	
	for i, value in List do
		if config1[tostring(i)] == nil then
			table.insert(List1, if #List > 0 then Callback1(value) else `{i}={Callback1(value)}`)
		end
	end
	table.sort(List1)
	
	return `\{{table.concat(List1, ";")}}`
end

local function _(p2, p3): string
	return if p2 == "" then tostring(p3) else `{p2}.{p3}`
end

local function collectHolders(List1, Path, List)
	-- upvalues: config1 (copy), columnOf (copy), collectHolders (copy)
	local Count = 0
	
	for i, value in List1 do
		if config1[tostring(i)] == nil then
			if columnOf(value) ~= nil then
				Count += 1
			elseif type(value) == "table" and #value == 0 then
				collectHolders(value, if Path == "" then tostring(i) else `{Path}.{i}`, List)
			end
		end
	end
	if Count >= 2 then
		table.insert(List, { path = Path, count = Count })
	end
end

local function flatten(List1, p2, Path, Count, List, p3)
	-- upvalues: config1 (copy), columnOf (copy), flatten (copy), Callback1 (ref)
	for i, value in List1 do
		if config1[tostring(i)] == nil then
			local Text: string = if p2 == "" then tostring(i) else `{p2}.{i}`
			local ColumnOfResult = columnOf(value)
			
			if p2 == Path and ColumnOfResult ~= nil and #ColumnOfResult == Count then
				p3[Text] = ColumnOfResult
			elseif type(value) == "table" and #value == 0 then
				flatten(value, Text, Path, Count, List, p3)
			else
				table.insert(List, `{Text}={Callback1(value)}`)
			end
		end
	end
end

local function eventKeys(EventName, p4)
	-- upvalues: Callback1 (ref), collectHolders (copy), config1 (copy), columnOf (copy), flatten (copy)
	if type(p4) ~= "table" or #p4 > 0 then
		return { `{EventName} [{Callback1(p4)}]` }
	end
	local List = {}
	collectHolders(p4, "", List)
	table.sort(List, function(A, B): boolean
		return if A.count == B.count then A.path < B.path else B.count < A.count
	end)
	local Entry = List[1]
	local Largest = 1
	
	if Entry ~= nil then
		local v6 = p4
		local T = if Entry.path == "" then {} else string.split(Entry.path, ".")
		for _, value in T do
			v6 = v6[value]
		end
		for i1, value1 in v6 do
			local ColumnOfResult = if config1[tostring(i1)] == nil then columnOf(value1) else nil
			
			if ColumnOfResult ~= nil then
				Largest = math.max(Largest, #ColumnOfResult)
			end
		end
	end
	local Tbl = {}
	local t = {}
	flatten(p4, "", if Entry == nil then nil else Entry.path, Largest, Tbl, t)
	local List1 = {}
	
	for i = 1, Largest do
		local Copy = table.clone(Tbl)
		
		for i2, value2 in t do
			table.insert(Copy, `{i2}={value2[i]}`)
		end
		table.sort(Copy)
		table.insert(List1, `{EventName} [{table.concat(Copy, ",")}]`)
	end
	return List1
end

local List4 = {}
local Callback = createRobloxAppHost

createRobloxAppHost = function(p5)
	-- upvalues: RecordedFixturesModule (copy), DevPagesModule (copy), Callback (copy), List4 (copy), eventKeys (copy)
	local Copy = table.clone(p5 or {})
	Copy.fixtures = Copy.fixtures or RecordedFixturesModule(DevPagesModule)
	local CallbackResult = Callback(Copy)
	local LogEventFunction = CallbackResult.analytics.logEvent
	
	function CallbackResult.analytics.logEvent(p6, p7)
		-- upvalues: List4 (upval), eventKeys (upval), LogEventFunction (copy)
		table.insert(List4, {
			name = p6.eventName,
			keys = eventKeys(p6.eventName, p7)
		})
		
		return LogEventFunction(p6, p7)
	end
	
	return CallbackResult
end

AfterEachFunction(function()
	-- upvalues: List4 (copy)
	table.clear(List4)
end)

local _ = function()
	-- upvalues: List (copy)
	return List[#List]
end

local _ = function()
	-- upvalues: StepFramesModule (copy), ActFunction (copy)
	StepFramesModule(40, "the page's measure and impression sends", {
		step = function()
			-- upvalues: ActFunction (upval)
			ActFunction(function() end)
			task.wait()
		end
	})
end

local _ = function()
	-- upvalues: StepFramesModule (copy), ActFunction (copy), List (copy), SCANINTERVALSEC (copy)
	StepFramesModule(40, "the page's measure and impression sends", {
		step = function()
			-- upvalues: ActFunction (upval)
			ActFunction(function() end)
			task.wait()
		end
	})
	ActFunction(function()
		-- upvalues: List (upval), SCANINTERVALSEC (upval)
		List[#List].advance(SCANINTERVALSEC)
	end)
	StepFramesModule(40, "the page's measure and impression sends", {
		step = function()
			-- upvalues: ActFunction (upval)
			ActFunction(function() end)
			task.wait()
		end
	})
end

local function impressionsSeen()
	-- upvalues: List4 (copy), t (copy)
	local t1 = {}
	
	for _, value in List4 do
		if t[value.name] then
			for _, key in value.keys do
				t1[key] = true
			end
		end
	end
	return t1
end

local function sentAgain(p5, p6)
	-- upvalues: List4 (copy), t (copy)
	local List = {}
	
	for i = p6, #List4 do
		local Entry = List4[i]
		
		if t[Entry.name] then
			for _, key in Entry.keys do
				if p5[key] then
					table.insert(List, key)
				end
			end
		end
	end
	return List
end

local _ = function(List): number
	local Count = 0
	
	for _ in List do
		Count += 1
	end
	return Count
end

local _ = function(p7, p8, p9)
	-- upvalues: ItFunction (copy), v4 (ref), mountAt (copy), list (copy), ActFunction (copy), StepFramesModule (copy), List (copy), SCANINTERVALSEC (copy), config (copy), ExpectFunction (copy), impressionsSeen (copy), open (copy), List4 (copy), sentAgain (copy)
	ItFunction(`{p7} sends no impression again when covered and uncovered`, function()
		-- upvalues: v4 (upval), mountAt (upval), list (upval), p9 (copy), ActFunction (upval), StepFramesModule (upval), List (upval), SCANINTERVALSEC (upval), config (upval), p8 (copy), ExpectFunction (upval), impressionsSeen (upval), open (upval), List4 (upval), sentAgain (upval)
		local v7 = v4
		
		if v7 == nil then
			error("no cover route for AppFrameworkDemo: ImpressionsOnNavigation needs one (a pushed route in its Cases)")
		end
		local App = mountAt(list[2].size).launched.app
		
		if p9 ~= nil then
			ActFunction(function()
				-- upvalues: p9 (copy), App (copy)
				p9(App)
			end)
		end
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ActFunction(function()
			-- upvalues: List (upval), SCANINTERVALSEC (upval)
			List[#List].advance(SCANINTERVALSEC)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		local v8 = config[p8]
		
		if v8 == nil then
			error(`no expectation generated for route {p8}`)
		end
		if v8 then
			local Count = 0
			
			for _ in impressionsSeen() do
				Count += 1
			end
			ExpectFunction(Count).toBeGreaterThan(0)
		else
			local Count1 = 0
			
			for _ in impressionsSeen() do
				Count1 += 1
			end
			ExpectFunction(Count1).toBe(0)
		end
		ActFunction(function()
			-- upvalues: open (upval), App (copy), v7 (copy)
			open(App, v7)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ActFunction(function()
			-- upvalues: List (upval), SCANINTERVALSEC (upval)
			List[#List].advance(SCANINTERVALSEC)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		local v9 = impressionsSeen()
		local v10 = #List4 + 1
		ActFunction(function()
			-- upvalues: App (copy)
			App.shell.commands.goBack()
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ActFunction(function()
			-- upvalues: List (upval), SCANINTERVALSEC (upval)
			List[#List].advance(SCANINTERVALSEC)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ExpectFunction((sentAgain(v9, v10))).toEqual({})
	end)
end

DescribeFunction("AppFrameworkDemo impressions on navigation", function()
	-- upvalues: ItFunction (copy), v4 (ref), mountAt (copy), list (copy), ActFunction (copy), StepFramesModule (copy), List (copy), SCANINTERVALSEC (copy), config (copy), ExpectFunction (copy), impressionsSeen (copy), open (copy), List4 (copy), sentAgain (copy), AppFrameworkDemoCasesModule (copy), v5 (ref)
	local v11 = nil
	local v12 = "DemoList"
	ItFunction("the initial state sends no impression again when covered and uncovered", function()
		-- upvalues: v4 (upval), mountAt (upval), list (upval), v11 (copy), ActFunction (upval), StepFramesModule (upval), List (upval), SCANINTERVALSEC (upval), config (upval), v12 (copy), ExpectFunction (upval), impressionsSeen (upval), open (upval), List4 (upval), sentAgain (upval)
		local v13 = v4
		
		if v13 == nil then
			error("no cover route for AppFrameworkDemo: ImpressionsOnNavigation needs one (a pushed route in its Cases)")
		end
		local App = mountAt(list[2].size).launched.app
		
		if v11 ~= nil then
			ActFunction(function()
				-- upvalues: v11 (copy), App (copy)
				v11(App)
			end)
		end
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ActFunction(function()
			-- upvalues: List (upval), SCANINTERVALSEC (upval)
			List[#List].advance(SCANINTERVALSEC)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		local v14 = config[v12]
		
		if v14 == nil then
			error(`no expectation generated for route {v12}`)
		end
		if v14 then
			local Count = 0
			
			for _ in impressionsSeen() do
				Count += 1
			end
			ExpectFunction(Count).toBeGreaterThan(0)
		else
			local Count1 = 0
			
			for _ in impressionsSeen() do
				Count1 += 1
			end
			ExpectFunction(Count1).toBe(0)
		end
		ActFunction(function()
			-- upvalues: open (upval), App (copy), v13 (copy)
			open(App, v13)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ActFunction(function()
			-- upvalues: List (upval), SCANINTERVALSEC (upval)
			List[#List].advance(SCANINTERVALSEC)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		local v15 = impressionsSeen()
		local v16 = #List4 + 1
		ActFunction(function()
			-- upvalues: App (copy)
			App.shell.commands.goBack()
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ActFunction(function()
			-- upvalues: List (upval), SCANINTERVALSEC (upval)
			List[#List].advance(SCANINTERVALSEC)
		end)
		StepFramesModule(40, "the page's measure and impression sends", {
			step = function()
				-- upvalues: ActFunction (upval)
				ActFunction(function() end)
				task.wait()
			end
		})
		ExpectFunction((sentAgain(v15, v16))).toEqual({})
	end)
	
	for _, cas in AppFrameworkDemoCasesModule.cases do
		if cas.open == "switch" or cas.open == "enter" then
			local Route = cas.route
			
			local function v103(App)
				-- upvalues: open (upval), cas (copy)
				open(App, cas)
			end
			
			ItFunction(`{`{cas.route} ({cas.open})`} sends no impression again when covered and uncovered`, function()
				-- upvalues: v4 (upval), mountAt (upval), list (upval), v103 (copy), ActFunction (upval), StepFramesModule (upval), List (upval), SCANINTERVALSEC (upval), config (upval), Route (copy), ExpectFunction (upval), impressionsSeen (upval), open (upval), List4 (upval), sentAgain (upval)
				local v17 = v4
				
				if v17 == nil then
					error("no cover route for AppFrameworkDemo: ImpressionsOnNavigation needs one (a pushed route in its Cases)")
				end
				local App = mountAt(list[2].size).launched.app
				
				if v103 ~= nil then
					ActFunction(function()
						-- upvalues: v103 (copy), App (copy)
						v103(App)
					end)
				end
				StepFramesModule(40, "the page's measure and impression sends", {
					step = function()
						-- upvalues: ActFunction (upval)
						ActFunction(function() end)
						task.wait()
					end
				})
				ActFunction(function()
					-- upvalues: List (upval), SCANINTERVALSEC (upval)
					List[#List].advance(SCANINTERVALSEC)
				end)
				StepFramesModule(40, "the page's measure and impression sends", {
					step = function()
						-- upvalues: ActFunction (upval)
						ActFunction(function() end)
						task.wait()
					end
				})
				local v18 = config[Route]
				
				if v18 == nil then
					error(`no expectation generated for route {Route}`)
				end
				if v18 then
					local Count = 0
					
					for _ in impressionsSeen() do
						Count += 1
					end
					ExpectFunction(Count).toBeGreaterThan(0)
				else
					local Count1 = 0
					
					for _ in impressionsSeen() do
						Count1 += 1
					end
					ExpectFunction(Count1).toBe(0)
				end
				ActFunction(function()
					-- upvalues: open (upval), App (copy), v17 (copy)
					open(App, v17)
				end)
				StepFramesModule(40, "the page's measure and impression sends", {
					step = function()
						-- upvalues: ActFunction (upval)
						ActFunction(function() end)
						task.wait()
					end
				})
				ActFunction(function()
					-- upvalues: List (upval), SCANINTERVALSEC (upval)
					List[#List].advance(SCANINTERVALSEC)
				end)
				StepFramesModule(40, "the page's measure and impression sends", {
					step = function()
						-- upvalues: ActFunction (upval)
						ActFunction(function() end)
						task.wait()
					end
				})
				local v19 = impressionsSeen()
				local v20 = #List4 + 1
				ActFunction(function()
					-- upvalues: App (copy)
					App.shell.commands.goBack()
				end)
				StepFramesModule(40, "the page's measure and impression sends", {
					step = function()
						-- upvalues: ActFunction (upval)
						ActFunction(function() end)
						task.wait()
					end
				})
				ActFunction(function()
					-- upvalues: List (upval), SCANINTERVALSEC (upval)
					List[#List].advance(SCANINTERVALSEC)
				end)
				StepFramesModule(40, "the page's measure and impression sends", {
					step = function()
						-- upvalues: ActFunction (upval)
						ActFunction(function() end)
						task.wait()
					end
				})
				ExpectFunction((sentAgain(v19, v20))).toEqual({})
			end)
		end
	end
	local v21 = v5
	
	if v21 ~= nil then
		ItFunction("a route closed and opened again sends its impressions again, and the detector reports them", function()
			-- upvalues: v21 (copy), mountAt (upval), list (upval), ActFunction (upval), open (upval), StepFramesModule (upval), List (upval), SCANINTERVALSEC (upval), impressionsSeen (upval), ExpectFunction (upval), List4 (upval), sentAgain (upval)
			local App = mountAt(list[2].size).launched.app
			ActFunction(function()
				-- upvalues: open (upval), App (copy), v21 (copy)
				open(App, v21)
			end)
			StepFramesModule(40, "the page's measure and impression sends", {
				step = function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
					task.wait()
				end
			})
			ActFunction(function()
				-- upvalues: List (upval), SCANINTERVALSEC (upval)
				List[#List].advance(SCANINTERVALSEC)
			end)
			StepFramesModule(40, "the page's measure and impression sends", {
				step = function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
					task.wait()
				end
			})
			local ImpressionsSeenResult = impressionsSeen()
			local Count = 0
			
			for _ in ImpressionsSeenResult do
				Count += 1
			end
			ExpectFunction(Count).toBeGreaterThan(0)
			ActFunction(function()
				-- upvalues: App (copy)
				App.shell.commands.goBack()
			end)
			StepFramesModule(40, "the page's measure and impression sends", {
				step = function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
					task.wait()
				end
			})
			ActFunction(function()
				-- upvalues: List (upval), SCANINTERVALSEC (upval)
				List[#List].advance(SCANINTERVALSEC)
			end)
			StepFramesModule(40, "the page's measure and impression sends", {
				step = function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
					task.wait()
				end
			})
			local v22 = #List4 + 1
			ActFunction(function()
				-- upvalues: open (upval), App (copy), v21 (copy)
				open(App, v21)
			end)
			StepFramesModule(40, "the page's measure and impression sends", {
				step = function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
					task.wait()
				end
			})
			ActFunction(function()
				-- upvalues: List (upval), SCANINTERVALSEC (upval)
				List[#List].advance(SCANINTERVALSEC)
			end)
			StepFramesModule(40, "the page's measure and impression sends", {
				step = function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
					task.wait()
				end
			})
			ExpectFunction(#sentAgain(ImpressionsSeenResult, v22)).toBeGreaterThan(0)
		end)
	end
end)