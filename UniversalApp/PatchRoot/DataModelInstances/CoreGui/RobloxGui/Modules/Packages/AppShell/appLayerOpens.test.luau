local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
DescribeFunction("app layer entry opens", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("runs an app-wide Dialog route's whenOpened work when it opens", function()
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
		local Count = 0
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = { AppLayoutsModule.page("Settings") },
			transients = {
				AppLayoutsModule.transient("Ask", { dialog = {} }, nil, nil, function(_, p1)
					-- upvalues: Count (ref)
					local WhenOpenedFunction: (any) -> () = p1.whenOpened
					assert(WhenOpenedFunction ~= nil, "the shell binds whenOpened")
					WhenOpenedFunction(function()
						-- upvalues: Count (upval)
						Count += 1
					end)
					
					return {}
				end)
			}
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
		CallbackResult.showDialog({
			route = "Ask",
			isAppWide = true,
			routeParameters = { id = 3 }
		})
		ExpectFunction(Count).toBe(1)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
end)