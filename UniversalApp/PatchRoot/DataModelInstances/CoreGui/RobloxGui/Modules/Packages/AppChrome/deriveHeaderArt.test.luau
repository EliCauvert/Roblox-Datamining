local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local DeriveHeaderArtModule = require(script.Parent.deriveHeaderArt)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local config = {
	left = 44,
	top = 24,
	right = 44,
	bottom = 20,
	coreUiTop = 0
}

local function setup(Vector, Bottom)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), config (copy), CreateRootLayoutModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy), DeriveHeaderArtModule (copy)
	local _, CallbackResult2 = Callback({ viewport = Vector })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(false)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = { Home = { region = "content" } },
		support = { "Profile" },
		pageOptions = {
			Home = { header = { titleKey = "Home", hasThemeArt = true } },
			Profile = { header = { titleKey = "Profile", hasThemeArt = true } }
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local Computed = SignalsModule.createComputed(function()
		-- upvalues: config (upval)
		return config
	end)
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		overscanMargin = SignalsModule.createSignal({
			left = Bottom,
			top = Bottom,
			right = Bottom,
			bottom = Bottom
		}),
		safeArea = Computed
	})
	local AppChromeModule = CreateAppChromeModule({
		metrics = TestMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
		composition = RootLayoutModule.composition,
		appArea = RootLayoutModule.appArea,
		paneRectOf = RootLayoutModule.paneRectOf,
		beyondAppArea = RootLayoutModule.beyondAppArea,
		definition = { hasNavBar = true },
		safeArea = Computed
	})
	
	return AppShellModule, RootLayoutModule, AppChromeModule, CallbackResult2, function(p1)
		-- upvalues: SignalsModule (upval), RootLayoutModule (copy), DeriveHeaderArtModule (upval), AppChromeModule (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: RootLayoutModule (upval), p1 (copy), DeriveHeaderArtModule (upval), AppChromeModule (upval)
			local PaneRectOfResult = RootLayoutModule.paneRectOf(p1, p2)
			
			return if PaneRectOfResult == nil then nil else DeriveHeaderArtModule.deriveHeaderArt({
				pane = PaneRectOfResult,
				area = RootLayoutModule.appArea(p2),
				beyond = RootLayoutModule.beyondAppArea(p2),
				header = AppChromeModule.headerFrameOf(p1)(p2)
			})
		end)
	end, function(p1, Vector)
		-- upvalues: RootLayoutModule (copy), AppChromeModule (copy)
		local PaneRectOfResult = RootLayoutModule.paneRectOf(p1, false)
		local AppAreaResult = RootLayoutModule.appArea(false)
		local NewX = AppAreaResult.x + math.round(PaneRectOfResult.x)
		local NewY = AppAreaResult.y + math.round(PaneRectOfResult.y) + AppChromeModule.headerFrameOf(p1)(false).top
		
		return {
			left = NewX + Vector.x,
			top = NewY + Vector.y,
			right = NewX + Vector.x + Vector.width,
			bottom = NewY + Vector.y + Vector.height
		}, {
			left = AppAreaResult.x + math.round(PaneRectOfResult.x),
			top = AppAreaResult.y + math.round(PaneRectOfResult.y),
			right = AppAreaResult.x + math.round(PaneRectOfResult.x + PaneRectOfResult.width),
			bottom = AppAreaResult.y + math.round(PaneRectOfResult.y + PaneRectOfResult.height)
		}
	end, function()
		-- upvalues: RootLayoutModule (copy), AppChromeModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		RootLayoutModule.destroy()
		AppChromeModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end
end

