local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local InstallFunction = v1.install
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local NavigationDrawerTelemetryModule = require(script.Parent.Parent.Parent.Generated.NavigationDrawerTelemetry)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local CoreGui = game:GetService("CoreGui")

local function logged(p1)
	-- upvalues: NavigationDrawerTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.host.recorded.telemetry do
		if value.config.eventName == NavigationDrawerTelemetryModule.eventNames.coreui_flyout_side_panel_open then
			table.insert(List, { "open", value.data.customFields.source })
		elseif value.config.eventName == NavigationDrawerTelemetryModule.eventNames.coreui_flyout_side_panel_close then
			table.insert(List, { "close", value.data.customFields.source })
		end
	end
	return List
end

local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function registryWith(Width, p2)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy)
	return ShellTestStructureModule({
		bar = { "Home" },
		transients = {
			AppLayoutsModule.transient("Drawer", {
				isAppWide = true,
				drawer = {
					hasFooter = true,
					width = Width,
					layout = if p2 then "FullBleed" else nil
				}
			}),
			AppLayoutsModule.transient("Share", {
				isAppWide = true,
				sheet = { preferCenterSheet = true, testId = "ShareSheet" }
			})
		}
	})
end

local function SurfaceProbe(p2)
	-- upvalues: TypedFoundationHooksReactModule (copy)
	p2.into.value = TypedFoundationHooksReactModule.useTokens().Color.Surface.Surface_100
	
	return nil
end

local function setup(p2, p3, Width, p4)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), registryWith (copy), CreateAppShellModule (copy), SignalsModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), CoreGui (copy), List (copy), TypedReactModule (copy), InstallFunction (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), SurfaceProbe (copy), AppShellRootModule (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = p2 or Vector2.new(1280, 720) }, { createTransientRequests = CreateTransientRequestsModule })
	local RegistryWithResult = registryWith(Width, p4)
	local AppShellModule = CreateAppShellModule({
		registry = RegistryWithResult.registry,
		navigationStructure = RegistryWithResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local Signal, Signal2 = SignalsModule.createSignal({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		coreUiTop = 0
	})
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = CreateChromeLayoutStoreModule(),
		safeArea = Signal,
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	local FoundationOverlay = Instance.new("ScreenGui")
	FoundationOverlay.Name = "FoundationOverlay"
	FoundationOverlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	FoundationOverlay.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy), FoundationOverlay (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		FoundationOverlay:Destroy()
	end)
	local Handles = {}
	
	local function renderEntry(p5, _, p6)
		-- upvalues: Handles (copy), TypedReactModule (upval)
		local P10 = p6 or "screen"
		Handles[P10] = p5
		
		return TypedReactModule.createElement("TextLabel", {
			Text = `{P10} {p5.name}`,
			Size = UDim2.fromOffset(100, 40),
			[TypedReactModule.Tag] = if p6 == "footer" then `data-testid=Footer-{p5.name}` else `data-testid=Screen-{p5.name}`
		})
	end
	
	local Into = { value = nil }
	
	return {
		host = CallbackResult,
		display = CallbackResult2,
		shell = AppShellModule,
		requests = AppShellModule.requests,
		overlay = FoundationOverlay,
		surfaceFill = Into,
		handles = Handles,
		setSafeArea = function(p5)
			-- upvalues: Signal2 (copy)
			Signal2({
				coreUiTop = 0,
				left = p5.left,
				top = p5.top,
				right = p5.right,
				bottom = p5.bottom
			})
		end,
		render = function()
			-- upvalues: InstallFunction (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), FoundationOverlay (copy), p3 (copy), OverlayStyleLinkModule (upval), SurfaceProbe (upval), Into (copy), AppShellRootModule (upval), RootLayoutModule (copy), renderEntry (copy)
			InstallFunction()
			
			return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
				overlayGui = FoundationOverlay,
				preferences = if p3 then { reducedMotion = true } else nil
			}, {
				OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = FoundationOverlay }),
				SurfaceProbe = TypedReactModule.createElement(SurfaceProbe, { into = Into }),
				Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
			}))
		end
	}
end

local function _(p2)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p2.overlay)
end

local _ = function(p2)
	-- upvalues: ReactTestingLibraryModule (copy)
	return (ReactTestingLibraryModule.within(p2.overlay).queryByTestId("NavigationDrawerPanel--container"))
