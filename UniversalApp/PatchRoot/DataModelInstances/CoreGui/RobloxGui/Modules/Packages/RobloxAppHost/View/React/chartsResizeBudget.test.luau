local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local config = { on = false, nodeDerives = 0, tokens = 0, tileRenders = 0 }
Jest.mock(Parent.Signals, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.Signals)
	local Copy = table.clone(RequireActualResult)
	
	function Copy.createComputed(Callback, ...)
		-- upvalues: RequireActualResult (copy), config (upval)
		local DebugInfo: string = debug.info(Callback, "s")
		local HasFoundAt = string.find(DebugInfo, "createSduiNode$") ~= nil
		local HasFoundAt1 = string.find(DebugInfo, "DesignTokens%.getStore$") ~= nil
		
		return if HasFoundAt or HasFoundAt1 then RequireActualResult.createComputed(function(...)
			-- upvalues: config (upval), HasFoundAt (copy), Callback (copy)
			if config.on and HasFoundAt then
				config.nodeDerives += 1
			elseif config.on then
				config.tokens += 1
			end
			return Callback(...)
		end, ...) else RequireActualResult.createComputed(Callback, ...)
	end
	
	return Copy
end)
Jest.mock(Parent.GameTile.Components.GameTile.View.React.GameTileView, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.GameTile.Components.GameTile.View.React.GameTileView)
	
	return function(p1)
		-- upvalues: config (upval), RequireActualResult (copy)
		if config.on then
			config.tileRenders += 1
		end
		return RequireActualResult(p1)
	end
end)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: config (copy), List (copy), ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy)
	config.on = false
	
	for _, value in List do
		value()
	end
	table.clear(List)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)
local _Vector2 = Vector2.new(1200, 800)
local Widths = { 1196, 1192, 1188, 1184 }

local function _()
	-- upvalues: config (copy)
	config.nodeDerives = 0
	config.tokens = 0
	config.tileRenders = 0
end

local function mountCharts()
	-- upvalues: v1 (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), PageFixturesModule (copy), List (copy), CreateTestDisplayStoreModule (copy), _Vector2 (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), config (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), WaitUntilModule (copy), Callback1 (copy)
	v1.install().setPreferredInput("Touch")
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			Charts = { fixtures = PageFixturesModule.Charts.fixtures }
		})
	})
	table.insert(List, TestRobloxAppHostModule2.stop)
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule({})
	local CallbackResult = Callback(PageFixturesModule.Charts.load(), {})
	local v2 = nil
	config.nodeDerives = 0
	config.tokens = 0
	config.tileRenders = 0
	config.on = true
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Window = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
			ref = function(p1)
				-- upvalues: v2 (ref)
				v2 = p1
			end
		}, {
			Page = CallbackResult.element(require(Parent.Charts.ChartsPage).react(), {})
		})
	}))
	local v3 = 0
	WaitUntilModule(function(): boolean
		-- upvalues: v3 (ref), config (upval)
		v3 = if config.tileRenders > 0 and config.nodeDerives == 0 then v3 + 1 else 0
		config.nodeDerives = 0
		
		return v3 >= 10
	end, "the Charts page's tiles drawn and settled", nil, Callback1)
	config.on = false
	
	return TestDisplayStoreModule, v2
end

local function step(p1, p2, Vector)
	-- upvalues: config (copy), ActFunction (copy), Callback1 (copy)
	config.nodeDerives = 0
	config.tokens = 0
	config.tileRenders = 0
	config.on = true
	ActFunction(function()
		-- upvalues: p1 (copy), Vector (copy), p2 (copy)
		p1.setViewportSize(Vector)
		p2.Size = UDim2.fromOffset(Vector.X, Vector.Y)
	end)
	Callback1()
	config.on = false
	
	return {
		nodeDerives = config.nodeDerives,
		tokens = config.tokens,
		tileRenders = config.tileRenders
	}
end

local function expectPlainSteps(p1, p2)
	-- upvalues: Widths (copy), step (copy), _Vector2 (copy), ExpectFunction (copy)
	for _, width in Widths do
		local StepResult = step(p1, p2, Vector2.new(width, _Vector2.Y))
		ExpectFunction({
			width = width,
			nodeDerives = StepResult.nodeDerives,
			tokens = StepResult.tokens,
			tileRenders = StepResult.tileRenders
		}).toEqual({
			nodeDerives = 0,
			tokens = 0,
			tileRenders = 0,
			width = width
		})
	end
end

DescribeFunction("Charts page per resize step", function()
	-- upvalues: ItFunction (copy), mountCharts (copy), expectPlainSteps (copy), step (copy), ExpectFunction (copy)
	ItFunction("SHOULD run no node derive, tokens computed or tile render on a plain step while visible", function()
		-- upvalues: mountCharts (upval), expectPlainSteps (upval)
		local MountChartsResult, MountChartsResult2 = mountCharts()
		expectPlainSteps(MountChartsResult, MountChartsResult2)
	end)
	ItFunction("SHOULD run no node derive, tokens computed or tile render on a plain step while hidden", function()
		-- upvalues: mountCharts (upval), expectPlainSteps (upval)
		local MountChartsResult, MountChartsResult2 = mountCharts()
		MountChartsResult2.Visible = false
		expectPlainSteps(MountChartsResult, MountChartsResult2)
	end)
	ItFunction("SHOULD rerun the nodes that bind a predicate when a step flips it", function()
		-- upvalues: mountCharts (upval), step (upval), ExpectFunction (upval)
		local MountChartsResult, MountChartsResult2 = mountCharts()
		ExpectFunction(step(MountChartsResult, MountChartsResult2, Vector2.new(600, 900)).nodeDerives > 0).toBe(true)
	end)
end)