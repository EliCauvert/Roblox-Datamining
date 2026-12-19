local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local StepFrameModule = CreateStepFrameModule(ActFunction)
local Callback = TestEntriesModule(AfterEachFunction)

local function _(Resource, p1)
	-- upvalues: Callback (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy)
	return Callback({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Resource (copy), p1 (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Resource,
				create = function()
					-- upvalues: p1 (upval)
					return p1 or {}
				end
			})
		end
	})
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function Body(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = "Body", Size = UDim2.new(1, 0, 0, 2000) })
end

local function render(Layout, p1, Callback2)
	-- upvalues: InstallFunction (copy), Callback1 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy)
	InstallFunction(p1)
	local CallbackResult = Callback1()
	local Page = CreatePageFunction({
		definition = table.freeze({ name = "Refresh", layout = Layout }),
		adapter = JsonAdapterModule
	})
	local Causes = {}
	local RefreshFunction = Page.refresh
	local Copy = table.clone(Page)
	
	function Copy.refresh(p2)
		-- upvalues: Causes (copy), RefreshFunction (copy), Callback2 (copy)
		table.insert(Causes, if p2 and p2.cause then p2.cause else "")
		local RefreshResult = RefreshFunction(p2)
		
		return if Callback2 then Callback2() else RefreshResult
	end
	
	local v2 = nil
	local CallbackResult1 = Callback({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Copy (copy), v2 (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Copy,
				create = function()
					-- upvalues: v2 (upval)
					return v2 or {}
				end
			})
		end
	})
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(700, 500) }, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				fieldReaders = TestFieldReadersModule,
				entry = CallbackResult1.entry,
				resource = Copy,
				body = Body,
				viewModel = CallbackResult1.viewModel
			})
		})
	})), Causes, CallbackResult, CallbackResult1
end

local _ = function()
	return {
		content = "scroll",
		composition = "none",
		pullToRefresh = true
	}
end

DescribeFunction("PageFrame pull to refresh", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	ItFunction("mounts the spinner row only when the definition sets pullToRefresh", function()
		-- upvalues: render (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		ExpectFunction(render({
			content = "scroll",
			composition = "none",
			pullToRefresh = true
		}).queryByTestId("PullToRefresh")).toBeDefined()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render({ content = "scroll", composition = "none" }).queryByTestId("PullToRefresh")).toBeNil()
	end)
end)

local _ = function(p1, Key, p2)
	local v2 = p1[Key]
	
	p1[Key] = function(p3, ...)
		-- upvalues: p2 (copy), v2 (copy)
		p2(p3)
		
		return v2(p3, ...)
	end
	
	return function()
		-- upvalues: p1 (copy), Key (copy), v2 (copy)
		p1[Key] = v2
	end
end

