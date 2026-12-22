local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateViewportBoundsStoreModule = require(Parent.Impressions.createViewportBoundsStore)
local DetectorGeometryModule = require(Parent.Impressions.detectorGeometry)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local config = {
	AbsolutePosition = Vector2.new(90, 300),
	AbsoluteSize = Vector2.new(100, 100)
}
local config1 = { left = 0, top = 0, right = 0, bottom = 0 }

local function setup(Vector, p1, p2, p3)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), config1 (copy), List (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector })
	local t = {}
	
	local function record(p4, p5)
		-- upvalues: t (copy)
		t[p4.name] = p5
		
		return {}
	end
	
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = { Home = { region = "content" } },
		pages = {
			AppLayoutsModule.page("GameDetails", nil, nil, nil, record)
		},
		support = { "GameDetails" },
		transients = {
			AppLayoutsModule.transient("Menu", { sheet = {} }, nil, nil, record)
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	ChromeLayoutStoreModule.setLeftInset(p1)
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = SignalsModule.createSignal({
			coreUiTop = 0,
			left = (p2 or config1).left,
			top = (p2 or config1).top,
			right = (p2 or config1).right,
			bottom = (p2 or config1).bottom
		}),
		overscanMargin = SignalsModule.createSignal(p3 or config1)
	})
	table.insert(List, AppShellModule.destroy)
	table.insert(List, RootLayoutModule.destroy)
	
	return CallbackResult, RootLayoutModule, AppShellModule, t
end

local function isSeen(GameDetails)
	-- upvalues: CreateViewportBoundsStoreModule (copy), List (copy), DetectorGeometryModule (copy), config (copy)
	local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(GameDetails.chromeLayout.getContentBounds, GameDetails.paneBounds)
	table.insert(List, ViewportBoundsStoreModule.destroy)
	
	return DetectorGeometryModule.isInstanceVisible(config, {
		viewFillPercent = 0.25,
		viewPortBounds = ViewportBoundsStoreModule.getBounds(false),
		viewPortFillBounds = ViewportBoundsStoreModule.getScreenBounds(false)
	})
end

