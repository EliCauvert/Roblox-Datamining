local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local List = {}
Jest.mock(script.Parent.reportShellError, function()
	-- upvalues: List (copy)
	return function(_, p1)
		-- upvalues: List (upval)
		table.insert(List, (tostring(p1.hook)))
	end
end)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List1 = {}
AfterEachFunction(function()
	-- upvalues: List1 (copy)
	for i = #List1, 1, -1 do
		List1[i]()
	end
	table.clear(List1)
end)

local function setup(Enabled, ShouldOpenPagesInWindows, p1)
	-- upvalues: List (copy), DefaultHostFlagsModule (copy), Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), AppLayoutsModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List1 (copy)
	table.clear(List)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagSplitPaneMicroGamepadPointerControls = Enabled == true
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) }, { flags = DefaultHostFlagsModuleResult })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local config = { built = 0, disposed = 0 }
	local config1 = { preloaded = 0, opened = 0, steps = {} }
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		defaultSupport = "Avatar",
		bar = { "Home" },
		support = { "GameDetails" },
		roles = { Home = { region = "content" } },
		pages = {
			AppLayoutsModule.page("Avatar", nil, nil, function()
				-- upvalues: config1 (copy), p1 (copy)
				config1.preloaded += 1
				table.insert(config1.steps, "preload")
				
				if p1 then
					error("preload failed")
				end
			end, function(p2, p3)
				-- upvalues: config (copy), config1 (copy)
				config.built += 1
				local WhenOpenedFunction: (any) -> () = p3.whenOpened
				assert(WhenOpenedFunction ~= nil, "the shell binds whenOpened")
				WhenOpenedFunction(function()
					-- upvalues: config1 (upval)
					config1.opened += 1
					table.insert(config1.steps, "open")
				end)
				WhenOpenedFunction(function()
					-- upvalues: config1 (upval)
					table.insert(config1.steps, "open again")
				end)
				p2.scope.onDispose(function()
					-- upvalues: config (upval)
					config.disposed += 1
				end)
				
				return {}
			end),
			AppLayoutsModule.page("Settings"),
			AppLayoutsModule.page("Overlay", { withoutSupportSlot = "overlay" })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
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
	table.insert(List1, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	
	return AppShellModule, RootLayoutModule, config, config1
end

local function supportNames(p1)
	local List = {}
	
	for _, value in p1.surfaces(false).support do
		if value.visible then
			table.insert(List, value.entry.name)
		end
	end
	return List
end

DescribeFunction("the default support page", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), supportNames (copy), v1 (ref), List (copy)
	ItFunction("splits a content page from the first frame and draws the default page as the support pane's entry", function()
		-- upvalues: setup (upval), ExpectFunction (upval), supportNames (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		ExpectFunction(SetupResult.basePanes(false).mode).toBe("split")
		ExpectFunction(SetupResult2.composition(false).regions.support).never.toBeNil()
		ExpectFunction((supportNames(SetupResult2))).toEqual({ "Avatar" })
		ExpectFunction(#SetupResult.state.pageStack(false)).toBe(1)
		ExpectFunction(SetupResult3).toEqual({ built = 1, disposed = 0 })
	end)
	ItFunction("builds its entry once per show: a support route, a collapse and a page without split each dispose it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), supportNames (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.navigation.navigate("GameDetails")
		ExpectFunction((supportNames(SetupResult2))).toEqual({ "GameDetails" })
		ExpectFunction(SetupResult3).toEqual({ built = 1, disposed = 1 })
		SetupResult.navigation.goBack()
		ExpectFunction((supportNames(SetupResult2))).toEqual({ "Avatar" })
		ExpectFunction(SetupResult3).toEqual({ built = 2, disposed = 1 })
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(SetupResult.defaultSupport(false)).toBeNil()
		ExpectFunction(SetupResult3).toEqual({ built = 2, disposed = 2 })
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(SetupResult3).toEqual({ built = 3, disposed = 2 })
		SetupResult.navigation.navigate("Settings")
		ExpectFunction(SetupResult.basePanes(false).mode).toBe("single")
		ExpectFunction(SetupResult3).toEqual({ built = 3, disposed = 3 })
		SetupResult.navigation.goBack()
		ExpectFunction(SetupResult3).toEqual({ built = 4, disposed = 3 })
	end)
	ItFunction("is on no Back chain or Closure, and its one pane control is Collapse", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		ExpectFunction(SetupResult.supportPaneControls(false)).toEqual({
			canBack = false,
			canExpand = false,
			isExpanded = false,
			canClose = false,
			canCollapse = true
		})
		ExpectFunction(SetupResult.commands.goBack({ region = "support" })).toBe(false)
		ExpectFunction(SetupResult.commands.close({ region = "support" })).toBe(false)
		ExpectFunction(SetupResult.layoutMode.requestedSupportPaneMode(false)).toBe("normal")
		ExpectFunction(SetupResult3).toEqual({ built = 1, disposed = 0 })
	end)
	ItFunction("hides Collapse while a page draws over both panes", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.navigation.navigate("Overlay")
		ExpectFunction(#SetupResult.panes(false).overSplit).toBe(1)
		ExpectFunction(SetupResult.supportPaneControls(false).canCollapse).toBe(false)
		SetupResult.navigation.goBack()
		ExpectFunction(SetupResult.supportPaneControls(false).canCollapse).toBe(true)
	end)
	ItFunction("hides Collapse while the preferred input is directional", function()
		-- upvalues: setup (upval), v1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		v1.setPreferredInput("Directional")
		ExpectFunction(SetupResult.supportPaneControls(false).canCollapse).toBe(false)
		v1.setIsTvRemote(true)
		ExpectFunction(SetupResult.supportPaneControls(false).canCollapse).toBe(false)
	end)
	ItFunction("keeps Collapse on a TV remote with FFlagSplitPaneMicroGamepadPointerControls", function()
		-- upvalues: setup (upval), v1 (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		v1.setPreferredInput("Directional")
		ExpectFunction(SetupResult.supportPaneControls(false).canCollapse).toBe(false)
		v1.setIsTvRemote(true)
		ExpectFunction(SetupResult.supportPaneControls(false).canCollapse).toBe(true)
	end)
	ItFunction("gives stacked support pages Close, which pops them back to the default page, and no Collapse", function()
		-- upvalues: setup (upval), ExpectFunction (upval), supportNames (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.navigation.navigate("GameDetails")
		local SupportPaneControlsResult = SetupResult.supportPaneControls(false)
		ExpectFunction({
			SupportPaneControlsResult.canClose,
			SupportPaneControlsResult.canCollapse
		}).toEqual({ true, false })
		ExpectFunction(SetupResult.commands.close({ region = "support" })).toBe(true)
		ExpectFunction(SetupResult.layoutMode.requestedSupportPaneMode(false)).toBe("normal")
		ExpectFunction((supportNames(SetupResult2))).toEqual({ "Avatar" })
		local SupportPaneControlsResult1 = SetupResult.supportPaneControls(false)
		ExpectFunction({
			SupportPaneControlsResult1.canClose,
			SupportPaneControlsResult1.canCollapse
		}).toEqual({ false, true })
	end)
	ItFunction("is the support pane's active top while shown, until a support route covers it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local DefaultSupportResult = SetupResult.defaultSupport(false)
		assert(DefaultSupportResult ~= nil, "the default page is shown")
		ExpectFunction(SetupResult.active(false).regions.support).toBe(DefaultSupportResult)
		ExpectFunction(SetupResult.isEntryActive(DefaultSupportResult.key)(false)).toBe(true)
		SetupResult.navigation.navigate("GameDetails")
		local Support = SetupResult.active(false).regions.support
		ExpectFunction(if Support then Support.name else nil).toBe("GameDetails")
		ExpectFunction(SetupResult.isEntryActive(DefaultSupportResult.key)(false)).toBe(false)
	end)
	ItFunction("is neither drawn nor on screen while a window is active over its source", function()
		-- upvalues: setup (upval), ExpectFunction (upval), supportNames (upval)
		local SetupResult, SetupResult2 = setup(nil, true)
		local DefaultSupportResult = SetupResult.defaultSupport(false)
		assert(DefaultSupportResult ~= nil, "the default page is shown")
		ExpectFunction(SetupResult.isEntryOnScreen(DefaultSupportResult.key)(false)).toBe(true)
		SetupResult.commands.navigate("Settings")
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
		ExpectFunction((supportNames(SetupResult2))).toEqual({})
		ExpectFunction(SetupResult.isEntryOnScreen(DefaultSupportResult.key)(false)).toBe(false)
		ExpectFunction(SetupResult.isEntryActive(DefaultSupportResult.key)(false)).toBe(false)
		SetupResult.commands.goBack(nil)
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(false)
		ExpectFunction(SetupResult.defaultSupport(false)).toBe(DefaultSupportResult)
		ExpectFunction((supportNames(SetupResult2))).toEqual({ "Avatar" })
		ExpectFunction(SetupResult.isEntryOnScreen(DefaultSupportResult.key)(false)).toBe(true)
	end)
	ItFunction("preloads and opens each show's entry when it is built, with no navigation after it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		ExpectFunction({ SetupResult4.preloaded, SetupResult4.opened }).toEqual({ 1, 1 })
		local list = { "preload", "open", "open again" }
		ExpectFunction(SetupResult4.steps).toEqual(list)
		table.clear(SetupResult4.steps)
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(SetupResult3).toEqual({ built = 2, disposed = 1 })
		ExpectFunction({ SetupResult4.preloaded, SetupResult4.opened }).toEqual({ 2, 2 })
		ExpectFunction(SetupResult4.steps).toEqual(list)
		table.clear(SetupResult4.steps)
		SetupResult.navigation.navigate("GameDetails")
		SetupResult.navigation.goBack()
		ExpectFunction(SetupResult3).toEqual({ built = 3, disposed = 2 })
		ExpectFunction({ SetupResult4.preloaded, SetupResult4.opened }).toEqual({ 3, 3 })
		ExpectFunction(SetupResult4.steps).toEqual(list)
	end)
	ItFunction("still builds, opens and re-shows its entry when its route preload throws", function()
		-- upvalues: setup (upval), ExpectFunction (upval), List (upval), supportNames (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup(nil, nil, true)
		ExpectFunction(List).toEqual({ "preload" })
		ExpectFunction(SetupResult4.steps).toEqual({ "preload", "open", "open again" })
		ExpectFunction((supportNames(SetupResult2))).toEqual({ "Avatar" })
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(SetupResult3).toEqual({ built = 2, disposed = 1 })
		ExpectFunction(List).toEqual({ "preload", "preload" })
		ExpectFunction((supportNames(SetupResult2))).toEqual({ "Avatar" })
	end)
	ItFunction("tells the header whether opening the pane shows something", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.hasSupportContent(SetupResult.state.pageStack(false), false)).toBe(true)
	end)
end)