DescribeFunction("PullToRefresh budget", function()
	-- upvalues: ItFunction (copy), SignalsReactModule (copy), render (copy), DeliverSignalsModule (copy), ExpectFunction (copy), PageOfModule (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD render once and subscribe to no scroller", function()
		-- upvalues: SignalsReactModule (upval), render (upval), DeliverSignalsModule (upval), ExpectFunction (upval), PageOfModule (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local List = {}
		local List1 = {}
		
		local function v35(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
		
		local UseSignalState = SignalsReactModule.useSignalState
		
		function SignalsReactModule.useSignalState(p1, ...)
			-- upvalues: v35 (copy), UseSignalState (copy)
			v35(p1)
			
			return UseSignalState(p1, ...)
		end
		
		local v2 = "useSignalState"
		
		local function v38()
			-- upvalues: SignalsReactModule (copy), v2 (copy), UseSignalState (copy)
			SignalsReactModule[v2] = UseSignalState
		end
		
		local function v39(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, p1)
		end
		
		local UseSignalBindingFunction = SignalsReactModule.useSignalBinding
		
		function SignalsReactModule.useSignalBinding(p1, ...)
			-- upvalues: v39 (copy), UseSignalBindingFunction (copy)
			v39(p1)
			
			return UseSignalBindingFunction(p1, ...)
		end
		
		local v3 = "useSignalBinding"
		
		local function v41()
			-- upvalues: SignalsReactModule (copy), v3 (copy), UseSignalBindingFunction (copy)
			SignalsReactModule[v3] = UseSignalBindingFunction
		end
		
		local RenderResult, _, _, RenderResult4 = render({
			content = "scroll",
			composition = "none",
			pullToRefresh = true
		})
		DeliverSignalsModule(true)
		v38()
		v41()
		ExpectFunction(RenderResult.queryByTestId("PullToRefresh")).toBeDefined()
		local PullToRefresh = PageOfModule(RenderResult4.viewModel).pullToRefresh
		local ScrollStore = PageOfModule(RenderResult4.viewModel).scrollStore
		local Renders = 0
		
		for _, value in List1 do
			if value == PullToRefresh.getPhase then
				Renders += 1
			end
		end
		ExpectFunction(Renders).toBeGreaterThan(0)
		AssertWithinCostModule(ParityCostsModule["page-runtime:modules/app-common/app-page-shell/src/PullToRefreshSpinner.lua"].mount, { renders = Renders })
		ExpectFunction(table.find(List, ScrollStore.getScrollingFrame)).toBeNil()
	end)
end)
DescribeFunction("PageFrame tab re-tap", function()
	-- upvalues: ItFunction (copy), render (copy), Callback2 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), StepFrameModule (copy), ActFunction (copy), DeliverSignalsModule (copy)
	ItFunction("scrolls a scrolled page to the top and reports it scrolled", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), WaitForStableCanvasModule (upval), StepFrameModule (upval), ActFunction (upval)
		local RenderResult, _, _, RenderResult4 = render({
			content = "scroll",
			composition = "none",
			pullToRefresh = true
		})
		local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), PageScrollerByTestId (copy)
			ExpectFunction(PageScrollerByTestId.AbsoluteWindowSize.Y < PageScrollerByTestId.AbsoluteCanvasSize.Y).toBe(true)
		end)
		WaitForStableCanvasModule(PageScrollerByTestId, StepFrameModule)
		PageScrollerByTestId.CanvasPosition = Vector2.new(0, 300)
		local RetapTargetResult = RenderResult4.retapTarget()
		local ScrollToTopResult = nil
		ActFunction(function()
			-- upvalues: ScrollToTopResult (ref), RetapTargetResult (copy)
			ScrollToTopResult = RetapTargetResult.scrollToTop()
		end)
		ExpectFunction(ScrollToTopResult).toBe(true)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), PageScrollerByTestId (copy)
			ExpectFunction(PageScrollerByTestId.CanvasPosition.Y).toBe(0)
		end)
	end)
	ItFunction("at the top does not scroll and refreshes with cause tab-retap", function()
		-- upvalues: render (upval), ExpectFunction (upval), ActFunction (upval), DeliverSignalsModule (upval)
		local _, RenderResult2, _, RenderResult4 = render({
			content = "scroll",
			composition = "none",
			pullToRefresh = true
		})
		local RetapTargetResult = RenderResult4.retapTarget()
		ExpectFunction(RetapTargetResult.scrollToTop()).toBe(false)
		ActFunction(function()
			-- upvalues: RetapTargetResult (copy)
			RetapTargetResult.refresh({ cause = "tab-retap" })
		end)
		DeliverSignalsModule(true)
		ExpectFunction(RenderResult2).toEqual({ "tab-retap" })
	end)
	ItFunction("does not refresh a page without pullToRefresh", function()
		-- upvalues: render (upval), ActFunction (upval), ExpectFunction (upval)
		local _, RenderResult2, _, RenderResult4 = render({ content = "scroll", composition = "none" })
		local RetapTargetResult = RenderResult4.retapTarget()
		ActFunction(function()
			-- upvalues: RetapTargetResult (copy)
			RetapTargetResult.refresh({ cause = "tab-retap" })
		end)
		ExpectFunction(RenderResult2).toEqual({})
	end)