DescribeFunction("pane bounds", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), isSeen (copy), CreateViewportBoundsStoreModule (copy), List (copy), DetectorGeometryModule (copy), Callback (copy), SignalsModule (copy)
	ItFunction("counts an item only inside its entry's pane; a transient has no pane", function()
		-- upvalues: setup (upval), ExpectFunction (upval), isSeen (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup(Vector2.new(1500, 720), 80)
		SetupResult.navigation.navigate("GameDetails")
		ExpectFunction(SetupResult3.panes(false).mode).toBe("split")
		local Content = SetupResult2.composition(false).regions.content
		ExpectFunction(Content.x <= 90 and Content.x + Content.width >= 190).toBe(true)
		ExpectFunction(SetupResult4.GameDetails.paneBounds).never.toBeNil()
		ExpectFunction(isSeen(SetupResult4.GameDetails)).toBe(false)
		SetupResult.navigation.navigate("Menu")
		ExpectFunction(SetupResult4.Menu.paneBounds).toBeNil()
		ExpectFunction(isSeen(SetupResult4.Menu)).toBe(true)
		local SetupResult1, _, SetupResult3_1, SetupResult4_1 = setup(Vector2.new(390, 844), 0)
		SetupResult1.navigation.navigate("GameDetails")
		ExpectFunction(SetupResult3_1.panes(false).mode).never.toBe("split")
		ExpectFunction(isSeen(SetupResult4_1.GameDetails)).toBe(true)
	end)
	ItFunction("derives the pane in the same screen space as the content bounds, after the nav rail", function()
		-- upvalues: setup (upval), ExpectFunction (upval), CreateViewportBoundsStoreModule (upval), List (upval), DetectorGeometryModule (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup(Vector2.new(390, 844), 80)
		SetupResult.navigation.navigate("GameDetails")
		local ChromeLayout = SetupResult4.GameDetails.chromeLayout
		local PaneBoundsFunction = SetupResult4.GameDetails.paneBounds
		local PaneBoundsResult = PaneBoundsFunction(false)
		local ContentBounds = ChromeLayout.getContentBounds(false)
		local Content = SetupResult2.composition(false).regions.content
		ExpectFunction(PaneBoundsResult.min.X).toBe(80)
		ExpectFunction(PaneBoundsResult.min.X).toBe(Content.x)
		ExpectFunction(PaneBoundsResult.max.X).toBe(ContentBounds.max.X)
		local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(ChromeLayout.getContentBounds, PaneBoundsFunction)
		table.insert(List, ViewportBoundsStoreModule.destroy)
		
		local function isSeenAt(X)
			-- upvalues: DetectorGeometryModule (upval), ViewportBoundsStoreModule (copy)
			return DetectorGeometryModule.isInstanceVisible({
				AbsolutePosition = Vector2.new(X, 300),
				AbsoluteSize = Vector2.new(100, 100)
			}, {
				viewFillPercent = 0.25,
				viewPortBounds = ViewportBoundsStoreModule.getBounds(false),
				viewPortFillBounds = ViewportBoundsStoreModule.getScreenBounds(false)
			})
		end
		
		ExpectFunction(isSeenAt(-60)).toBe(false)
		ExpectFunction(isSeenAt(100)).toBe(true)
	end)
	ItFunction("offsets the pane by the app area's origin, as the content bounds are", function()
		-- upvalues: setup (upval), ExpectFunction (upval), CreateViewportBoundsStoreModule (upval), List (upval), DetectorGeometryModule (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup(Vector2.new(1920, 1080), 80, { left = 44, top = 0, right = 0, bottom = 0 }, { left = 96, top = 54, right = 96, bottom = 54 })
		SetupResult.navigation.navigate("GameDetails")
		local ChromeLayout = SetupResult4.GameDetails.chromeLayout
		local PaneBoundsFunction = SetupResult4.GameDetails.paneBounds
		local AppAreaResult = SetupResult2.appArea(false)
		local PaneBoundsResult = PaneBoundsFunction(false)
		local ContentBounds = ChromeLayout.getContentBounds(false)
		local Support = SetupResult2.composition(false).regions.support
		ExpectFunction(PaneBoundsResult.min).toEqual(Vector2.new(AppAreaResult.x + Support.x, AppAreaResult.y + Support.y))
		ExpectFunction(PaneBoundsResult.max).toEqual(Vector2.new(AppAreaResult.x + AppAreaResult.width, AppAreaResult.y + AppAreaResult.height))
		ExpectFunction(PaneBoundsResult.max.X).toBe(ContentBounds.max.X)
		local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(ChromeLayout.getContentBounds, PaneBoundsFunction)
		table.insert(List, ViewportBoundsStoreModule.destroy)
		ExpectFunction(DetectorGeometryModule.isInstanceVisible({
			AbsolutePosition = Vector2.new(AppAreaResult.x + AppAreaResult.width - 90, 500),
			AbsoluteSize = Vector2.new(80, 80)
		}, {
			viewFillPercent = 0.25,
			viewPortBounds = ViewportBoundsStoreModule.getBounds(false),
			viewPortFillBounds = ViewportBoundsStoreModule.getScreenBounds(false)
		})).toBe(true)
	end)
	ItFunction("keeps an entry's registry slots while its stores are rebuilt, and drops them on release", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewportBoundsStoreModule (upval), ExpectFunction (upval), List (upval)
		Callback({ viewport = Vector2.new(390, 844) })
		local Computed = SignalsModule.createComputed(function()
			return { min = Vector2.zero, max = Vector2.new(100, 100) }
		end)
		local Computed1 = SignalsModule.createComputed(function()
			return { min = Vector2.zero, max = Vector2.new(50, 100) }
		end)
		local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(Computed, Computed1)
		ViewportBoundsStoreModule.destroy()
		local ViewportBoundsStoreModule1 = CreateViewportBoundsStoreModule(Computed, Computed1)
		ExpectFunction(ViewportBoundsStoreModule1.getBounds).toBe(ViewportBoundsStoreModule.getBounds)
		ViewportBoundsStoreModule.release()
		ViewportBoundsStoreModule1.release()
		local ViewportBoundsStoreModule2 = CreateViewportBoundsStoreModule(Computed, Computed1)
		table.insert(List, ViewportBoundsStoreModule2.release)
		ExpectFunction(ViewportBoundsStoreModule2.getBounds).never.toBe(ViewportBoundsStoreModule.getBounds)
	end)
end)