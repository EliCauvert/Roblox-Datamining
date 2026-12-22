local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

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
				statusBar = value.statusBar
			})
		end
	end
	return List
end

local function _(Vector, Vector1): boolean
	return Vector.x < Vector1.x + Vector1.width and (Vector1.x < Vector.x + Vector.width and Vector.y < Vector1.y + Vector1.height) and Vector1.y < Vector.y + Vector.height
end

local function expectTiles(CompositionResult, Size)
	-- upvalues: ExpectFunction (copy)
	local Regions = CompositionResult.regions
	local List = { Regions.content }
	
	if Regions.navigation then
		table.insert(List, Regions.navigation)
	end
	if Regions.support and Regions.support.width > 0 then
		table.insert(List, Regions.support)
	end
	local NewWidth = 0
	
	for i1, Vector in List do
		ExpectFunction(Vector.y).toBe(0)
		ExpectFunction(Vector.height).toBe(Size.Y)
		ExpectFunction(Vector.x >= 0 and Vector.x + Vector.width <= Size.X).toBe(true)
		NewWidth += Vector.width
		
		for i = i1 + 1, #List do
			local Entry = List[i]
			ExpectFunction(Vector.x < Entry.x + Entry.width and (Entry.x < Vector.x + Vector.width and Vector.y < Entry.y + Entry.height) and Entry.y < Vector.y + Vector.height).toBe(false)
		end
	end
	ExpectFunction(NewWidth).toBe(Size.X)
end

DescribeFunction("screen composition", function()
	-- upvalues: modes (copy), ItFunction (copy), Callback (copy), CreateFakeInputStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), TestMetricsModule (copy), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), ExpectFunction (copy), expectTiles (copy)
	for _, value in modes() do
		for _, value1 in { false, true } do
			ItFunction(`{value.name}, {if value1 then "support route open" else "no support route"}`, function()
				-- upvalues: value (copy), Callback (upval), CreateFakeInputStoreModule (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), value1 (copy), CreateChromeLayoutStoreModule (upval), CreateRootLayoutModule (upval), SignalsModule (upval), TestMetricsModule (upval), CreateAppChromeModule (upval), CreateVisibleTabsModule (upval), ExpectFunction (upval), expectTiles (upval)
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
					roles = { Home = { region = "content" } },
					support = { "Profile" },
					pageOptions = {
						Home = { header = { titleKey = "Home" } },
						Profile = { header = { titleKey = "Profile" } }
					}
				})
				local AppShellModule = CreateAppShellModule({
					registry = ShellTestStructureModuleResult.registry,
					navigationStructure = ShellTestStructureModuleResult.structure,
					display = CallbackResult2
				})
				
				if value1 then
					AppShellModule.navigation.navigate("Profile")
				end
				local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
				local RootLayoutModule = CreateRootLayoutModule({
					shell = AppShellModule,
					display = CallbackResult2,
					chromeLayout = ChromeLayoutStoreModule,
					overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }),
					safeArea = SignalsModule.createComputed(function()
						return {
							left = 0,
							top = 0,
							right = 0,
							bottom = 0,
							coreUiTop = 0
						}
					end)
				})
				local TestMetricsModuleResult = TestMetricsModule(CallbackResult2)
				local NavigationRailWidthResult = TestMetricsModuleResult.navigationRailWidth(false, false)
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
					definition = { hasNavBar = true }
				})
				local Count = 0
				local Effect: () -> () = SignalsModule.createEffect(function(p1)
					-- upvalues: RootLayoutModule (copy), Count (ref)
					RootLayoutModule.composition(p1)
					Count += 1
				end)
				local CompositionResult = RootLayoutModule.composition(false)
				local IsXAbove: boolean = value1 and (value.size.Y < value.size.X and value.size.X / value.tokenScale >= 800)
				ExpectFunction(CompositionResult.variant).toBe(if IsXAbove then "splitRight" else "default")
				ExpectFunction(CompositionResult.regions.support ~= nil).toBe(IsXAbove)
				
				if value.isTouch and value.size.Y > value.size.X then
					ExpectFunction(CompositionResult.regions.navigation).toBeNil()
					ExpectFunction(CompositionResult.regions.content.x).toBe(0)
				else
					ExpectFunction(CompositionResult.regions.navigation).toEqual({
						x = 0,
						y = 0,
						width = NavigationRailWidthResult,
						height = value.size.Y
					})
					ExpectFunction(CompositionResult.regions.content.x).toBe(NavigationRailWidthResult)
				end
				expectTiles(CompositionResult, value.size)
				FakeInputStoreModule.setTouchEnabled(value.isTouch)
				BindableEvent:Fire()
				CallbackResult2.setViewportSize(Vector2.new(value.size.X, value.size.Y))
				ExpectFunction(Count).toBe(1)
				ExpectFunction(RootLayoutModule.composition(false)).toEqual(CompositionResult)
				Effect()
				RootLayoutModule.destroy()
				AppChromeModule.destroy()
				AppShellModule.destroy()
				CallbackResult2.destroy()
			end)
		end
	end
end)
DescribeFunction("rail rect cost", function()
	-- upvalues: ItFunction (copy), Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CountNodesModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold at most lua-apps' 4 subscriptions for the layout that carries the rail's rect", function()
		-- upvalues: Callback (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), CountNodesModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1920, 1080) })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			roles = { Home = { region = "content" } },
			pageOptions = { Home = { header = { titleKey = "Home" } } }
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local v1 = nil
		local CompositionResult = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v1 (ref), CreateRootLayoutModule (upval), AppShellModule (copy), CallbackResult2 (copy), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), CompositionResult (ref)
			v1 = CreateRootLayoutModule({
				shell = AppShellModule,
				display = CallbackResult2,
				chromeLayout = CreateChromeLayoutStoreModule(),
				overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }),
				safeArea = SignalsModule.createComputed(function()
					return {
						left = 0,
						top = 0,
						right = 0,
						bottom = 0,
						coreUiTop = 0
					}
				end)
			})
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: CompositionResult (upval), v1 (upval)
				CompositionResult = v1.composition(p1)
			end)
			CallbackResult2.setViewportSize(Vector2.new(1280, 720))
			Effect()
		end)
		ExpectFunction(CompositionResult.regions.content).never.toBeNil()
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(4)
		v1.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
end)