end

local _ = function(p2)
	-- upvalues: ReactTestingLibraryModule (copy)
	return (ReactTestingLibraryModule.within(p2.overlay).getByTestId("NavigationDrawerPanel"))
end

local _ = function(p2)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p2 (copy)
		p2.requests.showDrawer("AppNavRail")
	end)
end

local _ = function(p2)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p2 (copy)
		p2.host.advance(0.4)
	end)
end

local _ = function(p2, Parent)
	local Parent1 = Parent
	while Parent1.Parent ~= p2.overlay do
		Parent1 = Parent1.Parent
	end
	return Parent1
end

local _ = function(p3, p4, p5, p6)
	-- upvalues: ActFunction (copy), StepFramesModule (copy)
	local VirtualInputManager = game:GetService("VirtualInputManager")
	ActFunction(function()
		-- upvalues: VirtualInputManager (copy), p4 (copy), StepFramesModule (upval), p5 (copy), p3 (copy), p6 (copy)
		VirtualInputManager:SendTouchEvent(1, 0, p4.X, p4.Y)
		local Count = 0
		StepFramesModule(10, "the touch drag, one move per frame", {
			step = function()
				-- upvalues: Count (ref), p4 (upval), p5 (upval), VirtualInputManager (upval)
				Count += 1
				local NewCount = p4 + p5 * (Count / 10)
				VirtualInputManager:SendTouchEvent(1, 1, NewCount.X, NewCount.Y)
				task.wait()
			end
		})
		p3.host.advance(p6)
		local Vector = p4 + p5
		VirtualInputManager:SendTouchEvent(1, 2, Vector.X, Vector.Y)
		VirtualInputManager:WaitForInputEventsProcessed()
	end)
end

