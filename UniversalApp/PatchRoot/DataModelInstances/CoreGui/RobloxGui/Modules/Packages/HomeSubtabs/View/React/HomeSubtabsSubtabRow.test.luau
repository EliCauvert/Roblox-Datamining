local HomeSubtabs = script:FindFirstAncestor("HomeSubtabs")
local Parent = HomeSubtabs.Parent
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local FoundationModule = require(Parent.Foundation)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local Callback1 = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Route = require(HomeSubtabs.Generated.HomeSubtabsDefinition).route
local ReactResult = assert(require(HomeSubtabs.HomeSubtabsPage).subtabRow, "a container route has a subtab row").react()
local config = {
	["Feature.Home.Label.ForYou"] = "For You",
	["Feature.Home.Label.Charts"] = "Charts",
	["Feature.Home.Label.Join"] = "Join"
}

local function press(p1, p2)
	-- upvalues: Callback (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	local Interactive = p1.getByTestId(p2):FindFirstChild("Interactive")
	Callback(function()
		-- upvalues: ExpectFunction (upval), Interactive (copy)
		ExpectFunction(Interactive.AbsoluteSize.Y > 0).toBe(true)
	end)
	p1.getByTestId("--view-switcher--scroll-container"):FindFirstChild("Scroll").ClipsDescendants = false
	local NewAbsolutePosition = Interactive.AbsolutePosition + Interactive.AbsoluteSize / 2
	local VirtualInputManager = game:GetService("VirtualInputManager")
	ReactTestingLibraryModule.act(function()
		-- upvalues: VirtualInputManager (copy), NewAbsolutePosition (copy)
		VirtualInputManager:SendMouseButtonEvent(NewAbsolutePosition.X, NewAbsolutePosition.Y, 0, true, nil, 1)
		VirtualInputManager:SendMouseButtonEvent(NewAbsolutePosition.X, NewAbsolutePosition.Y, 0, false, nil, 1)
		VirtualInputManager:WaitForInputEventsProcessed()
	end)
end

local Destroys = {}

local function render()
	-- upvalues: Callback1 (copy), config (copy), ShellTestStructureModule (copy), Route (copy), AppLayoutsModule (copy), HomeSubtabs (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), Destroys (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	local CallbackResult, CallbackResult2 = Callback1({ viewport = Vector2.new(800, 600) }, { localeTables = { ["en-us"] = config } })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { Route },
		containers = {
			[Route] = {
				initial = "Home",
				views = {
					{ route = "Home", labelKey = "Feature.Home.Label.ForYou" },
					{ route = "Games", labelKey = "Feature.Home.Label.Charts" },
					{ route = "Campaign", labelKey = "Feature.Home.Label.Join" }
				}
			}
		},
		pages = {
			AppLayoutsModule.page(Route, nil, nil, nil, function(p1, p2)
				-- upvalues: HomeSubtabs (upval)
				return require(HomeSubtabs.HomeSubtabsPage).createEntryViewModel(p1, p2)
			end)
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(Destroys, CreateRootLayoutModule({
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
	}).destroy)
	table.insert(Destroys, AppShellModule.destroy)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(800, 200)
		}, {
			Subtabs = TypedReactModule.createElement(ReactResult, {
				shell = AppShellModule,
				headerKey = AppShellModule.active(false).context.pageStack[1].key,
				headerRouteName = Route
			})
		})
	})), AppShellModule, CallbackResult2
end

local function _(p1)
	return p1.active(false).subtab.name
end

DescribeFunction("HomeSubtabsSubtabRow", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), Destroys (copy), ItFunction (copy), render (copy), Callback (copy), ExpectFunction (copy), press (copy), CreateFoundationChromeMetricsModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), Destroys (upval)
		ReactTestingLibraryModule.cleanup()
		
		for i = #Destroys, 1, -1 do
			Destroys[i]()
		end
		table.clear(Destroys)
	end)
	ItFunction("draws the container's views in order with their localized labels", function()
		-- upvalues: render (upval), Callback (upval), ExpectFunction (upval)
		local RenderResult = render()
		Callback(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			for _, value in { "For You", "Charts", "Join" } do
				ExpectFunction(RenderResult.getByText(value)).toBeDefined()
			end
			local ViewSwitcherItemGamesByTestId = RenderResult.getByTestId("--view-switcher--item-Games")
			local ViewSwitcherItemCampaignByTestId = RenderResult.getByTestId("--view-switcher--item-Campaign")
			ExpectFunction(RenderResult.getByTestId("--view-switcher--item-Home").AbsolutePosition.X < ViewSwitcherItemGamesByTestId.AbsolutePosition.X).toBe(true)
			ExpectFunction(ViewSwitcherItemGamesByTestId.AbsolutePosition.X < ViewSwitcherItemCampaignByTestId.AbsolutePosition.X).toBe(true)
		end)
	end)
	ItFunction("switches to a pressed view and ignores a press on the active one", function()
		-- upvalues: render (upval), Callback (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), press (upval)
		local RenderResult, RenderResult2 = render()
		Callback(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("--view-switcher--item-Games")).toBeDefined()
		end)
		ExpectFunction(RenderResult2.active(false).subtab.name).toBe("Home")
		ReactTestingLibraryModule.act(function()
			-- upvalues: press (upval), RenderResult (copy)
			press(RenderResult, "--view-switcher--item-Games")
		end)
		ExpectFunction(RenderResult2.active(false).subtab.name).toBe("Games")
		ExpectFunction(RenderResult2.state.lastCause(false)).toBe("tab-press")
		local ActivePage = RenderResult2.active(false).activePage
		ReactTestingLibraryModule.act(function()
			-- upvalues: press (upval), RenderResult (copy)
			press(RenderResult, "--view-switcher--item-Games")
		end)
		ExpectFunction(RenderResult2.active(false).activePage).toBe(ActivePage)
	end)
	ItFunction("is as high as the reserved views row, which mirrors a real Foundation Tabs Medium", function()
		-- upvalues: render (upval), CreateFoundationChromeMetricsModule (upval), Callback (upval), ExpectFunction (upval)
		local RenderResult, _, RenderResult3 = render()
		local SubtabRowHeightResult = CreateFoundationChromeMetricsModule(RenderResult3).subtabRowHeight(false)
		Callback(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), SubtabRowHeightResult (copy)
			ExpectFunction(RenderResult.getByTestId("--view-switcher").AbsoluteSize.Y).toBe(SubtabRowHeightResult)
		end)
	end)
end)