local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(Object)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(Object.StatusBarSize.Y)
		local Connection = Object:GetPropertyChangedSignal("StatusBarSize"):Connect(function()
			-- upvalues: Signal2 (copy), Object (copy)
			Signal2(Object.StatusBarSize.Y)
		end)
		
		return Signal, function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	local config = { bottom = 0, right = 0 }
	
	return function()
		-- upvalues: config (copy)
		return function()
			-- upvalues: config (upval)
			return config
		end, function() end
	end
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local _Vector2 = Vector2.new(390, 844)
local _Vector2_1 = Vector2.new(844, 390)
local TestMetricsModuleResult = TestMetricsModule()
local NewHeaderBarHeightResult = 20 + TestMetricsModuleResult.headerBarHeight(_Vector2.X, false)
local NewHeaderBarHeightResult1 = 20 + TestMetricsModuleResult.headerBarHeight(_Vector2_1.X, false)
local NavigationBarHeightResult = TestMetricsModuleResult.navigationBarHeight(false, false)
local NavigationRailWidthResult = TestMetricsModuleResult.navigationRailWidth(false, false)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function setup(Contributions, p1, p2)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), _Vector2 (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CreateAppChromeModule (copy), TestMetricsModuleResult (copy), CreateVisibleTabsModule (copy), List (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = {
			{ route = "Home", labelKey = "Nav.Home" },
			{ route = "Library", labelKey = "Nav.Library" }
		},
		containers = {
			Library = {
				initial = "ShelfView",
				views = {
					{ route = "ShelfView", labelKey = "Library.Shelf" },
					{ route = "ArchiveView", labelKey = "Library.Archive" }
				}
			}
		},
		pageOptions = {
			Home = { header = { titleKey = "Home.Title" } },
			ShelfView = { header = { titleKey = "Library.Title" } },
			ArchiveView = {
				header = { titleKey = "Library.Title" },
				chrome = { hasHeaderBar = false }
			}
		},
		pages = {
			AppLayoutsModule.page("Details", { header = { leadingAction = "back" } }),
			AppLayoutsModule.page("Fullscreen", { chrome = { hasHeaderBar = false } }),
			AppLayoutsModule.page("Party", {
				header = { leadingAction = "back" },
				chrome = { shouldDisableTopBanner = true }
			})
		}
	})
	local CallbackResult, CallbackResult2 = Callback({
		viewport = p1 or _Vector2,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(true)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local AppChromeModule = CreateAppChromeModule({
		metrics = TestMetricsModuleResult,
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			return ChromeLayoutStoreModule
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		definition = { hasNavBar = true, contributions = Contributions },
		safeArea = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = p2 or 0 })
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	
	return {
		shell = AppShellModule,
		chrome = AppChromeModule,
		layout = ChromeLayoutStoreModule
	}
end

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

DescribeFunction("empty positions", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), NewHeaderBarHeightResult (copy), NavigationBarHeightResult (copy)
	ItFunction("change no inset, show no navigation contribution and let the whole top inset scroll away", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NewHeaderBarHeightResult (upval), NavigationBarHeightResult (upval)
		for _, value in { setup(nil), (setup({})) } do
			ExpectFunction(value.chrome.insetsOf(value.chrome.activeHeaderKey(false))(false)).toEqual({
				left = 0,
				panel = 0,
				navTop = 0,
				screenTop = 0,
				headerBelowRow = 0,
				subtab = 0,
				pinned = 0,
				screenBottom = 0,
				top = NewHeaderBarHeightResult,
				bottom = NavigationBarHeightResult
			})
			ExpectFunction(value.chrome.navigationContributions(false)).toEqual({ hasLeading = false, hasTrailing = false })
			ExpectFunction(value.chrome.screenBottomShown(false)).toBe(false)
			ExpectFunction(value.layout.getHeight(false)).toBe(NewHeaderBarHeightResult)
			ExpectFunction(value.layout.getScrollAwayHeight(false)).toBeNil()
		end
	end)
end)
DescribeFunction("headerBelowRow", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), NewHeaderBarHeightResult (copy)
	ItFunction("adds its rounded height to the top bar, all of which scrolls away", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NewHeaderBarHeightResult (upval)
		local v1 = 31.6
		local SetupResult = setup({
			headerBelowRow = {
				getHeight = function()
					-- upvalues: v1 (copy)
					return v1
				end
			}
		})
		local v2 = SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v2.top).toBe(NewHeaderBarHeightResult + 32)
		ExpectFunction(v2.headerBelowRow).toBe(32)
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(NewHeaderBarHeightResult + 32)
		ExpectFunction(SetupResult.layout.getScrollAwayHeight(false)).toBeNil()
	end)
	ItFunction("reserves nothing on a route without a top bar", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local v1 = 32
		local SetupResult = setup({
			headerBelowRow = {
				getHeight = function()
					-- upvalues: v1 (copy)
					return v1
				end
			}
		})
		SetupResult.shell.navigation.navigate("Fullscreen")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).top).toBe(0)
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).headerBelowRow).toBe(0)
	end)
