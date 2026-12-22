local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local IsTestIdVisibleInFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).isTestIdVisibleIn
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local StepFrameModule = CreateStepFrameModule(ActFunction)
local InstallFunction = v1.install
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function Row(p1)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", {
		Text = p1.item.key,
		Size = UDim2.new(1, 0, 0, 60),
		[TypedReactModule.Tag] = `data-testid=Row_{p1.item.key}`
	})
end

local Resource = nil
local Signal, Signal2 = SignalsModule.createSignal(false)
local Flag = false
AfterEachFunction(function()
	-- upvalues: Signal2 (copy), Flag (ref)
	Signal2(false)
	Flag = false
end)

local function EmptySlot()
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", {
		Text = "Nothing here",
		Size = UDim2.fromOffset(100, 40),
		[TypedReactModule.Tag] = "data-testid=ListEmptySlot"
	})
end

local Computed = SignalsModule.createComputed(function()
	-- upvalues: Flag (ref)
	return Flag
end)

local function listViewModel(Entry, Tbl)
	-- upvalues: Flag (ref), Signal (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), Resource (ref), SignalsModule (copy)
	local t = {}
	local v2 = 1
	local v3: number = if Flag then 0 else 30
	for i = v2, v3 do
		t[i] = { estimatedHeight = 40, key = `item{i}` }
	end
	local Copy = table.clone(Tbl)
	local HoldRevealFunction = Tbl.holdReveal
	Copy.holdReveal = if HoldRevealFunction then function(Callback)
		-- upvalues: HoldRevealFunction (copy), Signal (upval)
		return HoldRevealFunction(function(p1): boolean
			-- upvalues: Callback (copy), Signal (upval)
			return Callback(p1) and not Signal(p1)
		end)
	end else nil
	
	return CreateEntryViewModelModule({
		fieldReaders = TestFieldReadersModule,
		entry = Entry,
		shellContext = Copy,
		resource = Resource,
		create = function()
			-- upvalues: SignalsModule (upval), t (copy)
			return {
				listItems = SignalsModule.createComputed(function()
					-- upvalues: t (upval)
					return t
				end)
			}
		end
	})
end

local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home" },
	transients = {
		AppLayoutsModule.transient("ListSheet", { sheet = {} }, nil, nil, listViewModel),
		AppLayoutsModule.transient("ListDialog", { dialog = {} }, nil, nil, listViewModel),
		AppLayoutsModule.transient("ListDrawer", { isAppWide = true, drawer = {} }, nil, nil, listViewModel),
		AppLayoutsModule.transient("ListCompanion", {
			isAppWide = true,
			companion = { defaultPresentation = "expanded" }
		}, nil, nil, listViewModel)
	}
})
local _Vector2 = Vector2.new(1280, 720)
local _Vector2_1 = Vector2.new(390, 844)

