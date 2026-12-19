local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local NavigationDrawerTelemetryModule = require(Parent.AppShell.Generated.NavigationDrawerTelemetry)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local NavigationDrawerButtonModule = require(script.Parent.NavigationDrawerButton)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Destroys = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Destroys (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #Destroys, 1, -1 do
		Destroys[i]()
	end
	table.clear(Destroys)
end)
DescribeFunction("NavigationDrawerButton", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), Destroys (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), NavigationDrawerButtonModule (copy), ExpectFunction (copy), Callback (copy), NavigationDrawerTelemetryModule (copy)
	ItFunction("is a selectable hamburger that opens the drawer with source AppNavRail", function()
		-- upvalues: Callback1 (upval), CreateTransientRequestsModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), Destroys (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), NavigationDrawerButtonModule (upval), ExpectFunction (upval), Callback (upval), NavigationDrawerTelemetryModule (upval)
		local CallbackResult, CallbackResult2 = Callback1(nil, { createTransientRequests = CreateTransientRequestsModule })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			transients = {
				AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		CallbackResult.navigation = AppShellModule.navigation
		table.insert(Destroys, AppShellModule.destroy)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Button = TypedReactModule.createElement(NavigationDrawerButtonModule, { placement = "rail" })
		}))
		local CoreUiFlyoutHamburgerByTestId = RenderResult.getByTestId("core-ui-flyout-hamburger")
		ExpectFunction(CoreUiFlyoutHamburgerByTestId.Selectable).toBe(true)
		ExpectFunction(RenderResult.getByText(FoundationModule.Enums.IconName.ThreeBarsHorizontal)).toBeDefined()
		Callback(CoreUiFlyoutHamburgerByTestId)
		ExpectFunction(AppShellModule.requests.drawerOpen(false)).toBe(true)
		local List = {}
		
		for _, value in CallbackResult.recorded.telemetry do
			if value.config.eventName == NavigationDrawerTelemetryModule.eventNames.coreui_flyout_side_panel_open then
				table.insert(List, assert(assert(value.data, "event has data").customFields, "event has customFields").source)
			end
		end
		ExpectFunction(List).toEqual({ "AppNavRail" })
	end)
end)