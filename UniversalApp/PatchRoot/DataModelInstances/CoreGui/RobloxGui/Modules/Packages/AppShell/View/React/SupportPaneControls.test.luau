local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = nil
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local SupportPaneControlsModule = require(script.Parent.SupportPaneControls)
local Callback1 = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local Callback2 = CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function renderInPane(Layout)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SupportPaneControlsModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { reducedMotion = true } }, {
		Pane = TypedReactModule.createElement("Frame", {
			Position = UDim2.fromOffset(300, 0),
			Size = UDim2.fromOffset(400, 381),
			[TypedReactModule.Tag] = "data-testid=Pane"
		}, {
			Controls = TypedReactModule.createElement(SupportPaneControlsModule, { layout = Layout })
		})
	}))
end

ItFunction("sits at the top of the pane under a notch safe area", function()
	-- upvalues: v1 (ref), CreateFakeInputStoreModule (copy), Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), renderInPane (copy), Callback1 (copy), ExpectFunction (copy)
	v1 = CreateFakeInputStoreModule()
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(749, 381) }, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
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
			left = 62,
			top = 20,
			right = 62,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	local Copy = table.clone(RootLayoutModule)
	Copy.shell = table.clone(AppShellModule)
	Copy.shell.supportPaneControls = SignalsModule.createSignal({
		canBack = true,
		canExpand = true,
		isExpanded = false,
		canClose = true,
		canCollapse = false
	})
	local RenderInPaneResult = renderInPane(Copy)
	Callback1(function()
		-- upvalues: RenderInPaneResult (copy), ExpectFunction (upval)
		ExpectFunction(RenderInPaneResult.getByTestId("support-pane-controls").AbsolutePosition.Y).toBe(RenderInPaneResult.getByTestId("Pane").AbsolutePosition.Y)
	end)
	RootLayoutModule.destroy()
	AppShellModule.destroy()
end)
ItFunction("draws one Collapse control top right on the default support page; its press collapses and persists", function()
	-- upvalues: CreateFakeInputStoreModule (copy), v1 (ref), Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), renderInPane (copy), Callback1 (copy), ExpectFunction (copy), Callback2 (copy)
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) }, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		defaultSupport = "Avatar",
		bar = { "Home" },
		support = { "GameDetails" },
		roles = { Home = { region = "content" } },
		pages = { AppLayoutsModule.page("Avatar") }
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
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	local RenderInPaneResult = renderInPane(RootLayoutModule)
	Callback1(function()
		-- upvalues: RenderInPaneResult (copy), ExpectFunction (upval)
		local PaneByTestId = RenderInPaneResult.getByTestId("Pane")
		local SupportPaneCollapseButtonByTestId = RenderInPaneResult.getByTestId("support-pane-collapse-button")
		ExpectFunction(RenderInPaneResult.queryByTestId("support-pane-controls")).toBeNil()
		ExpectFunction(SupportPaneCollapseButtonByTestId.AbsolutePosition.X + SupportPaneCollapseButtonByTestId.AbsoluteSize.X).toBe(PaneByTestId.AbsolutePosition.X + PaneByTestId.AbsoluteSize.X - 16)
		ExpectFunction(SupportPaneCollapseButtonByTestId.AbsolutePosition.Y).toBe(PaneByTestId.AbsolutePosition.Y + 12)
		ExpectFunction(SupportPaneCollapseButtonByTestId.AbsoluteSize).toEqual(Vector2.new(40, 40))
	end)
	Callback2(RenderInPaneResult.getByTestId("support-pane-collapse-button"))
	ExpectFunction(AppShellModule.layoutMode.requestedSupportPaneMode(false)).toBe("collapsed")
	ExpectFunction(CallbackResult.storageValues.SplitPaneCollapsedPreference).toBe("true")
	Callback1(function()
		-- upvalues: ExpectFunction (upval), RenderInPaneResult (copy)
		ExpectFunction(RenderInPaneResult.queryByTestId("support-pane-collapse-button")).toBeNil()
	end)
	RootLayoutModule.destroy()
	AppShellModule.destroy()
end)