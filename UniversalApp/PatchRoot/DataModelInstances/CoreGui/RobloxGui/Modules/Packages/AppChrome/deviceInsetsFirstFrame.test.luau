local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = nil
Jest.mock(Parent.Adaptivity.Display.watchSafeAreaProbes, function()
	return function()
		return function() end
	end
end)
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent1 = Instance.new("BindableEvent")
local GetServiceFunction = game.GetService

local function _(p1)
	return {
		left = p1.left,
		top = p1.top,
		right = p1.right,
		bottom = p1.bottom
	}
end

local function fakeService(p1, p2)
	-- upvalues: v1 (ref), Parent (copy), BindableEvent1 (copy), BindableEvent (copy)
	local v2 = v1
	
	return if p1 == "GuiService" then require(Parent.Dev.HostDev.withServiceFallback)({
		GetInsetArea = function(_, ScreenInsets): Rect
			-- upvalues: v2 (copy)
			return if ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets then Rect.new(Vector2.new(v2.safe.left, v2.safe.top), v2.size - Vector2.new(v2.safe.right, v2.safe.bottom)) else Rect.new(Vector2.zero, v2.size)
		end,
		GetSafeZoneOffsets = function()
			-- upvalues: v2 (copy)
			return { bottom = v2.safeZoneBottom }
		end,
		SafeZoneOffsetsChanged = BindableEvent1.Event
	}, p2) elseif p1 == "UserInputService" then require(Parent.Dev.HostDev.withServiceFallback)({
		BottomBarSize = Vector2.new(0, v2.bottomBar),
		RightBarSize = Vector2.new(v2.rightBar, 0),
		GetPropertyChangedSignal = function()
			-- upvalues: BindableEvent (upval)
			return BindableEvent.Event
		end
	}, p2) else nil
end