end)
DescribeFunction("PageFrame refresh minimum spin", function()
	-- upvalues: render (copy), ActFunction (copy), PageOfModule (copy), ItFunction (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	local function startRefresh(Entry, p1)
		-- upvalues: render (upval), ActFunction (upval), PageOfModule (upval)
		local RenderResult, _, RenderResult3, RenderResult4 = render({
			content = "scroll",
			composition = "none",
			pullToRefresh = true
		}, nil, function()
			-- upvalues: p1 (copy), Entry (copy)
			return {
				andThen = function() end,
				catch = function(p2)
					return p2
				end,
				finally = function(_, Callback: () -> ())
					-- upvalues: p1 (upval), Entry (upval)
					if p1 then
						Callback()
						
						return
					else
						Entry[1] = Callback
					end
				end
			}
		end)
		local RetapTargetResult = RenderResult4.retapTarget()
		ActFunction(function()
			-- upvalues: RetapTargetResult (copy)
			RetapTargetResult.refresh({ cause = "tab-retap" })
		end)
		
		return RenderResult, RenderResult3, PageOfModule(RenderResult4.viewModel).pullToRefresh.threshold
	end
	
	local function _(p1)
		return p1.getByTestId("PullToRefresh").Size.Y.Offset
	end
	
	ItFunction("keeps spinning for two turns when the refresh settles at once", function()
		-- upvalues: startRefresh (copy), ActFunction (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local StartRefreshResult, StartRefreshResult2, StartRefreshResult3 = startRefresh({}, true)
		ActFunction(function()
			-- upvalues: StartRefreshResult2 (copy)
			StartRefreshResult2.advance(1.3)
		end)
		DeliverSignalsModule(true)
		ExpectFunction(StartRefreshResult.getByTestId("PullToRefresh").Size.Y.Offset).toBe(0)
		ActFunction(function()
			-- upvalues: StartRefreshResult2 (copy)
			StartRefreshResult2.advance(0.04)
		end)
		DeliverSignalsModule(true)
		ExpectFunction(StartRefreshResult.getByTestId("PullToRefresh").Size.Y.Offset).toBe(StartRefreshResult3)
	end)
	ItFunction("slides back when it settles after the minimum, without waiting more", function()
		-- upvalues: startRefresh (copy), ActFunction (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local t = {}
		local StartRefreshResult, StartRefreshResult2, StartRefreshResult3 = startRefresh(t, false)
		ActFunction(function()
			-- upvalues: StartRefreshResult2 (copy)
			StartRefreshResult2.advance(2)
		end)
		DeliverSignalsModule(true)
		ExpectFunction(StartRefreshResult.getByTestId("PullToRefresh").Size.Y.Offset).toBe(0)
		ActFunction(function()
			-- upvalues: t (copy)
			t[1]()
		end)
		DeliverSignalsModule(true)
		ExpectFunction(StartRefreshResult.getByTestId("PullToRefresh").Size.Y.Offset).toBe(StartRefreshResult3)
	end)
end)
DescribeFunction("PageFrame refresh failure", function()
	-- upvalues: ItFunction (copy), render (copy), ActFunction (copy), ExpectFunction (copy), PageOfModule (copy), DeliverSignalsModule (copy)
	ItFunction("reports a throwing refresh once and still slides the spinner back", function()
		-- upvalues: render (upval), ActFunction (upval), ExpectFunction (upval), PageOfModule (upval), DeliverSignalsModule (upval)
		local RenderResult, _, RenderResult3, RenderResult4 = render({
			content = "scroll",
			composition = "none",
			pullToRefresh = true
		}, nil, function()
			error("boom")
		end)
		local RetapTargetResult = RenderResult4.retapTarget()
		ActFunction(function()
			-- upvalues: RetapTargetResult (copy)
			RetapTargetResult.refresh({ cause = "tab-retap" })
		end)
		local List = {}
		
		for _, call in RenderResult3.calls do
			if call.hostInterface == "analytics" and call.method == "reportError" then
				table.insert(List, call.arguments)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction((tostring(List[1][1]))).toContain("boom")
		ExpectFunction(List[1][2].source).toBe("PageRuntime.pullToRefresh")
		ExpectFunction(#RenderResult3.takeReportedErrors()).toBe(1)
		local PullToRefresh = PageOfModule(RenderResult4.viewModel).pullToRefresh
		ActFunction(function()
			-- upvalues: RenderResult3 (copy)
			RenderResult3.advance(1.4)
		end)
		DeliverSignalsModule(true)
		ExpectFunction(PullToRefresh.getPhase(false)).toBe("tweenBack")
		ExpectFunction(RenderResult.getByTestId("PullToRefresh").Size.Y.Offset).toBe(PullToRefresh.threshold)
	end)
end)