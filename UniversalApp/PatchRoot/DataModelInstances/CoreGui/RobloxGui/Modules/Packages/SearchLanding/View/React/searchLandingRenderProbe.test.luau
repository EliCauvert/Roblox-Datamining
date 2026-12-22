local Parent = script:FindFirstAncestor("View").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeInputStoreMockModule = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AssertRenderCeilingsModule = require(Parent.Dev.PageRuntimeDev.assertRenderCeilings)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeInputStoreMockModuleResult = FakeInputStoreMockModule(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback1 = TestEntriesModule(AfterEachFunction)

local function render(p1, p2)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(700, 700)
		}, {
			Page = TypedReactModule.createElement(p1.react(), { entry = p2.entry })
		})
	}))
	ReactTestingLibraryModule.act(function() end)
end

local function probe(SearchLandingPageModule, Callback2)
	-- upvalues: FakeInputStoreMockModuleResult (copy), Callback (copy), MeasureMountModule (copy), render (copy), Callback1 (copy), ReactTestingLibraryModule (copy)
	local v1 = nil
	
	for _ = 1, 2 do
		FakeInputStoreMockModuleResult.install()
		Callback()
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: render (upval), SearchLandingPageModule (copy), Callback1 (upval)
			render(SearchLandingPageModule, Callback1({
				createEntryViewModel = SearchLandingPageModule.createEntryViewModel
			}))
		end)
		MeasureMountModuleResult.stop()
		ReactTestingLibraryModule.cleanup()
		v1 = MeasureMountModuleResult
	end
	local Nodes = assert(v1, "measured").nodes
	FakeInputStoreMockModuleResult.install()
	local _, CallbackResult2 = Callback({ viewport = Vector2.new(390, 844) })
	local CallbackResult = Callback1({
		createEntryViewModel = SearchLandingPageModule.createEntryViewModel
	})
	local MeasureMountModuleResult = MeasureMountModule(function()
		-- upvalues: render (upval), SearchLandingPageModule (copy), CallbackResult (copy)
		render(SearchLandingPageModule, CallbackResult)
	end, { SduiRouteView = "sduiPageRuntimeReact.SduiRouteView" })
	local Copy = table.clone(MeasureMountModuleResult.renders)
	ReactTestingLibraryModule.act(function()
		-- upvalues: Callback2 (copy), CallbackResult (copy), CallbackResult2 (copy)
		Callback2(CallbackResult, CallbackResult2)
	end)
	ReactTestingLibraryModule.act(function() end)
	MeasureMountModuleResult.stop()
	local t = {}
	
	for i, render1 in MeasureMountModuleResult.renders do
		local v2 = render1 - (Copy[i] or 0)
		
		if v2 > 0 then
			t[i] = v2
		end
	end
	return Nodes, Copy, t
end

DescribeFunction("render probe SearchLanding", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), probe (copy), AssertRenderCeilingsModule (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("mounts with the SDUI shape's renders and reactive nodes, and a state change re-renders nothing", function()
		-- upvalues: probe (upval), AssertRenderCeilingsModule (upval), ExpectFunction (upval)
		local ProbeResult, ProbeResult2, ProbeResult3 = probe(require(script:FindFirstAncestor("View").Parent.SearchLandingPage), function(_, p1)
			p1.setViewportSize(Vector2.new(1400, 844))
		end)
		AssertRenderCeilingsModule({
			pageContainer = 1,
			["sduiPageRuntimeReact.SduiRouteView"] = 1
		}, ProbeResult2)
		ExpectFunction(ProbeResult3).toEqual({})
		ExpectFunction(ProbeResult.signals).toBeLessThanOrEqual(88)
		ExpectFunction(ProbeResult.computeds).toBeLessThanOrEqual(62)
		ExpectFunction(ProbeResult.effects).toBeLessThanOrEqual(26)
	end)
end)