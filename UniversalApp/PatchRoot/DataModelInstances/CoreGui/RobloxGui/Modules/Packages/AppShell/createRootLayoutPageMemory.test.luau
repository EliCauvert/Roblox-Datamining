local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(script.Parent.createPageMemory, function()
	-- upvalues: List (copy)
	return function()
		-- upvalues: List (upval)
		return {
			changed = function(p1)
				-- upvalues: List (upval)
				table.insert(List, p1.name)
			end,
			stop = function() end
		}
	end
end)
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local SignalsModule = require(Parent.Signals)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)
DescribeFunction("page memory sampling", function()
	-- upvalues: ItFunction (copy), List (copy), Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("starts for the launch page and restarts for the next active page", function()
		-- upvalues: List (upval), Callback (upval), CreateFakeInputStoreModule (upval), v1 (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
		table.clear(List)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) })
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Cursor")
		v1 = FakeInputStoreModule
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			roles = {
				Home = { region = "content" },
				Settings = { region = "content" }
			},
			pages = { AppLayoutsModule.page("Settings") }
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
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
		ExpectFunction(List).toEqual({ "Home" })
		AppShellModule.commands.navigate("Settings")
		ExpectFunction(List).toEqual({ "Home", "Settings" })
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
end)