BeforeAllFunction(function()
	-- upvalues: Jest (copy), GetServiceFunction (copy), v1 (ref), fakeService (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: GetServiceFunction (upval), v1 (upval), fakeService (upval)
		local Service = GetServiceFunction(game, p1)
		
		return if v1 == nil then Service else fakeService(p1, Service) or Service
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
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
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateSafeAreaInsetsModule = require(Parent.Adaptivity.Display.createSafeAreaInsets)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)
local list = {
	{
		name = "phone portrait with notch and home indicator",
		isTouch = true,
		bottomBar = 0,
		rightBar = 0,
		safeZoneBottom = 34,
		expectedBottom = 34,
		isExpectedRail = false,
		size = Vector2.new(390, 844),
		safe = { left = 0, top = 47, right = 0, bottom = 34 }
	},
	{
		name = "phone landscape with side cutouts and a right bar",
		isTouch = true,
		bottomBar = 48,
		rightBar = 24,
		safeZoneBottom = 21,
		expectedBottom = 48,
		isExpectedRail = true,
		size = Vector2.new(844, 390),
		safe = { left = 47, top = 0, right = 47, bottom = 21 }
	}
}
DescribeFunction("device insets on the first frame", function()
	-- upvalues: list (copy), ItFunction (copy), Callback (copy), v1 (ref), CreateSafeAreaInsetsModule (copy), CreateFakeInputStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), TestMetricsModule (copy), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), ExpectFunction (copy), BindableEvent (copy), BindableEvent1 (copy)
	for _, value in list do
		ItFunction(value.name, function()
			-- upvalues: Callback (upval), value (copy), v1 (upval), CreateSafeAreaInsetsModule (upval), CreateFakeInputStoreModule (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), CreateChromeLayoutStoreModule (upval), CreateRootLayoutModule (upval), SignalsModule (upval), TestMetricsModule (upval), CreateAppChromeModule (upval), CreateVisibleTabsModule (upval), ExpectFunction (upval), BindableEvent (upval), BindableEvent1 (upval)
			local BindableEvent2 = Instance.new("BindableEvent")
			local _, CallbackResult2 = Callback({
				viewport = value.size,
				userInputService = {
					StatusBarSize = Vector2.new(0, value.safe.top),
					GetPropertyChangedSignal = function()
						-- upvalues: BindableEvent2 (copy)
						return BindableEvent2.Event
					end
				}
			})
			v1 = value
			local Safe = value.safe
			local SafeAreaInsetsModule = CreateSafeAreaInsetsModule(CallbackResult2)
			local FakeInputStoreModule = CreateFakeInputStoreModule()
			FakeInputStoreModule.setTouchEnabled(value.isTouch)
			local ShellTestStructureModuleResult = ShellTestStructureModule({
				bar = { "Home" },
				pageOptions = { Home = { header = { titleKey = "Home" } } }
			})
			local AppShellModule = CreateAppShellModule({
				registry = ShellTestStructureModuleResult.registry,
				navigationStructure = ShellTestStructureModuleResult.structure,
				display = CallbackResult2
			})
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			local RootLayoutModule = CreateRootLayoutModule({
				shell = AppShellModule,
				display = CallbackResult2,
				chromeLayout = ChromeLayoutStoreModule,
				safeArea = SafeAreaInsetsModule,
				overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
			})
			local TestMetricsModuleResult = TestMetricsModule(CallbackResult2)
			local AppChromeModule = CreateAppChromeModule({
				metrics = TestMetricsModuleResult,
				shell = AppShellModule,
				visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
					return true
				end),
				display = CallbackResult2,
				input = FakeInputStoreModule,
				chromeLayout = ChromeLayoutStoreModule,
				chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
				entryWidthOf = RootLayoutModule.entryWidthOf,
				definition = { hasNavBar = true },
				safeArea = SafeAreaInsetsModule
			})
			
			local function snapshot()
				-- upvalues: ChromeLayoutStoreModule (copy), RootLayoutModule (copy), AppChromeModule (copy)
				return {
					top = ChromeLayoutStoreModule.getHeight(false),
					bottom = ChromeLayoutStoreModule.getBottomInset(false),
					left = ChromeLayoutStoreModule.getLeftInset(false),
					composition = RootLayoutModule.composition(false),
					deviceInsets = AppChromeModule.deviceInsets(false),
					systemBarInsets = AppChromeModule.systemBarInsets(false),
					insetBackground = AppChromeModule.insetBackground(false)
				}
			end
			
			local Count = 0
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: ChromeLayoutStoreModule (copy), RootLayoutModule (copy), AppChromeModule (copy), Count (ref)
				ChromeLayoutStoreModule.getHeight(p1)
				ChromeLayoutStoreModule.getBottomInset(p1)
				ChromeLayoutStoreModule.getLeftInset(p1)
				RootLayoutModule.composition(p1)
				AppChromeModule.deviceInsets(p1)
				AppChromeModule.systemBarInsets(p1)
				AppChromeModule.insetBackground(p1)
				Count += 1
			end)
			local SnapshotResult = snapshot()
			local DeviceInsets = SnapshotResult.deviceInsets
			ExpectFunction({
				left = DeviceInsets.left,
				top = DeviceInsets.top,
				right = DeviceInsets.right,
				bottom = DeviceInsets.bottom
			}).toEqual(Safe)
			ExpectFunction(SnapshotResult.systemBarInsets).toEqual({ bottom = value.expectedBottom, right = value.rightBar })
			ExpectFunction(SnapshotResult.insetBackground.visible).toBe(true)
			local Insets = SnapshotResult.insetBackground.insets
			ExpectFunction({
				left = Insets.left,
				top = Insets.top,
				right = Insets.right,
				bottom = Insets.bottom
			}).toEqual(Safe)
			ExpectFunction(SnapshotResult.bottom).toBe(if value.isExpectedRail then 0 else TestMetricsModuleResult.navigationBarHeight(false, false))
			ExpectFunction(SnapshotResult.left).toBe(if value.isExpectedRail then TestMetricsModuleResult.navigationRailWidth(false, false) else 0)
			ExpectFunction(SnapshotResult.composition.regions.content.x).toBe(SnapshotResult.left)
			BindableEvent:Fire()
			BindableEvent1:Fire()
			BindableEvent2:Fire()
			FakeInputStoreModule.setTouchEnabled(value.isTouch)
			CallbackResult2.setViewportSize(Vector2.new(value.size.X, value.size.Y))
			ExpectFunction((snapshot())).toEqual(SnapshotResult)
			ExpectFunction(Count).toBe(1)
			Effect()
			AppChromeModule.destroy()
			RootLayoutModule.destroy()
			AppShellModule.destroy()
			CallbackResult2.destroy()
		end)
	end
end)