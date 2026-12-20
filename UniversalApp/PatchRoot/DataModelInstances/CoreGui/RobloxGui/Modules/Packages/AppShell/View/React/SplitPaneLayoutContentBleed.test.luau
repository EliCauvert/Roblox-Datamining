local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(AfterEachFunction)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local t = {}

local function renderEntry(p1)
	-- upvalues: t (copy), TypedReactModule (copy)
	t[p1.key] = p1
	
	return TypedReactModule.createElement("TextLabel", { Text = p1.name, Size = UDim2.fromOffset(100, 40) })
end

local function setup(ShouldOpenPagesInWindows)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), List (copy), v1 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppShellRootModule (copy), renderEntry (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(390, 844) }, nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = {
			Home = { region = "content" },
			Charts = { region = "content" }
		},
		pageOptions = { Home = { chrome = { navBar = "hidden" } } }
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	v1.install()
	
	return AppShellModule, RootLayoutModule, ChromeLayoutStoreModule, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
	})))
end

local function headerKeyOf(p1, Key)
	for _, value in p1.surfaces(false).main do
		if value.entry.key == Key then
			return value.headerKey
		end
	end
	error("no surface for the entry")
end

DescribeFunction("page body content bleed", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ActFunction (copy), t (copy), headerKeyOf (copy)
	ItFunction("is the pane's rect with no bleed, and extends by the bleed once the root store has one", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		local ByTestId = SetupResult4.getByTestId("PageBody-" .. SetupResult.active(false).activePage.key)
		ExpectFunction(ByTestId.Position).toEqual(UDim2.new(0, 0, 0, 0))
		ExpectFunction(ByTestId.Size).toEqual(UDim2.new(1, 0, 1, 0))
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3.setContentBleed({ top = 47, bottom = 34 })
		end)
		ExpectFunction(ByTestId.Position).toEqual(UDim2.new(0, 0, 0, -47))
		ExpectFunction(ByTestId.Size).toEqual(UDim2.new(1, 0, 1, 81))
	end)
	ItFunction("hands every mounted page a handle with the new top bleed when the root store's bleed changes", function()
		-- upvalues: setup (upval), ExpectFunction (upval), t (upval), ActFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		local Key = SetupResult.active(false).activePage.key
		ExpectFunction(t[Key].contentBleedTop).toBe(0)
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3.setContentBleed({ top = 47, bottom = 34 })
		end)
		ExpectFunction(t[Key].contentBleedTop).toBe(47)
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3.setContentBleed({ top = 0, bottom = 0 })
		end)
		ExpectFunction(t[Key].contentBleedTop).toBe(0)
	end)
	ItFunction("tells a page entry's listeners when the root store's bleed changes", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(SetupResult.active(false).activePage.key)
		local List = {}
		local OnContentBleedResult: () -> () = ChromeLayoutOfResult.onContentBleed(function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2.top)
		end)
		SetupResult3.setContentBleed({ top = 47, bottom = 34 })
		OnContentBleedResult()
		ExpectFunction(List).toEqual({ 47 })
	end)
	ItFunction("leaves the header key's frame where it is", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		local ByTestId = SetupResult4.getByTestId("HeaderKey-" .. SetupResult.active(false).activePage.key)
		local Position = ByTestId.Position
		local Size = ByTestId.Size
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3.setContentBleed({ top = 47, bottom = 34 })
		end)
		ExpectFunction(ByTestId.Position).toEqual(Position)
		ExpectFunction(ByTestId.Size).toEqual(Size)
	end)
	ItFunction("pads a page whose route hides the bar by the root's reserve, which counts the bottom bleed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(SetupResult.active(false).activePage.key)
		SetupResult3.setBottomInset(90)
		SetupResult3.setScreenBottomReservedHeight(12)
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(12)
		SetupResult3.setContentBleed({ top = 47, bottom = 34 })
		SetupResult3.setScreenBottomReservedHeight(46)
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(46)
	end)
	ItFunction("keeps getContentBounds at the visible area: the bleed is in the height, not in the bounds", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(SetupResult.active(false).activePage.key)
		ChromeLayoutOfResult.setHeight(100)
		local ContentBounds = ChromeLayoutOfResult.getContentBounds(false)
		ActFunction(function()
			-- upvalues: SetupResult3 (copy), ChromeLayoutOfResult (copy)
			SetupResult3.setContentBleed({ top = 47, bottom = 34 })
			ChromeLayoutOfResult.setHeight(147)
			SetupResult3.setScreenBottomReservedHeight(34)
		end)
		ExpectFunction(ChromeLayoutOfResult.getContentBounds(false)).toEqual(ContentBounds)
	end)
	ItFunction("leaves a window page where it is: no body frame, and its bottom inset and bounds carry no bleed", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), headerKeyOf (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.navigate("Charts")
		end)
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
		local Key = SetupResult.state.activeContext(false).pageStack[1].key
		local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(Key)
		local ChartsByText = SetupResult4.getByText("Charts")
		local ByTestId = SetupResult4.getByTestId("HeaderKey-" .. headerKeyOf(SetupResult2, Key))
		SetupResult3.setBottomInset(90)
		SetupResult3.setScreenBottomReservedHeight(12)
		ChromeLayoutOfResult.setHeight(60)
		local BottomInset = ChromeLayoutOfResult.getBottomInset(false)
		local ContentBounds = ChromeLayoutOfResult.getContentBounds(false)
		local Position = ByTestId.Position
		local Size = ByTestId.Size
		local AbsolutePosition = ChartsByText.AbsolutePosition
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3.setContentBleed({ top = 47, bottom = 34 })
			SetupResult3.setBottomInset(124)
			SetupResult3.setScreenBottomReservedHeight(46)
		end)
		ExpectFunction(SetupResult4.queryByTestId("PageBody-" .. headerKeyOf(SetupResult2, Key))).toBeNil()
		ExpectFunction(ByTestId.Position).toEqual(Position)
		ExpectFunction(ByTestId.Size).toEqual(Size)
		ExpectFunction(ChartsByText.AbsolutePosition).toEqual(AbsolutePosition)
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(BottomInset)
		ExpectFunction(ChromeLayoutOfResult.getContentBounds(false)).toEqual(ContentBounds)
	end)
end)