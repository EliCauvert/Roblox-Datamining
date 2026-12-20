local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Count = 0
local List = {}
Jest.mock(script.Parent.createTransientPresentation, function()
	-- upvalues: Jest (copy), List (copy), Count (ref)
	local RequireActualResult = Jest.requireActual(script.Parent.createTransientPresentation)
	
	return function(p1)
		-- upvalues: RequireActualResult (copy), List (upval), Count (upval)
		local RequireActualResultResult = RequireActualResult(p1)
		local SpotlightFunction = RequireActualResultResult.spotlight
		local t = {}
		
		function RequireActualResultResult.spotlight(p2, p3)
			-- upvalues: SpotlightFunction (copy), t (copy), List (upval), Count (upval)
			local SpotlightResult = SpotlightFunction(p2, p3)
			
			if not t[SpotlightResult] then
				t[SpotlightResult] = true
				table.insert(List, SpotlightResult)
				local DisposeFunction = SpotlightResult.reveal.dispose
				
				function SpotlightResult.reveal.dispose()
					-- upvalues: Count (upval), DisposeFunction (copy)
					Count += 1
					DisposeFunction()
				end
			end
			return SpotlightResult
		end
		
		return RequireActualResultResult
	end
end)
local SignalsModule = require(Parent.Signals)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)
DescribeFunction("a Spotlight dropped before it was shown", function()
	-- upvalues: ItFunction (copy), List (copy), Count (ref), Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("discards its record and disposes the record's reveal when its entry ends", function()
		-- upvalues: List (upval), Count (upval), Callback (upval), CreateTransientRequestsModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ExpectFunction (upval)
		table.clear(List)
		Count = 0
		local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(390, 844) }, { createTransientRequests = CreateTransientRequestsModule })
		local v1 = nil
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Games" },
			transients = {
				AppLayoutsModule.transient("Share", { sheet = {} }),
				AppLayoutsModule.transient("Search", { spotlight = { anchorAction = "search" } }, nil, function(p1)
					-- upvalues: v1 (ref)
					v1 = p1
				end)
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		CallbackResult.navigation = AppShellModule.navigation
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
		AppShellModule.navigation.navigate("Share")
		AppShellModule.navigation.navigate("Search", {})
		local v2 = v1
		ExpectFunction(v2).never.toBeNil()
		RootLayoutModule.spotlightGeometryOf(v2)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(Count).toBe(0)
		AppShellModule.navigation.navigate("Games")
		ExpectFunction(v2.scope.isDisposed()).toBe(true)
		ExpectFunction(Count).toBe(1)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
end)