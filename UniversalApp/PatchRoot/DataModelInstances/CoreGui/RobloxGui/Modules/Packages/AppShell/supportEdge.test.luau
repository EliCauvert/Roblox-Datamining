local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local v1 = nil
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local SignalsModule = require(Parent.Signals)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local SupportEdgeModule = require(script.Parent.supportEdge)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Destroys = {}
AfterEachFunction(function()
	-- upvalues: Destroys (copy)
	for i = #Destroys, 1, -1 do
		Destroys[i]()
	end
	table.clear(Destroys)
end)

local function compositionOver(p1)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), Destroys (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Mirrored" },
		support = { "GameDetails" },
		roles = {
			Home = { region = "content" },
			Mirrored = { region = "content" }
		},
		pageOptions = { Mirrored = { split = "left" } }
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	ChromeLayoutStoreModule.setLeftInset(80)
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
	table.insert(Destroys, RootLayoutModule.destroy)
	table.insert(Destroys, AppShellModule.destroy)
	CallbackResult.navigation.navigate(p1)
	CallbackResult.navigation.navigate("GameDetails")
	
	return RootLayoutModule.composition(false)
end

ItFunction("sits on the support pane's left edge for splitRight, at the content's right end", function()
	-- upvalues: compositionOver (copy), ExpectFunction (copy), SupportEdgeModule (copy)
	local Home = compositionOver("Home")
	local Content = Home.regions.content
	local Support = Home.regions.support
	ExpectFunction(Home.variant).toBe("splitRight")
	ExpectFunction(SupportEdgeModule.x(Home)).toBe(Support.x)
	ExpectFunction(SupportEdgeModule.x(Home)).toBe(Content.x + Content.width)
	ExpectFunction(SupportEdgeModule.widthAfterDrag(Home, -10)).toBe(Support.width + 10)
end)
ItFunction("mirrors for splitLeft: the support pane's right edge, at the content's left end", function()
	-- upvalues: compositionOver (copy), ExpectFunction (copy), SupportEdgeModule (copy)
	local Mirrored = compositionOver("Mirrored")
	local Support = Mirrored.regions.support
	ExpectFunction(Mirrored.variant).toBe("splitLeft")
	ExpectFunction(SupportEdgeModule.x(Mirrored)).toBe(Support.x + Support.width)
	ExpectFunction(SupportEdgeModule.x(Mirrored)).toBe(Mirrored.regions.content.x)
	ExpectFunction(SupportEdgeModule.widthAfterDrag(Mirrored, 10)).toBe(Support.width + 10)
end)