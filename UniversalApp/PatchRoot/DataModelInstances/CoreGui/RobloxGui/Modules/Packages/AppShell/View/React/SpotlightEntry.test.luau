local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local InstallFunction = v1.install
local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local SpotlightCardWidthModule = require(Parent.AppShell.spotlightCardWidth)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local CreateShellFocusModule = require(Parent.AppShell.createShellFocus)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ActFunction = ReactTestingLibraryModule.act
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local CoreGui = game:GetService("CoreGui")
local OtterModule = require(Parent.Otter)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local List = {}

local function _()
	-- upvalues: UserGameSettings (copy), List (copy)
	local ReducedMotion = UserGameSettings.ReducedMotion
	UserGameSettings.ReducedMotion = false
	table.insert(List, function()
		-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
		UserGameSettings.ReducedMotion = ReducedMotion
	end)
end

local _ = function()
	-- upvalues: ActFunction (copy), OtterModule (copy)
	ActFunction(function()
		-- upvalues: OtterModule (upval)
		OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
	end)
end

local function settleSpring(Callback: () -> ())
	-- upvalues: WaitUntilModule (copy), ActFunction (copy), OtterModule (copy)
	local Success, Result = pcall(WaitUntilModule, function()
		-- upvalues: Callback (copy)
		return (pcall(Callback))
	end, "the open spring settles", nil, function()
		-- upvalues: ActFunction (upval), OtterModule (upval)
		ActFunction(function()
			-- upvalues: OtterModule (upval)
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end)
		task.wait()
	end)
	
	if not Success then
		if string.find(tostring(Result), "waitUntil timed out", 1, true) == nil then
			error(Result, 0)
		end
		Callback()
	end
end

local function runToRest(Frame: Frame, Callback)
	-- upvalues: WaitUntilModule (copy), ActFunction (copy), OtterModule (copy)
	local List = {}
	local Count = 0
	WaitUntilModule(function(): boolean
		-- upvalues: Count (ref)
		return Count >= 20
	end, "the spring comes to rest", nil, function()
		-- upvalues: ActFunction (upval), OtterModule (upval), Frame (copy), List (copy), Count (ref), Callback (copy)
		ActFunction(function()
			-- upvalues: OtterModule (upval)
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end)
		task.wait()
		local Y = Frame.AbsoluteSize.Y
		
		if Frame.AutomaticSize == Enum.AutomaticSize.None and List[#List] == Y then
			Count += 1
		else
			Count = 0
		end
		table.insert(List, Y)
		
		if Callback ~= nil then
			Callback()
		end
	end)
	
	return List
end

local function recordUntil(Frame: Frame, Callback)
	-- upvalues: WaitUntilModule (copy), ActFunction (copy), OtterModule (copy)
	task.wait()
	local List = { Frame.AbsoluteSize.Y }
	WaitUntilModule(function()
		-- upvalues: Callback (copy), List (copy)
		return Callback(List[#List])
	end, "the card reaches its final height", nil, function()
		-- upvalues: ActFunction (upval), OtterModule (upval), List (copy), Frame (copy)
		ActFunction(function()
			-- upvalues: OtterModule (upval)
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end)
		task.wait()
		table.insert(List, Frame.AbsoluteSize.Y)
	end)
	
	return List
end

local Tbl = {}

local function captureContext(p1, p2)
	-- upvalues: Tbl (copy)
	Tbl[p1.name] = p2
	
	return {}
end

local Flag = false
local Flag1 = false
local Signal, Signal2 = SignalsModule.createSignal(300)
local Resolved, Resolved2 = SignalsModule.createSignal("Resolved")
local Signal1, Signal2_1 = SignalsModule.createSignal(false)
AfterEachFunction(function()
	-- upvalues: Signal2_1 (copy), Flag (ref), Flag1 (ref), Signal2 (copy), Resolved2 (copy), Tbl (copy), ReactTestingLibraryModule (copy), List (copy)
	Signal2_1(false)
	Flag = false
	Flag1 = false
	Signal2(300)
	Resolved2("Resolved")
	table.clear(Tbl)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home", "Games" },
	transients = {
		AppLayoutsModule.transient("Search", { spotlight = {} }),
		AppLayoutsModule.transient("AnchoredSearch", { spotlight = { anchorAction = "search" } }),
		AppLayoutsModule.transient("Share", {
			sheet = { preferCenterSheet = true, testId = "ShareSheet" }
		}),
		AppLayoutsModule.transient("ContextSearch", { spotlight = {} }, nil, nil, captureContext),
		AppLayoutsModule.transient("ContextShare", { sheet = {} }, nil, nil, captureContext),
		AppLayoutsModule.transient("ContextAnchoredSearch", { spotlight = { anchorAction = "search" } }, nil, nil, captureContext)
	}
})

local function gridCanvas()
	-- upvalues: TypedReactModule (copy)
	local config = {
		Grid = TypedReactModule.createElement("UIGridLayout", {
			CellPadding = UDim2.new(),
			CellSize = UDim2.fromOffset(100, 100),
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	for i = 1, 24 do
		config[`Cell{i}`] = TypedReactModule.createElement("Frame", { BackgroundTransparency = 1, LayoutOrder = i })
	end
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, config)
end

local function SearchScreen(p1)
	-- upvalues: SignalsReactModule (copy), Signal (copy), Flag (ref), TypedReactModule (copy), Resolved (copy), Signal1 (copy), Flag1 (ref), gridCanvas (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(Signal)
	local YOffset = if Flag then 0 else UseSignalStateResult
	
	local function defaultRef(p2)
		-- upvalues: p1 (copy)
		if p2 ~= nil then
			p1.layout.focusFrames.setDefault(p1.entry.key, p2)
		end
	end
	
	local IsAnchoredSearch: boolean = p1.entry.name == "AnchoredSearch" or p1.entry.name == "ContextAnchoredSearch"
	local Layout = p1.layout
	local Key = p1.entry.key
	TypedReactModule.useEffect(function()
		-- upvalues: IsAnchoredSearch (copy), Layout (copy), Key (copy), Resolved (upval), Signal1 (upval)
		return if IsAnchoredSearch then Layout.setScrollSource(Key, {
			getCanvasPosition = function(): number
				return 0
			end,
			getViewportHeight = function(): number
				return 0
			end,
			getContentHeight = function(): number
				return 0
			end,
			getLoadStatus = Resolved,
			getReplacesBody = Signal1
		}) else nil
	end, { Layout, Key, IsAnchoredSearch })
	local TextBox = TypedReactModule.createElement("TextBox", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(200, 40),
		Text = "",
		ref = defaultRef,
		[TypedReactModule.Tag] = "data-testid=SearchField"
	})
	
	return if IsAnchoredSearch then TypedReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, {
		Layout = TypedReactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		Field = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 40)
		}, { Field = TextBox }),
		Scroller = TypedReactModule.createElement("ScrollingFrame", {
			[TypedReactModule.Tag] = "data-testid=PageScroller",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, -40),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(),
			LayoutOrder = 2
		}, {
			Canvas = if Flag1 then gridCanvas() else TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, YOffset)
			})
		})
	}) else TextBox
end

local function setup(Safe, p1)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CoreGui (copy), List (copy), TypedReactModule (copy), SearchScreen (copy), InstallFunction (copy), AppShellRootModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(390, 844) }, { createTransientRequests = CreateTransientRequestsModule })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = CreateChromeLayoutStoreModule(),
		safeArea = SignalsModule.createSignal(Safe or {
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal(p1 or { left = 0, top = 0, right = 0, bottom = 0 })
	})
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy), ScreenGui (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		ScreenGui:Destroy()
	end)
	
	local function renderEntry(Entry)
		-- upvalues: TypedReactModule (upval), SearchScreen (upval), RootLayoutModule (copy)
		return if Entry.name == "Search" or Entry.name == "AnchoredSearch" or Entry.name == "ContextAnchoredSearch" then TypedReactModule.createElement(SearchScreen, { entry = Entry, layout = RootLayoutModule }) else TypedReactModule.createElement("TextLabel", {
			Text = Entry.name,
			Size = UDim2.fromOffset(100, 40),
			[TypedReactModule.Tag] = `data-testid=Screen-{Entry.name}`
		})
	end
	
	return {
		host = CallbackResult,
		shell = AppShellModule,
		layout = RootLayoutModule,
		display = CallbackResult2,
		render = function(InputStore, Vector, Frame)
			-- upvalues: InstallFunction (upval), CallbackResult2 (copy), TypedReactModule (upval), AppShellRootModule (upval), RootLayoutModule (copy), renderEntry (copy), ReactTestingLibraryModule (upval), FoundationModule (upval), ScreenGui (copy)
			InstallFunction(InputStore)
			
			if Vector then
				CallbackResult2.setViewportSize(Vector)
			end
			local ViewportSize = CallbackResult2.getViewportSize(false)
			
			return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
				overlayGui = ScreenGui,
				preferences = { reducedMotion = true }
			}, {
				Root = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(ViewportSize.X, ViewportSize.Y)
				}, {
					Root = TypedReactModule.createElement(AppShellRootModule, {
						layout = RootLayoutModule,
						renderEntry = renderEntry,
						spotlightField = function(p2)
							-- upvalues: TypedReactModule (upval)
							return TypedReactModule.createElement("Frame", {
								BackgroundTransparency = 1,
								ref = p2.focusRef,
								Size = UDim2.fromScale(1, 1)
							})
						end,
						affixedLayer = TypedReactModule.createElement("Frame", {
							BackgroundTransparency = 1,
							Size = UDim2.fromScale(1, 1),
							[TypedReactModule.Tag] = "data-testid=Chrome"
						})
					})
				})
			}), if Frame then { container = Frame } else nil)
		end
	}
end

local _ = function(p1)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p1 (copy)
		p1.shell.navigation.navigate("Search", {})
	end)
end

local function transientNames(p1)
	local List = {}
	
	for _, transient in p1.shell.state.activeContext(false).transients do
		table.insert(List, transient.name)
	end
	return List
end

local _ = function(Parent)
	local Parent1 = Parent
	while Parent1.Parent.Name ~= "AppArea" do
		Parent1 = Parent1.Parent
	end
	return Parent1
end

