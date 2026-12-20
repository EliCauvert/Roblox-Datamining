local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function setup()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), SignalsModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), List (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		transients = {
			AppLayoutsModule.transient("Call", { isAppWide = true, companion = {} }),
			AppLayoutsModule.transient("ExpandedCall", {
				isAppWide = true,
				companion = { defaultPresentation = "expanded" }
			})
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
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	
	return RootLayoutModule
end

DescribeFunction("createCompanion", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("holds the presentation per companion entry: default, in-place changes, dismiss, a fresh next one", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Requests = SetupResult.shell.requests
		Requests.showCompanion("Call")
		local AppCompanionResult = SetupResult.appCompanion(false)
		local Companion = AppCompanionResult.companion
		ExpectFunction(Companion.presentation(false)).toBe("collapsed")
		Companion.expand()
		ExpectFunction(Companion.presentation(false)).toBe("expanded")
		ExpectFunction(SetupResult.appCompanion(false)).toBe(AppCompanionResult)
		Companion.collapse()
		ExpectFunction(Companion.presentation(false)).toBe("collapsed")
		Companion.expand()
		Companion.dismiss()
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
		Requests.showCompanion("Call")
		ExpectFunction(SetupResult.appCompanion(false).companion.presentation(false)).toBe("collapsed")
	end)
	ItFunction("starts at the route's defaultPresentation", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.shell.requests.showCompanion("ExpandedCall")
		ExpectFunction(SetupResult.appCompanion(false).companion.presentation(false)).toBe("expanded")
	end)
end)