end)
DescribeFunction("subtab", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), NewHeaderBarHeightResult (copy), SignalsModule (copy)
	ItFunction("adds its rounded height under headerBelowRow while a container shows a view", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NewHeaderBarHeightResult (upval)
		local v1 = 31.6
		local HeaderBelowRow = {
			getHeight = function()
				-- upvalues: v1 (copy)
				return v1
			end
		}
		local v2 = 47.6
		local SetupResult = setup({
			headerBelowRow = HeaderBelowRow,
			subtab = {
				getHeight = function()
					-- upvalues: v2 (copy)
					return v2
				end
			}
		})
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).subtab).toBe(0)
		SetupResult.shell.navigation.navigate("Library")
		local v3 = SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v3.subtab).toBe(48)
		ExpectFunction(v3.headerBelowRow).toBe(32)
		ExpectFunction(v3.top).toBe(NewHeaderBarHeightResult + 32 + 48)
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(NewHeaderBarHeightResult + 32 + 48)
		ExpectFunction(v3.pinned).toBe(20)
	end)
	ItFunction("SHOULD show the sub-tabs inset in at most lua-apps' 2 passes when a container mounts", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval)
		local v1 = 48
		local SetupResult = setup({
			subtab = {
				getHeight = function()
					-- upvalues: v1 (copy)
					return v1
				end
			}
		})
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: SetupResult (copy), Count (ref)
			SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(p1))(p1)
			Count += 1
		end)
		SetupResult.shell.navigation.navigate("Library")
		ExpectFunction(Count).toBeLessThanOrEqual(2)
		Effect()
	end)
	ItFunction("switching subtab keeps it; a page above the view and a tab without subtab release it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local v1 = 48
		local SetupResult = setup({
			subtab = {
				getHeight = function()
					-- upvalues: v1 (copy)
					return v1
				end
			}
		})
		SetupResult.shell.navigation.navigate("Library")
		SetupResult.shell.navigation.navigate("ArchiveView")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).subtab).toBe(0)
		SetupResult.shell.navigation.navigate("ShelfView")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).subtab).toBe(48)
		SetupResult.shell.navigation.navigate("Details")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).subtab).toBe(0)
		SetupResult.shell.navigation.goBack()
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).subtab).toBe(48)
		SetupResult.shell.navigation.navigate("Home")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).subtab).toBe(0)
	end)
	ItFunction("is nothing without the contribution", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NewHeaderBarHeightResult (upval)
		local SetupResult = setup(nil)
		SetupResult.shell.navigation.navigate("Library")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).subtab).toBe(0)
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).top).toBe(NewHeaderBarHeightResult)
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).pinned).toBe(0)
	end)
end)
DescribeFunction("screenTop", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), NewHeaderBarHeightResult (copy)
	ItFunction("pushes the chrome down and stays when the top bar scrolls away", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NewHeaderBarHeightResult (upval)
		local v1 = 40
		local SetupResult = setup({
			screenTop = {
				getHeight = function()
					-- upvalues: v1 (copy)
					return v1
				end
			}
		})
		local v2 = SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v2.top).toBe(40 + NewHeaderBarHeightResult)
		ExpectFunction(v2.screenTop).toBe(40)
		ExpectFunction(SetupResult.layout.getScrollAwayHeight(false)).toBe(NewHeaderBarHeightResult)
	end)
	ItFunction("still reserves its height on a route without a top bar", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local v1 = 40
		local SetupResult = setup({
			screenTop = {
				getHeight = function()
					-- upvalues: v1 (copy)
					return v1
				end
			}
		})
		SetupResult.shell.navigation.navigate("Fullscreen")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).top).toBe(40)
	end)
	ItFunction("is hidden while a shouldDisableTopBanner route is active", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NewHeaderBarHeightResult (upval)
		local v1 = 40
		local SetupResult = setup({
			screenTop = {
				getHeight = function()
					-- upvalues: v1 (copy)
					return v1
				end
			}
		})
		SetupResult.shell.navigation.navigate("Party")
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).screenTop).toBe(0)
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).top).toBe(NewHeaderBarHeightResult)
		ExpectFunction(SetupResult.layout.getScrollAwayHeight(false)).toBeNil()
		SetupResult.shell.navigation.goBack()
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).screenTop).toBe(40)
	end)
