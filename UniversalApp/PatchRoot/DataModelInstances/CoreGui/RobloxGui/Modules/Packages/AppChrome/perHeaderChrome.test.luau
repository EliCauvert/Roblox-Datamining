local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function setup()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy), List (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { { route = "Feed", labelKey = "Nav.Feed" } },
		containers = {
			Feed = {
				initial = "ForYou",
				views = {
					{ route = "ForYou", labelKey = "ForYou" },
					{ route = "Charts", labelKey = "Charts" }
				}
			}
		},
		pageOptions = {
			Feed = { header = {} },
			ForYou = { header = { titleKey = "ForYou.Title" } },
			Charts = { header = { titleKey = "Charts.Title" } }
		},
		pages = {
			AppLayoutsModule.page("Detail", { header = { leadingAction = "back" } })
		}
	})
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 800) })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local t = {}
	
	local function storeOf(Key)
		-- upvalues: t (copy), CreateChromeLayoutStoreModule (upval)
		local Entry = t[Key] or CreateChromeLayoutStoreModule()
		t[Key] = Entry
		
		return Entry
	end
	
	local AppChromeModule = CreateAppChromeModule({
		metrics = TestMetricsModule(),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = CreateFakeInputStoreModule(),
		chromeLayout = CreateChromeLayoutStoreModule(),
		chromeLayoutOf = storeOf,
		entryWidthOf = function(p1)
			return function(): number
				-- upvalues: p1 (copy)
				return if p1.name == "Detail" then 300 else 800
			end
		end,
		definition = {
			hasNavBar = true,
			contributions = {
				subtab = {
					getHeight = function(): number
						return 48
					end
				}
			}
		}
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	
	return {
		host = CallbackResult,
		shell = AppShellModule,
		chrome = AppChromeModule,
		storeOf = storeOf
	}
end

DescribeFunction("a top bar per page", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("leaves the covered header key's bar, insets and entry stores unchanged on a push and a pop", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Chrome = SetupResult.chrome
		local ActiveHeaderKeyResult = Chrome.activeHeaderKey(false)
		local Key = SetupResult.shell.active(false).activePage.key
		ExpectFunction(ActiveHeaderKeyResult).never.toBe(Key)
		local v1 = Chrome.headerBarOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(v1.leadingAction).toBe("none")
		local v2 = Chrome.insetsOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(v2.subtab).toBe(48)
		ExpectFunction(SetupResult.storeOf(Key).getHeight(false)).toBe(v2.top)
		SetupResult.host.navigation.navigate("Detail")
		local ActiveHeaderKeyResult1 = Chrome.activeHeaderKey(false)
		ExpectFunction(ActiveHeaderKeyResult1).toBe(SetupResult.shell.active(false).activePage.key)
		ExpectFunction(Chrome.headerBarOf(ActiveHeaderKeyResult)(false)).toEqual(v1)
		ExpectFunction(Chrome.headerBarOf(ActiveHeaderKeyResult)(false).leadingAction).toBe("none")
		ExpectFunction(Chrome.insetsOf(ActiveHeaderKeyResult)(false)).toEqual(v2)
		ExpectFunction(SetupResult.storeOf(Key).getHeight(false)).toBe(v2.top)
		ExpectFunction(Chrome.headerBarOf(ActiveHeaderKeyResult1)(false).leadingAction).toBe("back")
		local v3 = Chrome.insetsOf(ActiveHeaderKeyResult1)(false)
		ExpectFunction(v3.subtab).toBe(0)
		ExpectFunction(v3.top).toBe(v2.top - 48)
		ExpectFunction(SetupResult.storeOf(ActiveHeaderKeyResult1).getHeight(false)).toBe(v3.top)
		ExpectFunction(Chrome.insetsOf(Chrome.activeHeaderKey(false))(false)).toEqual(v3)
		SetupResult.host.navigation.goBack()
		ExpectFunction(Chrome.activeHeaderKey(false)).toBe(ActiveHeaderKeyResult)
		ExpectFunction(Chrome.headerBarOf(ActiveHeaderKeyResult)(false)).toEqual(v1)
		ExpectFunction(Chrome.insetsOf(Chrome.activeHeaderKey(false))(false)).toEqual(v2)
		ExpectFunction(SetupResult.storeOf(Key).getHeight(false)).toBe(v2.top)
	end)
	ItFunction("gives a container's subtab one bar and one header fit", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Chrome = SetupResult.chrome
		local ActiveHeaderKeyResult = Chrome.activeHeaderKey(false)
		local HeaderFitOfResult = Chrome.headerFitOf(ActiveHeaderKeyResult)
		SetupResult.shell.commands.navigate("Charts")
		local Key = SetupResult.shell.active(false).activePage.key
		ExpectFunction(Chrome.activeHeaderKey(false)).toBe(ActiveHeaderKeyResult)
		ExpectFunction(Chrome.headerFitOf(ActiveHeaderKeyResult)).toBe(HeaderFitOfResult)
		ExpectFunction(Chrome.headerBarOf(ActiveHeaderKeyResult)(false).entryKey).toBe(Key)
		ExpectFunction(SetupResult.storeOf(Key).getHeight(false)).toBe(Chrome.insetsOf(ActiveHeaderKeyResult)(false).top)
	end)
	ItFunction("keeps each header key's header fit its own", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Chrome = SetupResult.chrome
		local ActiveHeaderKeyResult = Chrome.activeHeaderKey(false)
		local FitResult = Chrome.headerFitOf(ActiveHeaderKeyResult).fit(false)
		SetupResult.host.navigation.navigate("Detail")
		local ActiveHeaderKeyResult1 = Chrome.activeHeaderKey(false)
		ExpectFunction(Chrome.headerFitOf(ActiveHeaderKeyResult).fit(false)).toBe(FitResult)
		ExpectFunction(Chrome.headerFitOf(ActiveHeaderKeyResult1)).never.toBe(Chrome.headerFitOf(ActiveHeaderKeyResult))
		ExpectFunction(#Chrome.headerFitOf(ActiveHeaderKeyResult).fit(false).items).never.toBe(#Chrome.headerFitOf(ActiveHeaderKeyResult1).fit(false).items)
	end)
end)