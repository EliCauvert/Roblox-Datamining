local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local DevPagesRootModule = require(Parent.DevPages.DevPagesRoot)
local DevPagesSubtabsModule = require(Parent.DevPages.DevPagesSubtabs)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
DescribeFunction("MockPageDetail's header action", function()
	-- upvalues: ItFunction (copy), Callback (copy), DevPagesRootModule (copy), CreateAppShellModule (copy), DevPagesSubtabsModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CreateFakeInputStoreModule (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), GetFunction (copy), ExpectFunction (copy)
	ItFunction("is bound by the entry's ViewModel before render, and goes with the entry", function()
		-- upvalues: Callback (upval), DevPagesRootModule (upval), CreateAppShellModule (upval), DevPagesSubtabsModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), CreateFakeInputStoreModule (upval), CreateAppChromeModule (upval), CreateFoundationChromeMetricsModule (upval), CreateVisibleTabsModule (upval), GetFunction (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({
			viewport = Vector2.new(390, 844),
			userInputService = {
				StatusBarSize = Vector2.new(0, 20),
				GetPropertyChangedSignal = function()
					return Instance.new("BindableEvent").Event
				end
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = DevPagesRootModule.create(),
			navigationStructure = DevPagesRootModule.createNavigationStructure(DevPagesSubtabsModule.noPatches),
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
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setTouchEnabled(true)
		local AppChromeModule = CreateAppChromeModule({
			metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
			shell = AppShellModule,
			visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
				return true
			end),
			display = CallbackResult2,
			input = FakeInputStoreModule,
			chromeLayout = CreateChromeLayoutStoreModule(),
			chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
			entryWidthOf = RootLayoutModule.entryWidthOf,
			definition = { hasNavBar = true }
		})
		local GetResult = GetFunction()
		AppShellModule.commands.navigate("MockPageDetail")
		local PageStackResultEntry = AppShellModule.state.pageStack(false)[2]
		local ViewModelOfResult = AppShellModule.state.viewModelOf(PageStackResultEntry.key)
		ExpectFunction(ViewModelOfResult).never.toBeNil()
		ExpectFunction(GetResult.roots()[PageStackResultEntry.key].viewModel).toBe(ViewModelOfResult)
		local TrailingEntry = AppChromeModule.headerBarOf(AppChromeModule.activeHeaderKey(false))(false).trailing[1]
		ExpectFunction(TrailingEntry.id).toBe("createChat")
		TrailingEntry.onActivated()
		ExpectFunction(ViewModelOfResult.createChatPresses(false)).toBe(1)
		AppShellModule.commands.goBack()
		ExpectFunction(AppShellModule.state.viewModelOf(PageStackResultEntry.key)).toBeNil()
		ExpectFunction(GetResult.roots()[PageStackResultEntry.key]).toBeNil()
		AppChromeModule.destroy()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
end)