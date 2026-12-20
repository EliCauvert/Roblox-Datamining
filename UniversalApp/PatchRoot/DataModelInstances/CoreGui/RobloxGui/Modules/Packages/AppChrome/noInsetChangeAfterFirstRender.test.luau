local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)

local function modes()
	local List = {}
	
	for _, value in {
		{
			short = 390,
			long = 844,
			isTouch = true,
			statusBar = 47,
			tokenScale = 1
		},
		{
			short = 820,
			long = 1180,
			isTouch = true,
			statusBar = 24,
			tokenScale = 1
		},
		{
			short = 800,
			long = 1280,
			isTouch = false,
			statusBar = 0,
			tokenScale = 1
		},
		{
			short = 1080,
			long = 1920,
			isTouch = false,
			statusBar = 0,
			tokenScale = 1.5
		}
	} do
		for _, value1 in { true, false } do
			local Short = if value1 then value.short else value.long
			local Long = if value1 then value.long else value.short
			table.insert(List, {
				name = `{if value.isTouch then "touch" else "pointer"} {Short}x{Long}, token scale {value.tokenScale}`,
				size = Vector2.new(Short, Long),
				tokenScale = value.tokenScale,
				isTouch = value.isTouch,
				statusBar = value.statusBar,
				hasBottomBar = value.isTouch and value1
			})
		end
	end
	return List
end

DescribeFunction("no inset change after first render", function()
	-- upvalues: modes (copy), ItFunction (copy), Callback (copy), CreateFakeInputStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), TestMetricsModule (copy), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), SignalsModule (copy), ExpectFunction (copy)
	for _, value in modes() do
		ItFunction(value.name, function()
			-- upvalues: value (copy), Callback (upval), CreateFakeInputStoreModule (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), CreateChromeLayoutStoreModule (upval), TestMetricsModule (upval), CreateAppChromeModule (upval), CreateVisibleTabsModule (upval), SignalsModule (upval), ExpectFunction (upval)
			local BindableEvent = Instance.new("BindableEvent")
			local _, CallbackResult2 = Callback({
				viewport = value.size,
				userInputService = {
					StatusBarSize = Vector2.new(0, value.statusBar),
					GetPropertyChangedSignal = function()
						-- upvalues: BindableEvent (copy)
						return BindableEvent.Event
					end
				}
			})
			CallbackResult2.setTokenScale(value.tokenScale)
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
				chromeLayoutOf = function()
					-- upvalues: ChromeLayoutStoreModule (copy)
					return ChromeLayoutStoreModule
				end,
				entryWidthOf = function()
					return function(): number
						return 0
					end
				end,
				definition = { hasNavBar = true }
			})
			local Count = 0
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: ChromeLayoutStoreModule (copy), Count (ref)
				ChromeLayoutStoreModule.getHeight(p1)
				ChromeLayoutStoreModule.getBottomInset(p1)
				ChromeLayoutStoreModule.getLeftInset(p1)
				ChromeLayoutStoreModule.getScrollAway(p1)
				Count += 1
			end)
			ExpectFunction({
				top = ChromeLayoutStoreModule.getHeight(false),
				bottom = ChromeLayoutStoreModule.getBottomInset(false),
				left = ChromeLayoutStoreModule.getLeftInset(false)
			}).toEqual({
				top = TestMetricsModuleResult.headerBarHeight(value.size.X, false),
				bottom = if value.hasBottomBar then TestMetricsModuleResult.navigationBarHeight(false, false) else 0,
				left = if value.hasBottomBar then 0 else TestMetricsModuleResult.navigationRailWidth(false, false)
			})
			FakeInputStoreModule.setTouchEnabled(value.isTouch)
			BindableEvent:Fire()
			CallbackResult2.setViewportSize(Vector2.new(value.size.X, value.size.Y))
			ExpectFunction(Count).toBe(1)
			Effect()
			AppChromeModule.destroy()
			AppShellModule.destroy()
			CallbackResult2.destroy()
		end)
	end
end)