DescribeFunction("DrawerEntry", function()
	-- upvalues: ItFunction (copy), setup (copy), ActFunction (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), WaitUntilModule (copy), CreateFakeEngineInterfaceModule (copy), List (copy), Callback1 (copy), logged (copy), StepFramesModule (copy), DescribeFunction (copy)
	ItFunction("a declared footer is pinned outside the scrolling body on the first frame, with the screen's entry", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		local FooterDrawerByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Footer-Drawer")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Drawer"):FindFirstAncestorWhichIsA("ScrollingFrame")).toBeDefined()
		ExpectFunction(FooterDrawerByTestId:FindFirstAncestorWhichIsA("ScrollingFrame")).toBeNil()
		ExpectFunction(FooterDrawerByTestId:IsDescendantOf((ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel")))).toBe(true)
		ExpectFunction(SetupResult.handles.footer).toBe(SetupResult.handles.screen)
	end)
	ItFunction("draws in Foundation's overlay only while open or sliding out", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), ActFunction (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NavigationDrawerPanel--container"))).toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		local NavigationDrawerPanelContainer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NavigationDrawerPanel--container")
		local Parent = NavigationDrawerPanelContainer
		while Parent.Parent ~= SetupResult.overlay do
			Parent = Parent.Parent
		end
		ExpectFunction(Parent).toBe(NavigationDrawerPanelContainer)
		ExpectFunction(NavigationDrawerPanelContainer:IsDescendantOf((RenderResult.container:FindFirstChild("Shell", true)))).toBe(false)
		ExpectFunction(NavigationDrawerPanelContainer:FindFirstAncestorWhichIsA("ScreenGui")).toBe(SetupResult.overlay)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Drawer")).toBeDefined()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.closeDrawer()
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.4)
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NavigationDrawerPanel--container"))).toBeNil()
	end)
	ItFunction("the content sits at Padding.Medium from the panel's leading edge, as Foundation's SideSheet content does", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.4)
		end)
		task.wait()
		task.wait()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Drawer").AbsolutePosition.X - ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel").AbsolutePosition.X).toBe(SetupResult.display.getTokenScale(false) * 12)
	end)
	ItFunction("selecting into the open panel lands on the screen's first Selectable, not the body", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), WaitUntilModule (upval), CreateFakeEngineInterfaceModule (upval), List (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		local ScreenDrawerByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Drawer")
		WaitUntilModule(function()
			-- upvalues: ScreenDrawerByTestId (copy)
			return ScreenDrawerByTestId:FindFirstAncestorWhichIsA("ScrollingFrame").Visible
		end, "the drawer's body is shown")
		local Button = Instance.new("TextButton")
		Button.Parent = ScreenDrawerByTestId
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		FakeEngineInterfaceModule.setSelection((ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel")))
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(Button)
		ExpectFunction(FakeEngineInterfaceModule.navigable((ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel")))).toEqual({ Button })
	end)
	ItFunction("a Sheet shown over an open drawer draws above it", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share")
		end)
		local ShareSheetCenterSheetContainerByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ShareSheet--center-sheet-container")
		while ShareSheetCenterSheetContainerByTestId.Parent ~= SetupResult.overlay do
			ShareSheetCenterSheetContainerByTestId = ShareSheetCenterSheetContainerByTestId.Parent
		end
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NavigationDrawerPanel--container").ZIndex < ShareSheetCenterSheetContainerByTestId.ZIndex).toBe(true)
	end)
	ItFunction("a backdrop click closes it with source shield", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval), ExpectFunction (upval), logged (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.4)
		end)
		Callback1((ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel--backdrop")))
		ExpectFunction(SetupResult.requests.drawerOpen(false)).toBe(false)
		ExpectFunction((logged(SetupResult))).toEqual({ { "open", "AppNavRail" }, { "close", "shield" } })
	end)
	ItFunction("a swipe toward the leading edge past 30 % of the width closes it with source swipe", function()
		-- upvalues: setup (upval), ActFunction (upval), WaitUntilModule (upval), ReactTestingLibraryModule (upval), StepFramesModule (upval), ExpectFunction (upval), logged (upval)
		local SetupResult = setup(nil, true)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.4)
		end)
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), ReactTestingLibraryModule (upval)
			return ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel").AbsoluteSize.Y > 0
		end, "the panel has a height")
		local NavigationDrawerPanelByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel")
		local X = NavigationDrawerPanelByTestId.AbsoluteSize.X
		local _Vector2 = Vector2.new(NavigationDrawerPanelByTestId.AbsolutePosition.X + X - 20, 300)
		local _Vector2_1 = Vector2.new(-X * 0.5, 0)
		local VirtualInputManager = game:GetService("VirtualInputManager")
		local v2 = 0.5
		ActFunction(function()
			-- upvalues: VirtualInputManager (copy), _Vector2 (copy), StepFramesModule (upval), _Vector2_1 (copy), SetupResult (copy), v2 (copy)
			VirtualInputManager:SendTouchEvent(1, 0, _Vector2.X, _Vector2.Y)
			local Count = 0
			StepFramesModule(10, "the touch drag, one move per frame", {
				step = function()
					-- upvalues: Count (ref), _Vector2 (upval), _Vector2_1 (upval), VirtualInputManager (upval)
					Count += 1
					local NewCount = _Vector2 + _Vector2_1 * (Count / 10)
					VirtualInputManager:SendTouchEvent(1, 1, NewCount.X, NewCount.Y)
					task.wait()
				end
			})
			SetupResult.host.advance(v2)
			local Vector = _Vector2 + _Vector2_1
			VirtualInputManager:SendTouchEvent(1, 2, Vector.X, Vector.Y)
			VirtualInputManager:WaitForInputEventsProcessed()
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.4)
		end)
		ExpectFunction(SetupResult.requests.drawerOpen(false)).toBe(false)
		ExpectFunction((logged(SetupResult))).toEqual({ { "open", "AppNavRail" }, { "close", "swipe" } })
	end)
	ItFunction("takes its width from the route's drawer declaration", function()
		-- upvalues: setup (upval), ActFunction (upval), WaitUntilModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, true, 300)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.4)
		end)
		WaitUntilModule(function(): boolean
			-- upvalues: SetupResult (copy), ReactTestingLibraryModule (upval)
			return ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel").AbsoluteSize.X == 300
		end, "the panel takes the declared width")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel").AbsoluteSize.X).toBe(300)
	end)
	ItFunction("holds the screen in an auto-height content so the body scrolls", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showDrawer("AppNavRail")
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Drawer").Parent:HasTag("auto-y")).toBe(true)
	end)
	DescribeFunction("device inset strips", function()
		-- upvalues: ReactTestingLibraryModule (upval), ItFunction (upval), setup (upval), ActFunction (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local function _(p3)
			-- upvalues: ReactTestingLibraryModule (upval)
			return ReactTestingLibraryModule.within(p3.overlay).getByTestId("NavigationDrawerTopInset"), (ReactTestingLibraryModule.within(p3.overlay).getByTestId("NavigationDrawerBottomInset"))
		end
		
		ItFunction("paints the panel colour past the overlay's top and bottom edges, in line with the panel", function()
			-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), WaitUntilModule (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.setSafeArea({ left = 0, top = 47, right = 0, bottom = 34 })
			SetupResult.render()
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.requests.showDrawer("AppNavRail")
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.4)
			end)
			local NavigationDrawerTopInsetByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerTopInset")
			local NavigationDrawerBottomInsetByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerBottomInset")
			local NavigationDrawerPanelByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel")
			WaitUntilModule(function()
				-- upvalues: NavigationDrawerTopInsetByTestId (copy), NavigationDrawerPanelByTestId (copy), NavigationDrawerBottomInsetByTestId (copy)
				return NavigationDrawerTopInsetByTestId.AbsoluteSize.X == NavigationDrawerPanelByTestId.AbsoluteSize.X and (NavigationDrawerTopInsetByTestId.Visible and NavigationDrawerBottomInsetByTestId.Visible)
			end, "the strips take the panel's width")
			ExpectFunction(NavigationDrawerTopInsetByTestId.AbsoluteSize.Y).toBe(47)
			ExpectFunction(NavigationDrawerBottomInsetByTestId.AbsoluteSize.Y).toBe(34)
			ExpectFunction(NavigationDrawerTopInsetByTestId.AbsolutePosition.X).toBe(NavigationDrawerPanelByTestId.AbsolutePosition.X)
			ExpectFunction(NavigationDrawerBottomInsetByTestId.AbsolutePosition.X).toBe(NavigationDrawerPanelByTestId.AbsolutePosition.X)
			ExpectFunction(NavigationDrawerTopInsetByTestId.AbsolutePosition.Y + 47).toBe(NavigationDrawerPanelByTestId.AbsolutePosition.Y)
			ExpectFunction(NavigationDrawerBottomInsetByTestId.AbsolutePosition.Y).toBe(SetupResult.overlay.AbsolutePosition.Y + SetupResult.overlay.AbsoluteSize.Y)
			local Value = SetupResult.surfaceFill.value
			ExpectFunction(NavigationDrawerTopInsetByTestId.BackgroundColor3).toBe(Value.Color3)
			ExpectFunction(NavigationDrawerBottomInsetByTestId.BackgroundColor3).toBe(Value.Color3)
			ExpectFunction(NavigationDrawerTopInsetByTestId.BackgroundTransparency).toBe(Value.Transparency)
		end)
		ItFunction("sizes and places the strips like the panel on their first frame", function()
			-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), WaitUntilModule (upval)
			local SetupResult = setup()
			SetupResult.setSafeArea({ left = 0, top = 47, right = 0, bottom = 34 })
			SetupResult.render()
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.requests.showDrawer("AppNavRail")
			end)
			local NavigationDrawerTopInsetByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerTopInset")
			local NavigationDrawerBottomInsetByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerBottomInset")
			local NavigationDrawerPanelByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel")
			
			for _, value in {
				NavigationDrawerTopInsetByTestId,
				NavigationDrawerBottomInsetByTestId
			} do
				ExpectFunction(value.Visible).toBe(true)
				ExpectFunction(value.Size.X).toEqual(NavigationDrawerPanelByTestId.Size.X)
				ExpectFunction(value.Position.X).toEqual(NavigationDrawerPanelByTestId.Position.X)
			end
			NavigationDrawerPanelByTestId.Size = UDim2.new(0.5, 0, NavigationDrawerPanelByTestId.Size.Y.Scale, NavigationDrawerPanelByTestId.Size.Y.Offset)
			WaitUntilModule(function()
				-- upvalues: NavigationDrawerTopInsetByTestId (copy), NavigationDrawerPanelByTestId (copy), NavigationDrawerBottomInsetByTestId (copy)
				return NavigationDrawerTopInsetByTestId.Size.X == NavigationDrawerPanelByTestId.Size.X and NavigationDrawerBottomInsetByTestId.Size.X == NavigationDrawerPanelByTestId.Size.X and (NavigationDrawerTopInsetByTestId.Visible and NavigationDrawerBottomInsetByTestId.Visible)
			end, "the strips take the panel's declared width")
		end)
		ItFunction("draws no strip with zero insets, as on a console", function()
			-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.render()
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.requests.showDrawer("AppNavRail")
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.4)
			end)
			local NavigationDrawerBottomInsetByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerBottomInset")
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerTopInset").Visible).toBe(false)
			ExpectFunction(NavigationDrawerBottomInsetByTestId.Visible).toBe(false)
		end)
		ItFunction("follows the panel as it moves", function()
			-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), WaitUntilModule (upval)
			local SetupResult = setup()
			SetupResult.setSafeArea({ left = 0, top = 47, right = 0, bottom = 34 })
			SetupResult.render()
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.requests.showDrawer("AppNavRail")
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.4)
			end)
			local NavigationDrawerTopInsetByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerTopInset")
			local NavigationDrawerBottomInsetByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerBottomInset")
			local NavigationDrawerPanelByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NavigationDrawerPanel")
			WaitUntilModule(function(): boolean
				-- upvalues: NavigationDrawerTopInsetByTestId (copy), NavigationDrawerPanelByTestId (copy)
				return NavigationDrawerTopInsetByTestId.Visible and NavigationDrawerTopInsetByTestId.AbsoluteSize.X == NavigationDrawerPanelByTestId.AbsoluteSize.X
			end, "the strips take the panel's width")
			NavigationDrawerPanelByTestId.Position = UDim2.new(NavigationDrawerPanelByTestId.Position.X.Scale, NavigationDrawerPanelByTestId.Position.X.Offset - 120, NavigationDrawerPanelByTestId.Position.Y.Scale, NavigationDrawerPanelByTestId.Position.Y.Offset)
			WaitUntilModule(function(): boolean
				-- upvalues: NavigationDrawerTopInsetByTestId (copy), NavigationDrawerPanelByTestId (copy), NavigationDrawerBottomInsetByTestId (copy)
				return NavigationDrawerTopInsetByTestId.AbsolutePosition.X == NavigationDrawerPanelByTestId.AbsolutePosition.X and NavigationDrawerBottomInsetByTestId.AbsolutePosition.X == NavigationDrawerPanelByTestId.AbsolutePosition.X
			end, "the strips follow the panel")
		end)
		ItFunction("leaves the content where a no-inset run puts it", function()
			-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), WaitUntilModule (upval), ExpectFunction (upval)
			local function contentFrame(p3)
				-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), WaitUntilModule (upval)
				local SetupResult = setup()
				SetupResult.setSafeArea(p3)
				SetupResult.render()
				ActFunction(function()
					-- upvalues: SetupResult (copy)
					SetupResult.requests.showDrawer("AppNavRail")
				end)
				ActFunction(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.4)
				end)
				local ScreenDrawerByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Drawer")
				WaitUntilModule(function(): boolean
					-- upvalues: ScreenDrawerByTestId (copy)
					return ScreenDrawerByTestId.AbsoluteSize.X > 0
				end, "the content lays out")
				local AbsolutePosition = ScreenDrawerByTestId.AbsolutePosition
				local AbsoluteSize = ScreenDrawerByTestId.AbsoluteSize
				ReactTestingLibraryModule.cleanup()
				
				return AbsolutePosition, AbsoluteSize
			end
			
			local ContentFrameResult, ContentFrameResult2 = contentFrame({ left = 0, top = 0, right = 0, bottom = 0 })
			local ContentFrameResult1, ContentFrameResult2_1 = contentFrame({ left = 0, top = 47, right = 0, bottom = 34 })
			ExpectFunction(ContentFrameResult1).toEqual(ContentFrameResult)
			ExpectFunction(ContentFrameResult2_1).toEqual(ContentFrameResult2)
		end)
	end)
	ItFunction("pads the body and footer only when the route's layout is Inset", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		for _, value in { false, true } do
			local SetupResult = setup(nil, true, nil, value)
			SetupResult.render()
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.requests.showDrawer("AppNavRail")
			end)
			
			for _, value1 in { "Screen-Drawer", "Footer-Drawer" } do
				ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId(value1).Parent:HasTag("padding-x-medium")).toBe(not value)
			end
			ReactTestingLibraryModule.cleanup()
		end
	end)
end)