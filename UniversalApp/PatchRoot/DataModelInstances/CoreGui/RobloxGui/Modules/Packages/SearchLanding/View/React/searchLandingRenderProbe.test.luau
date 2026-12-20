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

local function labelOf(Key)
	local DebugInfo: string = debug.info(Key, "s")
	
	if string.find(DebugInfo, ".View.", 1, true) == nil or string.find(DebugInfo, ".Foundation.", 1, true) ~= nil then
		return nil
	else
		local Match: string? = string.match(DebugInfo, "([^%.]+)$")
		
		return if Match == "pageRuntimeReact" or Match == "sduiPageRuntimeReact" then Match .. "." .. (debug.info(Key, "n") or "?") elseif Match == nil or not string.match(Match, "View$") and not string.match(Match, "Container$") then nil else Match
	end
end

local function countRenders()
	-- upvalues: TypedReactModule (copy), labelOf (copy)
	local CreateElementFunction = TypedReactModule.createElement
	local t = {}
	local MemoResults = {}
	local Typeof = TypedReactModule.memo(function()
		return nil
	end)["$$typeof"]
	
	local function _(p1)
		-- upvalues: labelOf (upval), t (copy)
		local LabelOfResult = labelOf(p1)
		
		return if LabelOfResult == nil then p1 else function(p2, p3)
			-- upvalues: t (upval), LabelOfResult (copy), p1 (copy)
			t[LabelOfResult] = (t[LabelOfResult] or 0) + 1
			
			return p1(p2, p3)
		end
	end
	
	local _ = nil
	
	local function v22(Callback)
		-- upvalues: MemoResults (copy), labelOf (upval), t (copy), Typeof (copy), v22 (ref), TypedReactModule (copy)
		local MemoResult = MemoResults[Callback]
		
		if MemoResult ~= nil then
			return MemoResult
		end
		local MemoResult1 = Callback
		
		if type(Callback) == "function" then
			local LabelOfResult = labelOf(Callback)
			MemoResult1 = if LabelOfResult == nil then Callback else function(p1, p2)
				-- upvalues: t (upval), LabelOfResult (copy), Callback (copy)
				t[LabelOfResult] = (t[LabelOfResult] or 0) + 1
				
				return Callback(p1, p2)
			end
		elseif type(Callback) == "table" and Callback["$$typeof"] == Typeof then
			local Type = v22(Callback.type)
			MemoResult1 = if Type == Callback.type then Callback else TypedReactModule.memo(Type, Callback.compare)
		end
		MemoResults[Callback] = MemoResult1
		
		return MemoResult1
	end
	
	function TypedReactModule.createElement(FoundationProvider, ...)
		-- upvalues: CreateElementFunction (copy), v22 (ref)
		return CreateElementFunction(v22(FoundationProvider), ...)
	end
	
	return t, function()
		-- upvalues: TypedReactModule (copy), CreateElementFunction (copy)
		TypedReactModule.createElement = CreateElementFunction
	end
end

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
	-- upvalues: FakeInputStoreMockModuleResult (copy), Callback (copy), MeasureMountModule (copy), render (copy), Callback1 (copy), ReactTestingLibraryModule (copy), countRenders (copy)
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
	local CountRendersResult, CountRendersResult2 = countRenders()
	local CallbackResult = Callback1({
		createEntryViewModel = SearchLandingPageModule.createEntryViewModel
	})
	render(SearchLandingPageModule, CallbackResult)
	local Copy = table.clone(CountRendersResult)
	table.clear(CountRendersResult)
	ReactTestingLibraryModule.act(function()
		-- upvalues: Callback2 (copy), CallbackResult (copy), CallbackResult2 (copy)
		Callback2(CallbackResult, CallbackResult2)
	end)
	ReactTestingLibraryModule.act(function() end)
	CountRendersResult2()
	
	return Nodes, Copy, CountRendersResult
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