local function setup(p1, p2)
	-- upvalues: _Vector2 (copy), Callback (copy), CreateTransientRequestsModule (copy), Resource (ref), CreatePageFunction (copy), JsonAdapterModule (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), SignalsModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), ReactTestingLibraryModule (copy), List (copy), TypedReactModule (copy), PageFrameModule (copy), TestFieldReadersModule (copy), Row (copy), Flag (ref), Computed (copy), EmptySlot (copy), InstallFunction (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), AppShellRootModule (copy)
	local P3 = p1 or _Vector2
	local CallbackResult, CallbackResult2 = Callback({
		viewport = P3,
		guiService = game:GetService("GuiService")
	}, { createTransientRequests = CreateTransientRequestsModule })
	local HoldResult = nil
	local Frozen = table.freeze({
		name = "List",
		layout = { content = "list", composition = "none" }
	})
	
	if p2 then
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		HoldResult = CallbackResult.hold()
		Frozen = table.freeze({
			name = "List",
			layout = { content = "list", composition = "none" },
			data = {
				request = {
					name = "List",
					method = "GET",
					base = "apis",
					path = "/list/v1",
					encoding = "json"
				}
			}
		})
	end
	Resource = CreatePageFunction({ definition = Frozen, adapter = JsonAdapterModule })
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
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(P3.X, P3.Y)
	Frame.Parent = ReactTestingLibraryModule.document
	local FoundationOverlay = Instance.new("Frame")
	FoundationOverlay.Name = "FoundationOverlay"
	FoundationOverlay.Size = UDim2.fromOffset(P3.X, P3.Y)
	FoundationOverlay.Parent = Frame
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy), Frame (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		Frame:Destroy()
	end)
	
	local function renderEntry(Entry)
		-- upvalues: TypedReactModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), Resource (upval), Row (upval), Flag (upval), Computed (upval), EmptySlot (upval)
		return if Entry.viewModel == nil then TypedReactModule.createElement("TextLabel", { Text = Entry.name, Size = UDim2.fromOffset(100, 40) }) else TypedReactModule.createElement(PageFrameModule, {
			testId = "PageFrameUnderTest",
			fieldReaders = TestFieldReadersModule,
			entry = Entry,
			resource = Resource,
			row = Row,
			viewModel = Entry.viewModel,
			isEmpty = if Flag then Computed else nil,
			emptySlot = if Flag then EmptySlot else nil
		})
	end
	
	InstallFunction()
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = FoundationOverlay }, {
		OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = FoundationOverlay }),
		Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
	}))
	
	return AppShellModule, FoundationOverlay, HoldResult
end

local function rowPlaces(p1)
	-- upvalues: ReactTestingLibraryModule (copy), IsTestIdVisibleInFunction (copy)
	local NewAbsolutePositions = {}
	local Flag = false
	
	for i = 1, 30 do
		local QueryByTestIdResult = ReactTestingLibraryModule.within(p1).queryByTestId(`Row_item{i}`)
		
		if QueryByTestIdResult ~= nil and IsTestIdVisibleInFunction(p1, `Row_item{i}`) then
			local ScrollingFrame = QueryByTestIdResult:FindFirstAncestorWhichIsA("ScrollingFrame")
			NewAbsolutePositions[`item{i}`] = QueryByTestIdResult.AbsolutePosition - ScrollingFrame.AbsolutePosition + ScrollingFrame.CanvasPosition
			Flag = true
		end
	end
	return if Flag then NewAbsolutePositions else nil
end

local function firstAndSettled(p2)
	-- upvalues: StepFramesModule (copy), StepFrameModule (copy), rowPlaces (copy)
	local v4 = nil
	StepFramesModule(40, "the frames from the open", {
		step = StepFrameModule,
		eachFrame = function()
			-- upvalues: v4 (ref), rowPlaces (upval), p2 (copy)
			if v4 == nil then
				v4 = rowPlaces(p2)
			end
		end
	})
	
	return v4, (rowPlaces(p2))
end

local function expectFirstFrameSettled(p2)
	-- upvalues: firstAndSettled (copy), ExpectFunction (copy)
	local FirstAndSettledResult, FirstAndSettledResult2 = firstAndSettled(p2)
	ExpectFunction(FirstAndSettledResult).never.toBeNil()
	ExpectFunction(FirstAndSettledResult2).toEqual(FirstAndSettledResult)
	ExpectFunction(FirstAndSettledResult.item1.Y).toBe(0)
	ExpectFunction(FirstAndSettledResult.item2).never.toBeNil()
	ExpectFunction((FirstAndSettledResult.item2 - FirstAndSettledResult.item1).Y).toBe(60)
end

local function expectRowsAtContentInset(p2)
	-- upvalues: ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local WithinResult = ReactTestingLibraryModule.within(p2)
	local RowItem1ByTestId = WithinResult.getByTestId("Row_item1")
	local PageFrameUnderTestByTestId = WithinResult.getByTestId("PageFrameUnderTest")
	ExpectFunction(RowItem1ByTestId.AbsolutePosition.X).toBe(PageFrameUnderTestByTestId.AbsolutePosition.X)
	ExpectFunction(RowItem1ByTestId.AbsoluteSize.X).toBe(PageFrameUnderTestByTestId.AbsoluteSize.X)
