local Parent = script:FindFirstAncestor("AppShell").Parent
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function setup(p1)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), List (copy)
	local _, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		pages = {
			AppLayoutsModule.page("Settings"),
			table.unpack(p1 or {})
		}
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
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	
	return AppShellModule, RootLayoutModule, ChromeLayoutStoreModule, CallbackResult2
end

DescribeFunction("chromeLayoutOf", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), AppLayoutsModule (copy), DescribeFunction (copy)
	ItFunction("gives each entry its own top and shares the root store's other fields", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local Key = SetupResult.active(false).activePage.key
		SetupResult2.chromeLayoutOf(Key).setHeight(64)
		SetupResult.commands.navigate("Settings")
		local Key1 = SetupResult.active(false).activePage.key
		SetupResult2.chromeLayoutOf(Key1).setHeight(120)
		SetupResult2.chromeLayoutOf(Key1).setBottomInset(56)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key).getHeight(false)).toBe(64)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key1).getHeight(false)).toBe(120)
		ExpectFunction(SetupResult3.getHeight(false)).toBe(0)
		ExpectFunction(SetupResult3.getBottomInset(false)).toBe(56)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key).getBottomInset(false)).toBe(56)
		ExpectFunction(SetupResult2.activeChromeLayout(false)).toBe(SetupResult2.chromeLayoutOf(Key1))
	end)
	ItFunction("derives content bounds over the full viewport width: the entry's top, the root's bottom reserve", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Key = SetupResult.active(false).activePage.key
		SetupResult2.chromeLayoutOf(Key).setHeight(64)
		SetupResult3.setScreenBottomReservedHeight(40)
		local ViewportSize = SetupResult4.getViewportSize(false)
		local ContentBounds = SetupResult2.chromeLayoutOf(Key).getContentBounds(false)
		ExpectFunction(ContentBounds.min).toEqual(Vector2.new(0, 64))
		ExpectFunction(ContentBounds.max).toEqual(Vector2.new(ViewportSize.X, ViewportSize.Y - 40))
		ExpectFunction(SetupResult3.getContentBounds(false).min).toEqual(Vector2.new(0, 0))
		SetupResult2.chromeLayoutOf(Key).setHeight(80)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key).getContentBounds(false).min).toEqual(Vector2.new(0, 80))
	end)
	ItFunction("insets an entry's content bounds by the contained layout's panel margin on the top, bottom and right", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Key = SetupResult.active(false).activePage.key
		SetupResult2.chromeLayoutOf(Key).setHeight(64)
		SetupResult3.setPanelInset(8)
		local ViewportSize = SetupResult4.getViewportSize(false)
		local ContentBounds = SetupResult2.chromeLayoutOf(Key).getContentBounds(false)
		ExpectFunction(ContentBounds.min).toEqual(Vector2.new(0, 72))
		ExpectFunction(ContentBounds.max).toEqual(Vector2.new(ViewportSize.X - 8, ViewportSize.Y - 8))
	end)
	ItFunction("drops an entry's store with the entry", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Settings")
		local Key = SetupResult.active(false).activePage.key
		local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(Key)
		ChromeLayoutOfResult.setHeight(120)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key)).toBe(ChromeLayoutOfResult)
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult2.chromeLayoutOf(Key)).never.toBe(ChromeLayoutOfResult)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key).getHeight(false)).toBe(0)
	end)
	ItFunction("clears no bottom inset for an entry whose own route hides the bar, and the root's inset is unchanged", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup({
			AppLayoutsModule.page("Fullscreen", { chrome = { navBar = "hidden" } }),
			AppLayoutsModule.page("ByWidth", {
				chrome = {
					navBar = function(p1): string
						return if p1.viewportSize.X > 100000 then "visible" else "hidden"
					end
				}
			})
		})
		local Key = SetupResult.active(false).activePage.key
		SetupResult3.setBottomInset(56)
		SetupResult.commands.navigate("Fullscreen")
		local Key1 = SetupResult.active(false).activePage.key
		SetupResult.commands.navigate("ByWidth")
		local Key2 = SetupResult.active(false).activePage.key
		ExpectFunction(SetupResult2.chromeLayoutOf(Key1).getBottomInset(false)).toBe(0)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key2).getBottomInset(false)).toBe(0)
		ExpectFunction(SetupResult2.chromeLayoutOf(Key).getBottomInset(false)).toBe(56)
		ExpectFunction(SetupResult3.getBottomInset(false)).toBe(56)
	end)
	ItFunction("keeps the screenBottom reserve for an entry whose route hides the bar", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup({
			AppLayoutsModule.page("Fullscreen", { chrome = { navBar = "hidden" } })
		})
		SetupResult3.setScreenBottomReservedHeight(40)
		SetupResult3.setBottomInset(96)
		SetupResult.commands.navigate("Fullscreen")
		ExpectFunction(SetupResult2.chromeLayoutOf(SetupResult.active(false).activePage.key).getBottomInset(false)).toBe(40)
	end)
	ItFunction("follows a function intent across a resize and later root inset changes", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup({
			AppLayoutsModule.page("ByWidth", {
				chrome = {
					navBar = function(p1): string
						return if p1.viewportSize.X > 1000 then "visible" else "hidden"
					end
				}
			})
		})
		SetupResult3.setBottomInset(56)
		SetupResult.commands.navigate("ByWidth")
		local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(SetupResult.active(false).activePage.key)
		SetupResult4.setViewportSize(Vector2.new(1280, 720))
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(56)
		SetupResult3.setBottomInset(72)
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(72)
		SetupResult4.setViewportSize(Vector2.new(800, 720))
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(0)
		SetupResult4.setViewportSize(Vector2.new(1280, 720))
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(72)
	end)
	ItFunction("keeps a changing screenBottom reserve for a function intent that hides, and flips back to the bar", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup({
			AppLayoutsModule.page("ByWidth", {
				chrome = {
					navBar = function(p1): string
						return if p1.viewportSize.X > 1000 then "visible" else "hidden"
					end
				}
			})
		})
		SetupResult3.setScreenBottomReservedHeight(40)
		SetupResult3.setBottomInset(96)
		SetupResult.commands.navigate("ByWidth")
		local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(SetupResult.active(false).activePage.key)
		SetupResult4.setViewportSize(Vector2.new(800, 720))
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(40)
		SetupResult3.setScreenBottomReservedHeight(24)
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(24)
		SetupResult4.setViewportSize(Vector2.new(1280, 720))
		SetupResult3.setBottomInset(80)
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(80)
	end)
	DescribeFunction("getVisibleBottomInset", function()
		-- upvalues: ItFunction (upval), setup (upval), ExpectFunction (upval), AppLayoutsModule (upval)
		ItFunction("takes the bleed off a navBar-visible entry's inset", function()
			-- upvalues: setup (upval), ExpectFunction (upval)
			local SetupResult, SetupResult2, SetupResult3 = setup()
			SetupResult3.setContentBleed({ top = 0, bottom = 30 })
			SetupResult3.setBottomInset(86)
			local Key = SetupResult.active(false).activePage.key
			ExpectFunction(SetupResult2.chromeLayoutOf(Key).getBottomInset(false)).toBe(86)
			ExpectFunction(SetupResult2.chromeLayoutOf(Key).getVisibleBottomInset(false)).toBe(56)
		end)
		ItFunction("takes the bleed off the reserve a navBar-hidden entry keeps", function()
			-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
			local SetupResult, SetupResult2, SetupResult3 = setup({
				AppLayoutsModule.page("Fullscreen", { chrome = { navBar = "hidden" } })
			})
			SetupResult3.setContentBleed({ top = 0, bottom = 30 })
			SetupResult3.setScreenBottomReservedHeight(40)
			SetupResult3.setBottomInset(126)
			SetupResult.commands.navigate("Fullscreen")
			local ChromeLayoutOfResult = SetupResult2.chromeLayoutOf(SetupResult.active(false).activePage.key)
			ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(40)
			ExpectFunction(ChromeLayoutOfResult.getVisibleBottomInset(false)).toBe(10)
		end)
	end)
end)