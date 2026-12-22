local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeInputStoreMockModule = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local FakeInputStoreMockModuleResult = FakeInputStoreMockModule(AfterEachFunction)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: FakeInputStoreMockModuleResult (copy)
	return FakeInputStoreMockModuleResult.getInputStore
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
local Insets = { left = 0, top = 0, right = 0, bottom = 0 }
local Insets1 = { left = 0, top = 24, right = 44, bottom = 20 }
local Margin = { left = 40, top = 30, right = 40, bottom = 30 }
local _Vector2 = Vector2.new(1500, 1000)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function renderEntry(p1)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = p1.name, Size = UDim2.fromOffset(100, 40) })
end

local function setup(Insets, Insets1)
	-- upvalues: Callback (copy), _Vector2 (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List (copy), FakeInputStoreMockModuleResult (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppShellRootModule (copy), renderEntry (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = _Vector2 }, nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = { Home = { region = "content" } },
		support = { "Profile" }
	})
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
			coreUiTop = 0,
			left = Insets.left,
			top = Insets.top,
			right = Insets.right,
			bottom = Insets.bottom
		}),
		overscanMargin = SignalsModule.createSignal(Insets1)
	})
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	FakeInputStoreMockModuleResult.install()
	
	return AppShellModule, RootLayoutModule, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
	})))
end

local function rectOf(SupportBackgroundByTestId)
	return {
		left = SupportBackgroundByTestId.Position.X.Offset,
		top = SupportBackgroundByTestId.Position.Y.Offset,
		right = SupportBackgroundByTestId.Position.X.Offset + SupportBackgroundByTestId.Size.X.Offset,
		bottom = SupportBackgroundByTestId.Position.Y.Offset + SupportBackgroundByTestId.Size.Y.Offset
	}
end

DescribeFunction("SupportBackground beside the device insets", function()
	-- upvalues: Insets1 (copy), Insets (copy), Margin (copy), ItFunction (copy), setup (copy), ActFunction (copy), rectOf (copy), ExpectFunction (copy)
	for _, value in {
		{
			name = "a notch inset",
			insets = Insets1,
			margin = Insets
		},
		{
			name = "an overscan margin",
			insets = Insets,
			margin = Margin
		},
		{
			name = "a notch inset and an overscan margin",
			insets = Insets1,
			margin = Margin
		}
	} do
		ItFunction(`reaches the gui's top, bottom and right edges plus the insets, with {value.name}`, function()
			-- upvalues: setup (upval), value (copy), ActFunction (upval), rectOf (upval), ExpectFunction (upval)
			local SetupResult, SetupResult2, SetupResult3 = setup(value.insets, value.margin)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.navigation.navigate("Profile")
			end)
			local CompositionResult = SetupResult2.composition(false)
			local Support = CompositionResult.regions.support
			local Content = CompositionResult.regions.content
			local AppAreaResult = SetupResult2.appArea(false)
			local GuiSizeResult = SetupResult2.guiSize(false)
			local RectOfResult = rectOf((SetupResult3.getByTestId("SupportBackground")))
			ExpectFunction(CompositionResult.variant).toBe("splitRight")
			ExpectFunction(RectOfResult.top).toBe(-AppAreaResult.y - value.insets.top + Support.y)
			ExpectFunction(RectOfResult.bottom).toBe(GuiSizeResult.Y - AppAreaResult.y + value.insets.bottom)
			ExpectFunction(RectOfResult.right).toBe(GuiSizeResult.X - AppAreaResult.x + value.insets.right)
			ExpectFunction(RectOfResult.left).toBe(Support.x)
			ExpectFunction(Content.x + Content.width <= RectOfResult.left).toBe(true)
		end)
	end
	ItFunction("is not drawn with no support route", function()
		-- upvalues: setup (upval), Insets1 (upval), Insets (upval), ExpectFunction (upval)
		local _, _, SetupResult3 = setup(Insets1, Insets)
		ExpectFunction(SetupResult3.queryByTestId("SupportBackground")).toBeNil()
	end)
end)