end

local function _(p2, p3, p4)
	-- upvalues: setup (copy), ActFunction (copy)
	local SetupResult, SetupResult2, SetupResult3 = setup(p2, p4)
	ActFunction(function()
		-- upvalues: p3 (copy), SetupResult (copy)
		p3(SetupResult)
	end)
	
	return SetupResult2, SetupResult3
end

local function showSheet(p2)
	p2.requests.showSheet("ListSheet")
end

local function showDialog(p2)
	p2.requests.showDialog({ route = "ListDialog" })
end

local function showDrawer(p2)
	p2.requests.showDrawer("test")
end

local function showCompanion(p2)
	p2.requests.showCompanion("ListCompanion")
end

local list = {
	{ name = "Sheet", hasList = true, open = showSheet },
	{ name = "Dialog", hasList = false, open = showDialog },
	{
		name = "NavigationDrawer",
		hasList = true,
		open = showDrawer
	},
	{ name = "companion", hasList = true, open = showCompanion }
}
DescribeFunction("PageFrame List in transients: the entry's reveal hold", function()
	-- upvalues: list (copy), ItFunction (copy), Signal2 (copy), setup (copy), ActFunction (copy), StepFramesModule (copy), StepFrameModule (copy), ExpectFunction (copy), IsTestIdVisibleInFunction (copy), rowPlaces (copy)
	for _, value in list do
		ItFunction(`a {value.name} shows nothing of its List page while the entry's reveal hold is out`, function()
			-- upvalues: Signal2 (upval), value (copy), setup (upval), ActFunction (upval), StepFramesModule (upval), StepFrameModule (upval), ExpectFunction (upval), IsTestIdVisibleInFunction (upval), rowPlaces (upval)
			Signal2(true)
			local Open = value.open
			local SetupResult, SetupResult2, _ = setup(nil, nil)
			ActFunction(function()
				-- upvalues: Open (copy), SetupResult (copy)
				Open(SetupResult)
			end)
			StepFramesModule(40, "the reveal hold keeps the page hidden", {
				step = StepFrameModule,
				eachFrame = function()
					-- upvalues: ExpectFunction (upval), IsTestIdVisibleInFunction (upval), SetupResult2 (copy), rowPlaces (upval)
					ExpectFunction(IsTestIdVisibleInFunction(SetupResult2, "PageFrameUnderTest")).toBe(false)
					ExpectFunction((rowPlaces(SetupResult2))).toBeNil()
				end
			})
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(false)
			end)
			StepFramesModule(40, "the page settles after the hold is released", { step = StepFrameModule })
			ExpectFunction(IsTestIdVisibleInFunction(SetupResult2, "PageFrameUnderTest")).toBe(true)
			
			if value.hasList then
				ExpectFunction((rowPlaces(SetupResult2))).never.toBeNil()
			end
		end, 60000)
	end