local Vectors = {
	Vector2.new(844, 390),
	Vector2.new(1024, 768),
	Vector2.new(1280, 800),
	Vector2.new(1920, 1080)
}
local list = {
	"none",
	"normal",
	"wide",
	"collapsed",
	"expanded"
}
DescribeFunction("Classic header art bounded by its pane", function()
	-- upvalues: Vectors (copy), list (copy), ItFunction (copy), setup (copy), ExpectFunction (copy), TypedTutilsModule (copy), DeriveHeaderArtModule (copy)
	for _, value in { 0, 48 } do
		for _, _vector in Vectors do
			for _, value1 in list do
				ItFunction(`stays in its pane at {_vector.X}x{_vector.Y}, overscan {value}, support {value1}`, function()
					-- upvalues: setup (upval), _vector (copy), value (copy), value1 (copy), ExpectFunction (upval), TypedTutilsModule (upval)
					local SetupResult, SetupResult2, SetupResult3, SetupResult4, SetupResult5, SetupResult6, SetupResult7 = setup(_vector, value)
					
					if value1 ~= "none" then
						SetupResult.navigation.navigate("Profile")
					end
					if value1 == "wide" then
						SetupResult.layoutMode.setSupportWidth(_vector.X * 0.6)
					elseif value1 == "collapsed" or value1 == "expanded" then
						SetupResult.layoutMode.setTemporarySupportPaneMode(value1)
					end
					local OnScreen = SetupResult.panes(false).onScreen
					local t = {}
					local t1 = {}
					local PaneRectOfResults = {}
					
					for _, value2 in OnScreen do
						t[value2] = SetupResult5(value2)
						t1[value2] = t[value2](false)
						PaneRectOfResults[value2] = SetupResult2.paneRectOf(value2, false)
					end
					for i = 600, 2400, 300 do
						SetupResult4.setViewportSize(Vector2.new(i, _vector.Y))
						
						for _, value3 in OnScreen do
							local v1 = t[value3](false)
							
							if v1 ~= nil then
								local SetupResultResult, SetupResultResult2 = SetupResult6(value3, v1)
								local AppAreaResult = SetupResult2.appArea(false)
								local BeyondAppAreaResult = SetupResult2.beyondAppArea(false)
								local v2 = SetupResult3.headerFrameOf(value3)(false)
								ExpectFunction(SetupResultResult.left).toBe(if SetupResultResult2.left <= AppAreaResult.x then AppAreaResult.x - BeyondAppAreaResult.left else SetupResultResult2.left)
								ExpectFunction(SetupResultResult.right).toBe(if AppAreaResult.x + math.round(AppAreaResult.width) <= SetupResultResult2.right then AppAreaResult.x + math.round(AppAreaResult.width) + BeyondAppAreaResult.right else SetupResultResult2.right)
								ExpectFunction(SetupResultResult.top).toBe(if SetupResultResult2.top <= AppAreaResult.y then AppAreaResult.y - BeyondAppAreaResult.top else SetupResultResult2.top)
								ExpectFunction(SetupResultResult.bottom).toBe(SetupResultResult2.top + v2.top + v2.statusBar + v2.barHeight)
							end
						end
						local CompositionResult = SetupResult2.composition(false)
						local ContentRight: number = SetupResult3.insetBackground(false).contentRight
						
						if ContentRight ~= nil then
							for _, value5 in OnScreen do
								local PaneRectOfResult = SetupResult2.paneRectOf(value5, false)
								local v3 = t[value5](false)
								
								if v3 ~= nil and PaneRectOfResult ~= nil and TypedTutilsModule.shallowEqual(PaneRectOfResult, CompositionResult.regions.content) then
									ExpectFunction(SetupResult6(value5, v3).right).toBe((math.round(ContentRight)))
								end
							end
						end
					end
					SetupResult4.setViewportSize(_vector)
					
					for _, value4 in OnScreen do
						local v4 = t[value4](false)
						local Entry = t1[value4]
						
						if TypedTutilsModule.shallowEqual(SetupResult2.paneRectOf(value4, false), PaneRectOfResults[value4]) then
							if Entry == nil or v4 == nil then
								ExpectFunction(v4).toBe(Entry)
							else
								ExpectFunction(TypedTutilsModule.shallowEqual(v4, Entry)).toBe(true)
							end
						end
					end
					SetupResult7()
				end)
			end
		end
	end
	ItFunction("puts the two panes' arts side by side with no overlap and no gap", function()
		-- upvalues: setup (upval), ExpectFunction (upval), TypedTutilsModule (upval)
		local SetupResult, SetupResult2, _, _, SetupResult5, SetupResult6, SetupResult7 = setup(Vector2.new(1280, 800), 0)
		SetupResult.navigation.navigate("Profile")
		local CompositionResult = SetupResult2.composition(false)
		ExpectFunction(CompositionResult.variant).toBe("splitRight")
		local v5 = ""
		local v6 = ""
		
		for _, value in SetupResult.panes(false).onScreen do
			local PaneRectOfResult = SetupResult2.paneRectOf(value, false)
			
			if PaneRectOfResult == nil or CompositionResult.regions.support == nil or not TypedTutilsModule.shallowEqual(PaneRectOfResult, CompositionResult.regions.support) then
				v5 = value
			else
				v6 = value
			end
		end
		ExpectFunction(SetupResult6(v5, (SetupResult5(v5)(false))).right).toBe(SetupResult6(v6, (SetupResult5(v6)(false))).left)
		SetupResult7()
	end)
	ItFunction("follows the bar as it scrolls away: top pinned at the screen's top, bottom with the bar row", function()
		-- upvalues: DeriveHeaderArtModule (upval), ExpectFunction (upval)
		local config = { x = -44, y = -24, width = 1324, height = 104 }
		local ArtAtTravelResult = DeriveHeaderArtModule.artAtTravel(config, 40)
		ExpectFunction(ArtAtTravelResult.y - 40).toBe(config.y)
		ExpectFunction(ArtAtTravelResult.y + ArtAtTravelResult.height).toBe(config.y + config.height)
		ExpectFunction(DeriveHeaderArtModule.artAtTravel(config, 500).height).toBe(0)
	end)
	ItFunction("draws no art for a pane with no width at the app area's trailing edge, whatever lies beyond it", function()
		-- upvalues: DeriveHeaderArtModule (upval), ExpectFunction (upval)
		ExpectFunction((DeriveHeaderArtModule.deriveHeaderArt({
			pane = { x = 900, y = 0, width = 0, height = 800 },
			area = { x = 0, y = 0, width = 900, height = 800 },
			beyond = { left = 44, top = 24, right = 44, bottom = 20 },
			header = {
				top = 0,
				height = 56,
				travel = 56,
				statusBar = 24,
				insetTop = 0,
				hasInsetCover = false,
				barHeight = 56,
				belowRowTop = 0,
				belowRow = 0,
				subtabTop = 0,
				isContained = false,
				subtab = 0
			}
		}))).toBeNil()
	end)
end)