end)
DescribeFunction("screenBottom", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), NavigationBarHeightResult (copy), _Vector2_1 (copy)
	ItFunction("reserves its height above the bottom of the page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NavigationBarHeightResult (upval)
		local v1 = true
		
		local function GetShown()
			-- upvalues: v1 (copy)
			return v1
		end
		
		local v2 = 48
		local SetupResult = setup({
			screenBottom = {
				getShown = GetShown,
				getHeight = function()
					-- upvalues: v2 (copy)
					return v2
				end
			}
		})
		local v3 = SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v3.screenBottom).toBe(48)
		ExpectFunction(v3.bottom).toBe(NavigationBarHeightResult + 48)
		ExpectFunction(SetupResult.layout.getBottomInset(false)).toBe(NavigationBarHeightResult + 48)
	end)
	ItFunction("reserves only what is above the device bottom inset it extends into", function()
		-- upvalues: setup (upval), _Vector2_1 (upval), ExpectFunction (upval)
		local v1 = true
		
		local function GetShown()
			-- upvalues: v1 (copy)
			return v1
		end
		
		local v2 = 48
		local SetupResult = setup({
			screenBottom = {
				getShown = GetShown,
				getHeight = function()
					-- upvalues: v2 (copy)
					return v2
				end
			}
		}, _Vector2_1, 33.5)
		local v3 = SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v3.screenBottom).toBe(14)
		ExpectFunction(v3.bottom).toBe(14)
		ExpectFunction(SetupResult.chrome.screenBottomShown(false)).toBe(true)
		ExpectFunction(SetupResult.chrome.screenBottomHeight(false)).toBe(48)
	end)
	ItFunction("reserves nothing while the host hides it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), NavigationBarHeightResult (upval)
		local v1 = false
		
		local function GetShown()
			-- upvalues: v1 (copy)
			return v1
		end
		
		local v2 = 48
		local SetupResult = setup({
			screenBottom = {
				getShown = GetShown,
				getHeight = function()
					-- upvalues: v2 (copy)
					return v2
				end
			}
		})
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).bottom).toBe(NavigationBarHeightResult)
		ExpectFunction(SetupResult.chrome.screenBottomHeight(false)).toBe(0)
	end)
end)
DescribeFunction("navigation contributions", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), _Vector2_1 (copy), NavigationBarHeightResult (copy), NavigationRailWidthResult (copy), NewHeaderBarHeightResult1 (copy)
	local v1 = true
	local NavigationLeading = {
		getShown = function()
			-- upvalues: v1 (copy)
			return v1
		end
	}
	local v2 = true
	local Contributions = {
		navigationLeading = NavigationLeading,
		navigationTrailing = {
			getShown = function()
				-- upvalues: v2 (copy)
				return v2
			end
		}
	}
	ItFunction("shows the leading and trailing items only on the rail", function()
		-- upvalues: setup (upval), Contributions (copy), ExpectFunction (upval), _Vector2_1 (upval)
		ExpectFunction(setup(Contributions).chrome.navigationContributions(false)).toEqual({ hasLeading = false, hasTrailing = false })
		ExpectFunction(setup(Contributions, _Vector2_1).chrome.navigationContributions(false)).toEqual({ hasLeading = true, hasTrailing = true })
	end)
	ItFunction("changes no inset", function()
		-- upvalues: setup (upval), Contributions (copy), ExpectFunction (upval), NavigationBarHeightResult (upval), _Vector2_1 (upval), NavigationRailWidthResult (upval), NewHeaderBarHeightResult1 (upval)
		local SetupResult = setup(Contributions)
		ExpectFunction(SetupResult.chrome.insetsOf(SetupResult.chrome.activeHeaderKey(false))(false).bottom).toBe(NavigationBarHeightResult)
		local SetupResult1 = setup(Contributions, _Vector2_1)
		ExpectFunction(SetupResult1.chrome.insetsOf(SetupResult1.chrome.activeHeaderKey(false))(false).left).toBe(NavigationRailWidthResult)
		ExpectFunction(SetupResult1.chrome.insetsOf(SetupResult1.chrome.activeHeaderKey(false))(false).top).toBe(NewHeaderBarHeightResult1)
	end)
end)