end)
DescribeFunction("PageFrame List in transients", function()
	-- upvalues: ItFunction (copy), _Vector2 (copy), showSheet (copy), setup (copy), ActFunction (copy), expectFirstFrameSettled (copy), expectRowsAtContentInset (copy), _Vector2_1 (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), Flag (ref), StepFramesModule (copy), StepFrameModule (copy), IsTestIdVisibleInFunction (copy), showDrawer (copy), showDialog (copy), showCompanion (copy)
	ItFunction("a List page in a side Sheet draws its first rows on its first shown frame, settled, at the content inset", function()
		-- upvalues: _Vector2 (upval), showSheet (upval), setup (upval), ActFunction (upval), expectFirstFrameSettled (upval), expectRowsAtContentInset (upval)
		local SetupResult, SetupResult2, _ = setup(_Vector2, nil)
		ActFunction(function()
			-- upvalues: showSheet (copy), SetupResult (copy)
			showSheet(SetupResult)
		end)
		expectFirstFrameSettled(SetupResult2)
		expectRowsAtContentInset(SetupResult2)
	end, 60000)
	ItFunction("a List page in a bottom Sheet draws its first rows on its first shown frame, settled, at the content inset", function()
		-- upvalues: _Vector2_1 (upval), showSheet (upval), setup (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), expectFirstFrameSettled (upval), expectRowsAtContentInset (upval)
		local SetupResult, SetupResult2, _ = setup(_Vector2_1, nil)
		ActFunction(function()
			-- upvalues: showSheet (copy), SetupResult (copy)
			showSheet(SetupResult)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult2).queryByTestId("--foundation-sheet--gripper")).never.toBeNil()
		expectFirstFrameSettled(SetupResult2)
		expectRowsAtContentInset(SetupResult2)
	end, 60000)
	ItFunction("an empty List page in a Sheet draws its empty slot", function()
		-- upvalues: Flag (upval), _Vector2 (upval), showSheet (upval), setup (upval), ActFunction (upval), StepFramesModule (upval), StepFrameModule (upval), ExpectFunction (upval), IsTestIdVisibleInFunction (upval)
		Flag = true
		local SetupResult, SetupResult2, _ = setup(_Vector2, nil)
		ActFunction(function()
			-- upvalues: showSheet (copy), SetupResult (copy)
			showSheet(SetupResult)
		end)
		StepFramesModule(40, "the Sheet settles", { step = StepFrameModule })
		ExpectFunction(IsTestIdVisibleInFunction(SetupResult2, "ListEmptySlot")).toBe(true)
	end, 60000)
	ItFunction("an empty List page in the NavigationDrawer draws its empty slot", function()
		-- upvalues: Flag (upval), showDrawer (upval), setup (upval), ActFunction (upval), StepFramesModule (upval), StepFrameModule (upval), ExpectFunction (upval), IsTestIdVisibleInFunction (upval)
		Flag = true
		local SetupResult, SetupResult2, _ = setup(nil, nil)
		ActFunction(function()
			-- upvalues: showDrawer (copy), SetupResult (copy)
			showDrawer(SetupResult)
		end)
		StepFramesModule(40, "the drawer settles", { step = StepFrameModule })
		ExpectFunction(IsTestIdVisibleInFunction(SetupResult2, "ListEmptySlot")).toBe(true)
	end, 60000)
	ItFunction("a List page in a Dialog draws its body as on main, with no List, and shows", function()
		-- upvalues: showDialog (upval), setup (upval), ActFunction (upval), StepFramesModule (upval), StepFrameModule (upval), ExpectFunction (upval), IsTestIdVisibleInFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult, SetupResult2, _ = setup(nil, nil)
		ActFunction(function()
			-- upvalues: showDialog (copy), SetupResult (copy)
			showDialog(SetupResult)
		end)
		StepFramesModule(40, "the Dialog settles", { step = StepFrameModule })
		ExpectFunction(IsTestIdVisibleInFunction(SetupResult2, "PageFrameUnderTest")).toBe(true)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult2).queryByTestId("Row_item1")).toBeNil()
	end, 60000)
	ItFunction("a List page in the NavigationDrawer draws its first rows in the drawer's body scroller on its first shown frame, settled, at the content inset", function()
		-- upvalues: showDrawer (upval), setup (upval), ActFunction (upval), expectFirstFrameSettled (upval), expectRowsAtContentInset (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _ = setup(nil, nil)
		ActFunction(function()
			-- upvalues: showDrawer (copy), SetupResult (copy)
			showDrawer(SetupResult)
		end)
		expectFirstFrameSettled(SetupResult2)
		expectRowsAtContentInset(SetupResult2)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult2)
		ExpectFunction(WithinResult.getByTestId("Row_item1"):FindFirstAncestorWhichIsA("ScrollingFrame").Parent).toBe(WithinResult.getByTestId("NavigationDrawerPanel--body"))
	end, 60000)
	ItFunction("a List page in a companion draws its first rows on its first shown frame, settled, at the content inset", function()
		-- upvalues: showCompanion (upval), setup (upval), ActFunction (upval), expectFirstFrameSettled (upval), expectRowsAtContentInset (upval)
		local SetupResult, SetupResult2, _ = setup(nil, nil)
		ActFunction(function()
			-- upvalues: showCompanion (copy), SetupResult (copy)
			showCompanion(SetupResult)
		end)
		expectFirstFrameSettled(SetupResult2)
		expectRowsAtContentInset(SetupResult2)
	end, 60000)
