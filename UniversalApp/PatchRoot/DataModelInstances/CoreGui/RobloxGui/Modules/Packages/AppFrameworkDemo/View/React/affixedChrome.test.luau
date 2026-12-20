local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local DevPagesRootModule = require(Parent.DevPages.DevPagesRoot)
local DevPagesSubtabsModule = require(Parent.DevPages.DevPagesSubtabs)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function setup()
	-- upvalues: Callback (copy), DevPagesRootModule (copy), CreateAppShellModule (copy), DevPagesSubtabsModule (copy), CreateFakeInputStoreModule (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), CreateChromeLayoutStoreModule (copy)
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
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(true)
	
	return AppShellModule, (CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = CreateChromeLayoutStoreModule(),
		chromeLayoutOf = function()
			-- upvalues: CreateChromeLayoutStoreModule (upval)
			return CreateChromeLayoutStoreModule()
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		definition = { hasNavBar = true }
	}))
end

DescribeFunction("the Affixed mock pages' chrome", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("keeps the top bar and the navigation bar on the Persistent page", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("MockAffixedPersistent")
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).visible).toBe(true)
		ExpectFunction(SetupResult2.isNavBarVisible(false)).toBe(true)
		SetupResult2.destroy()
		SetupResult.destroy()
	end)
	ItFunction("keeps the top bar with Back and hides only the navigation bar on the Conditional page", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).visible).toBe(true)
		SetupResult.commands.navigate("MockAffixedConditional")
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).visible).toBe(true)
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction).toBe("back")
		ExpectFunction(SetupResult2.isNavBarVisible(false)).toBe(false)
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).visible).toBe(true)
		ExpectFunction(SetupResult2.isNavBarVisible(false)).toBe(true)
		SetupResult2.destroy()
		SetupResult.destroy()
	end)
end)