DescribeFunction("SpotlightEntry", function()
	-- upvalues: ItFunction (copy), setup (copy), ActFunction (copy), ExpectFunction (copy), Tbl (copy), transientNames (copy), CoreGui (copy), List (copy), FindLayoutShiftModule (copy), Callback2 (copy), InstallFunction (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), CreateShellFocusModule (copy), SignalsModule (copy), DescribeFunction (copy), WholePixelsModule (copy), SpotlightCardWidthModule (copy), Parent (copy), ReactTestingLibraryModule (copy), settleSpring (copy), Flag (ref), UserGameSettings (copy), Callback1 (copy), runToRest (copy), Signal2 (copy), WaitUntilModule (copy), OtterModule (copy), Resolved2 (copy), recordUntil (copy), Signal2_1 (copy), Flag1 (ref), StepFramesModule (copy)
	ItFunction("gives the data-hold getter to a Spotlight entry only, built for no other entry", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("ContextSearch", {})
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("ContextShare", {})
		end)
		ExpectFunction(Tbl.ContextShare.waitsForData).toBeNil()
		ExpectFunction(Tbl.ContextSearch.waitsForData).never.toBeNil()
	end)
	ItFunction("gives a Spotlight's page the height its surface leaves, none to any other entry", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult = setup(nil, { left = 20, top = 42, right = 20, bottom = 42 })
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("ContextSearch", {})
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("ContextShare", {})
		end)
		ExpectFunction(Tbl.ContextShare.height).toBeNil()
		local HeightFunction = Tbl.ContextSearch.height
		ExpectFunction(HeightFunction(false)).toBe(SetupResult.layout.appArea(false).height)
		ExpectFunction(HeightFunction(false)).toBe(760)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(390, 700))
		end)
		ExpectFunction(HeightFunction(false)).toBe(SetupResult.layout.appArea(false).height)
		ExpectFunction(HeightFunction(false)).toBe(616)
	end)
	ItFunction("a push presents it over the header and bottom bar, full window and opaque, never on the PageStack", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), transientNames (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		ExpectFunction(#SetupResult.shell.state.activeContext(false).pageStack).toBe(1)
		ExpectFunction((transientNames(SetupResult))).toEqual({ "Search" })
		local SpotlightSearchByTestId = RenderResult.getByTestId("Spotlight-Search")
		local ChromeByTestId = RenderResult.getByTestId("Chrome")
		while ChromeByTestId.Parent.Name ~= "AppArea" do
			ChromeByTestId = ChromeByTestId.Parent
		end
		local Parent = SpotlightSearchByTestId
		while Parent.Parent.Name ~= "AppArea" do
			Parent = Parent.Parent
		end
		ExpectFunction(Parent).toBe(SpotlightSearchByTestId)
		ExpectFunction(ChromeByTestId.ZIndex < SpotlightSearchByTestId.ZIndex).toBe(true)
		local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
		task.wait()
		ExpectFunction(SpotlightSurfaceByTestId.BackgroundTransparency).toBe(0)
		ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize).toEqual(ChromeByTestId.AbsoluteSize)
		ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition).toEqual(ChromeByTestId.AbsolutePosition)
		local SpotlightScrimCloseAffordanceByTestId = RenderResult.getByTestId("SpotlightScrim--close-affordance")
		ExpectFunction(SpotlightScrimCloseAffordanceByTestId.Selectable).toBe(false)
		ExpectFunction(SpotlightScrimCloseAffordanceByTestId.AbsoluteSize).toEqual(ChromeByTestId.AbsoluteSize)
	end)
	ItFunction("a full-screen Spotlight's first visible frame is its settled frame, and nothing re-lays out after it", function()
		-- upvalues: CoreGui (upval), List (upval), FindLayoutShiftModule (upval), setup (upval), ActFunction (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = CoreGui
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		ExpectFunction((FindLayoutShiftModule(function(XOffset)
			-- upvalues: setup (upval), ScreenGui (copy), ActFunction (upval)
			local SetupResult = setup(nil, { left = 20, top = 42, right = 20, bottom = 42 })
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(XOffset, 900)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			SetupResult.render(nil, Vector2.new(XOffset, 900), Frame)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("Search", {})
			end)
			
			return Frame
		end, { widths = { 390, 700, 1472 } }))).toEqual({})
	end)
	ItFunction("lays a full-screen Spotlight out in the app area, its scrim covering the whole gui", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, { left = 20, top = 42, right = 20, bottom = 42 })
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		local ChromeByTestId = RenderResult.getByTestId("Chrome")
		while ChromeByTestId.Parent.Name ~= "AppArea" do
			ChromeByTestId = ChromeByTestId.Parent
		end
		local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
		local SpotlightScrimCloseAffordanceByTestId = RenderResult.getByTestId("SpotlightScrim--close-affordance")
		ExpectFunction(ChromeByTestId.AbsoluteSize).toEqual(Vector2.new(350, 760))
		ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize).toEqual(ChromeByTestId.AbsoluteSize)
		ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition).toEqual(ChromeByTestId.AbsolutePosition)
		ExpectFunction(SpotlightScrimCloseAffordanceByTestId.AbsoluteSize).toEqual(Vector2.new(390, 844))
		ExpectFunction(SpotlightScrimCloseAffordanceByTestId.AbsolutePosition).toEqual(ChromeByTestId.AbsolutePosition - Vector2.new(20, 42))
	end)
	ItFunction("the scrim press runs the entry's back handler, then dismisses it once", function()
		-- upvalues: setup (upval), ActFunction (upval), List (upval), Callback2 (upval), ExpectFunction (upval), transientNames (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		local Count = 0
		table.insert(List, SetupResult.shell.state.setBackHandler(SetupResult.shell.state.activeContext(false).transients[1].key, function(): boolean
			-- upvalues: Count (ref)
			Count += 1
			
			return false
		end))
		Callback2((RenderResult.getByTestId("SpotlightScrim--close-affordance")))
		ExpectFunction(Count).toBe(1)
		ExpectFunction((transientNames(SetupResult))).toEqual({})
		ExpectFunction(RenderResult.queryByTestId("Spotlight-Search")).toBeNil()
		ExpectFunction(#SetupResult.shell.state.activeContext(false).pageStack).toBe(1)
	end)
	ItFunction("the scrim press is the user's Dismissal: the entry's dismiss handler runs once before it closes, as Back does", function()
		-- upvalues: setup (upval), ActFunction (upval), List (upval), Callback2 (upval), ExpectFunction (upval), transientNames (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		local Count = 0
		table.insert(List, SetupResult.shell.state.setDismissHandler(SetupResult.shell.state.activeContext(false).transients[1].key, function()
			-- upvalues: Count (ref)
			Count += 1
		end))
		Callback2((RenderResult.getByTestId("SpotlightScrim--close-affordance")))
		ExpectFunction(Count).toBe(1)
		ExpectFunction((transientNames(SetupResult))).toEqual({})
	end)
	ItFunction("Back dismisses it and is consumed", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), transientNames (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		local HandleBackButtonResult = false
		ActFunction(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		ExpectFunction((transientNames(SetupResult))).toEqual({})
		ExpectFunction(RenderResult.queryByTestId("Spotlight-Search")).toBeNil()
	end)
	
	for _, value in {
		{
			name = "Back",
			handlerCalls = 1,
			close = function(p2)
				return p2.shell.commands.handleBackButton()
			end
		},
		{
			name = "the owner's goBack (the back arrow)",
			handlerCalls = 0,
			close = function(p2): boolean
				p2.host.navigation.goBack()
				
				return true
			end
		}
	} do
		ItFunction(`{value.name} closes it with the same outcome: one close, the same focus`, function()
			-- upvalues: setup (upval), InstallFunction (upval), CreateFakeEngineInterfaceModule (upval), CreateFocusManagerFunction (upval), CreateShellFocusModule (upval), SignalsModule (upval), List (upval), ActFunction (upval), ExpectFunction (upval), value (copy), transientNames (upval)
			local SetupResult = setup()
			local InstallResult = InstallFunction()
			InstallResult.setLastInputMode("Focus")
			local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
			local FocusManager = CreateFocusManagerFunction({
				coreGui = FakeEngineInterfaceModule,
				playerGui = CreateFakeEngineInterfaceModule(),
				inputStore = InstallResult,
				clock = SetupResult.host.clock,
				onExperienceLeave = SetupResult.host.lifecycle.onExperienceLeave
			})
			local ShellFocusModule = CreateShellFocusModule({
				layout = SetupResult.layout,
				manager = FocusManager,
				inputStore = InstallResult,
				navigationBarShown = SignalsModule.createSignal(false)
			})
			table.insert(List, function()
				-- upvalues: ShellFocusModule (copy), FocusManager (copy), FakeEngineInterfaceModule (copy)
				ShellFocusModule.destroy()
				FocusManager.destroy()
				FakeEngineInterfaceModule.destroy()
			end)
			local RenderResult = SetupResult.render(InstallResult)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("Search", {})
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.2)
			end)
			local SearchFieldByTestId = RenderResult.getByTestId("SearchField")
			ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(SearchFieldByTestId)
			local Count = 0
			table.insert(List, SetupResult.shell.state.setBackHandler(SetupResult.shell.state.activeContext(false).transients[1].key, function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return false
			end))
			local CloseResult = false
			ActFunction(function()
				-- upvalues: CloseResult (ref), value (upval), SetupResult (copy)
				CloseResult = value.close(SetupResult)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.2)
			end)
			ExpectFunction(CloseResult).toBe(true)
			ExpectFunction(Count).toBe(value.handlerCalls)
			ExpectFunction((transientNames(SetupResult))).toEqual({})
			ExpectFunction(#SetupResult.shell.state.activeContext(false).pageStack).toBe(1)
			ExpectFunction(RenderResult.queryByTestId("Spotlight-Search")).toBeNil()
			ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(SearchFieldByTestId)
		end)
	end
	ItFunction("Screen Switching drops it", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), transientNames (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Games")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Home")
		end)
		ExpectFunction((transientNames(SetupResult))).toEqual({})
		ExpectFunction(RenderResult.queryByTestId("Spotlight-Search")).toBeNil()
	end)
	ItFunction("a Sheet opened over it stacks above it; a Spotlight pushed under an open Sheet waits for it", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), transientNames (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		ExpectFunction((transientNames(SetupResult))).toEqual({ "Search", "Share" })
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.commands.handleBackButton()
			SetupResult.shell.commands.handleBackButton()
			SetupResult.shell.navigation.navigate("Share")
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		ExpectFunction((transientNames(SetupResult))).toEqual({ "Share" })
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.commands.handleBackButton()
		end)
		ExpectFunction((transientNames(SetupResult))).toEqual({ "Search" })
	end)
	ItFunction("its modal scope selects the screen's default focus target", function()
		-- upvalues: setup (upval), InstallFunction (upval), CreateFakeEngineInterfaceModule (upval), CreateFocusManagerFunction (upval), CreateShellFocusModule (upval), SignalsModule (upval), List (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local InstallResult = InstallFunction()
		InstallResult.setLastInputMode("Focus")
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		local FocusManager = CreateFocusManagerFunction({
			coreGui = FakeEngineInterfaceModule,
			playerGui = CreateFakeEngineInterfaceModule(),
			inputStore = InstallResult,
			clock = SetupResult.host.clock,
			onExperienceLeave = SetupResult.host.lifecycle.onExperienceLeave
		})
		local ShellFocusModule = CreateShellFocusModule({
			layout = SetupResult.layout,
			manager = FocusManager,
			inputStore = InstallResult,
			navigationBarShown = SignalsModule.createSignal(false)
		})
		table.insert(List, function()
			-- upvalues: ShellFocusModule (copy), FocusManager (copy), FakeEngineInterfaceModule (copy)
			ShellFocusModule.destroy()
			FocusManager.destroy()
			FakeEngineInterfaceModule.destroy()
		end)
		local RenderResult = SetupResult.render(InstallResult)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Search", {})
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.2)
		end)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RenderResult.getByTestId("SearchField"))
	end)
	DescribeFunction("anchored to a header action's wide form", function()
		-- upvalues: WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), ReactTestingLibraryModule (upval), List (upval), ActFunction (upval), ItFunction (upval), setup (upval), settleSpring (upval), ExpectFunction (upval), Flag (upval), UserGameSettings (upval), Callback1 (upval), runToRest (upval), DescribeFunction (upval), Signal2 (upval), WaitUntilModule (upval), OtterModule (upval), Resolved2 (upval), recordUntil (upval), Tbl (upval), Signal2_1 (upval), Flag1 (upval), StepFramesModule (upval), CoreGui (upval), FindLayoutShiftModule (upval), Callback2 (upval), transientNames (upval)
		local _Vector2 = Vector2.new(1472, 900)
		
		local function cardWidth(X)
			-- upvalues: WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval)
			return WholePixelsModule(SpotlightCardWidthModule.of(X, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))
		end
		
		local function _(p2)
			-- upvalues: WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval)
			return (p2 - WholePixelsModule(SpotlightCardWidthModule.of(p2, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))) / 2
		end
		
		local function anchorFrame(XOffset, YOffset, XOffset1)
			-- upvalues: ReactTestingLibraryModule (upval), List (upval)
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Position = UDim2.fromOffset(XOffset, YOffset)
			Frame.Size = UDim2.fromOffset(XOffset1, 40)
			Frame.Parent = ReactTestingLibraryModule.document
			table.insert(List, function()
				-- upvalues: Frame (copy)
				Frame:Destroy()
			end)
			
			return Frame
		end
		
		local _ = function(p2, p3)
			-- upvalues: anchorFrame (copy), ActFunction (upval)
			local AnchorFrameResult = if p3 then anchorFrame(p3.left, p3.top, p3.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: p2 (copy), AnchorFrameResult (copy), p3 (copy)
				p2.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), p3 (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = p3 ~= nil,
								room = if p3 then p3.room else 0,
								fieldHeight = if p3 then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
		end
		
		local _ = function(p2)
			-- upvalues: ActFunction (upval)
			ActFunction(function()
				-- upvalues: p2 (copy)
				p2.shell.navigation.navigate("AnchoredSearch", {})
			end)
		end
		
		local function insetOf(p2)
			return p2.layout.spotlightFieldOf(p2.shell.state.transients(false)[1].name, function()
				return nil
			end)(false).cardInsets.left
		end
		
		local _ = function(Frame: Frame)
			return Frame.AbsolutePosition.X + Frame.AbsoluteSize.X / 2
		end
		
		local config = { left = 572, top = 20, width = 400, room = 700 }
		ItFunction("is contained: the card is the panel's outer frame, behind the field and the panel, over a transparent scrim", function()
			-- upvalues: setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), settleSpring (upval), ExpectFunction (upval), cardWidth (copy), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), insetOf (copy)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightAnchoredSearchByTestId = RenderResult.getByTestId("Spotlight-AnchoredSearch")
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			local SpotlightScrimCloseAffordanceByTestId = RenderResult.getByTestId("SpotlightScrim--close-affordance")
			settleSpring(function()
				-- upvalues: ExpectFunction (upval), SpotlightSurfaceByTestId (copy), cardWidth (upval), _Vector2 (upval), SpotlightFieldByTestId (copy), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), insetOf (upval), SetupResult (copy)
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(cardWidth(_Vector2.X))
				ExpectFunction(SpotlightFieldByTestId.AbsoluteSize.X).toBe(WholePixelsModule(SpotlightCardWidthModule.of(_Vector2.X, 1, require(Parent.DesignTokens.getStore)().getTokens(false))) - insetOf(SetupResult) * 2)
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X).toBe(SpotlightFieldByTestId.AbsolutePosition.X - insetOf(SetupResult))
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.Y).toBe(SpotlightFieldByTestId.AbsolutePosition.Y - 8)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.Y + SpotlightFieldByTestId.AbsoluteSize.Y + 340 <= SpotlightSurfaceByTestId.AbsolutePosition.Y + SpotlightSurfaceByTestId.AbsoluteSize.Y).toBe(true)
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X + SpotlightSurfaceByTestId.AbsoluteSize.X / 2).toBe(736)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.X + SpotlightFieldByTestId.AbsoluteSize.X / 2).toBe(736)
			end)
			ExpectFunction(SpotlightScrimCloseAffordanceByTestId.BackgroundTransparency).toBe(1)
			ExpectFunction(SpotlightScrimCloseAffordanceByTestId.AbsoluteSize).toEqual(SpotlightAnchoredSearchByTestId.AbsoluteSize)
			ExpectFunction(RenderResult.getByTestId("SpotlightCardShadow").AbsoluteSize).toEqual(SpotlightSurfaceByTestId.AbsoluteSize)
		end)
		ItFunction("draws the contained card at its derived width and insets at a fractional token scale", function()
			-- upvalues: setup (upval), _Vector2 (copy), ActFunction (upval), config (copy), anchorFrame (copy), settleSpring (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.display.setTokenScale(1.0667)
			end)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			local TransientsResultEntry = SetupResult.shell.state.transients(false)[1]
			local v2 = SetupResult.layout.spotlightFieldOf("AnchoredSearch", SetupResult.layout.transientPresentation.spotlight(TransientsResultEntry.key, TransientsResultEntry.name).reveal.anchorRect)(false)
			local Wide = v2.wide
			local CardInsets = v2.cardInsets
			settleSpring(function()
				-- upvalues: ExpectFunction (upval), SpotlightFieldByTestId (copy), Wide (copy)
				ExpectFunction(SpotlightFieldByTestId.AbsoluteSize.X).toBe((math.round(Wide.width)))
			end)
			ExpectFunction(SpotlightFieldByTestId.AbsoluteSize.X).toBe(Wide.width)
			ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.X - SpotlightSurfaceByTestId.AbsolutePosition.X).toBe(CardInsets.left)
			ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.Y - SpotlightSurfaceByTestId.AbsolutePosition.Y).toBe(CardInsets.top)
			ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(Wide.width + CardInsets.left + CardInsets.right)
		end)
		ItFunction("draws a divider under the field row, and the page starts at the divider's bottom", function()
			-- upvalues: setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), settleSpring (upval), Parent (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			settleSpring(function()
				-- upvalues: RenderResult (copy), Parent (upval), ExpectFunction (upval), SpotlightSurfaceByTestId (copy), SpotlightFieldByTestId (copy)
				local FoundationDividerByTestId = RenderResult.getByTestId("--foundation-divider")
				local TransientBodyAnchoredSearchByTestId = RenderResult.getByTestId("TransientBody-AnchoredSearch")
				local Standard = require(Parent.DesignTokens.getStore)().getTokens(false).Stroke.Standard
				ExpectFunction(FoundationDividerByTestId:IsDescendantOf(SpotlightSurfaceByTestId)).toBe(true)
				ExpectFunction(FoundationDividerByTestId.AbsoluteSize.Y).toBe(Standard)
				ExpectFunction(FoundationDividerByTestId.AbsoluteSize.X).toBe(SpotlightSurfaceByTestId.AbsoluteSize.X)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.Y + SpotlightFieldByTestId.AbsoluteSize.Y <= FoundationDividerByTestId.AbsolutePosition.Y).toBe(true)
				ExpectFunction(TransientBodyAnchoredSearchByTestId.AbsolutePosition.Y).toBe(FoundationDividerByTestId.AbsolutePosition.Y + FoundationDividerByTestId.AbsoluteSize.Y)
			end)
		end)
		ItFunction("is never shorter than the field row and its top inset, with an empty panel", function()
			-- upvalues: Flag (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), settleSpring (upval), ExpectFunction (upval)
			Flag = true
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			settleSpring(function()
				-- upvalues: SpotlightFieldByTestId (copy), SpotlightSurfaceByTestId (copy), ExpectFunction (upval)
				local YDelta = SpotlightFieldByTestId.AbsolutePosition.Y - SpotlightSurfaceByTestId.AbsolutePosition.Y
				ExpectFunction(YDelta).toBe(8)
				ExpectFunction(YDelta + SpotlightFieldByTestId.AbsoluteSize.Y <= SpotlightSurfaceByTestId.AbsoluteSize.Y).toBe(true)
			end)
		end)
		ItFunction("opens from the pill: at progress 0 the card is the pill's rect, its insets growing with the spring", function()
			-- upvalues: UserGameSettings (upval), List (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), Callback1 (upval), ExpectFunction (upval), runToRest (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), SpotlightSurfaceByTestId (copy), config (upval), SpotlightFieldByTestId (copy)
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition).toEqual(Vector2.new(config.left, config.top))
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(config.width)
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.Y).toBe(SpotlightFieldByTestId.AbsoluteSize.Y)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition).toEqual(Vector2.new(config.left, config.top))
			end)
			runToRest(SpotlightSurfaceByTestId, function()
				-- upvalues: ExpectFunction (upval), SpotlightFieldByTestId (copy), SpotlightSurfaceByTestId (copy)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.X - SpotlightSurfaceByTestId.AbsolutePosition.X <= 16).toBe(true)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.Y - SpotlightSurfaceByTestId.AbsolutePosition.Y <= 8).toBe(true)
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X <= SpotlightFieldByTestId.AbsolutePosition.X).toBe(true)
			end)
		end)
		ItFunction("is hidden until its height above the scroller settled, then shown and springing to the page's height", function()
			-- upvalues: UserGameSettings (upval), List (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), ExpectFunction (upval), settleSpring (upval), runToRest (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightCardShadowByTestId = RenderResult.getByTestId("SpotlightCardShadow")
			local Parent = SpotlightSurfaceByTestId.Parent
			ExpectFunction(Parent.Visible).toBe(false)
			settleSpring(function()
				-- upvalues: ExpectFunction (upval), Parent (copy)
				ExpectFunction(Parent.Visible).toBe(true)
			end)
			local RunToRestResult = runToRest(SpotlightSurfaceByTestId)
			ExpectFunction(RunToRestResult[1] < RunToRestResult[#RunToRestResult]).toBe(true)
			ExpectFunction(SpotlightCardShadowByTestId.AbsoluteSize).toEqual(SpotlightSurfaceByTestId.AbsoluteSize)
		end)
		ItFunction("is not capped by the header's room: the same card with a room of 300 as with one of 700", function()
			-- upvalues: setup (upval), _Vector2 (copy), anchorFrame (copy), ActFunction (upval), settleSpring (upval), ExpectFunction (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), insetOf (copy), cardWidth (copy)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local config = { left = 572, top = 20, width = 400, room = 300 }
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			settleSpring(function()
				-- upvalues: ExpectFunction (upval), SpotlightFieldByTestId (copy), _Vector2 (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), insetOf (upval), SetupResult (copy), SpotlightSurfaceByTestId (copy), cardWidth (upval)
				ExpectFunction(SpotlightFieldByTestId.AbsoluteSize.X).toBe(WholePixelsModule(SpotlightCardWidthModule.of(_Vector2.X, 1, require(Parent.DesignTokens.getStore)().getTokens(false))) - insetOf(SetupResult) * 2)
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(cardWidth(_Vector2.X))
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X + SpotlightSurfaceByTestId.AbsoluteSize.X / 2).toBe(736)
			end)
		end)
		ItFunction("is centred on the window, not on a bar that sits off to one side (the split pane open)", function()
			-- upvalues: setup (upval), _Vector2 (copy), anchorFrame (copy), ActFunction (upval), settleSpring (upval), ExpectFunction (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), cardWidth (copy), insetOf (copy)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local config = { left = 100, top = 20, width = 400, room = 400 }
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			settleSpring(function()
				-- upvalues: ExpectFunction (upval), SpotlightSurfaceByTestId (copy), _Vector2 (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), cardWidth (upval), SpotlightFieldByTestId (copy), insetOf (upval), SetupResult (copy)
				local X = _Vector2.X
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X).toBe((X - WholePixelsModule(SpotlightCardWidthModule.of(X, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))) / 2)
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(cardWidth(_Vector2.X))
				ExpectFunction(SpotlightFieldByTestId.AbsoluteSize.X).toBe(WholePixelsModule(SpotlightCardWidthModule.of(_Vector2.X, 1, require(Parent.DesignTokens.getStore)().getTokens(false))) - insetOf(SetupResult) * 2)
				local X1 = _Vector2.X
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.X).toBe((X1 - WholePixelsModule(SpotlightCardWidthModule.of(X1, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))) / 2 + insetOf(SetupResult))
			end)
		end)
		ItFunction("opens the same centred card from the icon form in a wide window", function()
			-- upvalues: setup (upval), _Vector2 (copy), anchorFrame (copy), ActFunction (upval), settleSpring (upval), ExpectFunction (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), cardWidth (copy), insetOf (copy)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = anchorFrame(400, 0, 40)
			local v2 = nil
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), v2 (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), v2 (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = v2 ~= nil,
								room = if v2 then v2.room else 0,
								fieldHeight = if v2 then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			settleSpring(function()
				-- upvalues: ExpectFunction (upval), SpotlightSurfaceByTestId (copy), _Vector2 (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), cardWidth (upval), SpotlightFieldByTestId (copy), insetOf (upval), SetupResult (copy)
				local X = _Vector2.X
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X).toBe((X - WholePixelsModule(SpotlightCardWidthModule.of(X, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))) / 2)
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(cardWidth(_Vector2.X))
				ExpectFunction(SpotlightFieldByTestId.AbsoluteSize.X).toBe(WholePixelsModule(SpotlightCardWidthModule.of(_Vector2.X, 1, require(Parent.DesignTokens.getStore)().getTokens(false))) - insetOf(SetupResult) * 2)
			end)
		end)
		ItFunction("opens at its final rect, with no motion from the bar, when no anchor rect exists", function()
			-- upvalues: setup (upval), _Vector2 (copy), ActFunction (upval), ExpectFunction (upval), insetOf (copy), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), settleSpring (upval), cardWidth (copy)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					return {
						actions = {},
						fullScreen = {
							left = 0,
							top = 8,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local v2 = SetupResult.layout.spotlightFieldOf("AnchoredSearch", function()
				return nil
			end)(false)
			ExpectFunction(v2.start).toBeNil()
			local InsetOfResult: number = insetOf(SetupResult)
			local X = _Vector2.X
			ExpectFunction(v2.wide).toEqual({
				y = 8,
				height = 40,
				x = (X - WholePixelsModule(SpotlightCardWidthModule.of(X, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))) / 2 + InsetOfResult,
				width = WholePixelsModule(SpotlightCardWidthModule.of(_Vector2.X, 1, require(Parent.DesignTokens.getStore)().getTokens(false))) - InsetOfResult * 2
			})
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			settleSpring(function()
				-- upvalues: ExpectFunction (upval), SpotlightSurfaceByTestId (copy), cardWidth (upval), _Vector2 (upval)
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(cardWidth(_Vector2.X))
			end)
		end)
		ItFunction("insets the full-screen field by the page's margin for a full-screen Spotlight in a wide window", function()
			-- upvalues: setup (upval), _Vector2 (copy), ActFunction (upval), Parent (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.render(nil, _Vector2)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					return {
						actions = {},
						fullScreen = {
							left = 0,
							top = 8,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("Search", {})
			end)
			local TransientsResultEntry = SetupResult.shell.state.transients(false)[1]
			local Margin: number = require(Parent.AppComposition.getCompositionLayout)().getLayout(false).margin
			local v2 = SetupResult.layout.spotlightFieldOf("Search", function()
				return nil
			end)(false)
			ExpectFunction(SetupResult.layout.presentationOf(TransientsResultEntry.name, TransientsResultEntry.element)(false)).toBe("spotlightFullScreen")
			ExpectFunction(v2.fullScreen).toEqual({ y = 8, height = 40, x = Margin, width = 300 - 2 * Margin })
		end)
		DescribeFunction("in an app area narrower than the card and its margins", function()
			-- upvalues: setup (upval), config (copy), anchorFrame (copy), ActFunction (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), ItFunction (upval), ExpectFunction (upval)
			local function wideRectIn(X, Left, Right)
				-- upvalues: setup (upval), config (upval), anchorFrame (upval), ActFunction (upval)
				local SetupResult = setup(nil, { top = 0, bottom = 0, left = Left, right = Right })
				SetupResult.render(nil, Vector2.new(X, 900))
				local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
				ActFunction(function()
					-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
					SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
						-- upvalues: AnchorFrameResult (upval), config (upval)
						return {
							actions = {
								search = {
									frame = AnchorFrameResult,
									isInline = config ~= nil,
									room = if config then config.room else 0,
									fieldHeight = if config then 40 else nil
								}
							},
							fullScreen = {
								left = 0,
								top = 0,
								width = 300,
								height = 40,
								isInline = false,
								room = 0
							}
						}
					end)
				end)
				local v2 = SetupResult.layout.spotlightFieldOf("AnchoredSearch", function()
					return { x = 100, y = 20, width = 300, height = 40 }
				end)(false)
				
				return v2.wide, v2.cardInsets.left
			end
			
			local function _(p2: number, p3: number)
				-- upvalues: WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval)
				local Smallest = math.min(WholePixelsModule(SpotlightCardWidthModule.of(p2, 1, require(Parent.DesignTokens.getStore)().getTokens(false))), p2 - p3 * 2)
				
				return {
					y = 20,
					height = 40,
					x = (p2 - Smallest) / 2 + p3,
					width = Smallest - p3 * 2
				}
			end
			
			ItFunction("is the rule's width in the area, the field inside it, centred", function()
				-- upvalues: wideRectIn (copy), ExpectFunction (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval)
				local WideRectInResult, WideRectInResult2 = wideRectIn(610, 40, 40)
				local ToEqualFunction: (any) -> () = ExpectFunction(WideRectInResult).toEqual
				local Smallest = math.min(WholePixelsModule(SpotlightCardWidthModule.of(530, 1, require(Parent.DesignTokens.getStore)().getTokens(false))), 530 - WideRectInResult2 * 2)
				ToEqualFunction({
					y = 20,
					height = 40,
					x = (530 - Smallest) / 2 + WideRectInResult2,
					width = Smallest - WideRectInResult2 * 2
				})
			end)
			ItFunction("is the area less a margin each side where the rule is wider than that", function()
				-- upvalues: wideRectIn (copy), ExpectFunction (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval)
				local WideRectInResult, WideRectInResult2 = wideRectIn(601, 12, 13)
				local ToEqualFunction: (any) -> () = ExpectFunction(WideRectInResult).toEqual
				local Smallest = math.min(WholePixelsModule(SpotlightCardWidthModule.of(576, 1, require(Parent.DesignTokens.getStore)().getTokens(false))), 576 - WideRectInResult2 * 2)
				ToEqualFunction({
					y = 20,
					height = 40,
					x = (576 - Smallest) / 2 + WideRectInResult2,
					width = Smallest - WideRectInResult2 * 2
				})
			end)
		end)
		ItFunction("is full screen below the Medium breakpoint, whatever form the anchor draws", function()
			-- upvalues: setup (upval), anchorFrame (copy), ActFunction (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, Vector2.new(500, 900))
			local config = { left = 50, top = 20, width = 400, room = 400 }
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightAnchoredSearchByTestId = RenderResult.getByTestId("Spotlight-AnchoredSearch")
			task.wait()
			ExpectFunction(RenderResult.getByTestId("SpotlightSurface").AbsoluteSize).toEqual(SpotlightAnchoredSearchByTestId.AbsoluteSize)
		end)
		ItFunction("follows the anchor as it changes between the icon and the bar, the card centred on the window each time", function()
			-- upvalues: setup (upval), _Vector2 (copy), anchorFrame (copy), ActFunction (upval), settleSpring (upval), ExpectFunction (upval), cardWidth (copy), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval), config (copy)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = anchorFrame(400, 0, 40)
			local v2 = nil
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), v2 (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), v2 (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = v2 ~= nil,
								room = if v2 then v2.room else 0,
								fieldHeight = if v2 then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			settleSpring(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval), cardWidth (upval), _Vector2 (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval)
				local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(cardWidth(_Vector2.X))
				local X = _Vector2.X
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X).toBe((X - WholePixelsModule(SpotlightCardWidthModule.of(X, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))) / 2)
			end)
			local AnchorFrameResult1 = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult1 (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult1 (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult1,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			settleSpring(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval), cardWidth (upval), _Vector2 (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), Parent (upval)
				local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize.X).toBe(cardWidth(_Vector2.X))
				local X = _Vector2.X
				ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.X).toBe((X - WholePixelsModule(SpotlightCardWidthModule.of(X, 1, require(Parent.DesignTokens.getStore)().getTokens(false)))) / 2)
			end)
		end)
		DescribeFunction("under a device notch (the gui already excludes the safe area)", function()
			-- upvalues: ItFunction (upval), setup (upval), ActFunction (upval), settleSpring (upval), Parent (upval), ExpectFunction (upval), anchorFrame (copy)
			local list = {
				{
					name = "portrait",
					window = Vector2.new(400, 777),
					safe = {
						left = 0,
						top = 62,
						right = 0,
						bottom = 34,
						coreUiTop = 0
					}
				},
				{
					name = "landscape",
					window = Vector2.new(580, 381),
					safe = {
						left = 62,
						top = 20,
						right = 62,
						bottom = 0,
						coreUiTop = 0
					}
				}
			}
			
			for _, value in list do
				ItFunction(`{value.name}: the open full-screen field keeps the header row's rect and the surface fills the window`, function()
					-- upvalues: setup (upval), value (copy), ActFunction (upval), settleSpring (upval), Parent (upval), ExpectFunction (upval)
					local SetupResult = setup(value.safe)
					local RenderResult = SetupResult.render(nil, value.window)
					ActFunction(function()
						-- upvalues: SetupResult (copy)
						SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
							return {
								actions = {
									search = {
										left = 256,
										top = 8,
										width = 40,
										height = 40,
										isInline = false,
										room = 0
									}
								},
								fullScreen = {
									left = 60,
									top = 8,
									width = 328,
									height = 40,
									isInline = false,
									room = 0
								}
							}
						end)
					end)
					ActFunction(function()
						-- upvalues: SetupResult (copy)
						SetupResult.shell.navigation.navigate("AnchoredSearch", {})
					end)
					local SpotlightAnchoredSearchByTestId = RenderResult.getByTestId("Spotlight-AnchoredSearch")
					local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
					local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
					settleSpring(function()
						-- upvalues: SpotlightAnchoredSearchByTestId (copy), Parent (upval), ExpectFunction (upval), SpotlightFieldByTestId (copy), SpotlightSurfaceByTestId (copy)
						local AbsolutePosition = SpotlightAnchoredSearchByTestId.AbsolutePosition
						ExpectFunction(SpotlightFieldByTestId.AbsolutePosition - AbsolutePosition).toEqual(Vector2.new(60 + require(Parent.AppComposition.getCompositionLayout)().getLayout(false).margin, 8))
						ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition).toEqual(AbsolutePosition)
						ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize).toEqual(SpotlightAnchoredSearchByTestId.AbsoluteSize)
					end)
				end)
			end
			ItFunction("at the landscape notch a tall contained panel is clamped to the gui, the insets lying outside it", function()
				-- upvalues: list (copy), setup (upval), anchorFrame (upval), ActFunction (upval), settleSpring (upval), ExpectFunction (upval)
				local _Vector2 = Vector2.new(749, 381)
				local SetupResult = setup(list[2].safe)
				local RenderResult = SetupResult.render(nil, _Vector2)
				local config = { left = 100, top = 100, width = 400, room = 500 }
				local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
				ActFunction(function()
					-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
					SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
						-- upvalues: AnchorFrameResult (upval), config (upval)
						return {
							actions = {
								search = {
									frame = AnchorFrameResult,
									isInline = config ~= nil,
									room = if config then config.room else 0,
									fieldHeight = if config then 40 else nil
								}
							},
							fullScreen = {
								left = 0,
								top = 0,
								width = 300,
								height = 40,
								isInline = false,
								room = 0
							}
						}
					end)
				end)
				ActFunction(function()
					-- upvalues: SetupResult (copy)
					SetupResult.shell.navigation.navigate("AnchoredSearch", {})
				end)
				local SpotlightAnchoredSearchByTestId = RenderResult.getByTestId("Spotlight-AnchoredSearch")
				local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
				settleSpring(function()
					-- upvalues: ExpectFunction (upval), SetupResult (copy), _Vector2 (copy), SpotlightSurfaceByTestId (copy), SpotlightAnchoredSearchByTestId (copy)
					ExpectFunction(SetupResult.layout.guiSize(false)).toEqual(_Vector2)
					ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.Y + SpotlightSurfaceByTestId.AbsoluteSize.Y).toBe(SpotlightAnchoredSearchByTestId.AbsolutePosition.Y + _Vector2.Y)
				end)
			end)
		end)
		
		local function openToRest(p2, p3)
			-- upvalues: Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), runToRest (upval), WaitUntilModule (upval), OtterModule (upval)
			local P30 = p3 or "AnchoredSearch"
			Signal2(p2)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy), P30 (copy)
				SetupResult.shell.navigation.navigate(P30, {})
			end)
			local ByTestId = RenderResult.getByTestId(`Spotlight-{P30}`)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local RunToRestResult = runToRest(SpotlightSurfaceByTestId)
			WaitUntilModule(function(): boolean
				-- upvalues: SetupResult (copy)
				return SetupResult.layout.spotlightRestHeightOf("AnchoredSearch") ~= nil
			end, "the open spring rests", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end)
			
			return SetupResult, ByTestId, SpotlightSurfaceByTestId, RunToRestResult, RenderResult
		end
		
		local _ = function(p2)
			-- upvalues: Resolved2 (upval), openToRest (copy)
			Resolved2("Loading")
			
			return openToRest(p2)
		end
		
		local _ = function(p2)
			-- upvalues: ActFunction (upval), Signal2 (upval), Resolved2 (upval)
			ActFunction(function()
				-- upvalues: Signal2 (upval), p2 (copy), Resolved2 (upval)
				Signal2(p2)
				Resolved2("Resolved")
			end)
		end
		
		ItFunction("keeps the card spring-driven at rest: the open spring's last height is its rest height", function()
			-- upvalues: UserGameSettings (upval), List (upval), openToRest (copy), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local _, _, OpenToRestResult3, OpenToRestResult4 = openToRest(100)
			ExpectFunction(OpenToRestResult3.AutomaticSize).toBe(Enum.AutomaticSize.None)
			ExpectFunction(OpenToRestResult4[#OpenToRestResult4]).toBe(OpenToRestResult4[#OpenToRestResult4 - 20])
		end)
		ItFunction("springs on to the content height when slow data lands, never drawn above the loading height first", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ActFunction (upval), Signal2 (upval), recordUntil (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local _, _, OpenToRestResult3, OpenToRestResult4 = openToRest(100)
			local OpenToRestResultEntry: number = OpenToRestResult4[#OpenToRestResult4]
			local NewOpenToRestResultEntry = OpenToRestResultEntry + 200
			local v2 = 300
			ActFunction(function()
				-- upvalues: Signal2 (upval), v2 (copy), Resolved2 (upval)
				Signal2(v2)
				Resolved2("Resolved")
			end)
			local RecordUntilResult = recordUntil(OpenToRestResult3, function(p2): boolean
				-- upvalues: NewOpenToRestResultEntry (copy)
				return p2 == NewOpenToRestResultEntry
			end)
			ExpectFunction(RecordUntilResult[1]).toBe(OpenToRestResultEntry)
			local v3 = false
			
			for i = 2, #RecordUntilResult do
				ExpectFunction(RecordUntilResult[i - 1] <= RecordUntilResult[i]).toBe(true)
				ExpectFunction(RecordUntilResult[i] <= NewOpenToRestResultEntry).toBe(true)
				v3 = v3 or OpenToRestResultEntry < RecordUntilResult[i] and RecordUntilResult[i] < NewOpenToRestResultEntry
			end
			ExpectFunction(v3).toBe(true)
			ExpectFunction(OpenToRestResult3.AutomaticSize).toBe(Enum.AutomaticSize.None)
		end)
		ItFunction("one height spring: data landing at 30% of the open re-targets it, moving on with no settle-then-move", function()
			-- upvalues: UserGameSettings (upval), List (upval), openToRest (copy), ReactTestingLibraryModule (upval), Tbl (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), WaitUntilModule (upval), OtterModule (upval), ExpectFunction (upval), recordUntil (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local _, _, _, OpenToRestResult4 = openToRest(100)
			local OpenToRestResultEntry: number = OpenToRestResult4[#OpenToRestResult4]
			local NewOpenToRestResultEntry = OpenToRestResultEntry + 200
			ReactTestingLibraryModule.cleanup()
			table.clear(Tbl)
			Signal2(100)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local Y = SpotlightSurfaceByTestId.AbsoluteSize.Y
			local List1 = {}
			WaitUntilModule(function(): boolean
				-- upvalues: List1 (copy), Y (copy)
				return #List1 >= 1 and List1[#List1] < Y
			end, "the card shows", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval), List1 (copy), SpotlightSurfaceByTestId (copy)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				table.insert(List1, SpotlightSurfaceByTestId.AbsoluteSize.Y)
			end)
			local Entry = List1[#List1]
			WaitUntilModule(function(): boolean
				-- upvalues: List1 (copy), Entry (copy), OpenToRestResultEntry (copy)
				return Entry + (OpenToRestResultEntry - Entry) * 0.3 <= List1[#List1]
			end, "the open reaches 30%", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval), List1 (copy), SpotlightSurfaceByTestId (copy)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				table.insert(List1, SpotlightSurfaceByTestId.AbsoluteSize.Y)
			end)
			ExpectFunction(List1[#List1] < OpenToRestResultEntry).toBe(true)
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(300)
			end)
			local RecordUntilResult = recordUntil(SpotlightSurfaceByTestId, function(p2): boolean
				-- upvalues: NewOpenToRestResultEntry (copy)
				return p2 == NewOpenToRestResultEntry
			end)
			local Entry1 = List1[#List1]
			ExpectFunction(RecordUntilResult[1]).toBe(Entry1)
			
			for i = 2, #RecordUntilResult do
				local RecordUntilResultEntry = RecordUntilResult[i]
				ExpectFunction(RecordUntilResultEntry <= NewOpenToRestResultEntry).toBe(true)
				
				if RecordUntilResultEntry < NewOpenToRestResultEntry then
					ExpectFunction(Entry1 < RecordUntilResultEntry).toBe(true)
				end
				Entry1 = RecordUntilResultEntry
			end
		end)
		
		local function closeAnchored(p2)
			-- upvalues: ActFunction (upval), WaitUntilModule (upval), OtterModule (upval)
			ActFunction(function()
				-- upvalues: p2 (copy)
				p2.shell.commands.handleBackButton()
			end)
			WaitUntilModule(function(): boolean
				-- upvalues: p2 (copy)
				return #p2.layout.closingSpotlights(false) == 0
			end, "the close finishes", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end)
		end
		
		ItFunction("stores no rest height while the page's body replacement shows", function()
			-- upvalues: UserGameSettings (upval), List (upval), Signal2_1 (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), runToRest (upval), WaitUntilModule (upval), OtterModule (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Signal2_1(true)
			Signal2(100)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local TransientsResultEntry = SetupResult.shell.state.transients(false)[1]
			local Reveal = SetupResult.layout.transientPresentation.spotlight(TransientsResultEntry.key, TransientsResultEntry.name).reveal
			local ExtentMotionFunction = Reveal.extentMotion
			local Flag = false
			
			function Reveal.extentMotion(p2)
				-- upvalues: Flag (ref), ExtentMotionFunction (copy)
				if not p2 then
					Flag = true
				end
				ExtentMotionFunction(p2)
			end
			
			runToRest(SpotlightSurfaceByTestId)
			WaitUntilModule(function()
				-- upvalues: Flag (ref)
				return Flag
			end, "the open motion reports its rest", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end)
			ExpectFunction(SetupResult.layout.spotlightRestHeightOf("AnchoredSearch")).toBe(nil)
		end)
		ItFunction("reopens with late data at the height the last open rested at, and stays when the data lands at that height", function()
			-- upvalues: UserGameSettings (upval), List (upval), openToRest (copy), ExpectFunction (upval), closeAnchored (copy), Resolved2 (upval), ActFunction (upval), runToRest (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local OpenToRestResult, _, _, OpenToRestResult4, OpenToRestResult5 = openToRest(100)
			local OpenToRestResultEntry = OpenToRestResult4[#OpenToRestResult4]
			ExpectFunction(OpenToRestResult.layout.spotlightRestHeightOf("AnchoredSearch")).toBe(OpenToRestResultEntry)
			closeAnchored(OpenToRestResult)
			Resolved2("Loading")
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy)
				OpenToRestResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = OpenToRestResult5.getByTestId("SpotlightSurface")
			local Y = SpotlightSurfaceByTestId.AbsoluteSize.Y
			local v4 = false
			local RunToRestResult = runToRest(SpotlightSurfaceByTestId, function()
				-- upvalues: v4 (ref), SpotlightSurfaceByTestId (copy), Y (copy)
				v4 = v4 or SpotlightSurfaceByTestId.AbsoluteSize.Y < Y
			end)
			ExpectFunction(v4).toBe(true)
			ExpectFunction(RunToRestResult[#RunToRestResult]).toBe(OpenToRestResultEntry)
			ActFunction(function()
				-- upvalues: Resolved2 (upval)
				Resolved2("Resolved")
			end)
			
			for _, value in runToRest(SpotlightSurfaceByTestId) do
				ExpectFunction(value).toBe(OpenToRestResultEntry)
			end
		end)
		ItFunction("opens toward the remembered height while the data is late, then springs on when it lands taller", function()
			-- upvalues: UserGameSettings (upval), List (upval), openToRest (copy), closeAnchored (copy), Resolved2 (upval), Signal2 (upval), ActFunction (upval), runToRest (upval), ExpectFunction (upval), recordUntil (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local OpenToRestResult, _, _, OpenToRestResult4, OpenToRestResult5 = openToRest(100)
			local OpenToRestResultEntry = OpenToRestResult4[#OpenToRestResult4]
			closeAnchored(OpenToRestResult)
			Resolved2("Loading")
			Signal2(300)
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy)
				OpenToRestResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = OpenToRestResult5.getByTestId("SpotlightSurface")
			local RunToRestResult = runToRest(SpotlightSurfaceByTestId)
			ExpectFunction(RunToRestResult[#RunToRestResult]).toBe(OpenToRestResultEntry)
			ActFunction(function()
				-- upvalues: Resolved2 (upval)
				Resolved2("Resolved")
			end)
			local RecordUntilResult = recordUntil(SpotlightSurfaceByTestId, function(p2): boolean
				-- upvalues: OpenToRestResultEntry (copy)
				return p2 == OpenToRestResultEntry + 200
			end)
			ExpectFunction(RecordUntilResult[1]).toBe(OpenToRestResultEntry)
			
			for i = 2, #RecordUntilResult do
				ExpectFunction(RecordUntilResult[i - 1] <= RecordUntilResult[i]).toBe(true)
			end
			runToRest(SpotlightSurfaceByTestId)
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(100)
			end)
			local RunToRestResult1 = runToRest(SpotlightSurfaceByTestId)
			ExpectFunction(RunToRestResult1[#RunToRestResult1]).toBe(OpenToRestResultEntry)
			
			for _, value in RunToRestResult1 do
				ExpectFunction(value == OpenToRestResultEntry + 200 or value == OpenToRestResultEntry).toBe(true)
			end
		end)
		ItFunction("springs down when slow data lands shorter, never drawn below the final height first", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ActFunction (upval), Signal2 (upval), recordUntil (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local _, _, OpenToRestResult3, OpenToRestResult4 = openToRest(300)
			local OpenToRestResultEntry: number = OpenToRestResult4[#OpenToRestResult4]
			local OpenToRestResultEntryDelta = OpenToRestResultEntry - 200
			local v5 = 100
			ActFunction(function()
				-- upvalues: Signal2 (upval), v5 (copy), Resolved2 (upval)
				Signal2(v5)
				Resolved2("Resolved")
			end)
			local RecordUntilResult = recordUntil(OpenToRestResult3, function(p2): boolean
				-- upvalues: OpenToRestResultEntryDelta (copy)
				return p2 == OpenToRestResultEntryDelta
			end)
			ExpectFunction(RecordUntilResult[1]).toBe(OpenToRestResultEntry)
			local v6 = false
			
			for i = 2, #RecordUntilResult do
				ExpectFunction(RecordUntilResult[i] <= RecordUntilResult[i - 1]).toBe(true)
				ExpectFunction(OpenToRestResultEntryDelta <= RecordUntilResult[i]).toBe(true)
				v6 = v6 or RecordUntilResult[i] < OpenToRestResultEntry and OpenToRestResultEntryDelta < RecordUntilResult[i]
			end
			ExpectFunction(v6).toBe(true)
		end)
		ItFunction("ends a page taller than the window with the card's bottom at the window's, on every frame", function()
			-- upvalues: UserGameSettings (upval), List (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), runToRest (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Signal2(5000)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local NewY = RenderResult.getByTestId("Spotlight-AnchoredSearch").AbsolutePosition.Y + _Vector2.Y
			runToRest(SpotlightSurfaceByTestId, function()
				-- upvalues: SpotlightSurfaceByTestId (copy), ExpectFunction (upval), NewY (copy)
				if SpotlightSurfaceByTestId.AutomaticSize == Enum.AutomaticSize.None then
					ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.Y + SpotlightSurfaceByTestId.AbsoluteSize.Y <= NewY).toBe(true)
				end
			end)
			ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.Y + SpotlightSurfaceByTestId.AbsoluteSize.Y).toBe(NewY)
		end)
		
		for _, value in { 5000, 100, 300 } do
			ItFunction(`ends the page's scroller at the card's bottom at rest, for a {value} px page`, function()
				-- upvalues: UserGameSettings (upval), List (upval), openToRest (copy), value (copy), ExpectFunction (upval)
				local ReducedMotion = UserGameSettings.ReducedMotion
				UserGameSettings.ReducedMotion = false
				table.insert(List, function()
					-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
					UserGameSettings.ReducedMotion = ReducedMotion
				end)
				local _, _, OpenToRestResult3, _, OpenToRestResult5 = openToRest(value)
				local PageScrollerByTestId = OpenToRestResult5.getByTestId("PageScroller")
				ExpectFunction(PageScrollerByTestId.AbsolutePosition.Y + PageScrollerByTestId.AbsoluteSize.Y).toBe(OpenToRestResult3.AbsolutePosition.Y + OpenToRestResult3.AbsoluteSize.Y)
			end)
		end
		ItFunction("clamps slow data taller than the window to the window, never beyond it on a frame", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), _Vector2 (copy), ActFunction (upval), Signal2 (upval), recordUntil (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local _, OpenToRestResult2, OpenToRestResult3 = openToRest(100)
			local NewY = OpenToRestResult2.AbsolutePosition.Y + _Vector2.Y
			local v7 = 5000
			ActFunction(function()
				-- upvalues: Signal2 (upval), v7 (copy), Resolved2 (upval)
				Signal2(v7)
				Resolved2("Resolved")
			end)
			local RecordUntilResult = recordUntil(OpenToRestResult3, function(p2): boolean
				-- upvalues: OpenToRestResult3 (copy), NewY (copy)
				return OpenToRestResult3.AbsolutePosition.Y + p2 == NewY
			end)
			
			for _, value in RecordUntilResult do
				ExpectFunction(OpenToRestResult3.AbsolutePosition.Y + value <= NewY).toBe(true)
			end
			ExpectFunction(#RecordUntilResult > 2).toBe(true)
		end)
		ItFunction("springs down from the window's height, not from the content's, when tall slow data lands shorter", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ExpectFunction (upval), _Vector2 (copy), ActFunction (upval), Signal2 (upval), recordUntil (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local _, OpenToRestResult2, OpenToRestResult3, OpenToRestResult4 = openToRest(5000)
			local OpenToRestResultEntry = OpenToRestResult4[#OpenToRestResult4]
			ExpectFunction(OpenToRestResult3.AbsolutePosition.Y + OpenToRestResultEntry).toBe(OpenToRestResult2.AbsolutePosition.Y + _Vector2.Y)
			local v8 = 300
			ActFunction(function()
				-- upvalues: Signal2 (upval), v8 (copy), Resolved2 (upval)
				Signal2(v8)
				Resolved2("Resolved")
			end)
			local RecordUntilResult = recordUntil(OpenToRestResult3, function(p2): boolean
				-- upvalues: OpenToRestResultEntry (copy)
				return p2 < OpenToRestResultEntry - 200
			end)
			ExpectFunction(RecordUntilResult[1]).toBe(OpenToRestResultEntry)
			ExpectFunction(RecordUntilResult[2] < OpenToRestResultEntry).toBe(true)
		end)
		ItFunction("derives the panel's max height in the root layout, from the app area and the field's rects", function()
			-- upvalues: setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightFieldOfResult = SetupResult.layout.spotlightFieldOf(SetupResult.shell.state.transients(false)[1].name, function()
				return nil
			end)
			local SpotlightPanelMaxHeightOfResult = SetupResult.layout.spotlightPanelMaxHeightOf(SpotlightFieldOfResult)
			
			for _, value in { _Vector2, Vector2.new(1200, 700) } do
				ActFunction(function()
					-- upvalues: SetupResult (copy), value (copy)
					SetupResult.display.setViewportSize(value)
				end)
				local SpotlightFieldOfResultResult = SpotlightFieldOfResult(false)
				ExpectFunction(SpotlightPanelMaxHeightOfResult(false)).toBe(SetupResult.layout.appArea(false).height - (math.round(SpotlightFieldOfResultResult.wide.y) - math.round(SpotlightFieldOfResultResult.cardInsets.top)))
			end
		end)
		ItFunction("gives a contained card's page the room between its top and the card's bottom, open at its anchor", function()
			-- upvalues: UserGameSettings (upval), List (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), runToRest (upval), Tbl (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Signal2(5000)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("ContextAnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			runToRest(SpotlightSurfaceByTestId)
			local HeightFunction = Tbl[SetupResult.shell.state.transients(false)[1].name].height
			local YDelta = RenderResult.getByTestId("PageScroller").AbsolutePosition.Y - 40
			ExpectFunction(HeightFunction(false) > 0).toBe(true)
			ExpectFunction(HeightFunction(false)).toBe(SpotlightSurfaceByTestId.AbsolutePosition.Y + SpotlightSurfaceByTestId.AbsoluteSize.Y - YDelta)
		end)
		ItFunction("gives a contained card's page the same height on the card's first frame as at rest", function()
			-- upvalues: UserGameSettings (upval), List (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), Tbl (upval), runToRest (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Signal2(5000)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("ContextAnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local HeightFunction = Tbl[SetupResult.shell.state.transients(false)[1].name].height
			local HeightResult = HeightFunction(false)
			runToRest(SpotlightSurfaceByTestId)
			ExpectFunction(HeightResult > 0).toBe(true)
			ExpectFunction(HeightFunction(false)).toBe(HeightResult)
		end)
		ItFunction("retargets the clamp when the window resizes while the card is shown", function()
			-- upvalues: UserGameSettings (upval), List (upval), openToRest (copy), ActFunction (upval), _Vector2 (copy), runToRest (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local OpenToRestResult, OpenToRestResult2, OpenToRestResult3 = openToRest(5000)
			local Y: number = OpenToRestResult2.AbsolutePosition.Y
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 700))
			end)
			runToRest(OpenToRestResult3)
			ExpectFunction(OpenToRestResult3.AbsolutePosition.Y + OpenToRestResult3.AbsoluteSize.Y).toBe(Y + 700)
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 1000))
			end)
			runToRest(OpenToRestResult3)
			ExpectFunction(OpenToRestResult3.AbsolutePosition.Y + OpenToRestResult3.AbsoluteSize.Y).toBe(Y + 1000)
		end)
		ItFunction("sets the card's height at once when the window resizes, with no spring frames", function()
			-- upvalues: UserGameSettings (upval), List (upval), openToRest (copy), ActFunction (upval), _Vector2 (copy), ExpectFunction (upval), runToRest (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local OpenToRestResult, OpenToRestResult2, OpenToRestResult3 = openToRest(5000)
			local Y = OpenToRestResult2.AbsolutePosition.Y
			
			for _, value in { 700, 1000, 600 } do
				ActFunction(function()
					-- upvalues: OpenToRestResult (copy), _Vector2 (upval), value (copy)
					OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, value))
				end)
				task.wait()
				local YDelta = Y + value - OpenToRestResult3.AbsolutePosition.Y
				ExpectFunction(OpenToRestResult3.AbsoluteSize.Y).toBe(YDelta)
				
				for _, value1 in runToRest(OpenToRestResult3) do
					ExpectFunction(value1).toBe(YDelta)
				end
			end
		end)
		ItFunction("sets the card's height at once when a window width change re-lays out the page, with no spring frames", function()
			-- upvalues: UserGameSettings (upval), List (upval), Flag1 (upval), openToRest (copy), ActFunction (upval), _Vector2 (copy), runToRest (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Flag1 = true
			local OpenToRestResult, _, OpenToRestResult3, OpenToRestResult4 = openToRest(0)
			local OpenToRestResultEntry = OpenToRestResult4[#OpenToRestResult4]
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(1100, _Vector2.Y))
			end)
			local RunToRestResult = runToRest(OpenToRestResult3)
			local RunToRestResultEntry = RunToRestResult[#RunToRestResult]
			ExpectFunction(RunToRestResultEntry).never.toBe(OpenToRestResultEntry)
			
			for _, value in RunToRestResult do
				ExpectFunction(value == OpenToRestResultEntry or value == RunToRestResultEntry).toBe(true)
			end
		end)
		
		local _ = function(p2)
			return p2.getByTestId("SpotlightCardShadow").Parent
		end
		
		local function cardLook(RenderResult)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local Smallest = 1
			
			for _, UIShadow in RenderResult.getByTestId("SpotlightCardShadow"):GetChildren() do
				if UIShadow.ClassName == "UIShadow" then
					Smallest = math.min(Smallest, UIShadow.Transparency)
				end
			end
			return {
				fill = SpotlightSurfaceByTestId.BackgroundTransparency,
				stroke = SpotlightSurfaceByTestId:FindFirstChildOfClass("UIStroke").Transparency,
				shadow = Smallest
			}
		end
		
		ItFunction("fades the card in over the opening, each layer only clearing less, to the open look at rest", function()
			-- upvalues: UserGameSettings (upval), List (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), runToRest (upval), cardLook (copy), ExpectFunction (upval), Parent (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Signal2(300)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local List1 = {}
			local Parent1 = RenderResult.getByTestId("SpotlightCardShadow").Parent
			runToRest(RenderResult.getByTestId("SpotlightSurface"), function()
				-- upvalues: Parent1 (copy), List1 (copy), cardLook (upval), RenderResult (copy)
				if Parent1.Visible then
					table.insert(List1, (cardLook(RenderResult)))
				end
			end)
			ExpectFunction(#List1 > 1).toBe(true)
			local Color = require(Parent.DesignTokens.getStore)().getTokens(false).Color
			
			local function _(X)
				return Vector3.new(X, 0, 0).X
			end
			
			local Entry = List1[#List1]
			ExpectFunction(Entry.fill).toBe(Vector3.new(Color.Surface.Surface_100.Transparency, 0, 0).X)
			ExpectFunction(Entry.stroke).toBe(Vector3.new(Color.Stroke.Default.Transparency, 0, 0).X)
			ExpectFunction(Entry.shadow < 1).toBe(true)
			local Entry1 = List1[1]
			ExpectFunction(Entry.fill < Entry1.fill).toBe(true)
			ExpectFunction(Entry.stroke < Entry1.stroke).toBe(true)
			ExpectFunction(Entry.shadow < Entry1.shadow).toBe(true)
			
			for i = 2, #List1 do
				ExpectFunction(List1[i].fill <= List1[i - 1].fill).toBe(true)
				ExpectFunction(List1[i].stroke <= List1[i - 1].stroke).toBe(true)
				ExpectFunction(List1[i].shadow <= List1[i - 1].shadow).toBe(true)
			end
		end)
		ItFunction("fades a card closed mid-open from its look at the close, never popping toward clear", function()
			-- upvalues: UserGameSettings (upval), List (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), WaitUntilModule (upval), cardLook (copy), OtterModule (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Signal2(300)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			WaitUntilModule(function(): boolean
				-- upvalues: RenderResult (copy), config (upval), cardLook (upval)
				local SpotlightField = RenderResult.queryByTestId("SpotlightField")
				local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
				
				return SpotlightField ~= nil and (config.width < SpotlightField.AbsoluteSize.X and (SpotlightSurface ~= nil and (RenderResult.getByTestId("SpotlightCardShadow").Parent.Visible and cardLook(RenderResult).fill < 1)))
			end, "the open spring has started and the card is drawing in", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end)
			local CardLookResult = cardLook(RenderResult)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.commands.handleBackButton()
			end)
			ExpectFunction((cardLook(RenderResult))).toEqual(CardLookResult)
			local Fills = { CardLookResult.fill }
			WaitUntilModule(function(): boolean
				-- upvalues: SetupResult (copy)
				return #SetupResult.layout.closingSpotlights(false) == 0
			end, "the close finishes", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval), RenderResult (copy), Fills (copy), cardLook (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				
				if RenderResult.queryByTestId("SpotlightSurface") ~= nil then
					table.insert(Fills, cardLook(RenderResult).fill)
				end
			end)
			
			for i = 2, #Fills do
				ExpectFunction(Fills[i - 1] <= Fills[i]).toBe(true)
			end
			ExpectFunction(CardLookResult.fill < Fills[#Fills]).toBe(true)
		end)
		ItFunction("still springs on to the content height when slow data lands after a resize during the opening", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ActFunction (upval), _Vector2 (copy), runToRest (upval), ExpectFunction (upval), Signal2 (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local OpenToRestResult, OpenToRestResult2, OpenToRestResult3 = openToRest(5000)
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 700))
			end)
			runToRest(OpenToRestResult3)
			local YDelta = OpenToRestResult2.AbsolutePosition.Y + 700 - OpenToRestResult3.AbsolutePosition.Y
			ExpectFunction(OpenToRestResult3.AbsoluteSize.Y).toBe(YDelta)
			local v8 = 100
			ActFunction(function()
				-- upvalues: Signal2 (upval), v8 (copy), Resolved2 (upval)
				Signal2(v8)
				Resolved2("Resolved")
			end)
			task.wait()
			local List1 = { OpenToRestResult3.AbsoluteSize.Y }
			
			for _, value in runToRest(OpenToRestResult3) do
				table.insert(List1, value)
			end
			local Entry = List1[#List1]
			ExpectFunction(List1[1]).toBe(YDelta)
			ExpectFunction(Entry < YDelta).toBe(true)
			local v9 = false
			
			for _, value1 in List1 do
				v9 = v9 or value1 < YDelta and Entry < value1
			end
			ExpectFunction(v9).toBe(true)
		end)
		
		local _ = function(List, p2: number, p3: number): boolean
			local Smallest = math.min(p2, p3)
			local Largest = math.max(p2, p3)
			
			for _, value in List do
				if Smallest < value and value < Largest then
					return true
				end
			end
			return false
		end
		
		ItFunction("springs once: slow data landing springs, a content change after the opening sets at once", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ActFunction (upval), Signal2 (upval), recordUntil (upval), ExpectFunction (upval), runToRest (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local _, _, OpenToRestResult3, OpenToRestResult4 = openToRest(100)
			local OpenToRestResultEntry: number = OpenToRestResult4[#OpenToRestResult4]
			local NewOpenToRestResultEntry = OpenToRestResultEntry + 200
			local v10 = 300
			ActFunction(function()
				-- upvalues: Signal2 (upval), v10 (copy), Resolved2 (upval)
				Signal2(v10)
				Resolved2("Resolved")
			end)
			local Smallest = math.min(OpenToRestResultEntry, NewOpenToRestResultEntry)
			local Largest = math.max(OpenToRestResultEntry, NewOpenToRestResultEntry)
			local Flag = false
			
			for _, value in recordUntil(OpenToRestResult3, function(p4): boolean
				-- upvalues: NewOpenToRestResultEntry (copy)
				return p4 == NewOpenToRestResultEntry
			end) do
				if Smallest < value and value < Largest then
					Flag = true
					break
				end
			end
			ExpectFunction(Flag).toBe(true)
			runToRest(OpenToRestResult3)
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(100)
			end)
			local RunToRestResult = runToRest(OpenToRestResult3)
			ExpectFunction(RunToRestResult[#RunToRestResult]).toBe(OpenToRestResultEntry)
			
			for _, value1 in RunToRestResult do
				ExpectFunction(value1 == NewOpenToRestResultEntry or value1 == OpenToRestResultEntry).toBe(true)
			end
		end)
		ItFunction("springs when the data lays out frames after its status leaves Loading while the card rests", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ActFunction (upval), StepFramesModule (upval), OtterModule (upval), Signal2 (upval), recordUntil (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local _, _, OpenToRestResult3, OpenToRestResult4 = openToRest(100)
			local OpenToRestResultEntry: number = OpenToRestResult4[#OpenToRestResult4]
			local NewOpenToRestResultEntry = OpenToRestResultEntry + 200
			ActFunction(function()
				-- upvalues: Resolved2 (upval)
				Resolved2("Resolved")
			end)
			StepFramesModule(2, "the page lays its content out two frames after its status", {
				step = function()
					-- upvalues: ActFunction (upval), OtterModule (upval)
					ActFunction(function()
						-- upvalues: OtterModule (upval)
						OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
					end)
					task.wait()
				end
			})
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(300)
			end)
			local RecordUntilResult = recordUntil(OpenToRestResult3, function(p4): boolean
				-- upvalues: NewOpenToRestResultEntry (copy)
				return p4 == NewOpenToRestResultEntry
			end)
			ExpectFunction(RecordUntilResult[1]).toBe(OpenToRestResultEntry)
			local Smallest = math.min(OpenToRestResultEntry, NewOpenToRestResultEntry)
			local Largest = math.max(OpenToRestResultEntry, NewOpenToRestResultEntry)
			local Flag = false
			
			for _, value in RecordUntilResult do
				if Smallest < value and value < Largest then
					Flag = true
					break
				end
			end
			ExpectFunction(Flag).toBe(true)
		end)
		ItFunction("springs when the status leaves Loading in the open spring's tail and the data lays out after its rest", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), Signal2 (upval), setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), WaitUntilModule (upval), OtterModule (upval), ExpectFunction (upval), recordUntil (upval), runToRest (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			Signal2(100)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config ~= nil,
								room = if config then config.room else 0,
								fieldHeight = if config then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local v11 = 0
			local Y = -1
			WaitUntilModule(function(): boolean
				-- upvalues: v11 (ref)
				return v11 >= 2
			end, "the open spring reaches its tail", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval), SpotlightSurfaceByTestId (copy), v11 (ref), Y (ref)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				local Y1 = SpotlightSurfaceByTestId.AbsoluteSize.Y
				v11 = if Y1 == Y then v11 + 1 else 0
				Y = Y1
			end)
			ExpectFunction(SetupResult.layout.spotlightRestHeightOf("AnchoredSearch")).toBe(nil)
			local Y1: number = SpotlightSurfaceByTestId.AbsoluteSize.Y
			local NewY = Y1 + 200
			ActFunction(function()
				-- upvalues: Resolved2 (upval)
				Resolved2("Resolved")
			end)
			WaitUntilModule(function(): boolean
				-- upvalues: SetupResult (copy)
				return SetupResult.layout.spotlightRestHeightOf("AnchoredSearch") ~= nil
			end, "the open spring rests", nil, function()
				-- upvalues: ActFunction (upval), OtterModule (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end)
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(300)
			end)
			local RecordUntilResult = recordUntil(SpotlightSurfaceByTestId, function(p4): boolean
				-- upvalues: NewY (copy)
				return p4 == NewY
			end)
			ExpectFunction(RecordUntilResult[1]).toBe(Y1)
			local Smallest = math.min(Y1, NewY)
			local Largest = math.max(Y1, NewY)
			local Flag = false
			
			for _, value in RecordUntilResult do
				if Smallest < value and value < Largest then
					Flag = true
					break
				end
			end
			ExpectFunction(Flag).toBe(true)
			runToRest(SpotlightSurfaceByTestId)
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(100)
			end)
			local RunToRestResult = runToRest(SpotlightSurfaceByTestId)
			ExpectFunction(RunToRestResult[#RunToRestResult]).toBe(Y1)
			
			for _, value1 in RunToRestResult do
				ExpectFunction(value1 == NewY or value1 == Y1).toBe(true)
			end
		end)
		ItFunction("after data lands at the height the card rests at, the next change springs once and ends the opening", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ActFunction (upval), runToRest (upval), ExpectFunction (upval), _Vector2 (copy), recordUntil (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local OpenToRestResult, OpenToRestResult2, OpenToRestResult3 = openToRest(5000)
			local Y: number = OpenToRestResult2.AbsolutePosition.Y
			local Y1: number = OpenToRestResult3.AbsoluteSize.Y
			ActFunction(function()
				-- upvalues: Resolved2 (upval)
				Resolved2("Resolved")
			end)
			
			for _, value in runToRest(OpenToRestResult3) do
				ExpectFunction(value).toBe(Y1)
			end
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 1000))
			end)
			local YDelta = Y + 1000 - OpenToRestResult3.AbsolutePosition.Y
			local Smallest = math.min(Y1, YDelta)
			local Largest = math.max(Y1, YDelta)
			local Flag = false
			
			for _, value1 in recordUntil(OpenToRestResult3, function(p4): boolean
				-- upvalues: YDelta (copy)
				return p4 == YDelta
			end) do
				if Smallest < value1 and value1 < Largest then
					Flag = true
					break
				end
			end
			ExpectFunction(Flag).toBe(true)
			runToRest(OpenToRestResult3)
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 1100))
			end)
			task.wait()
			local YDelta1 = Y + 1100 - OpenToRestResult3.AbsolutePosition.Y
			ExpectFunction(OpenToRestResult3.AbsoluteSize.Y).toBe(YDelta1)
			
			for _, value2 in runToRest(OpenToRestResult3) do
				ExpectFunction(value2).toBe(YDelta1)
			end
		end)
		ItFunction("keeps springing to the new goal when the window resizes during the opening", function()
			-- upvalues: UserGameSettings (upval), List (upval), Resolved2 (upval), openToRest (copy), ActFunction (upval), _Vector2 (copy), runToRest (upval), recordUntil (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Resolved2("Loading")
			local OpenToRestResult, OpenToRestResult2, OpenToRestResult3 = openToRest(5000)
			local Y: number = OpenToRestResult2.AbsolutePosition.Y
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 700))
			end)
			runToRest(OpenToRestResult3)
			local Y1: number = OpenToRestResult3.AbsoluteSize.Y
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 1000))
			end)
			local YDelta = Y + 1000 - OpenToRestResult3.AbsolutePosition.Y
			local Smallest = math.min(Y1, YDelta)
			local Largest = math.max(Y1, YDelta)
			local Flag = false
			
			for _, value in recordUntil(OpenToRestResult3, function(p4): boolean
				-- upvalues: YDelta (copy)
				return p4 == YDelta
			end) do
				if Smallest < value and value < Largest then
					Flag = true
					break
				end
			end
			ExpectFunction(Flag).toBe(true)
		end)
		ItFunction("sets the card's height at once when one resize changes the window's width and height cap together", function()
			-- upvalues: UserGameSettings (upval), List (upval), Flag1 (upval), openToRest (copy), ActFunction (upval), _Vector2 (copy), runToRest (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Flag1 = true
			local OpenToRestResult, _, OpenToRestResult3 = openToRest(0)
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(1100, _Vector2.Y))
			end)
			local RunToRestResult = runToRest(OpenToRestResult3)
			local RunToRestResultEntry = RunToRestResult[#RunToRestResult]
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy)
				OpenToRestResult.display.setViewportSize(Vector2.new(1100, 400))
			end)
			local RunToRestResult1 = runToRest(OpenToRestResult3)
			local RunToRestResultEntry1 = RunToRestResult1[#RunToRestResult1]
			ExpectFunction(RunToRestResultEntry1 < RunToRestResultEntry).toBe(true)
			ActFunction(function()
				-- upvalues: OpenToRestResult (copy), _Vector2 (upval)
				OpenToRestResult.display.setViewportSize(Vector2.new(_Vector2.X, 800))
			end)
			local RunToRestResult2 = runToRest(OpenToRestResult3)
			local RunToRestResultEntry2 = RunToRestResult2[#RunToRestResult2]
			ExpectFunction(RunToRestResultEntry2 < RunToRestResultEntry).toBe(true)
			
			for _, value in RunToRestResult2 do
				ExpectFunction(value == RunToRestResultEntry1 or (value == RunToRestResultEntry or value == RunToRestResultEntry2)).toBe(true)
			end
		end)
		ItFunction("keeps a full-screen Spotlight at the app area's size on every frame while slow data lands", function()
			-- upvalues: UserGameSettings (upval), List (upval), Signal2 (upval), setup (upval), anchorFrame (copy), ActFunction (upval), ExpectFunction (upval), Callback1 (upval), StepFramesModule (upval), OtterModule (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			Signal2(100)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, Vector2.new(390, 844))
			local AnchorFrameResult = anchorFrame(400, 0, 40)
			local v12 = nil
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), v12 (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), v12 (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = v12 ~= nil,
								room = if v12 then v12.room else 0,
								fieldHeight = if v12 then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightAnchoredSearchByTestId = RenderResult.getByTestId("Spotlight-AnchoredSearch")
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			
			local function expectFillsWindow()
				-- upvalues: ExpectFunction (upval), SpotlightSurfaceByTestId (copy), SpotlightAnchoredSearchByTestId (copy)
				ExpectFunction(SpotlightSurfaceByTestId.AbsoluteSize).toEqual(SpotlightAnchoredSearchByTestId.AbsoluteSize)
			end
			
			Callback1(expectFillsWindow)
			
			for _, value in { 5000, 100 } do
				ActFunction(function()
					-- upvalues: Signal2 (upval), value (copy)
					Signal2(value)
				end)
				StepFramesModule(10, "the full-screen surface fills the window while slow data lands", {
					step = function()
						-- upvalues: ActFunction (upval), OtterModule (upval)
						ActFunction(function()
							-- upvalues: OtterModule (upval)
							OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
						end)
						task.wait()
					end,
					eachFrame = expectFillsWindow
				})
			end
		end)
		ItFunction("lays out with no first-frame shift, the open spring declared and cited", function()
			-- upvalues: CoreGui (upval), List (upval), FindLayoutShiftModule (upval), setup (upval), ActFunction (upval), anchorFrame (copy), ExpectFunction (upval)
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Parent = CoreGui
			table.insert(List, function()
				-- upvalues: ScreenGui (copy)
				ScreenGui:Destroy()
			end)
			ExpectFunction((FindLayoutShiftModule(function(XOffset: number)
				-- upvalues: setup (upval), ScreenGui (copy), ActFunction (upval), anchorFrame (upval)
				local SetupResult = setup()
				local Frame = Instance.new("Frame")
				Frame.Size = UDim2.fromOffset(XOffset, 900)
				Frame.BackgroundTransparency = 1
				Frame.Parent = ScreenGui
				SetupResult.render(nil, Vector2.new(XOffset, 900), Frame)
				ActFunction(function()
					-- upvalues: SetupResult (copy)
					SetupResult.shell.navigation.navigate("AnchoredSearch", {})
				end)
				local config = {
					top = 0,
					width = 400,
					room = 700,
					left = XOffset / 2 - 200
				}
				local AnchorFrameResult = if config then anchorFrame(config.left, config.top, config.width) else anchorFrame(400, 0, 40)
				ActFunction(function()
					-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config (copy)
					SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
						-- upvalues: AnchorFrameResult (upval), config (upval)
						return {
							actions = {
								search = {
									frame = AnchorFrameResult,
									isInline = config ~= nil,
									room = if config then config.room else 0,
									fieldHeight = if config then 40 else nil
								}
							},
							fullScreen = {
								left = 0,
								top = 0,
								width = 300,
								height = 40,
								isInline = false,
								room = 0
							}
						}
					end)
				end)
				
				return Frame
			end, {
				widths = { 700, 1472 },
				motion = {
					"SpotlightSurface",
					"SpotlightCardShadow",
					"SpotlightField"
				}
			}))).toEqual({})
		end)
		ItFunction("an icon-anchored full-screen Spotlight's field starts at the icon on the first frame", function()
			-- upvalues: UserGameSettings (upval), List (upval), setup (upval), _Vector2 (copy), anchorFrame (copy), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local AnchorFrameResult = anchorFrame(400, 0, 40)
			local v13 = nil
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), v13 (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), v13 (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = v13 ~= nil,
								room = if v13 then v13.room else 0,
								fieldHeight = if v13 then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), SpotlightFieldByTestId (copy)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.X + SpotlightFieldByTestId.AbsoluteSize.X / 2).toBe(417)
				ExpectFunction(SpotlightFieldByTestId.AbsolutePosition.Y).toBe(0)
			end)
		end)
		ItFunction("an icon-anchored full-screen Spotlight's first visible frame is its settled frame, and nothing re-lays out after it", function()
			-- upvalues: CoreGui (upval), List (upval), FindLayoutShiftModule (upval), setup (upval), anchorFrame (copy), ActFunction (upval), ExpectFunction (upval)
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Parent = CoreGui
			table.insert(List, function()
				-- upvalues: ScreenGui (copy)
				ScreenGui:Destroy()
			end)
			ExpectFunction((FindLayoutShiftModule(function(XOffset)
				-- upvalues: setup (upval), ScreenGui (copy), anchorFrame (upval), ActFunction (upval)
				local SetupResult = setup()
				local Frame = Instance.new("Frame")
				Frame.Size = UDim2.fromOffset(XOffset, 900)
				Frame.BackgroundTransparency = 1
				Frame.Parent = ScreenGui
				SetupResult.render(nil, Vector2.new(XOffset, 900), Frame)
				local AnchorFrameResult = anchorFrame(400, 0, 40)
				local v13 = nil
				ActFunction(function()
					-- upvalues: SetupResult (copy), AnchorFrameResult (copy), v13 (copy)
					SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
						-- upvalues: AnchorFrameResult (upval), v13 (upval)
						return {
							actions = {
								search = {
									frame = AnchorFrameResult,
									isInline = v13 ~= nil,
									room = if v13 then v13.room else 0,
									fieldHeight = if v13 then 40 else nil
								}
							},
							fullScreen = {
								left = 0,
								top = 0,
								width = 300,
								height = 40,
								isInline = false,
								room = 0
							}
						}
					end)
				end)
				ActFunction(function()
					-- upvalues: SetupResult (copy)
					SetupResult.shell.navigation.navigate("AnchoredSearch", {})
				end)
				
				return Frame
			end, { widths = { 390, 700, 1472 } }))).toEqual({})
		end)
		ItFunction("an outside press cancels it once", function()
			-- upvalues: setup (upval), _Vector2 (copy), config (copy), anchorFrame (copy), ActFunction (upval), List (upval), Callback2 (upval), ExpectFunction (upval), transientNames (upval)
			local SetupResult = setup()
			local RenderResult = SetupResult.render(nil, _Vector2)
			local config1 = config
			local AnchorFrameResult = if config1 then anchorFrame(config1.left, config1.top, config1.width) else anchorFrame(400, 0, 40)
			ActFunction(function()
				-- upvalues: SetupResult (copy), AnchorFrameResult (copy), config1 (copy)
				SetupResult.layout.activeChromeLayout(false).setSpotlightFieldSource(function()
					-- upvalues: AnchorFrameResult (upval), config1 (upval)
					return {
						actions = {
							search = {
								frame = AnchorFrameResult,
								isInline = config1 ~= nil,
								room = if config1 then config1.room else 0,
								fieldHeight = if config1 then 40 else nil
							}
						},
						fullScreen = {
							left = 0,
							top = 0,
							width = 300,
							height = 40,
							isInline = false,
							room = 0
						}
					}
				end)
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("AnchoredSearch", {})
			end)
			local Count = 0
			table.insert(List, SetupResult.shell.state.setBackHandler(SetupResult.shell.state.activeContext(false).transients[1].key, function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return false
			end))
			Callback2(RenderResult.getByTestId("SpotlightScrim--close-affordance"))
			ExpectFunction(Count).toBe(1)
			ExpectFunction((transientNames(SetupResult))).toEqual({})
		end)
	end)
end)