end)
DescribeFunction("PageFrame List in transients while its data is out", function()
	-- upvalues: ItFunction (copy), showSheet (copy), setup (copy), ActFunction (copy), StepFramesModule (copy), StepFrameModule (copy), ExpectFunction (copy), IsTestIdVisibleInFunction (copy), rowPlaces (copy), expectFirstFrameSettled (copy), _Vector2_1 (copy), ReactTestingLibraryModule (copy)
	ItFunction("a Sheet keeps its List page hidden until the data lands, then shows it settled", function()
		-- upvalues: showSheet (upval), setup (upval), ActFunction (upval), StepFramesModule (upval), StepFrameModule (upval), ExpectFunction (upval), IsTestIdVisibleInFunction (upval), rowPlaces (upval), expectFirstFrameSettled (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(nil, true)
		ActFunction(function()
			-- upvalues: showSheet (copy), SetupResult (copy)
			showSheet(SetupResult)
		end)
		StepFramesModule(40, "the Sheet waits for its data", {
			step = StepFrameModule,
			eachFrame = function()
				-- upvalues: ExpectFunction (upval), IsTestIdVisibleInFunction (upval), SetupResult2 (copy), rowPlaces (upval)
				ExpectFunction(IsTestIdVisibleInFunction(SetupResult2, "PageFrameUnderTest")).toBe(false)
				ExpectFunction((rowPlaces(SetupResult2))).toBeNil()
			end
		})
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3()
		end)
		expectFirstFrameSettled(SetupResult2)
	end, 60000)
	ItFunction("a bottom Sheet's first shown frame, data landing late, equals its settled frame in size and rows", function()
		-- upvalues: _Vector2_1 (upval), showSheet (upval), setup (upval), ActFunction (upval), StepFramesModule (upval), StepFrameModule (upval), ExpectFunction (upval), IsTestIdVisibleInFunction (upval), rowPlaces (upval), ReactTestingLibraryModule (upval)
		local Callback = showSheet
		local SetupResult, SetupResult2, SetupResult3 = setup(_Vector2_1, true)
		ActFunction(function()
			-- upvalues: Callback (copy), SetupResult (copy)
			Callback(SetupResult)
		end)
		StepFramesModule(40, "the Sheet waits for its data", { step = StepFrameModule })
		ExpectFunction(IsTestIdVisibleInFunction(SetupResult2, "PageFrameUnderTest")).toBe(false)
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3()
		end)
		
		local function snapshot()
			-- upvalues: rowPlaces (upval), SetupResult2 (copy), ReactTestingLibraryModule (upval)
			local RowPlacesResult = rowPlaces(SetupResult2)
			
			if RowPlacesResult == nil then
				return nil
			else
				local ScrollingFrame = ReactTestingLibraryModule.within(SetupResult2).getByTestId("Row_item1"):FindFirstAncestorWhichIsA("ScrollingFrame")
				
				return {
					RowPlacesResult,
					ScrollingFrame.AbsoluteSize,
					ScrollingFrame.AbsoluteCanvasSize
				}
			end
		end
		
		local Entry = nil
		StepFramesModule(40, "the frames after the data lands", {
			step = StepFrameModule,
			eachFrame = function()
				-- upvalues: Entry (ref), snapshot (copy)
				if Entry == nil then
					Entry = snapshot()
				end
			end
		})
		ExpectFunction(Entry).never.toBeNil()
		ExpectFunction((snapshot())).toEqual(Entry)
		ExpectFunction(Entry[2].Y).toBeGreaterThan(0)
		ExpectFunction(Entry[3].Y).toBeGreaterThan(Entry[2].Y - 1)
	end, 60000)
end)