local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DriveScrollModule = require(Parent.Dev.PageRuntimeDev.driveScroll)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ActFunction = ReactTestingLibraryModule.act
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

local function render()
	-- upvalues: InstallFunction (copy), Callback1 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy)
	InstallFunction()
	Callback1()
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "Registrations",
			layout = { content = "scroll", composition = "none" }
		}),
		adapter = JsonAdapterModule
	})
	local List = {}
	local RefreshFunction = Page.refresh
	local Copy = table.clone(Page)
	
	function Copy.refresh(p1)
		-- upvalues: List (copy), RefreshFunction (copy)
		table.insert(List, "resource")
		
		return RefreshFunction(p1)
	end
	
	local v2 = nil
	local CallbackResult = Callback({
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
				entry = CallbackResult.entry,
				resource = Copy,
				body = Body,
				viewModel = CallbackResult.viewModel
			})
		})
	})), List, CallbackResult
end

local Component = {
	react = function()
		-- upvalues: TypedReactModule (copy), FoundationModule (copy)
		return function(p1)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval)
			return TypedReactModule.createElement(FoundationModule.Text, { tag = "auto-xy", Text = p1.viewModel.text })
		end
	end
}
DescribeFunction("PageFrame registrations", function()
	-- upvalues: ItFunction (copy), render (copy), PageOfModule (copy), ExpectFunction (copy), ActFunction (copy), Component (copy), Jest (copy)
	ItFunction("pins registered sticky content and removes it when unregistered", function()
		-- upvalues: render (upval), PageOfModule (upval), ExpectFunction (upval), ActFunction (upval), Component (upval)
		local RenderResult, _, RenderResult3 = render()
		local Registrations = PageOfModule(RenderResult3.viewModel).registrations
		ExpectFunction(RenderResult.queryByText("Pinned")).toBeNil()
		local RegisterStickyResult = nil
		ActFunction(function()
			-- upvalues: RegisterStickyResult (ref), Registrations (copy), Component (upval)
			RegisterStickyResult = Registrations.registerSticky({
				component = Component,
				viewModel = { text = "Pinned" },
				backgroundStyle = { Transparency = 0, Color3 = Color3.new(1, 0, 0) }
			})
		end)
		ExpectFunction(RenderResult.getByText("Pinned")).toBeDefined()
		ExpectFunction(RenderResult.getByTestId("PageStickyBackground").BackgroundColor3).toBe(Color3.new(1, 0, 0))
		ActFunction(function()
			-- upvalues: RegisterStickyResult (ref)
			RegisterStickyResult()
		end)
		ExpectFunction(RenderResult.queryByText("Pinned")).toBeNil()
	end)
	ItFunction("leaves a newer registration in place when a replaced one unregisters", function()
		-- upvalues: render (upval), PageOfModule (upval), ActFunction (upval), Component (upval), ExpectFunction (upval)
		local RenderResult, _, RenderResult3 = render()
		local Registrations = PageOfModule(RenderResult3.viewModel).registrations
		local RegisterStickyResult = nil
		ActFunction(function()
			-- upvalues: RegisterStickyResult (ref), Registrations (copy), Component (upval)
			RegisterStickyResult = Registrations.registerSticky({ component = Component, viewModel = { text = "First" } })
			Registrations.registerSticky({ component = Component, viewModel = { text = "Second" } })
		end)
		ActFunction(function()
			-- upvalues: RegisterStickyResult (ref)
			RegisterStickyResult()
		end)
		ExpectFunction(RenderResult.getByText("Second")).toBeDefined()
	end)
	ItFunction("runs a registered refresh handler for a tab re-tap instead of the resource's refresh", function()
		-- upvalues: render (upval), ExpectFunction (upval), PageOfModule (upval), Jest (upval), ActFunction (upval)
		local RenderResult, RenderResult2, RenderResult3 = render()
		ExpectFunction(RenderResult.queryByTestId("PullToRefresh")).toBeNil()
		local Registrations = PageOfModule(RenderResult3.viewModel).registrations
		local FnResult = Jest.fn()
		local RegisterRefreshResult = nil
		ActFunction(function()
			-- upvalues: RegisterRefreshResult (ref), Registrations (copy), FnResult (copy)
			RegisterRefreshResult = Registrations.registerRefresh(FnResult)
		end)
		ExpectFunction(RenderResult.queryByTestId("PullToRefresh")).toBeDefined()
		ActFunction(function()
			-- upvalues: RenderResult3 (copy)
			RenderResult3.retapTarget().refresh({ cause = "tab-retap" })
		end)
		ExpectFunction(FnResult).toHaveBeenCalledWith("tab-retap")
		ExpectFunction(RenderResult2).toEqual({})
		ActFunction(function()
			-- upvalues: RegisterRefreshResult (ref)
			RegisterRefreshResult()
		end)
		ExpectFunction(RenderResult.queryByTestId("PullToRefresh")).toBeNil()
	end)
end)
DescribeFunction("PageFrame scroll tracker cost", function()
	-- upvalues: PageOfModule (copy), ItFunction (copy), render (copy), ActFunction (copy), DriveScrollModule (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	local function _(p1)
		-- upvalues: PageOfModule (upval)
		local ScrollStore = PageOfModule(p1.viewModel).scrollStore
		local GetCanvasPosition = ScrollStore.getCanvasPosition
		local v2 = 0
		
		function ScrollStore.getCanvasPosition(p2)
			-- upvalues: v2 (ref), GetCanvasPosition (copy)
			v2 += 1
			
			return GetCanvasPosition(p2)
		end
		
		return ScrollStore, function()
			-- upvalues: v2 (ref)
			return v2
		end
	end
	
	ItFunction("SHOULD NOT read the canvas position on a page with no tracker", function()
		-- upvalues: render (upval), PageOfModule (upval), ActFunction (upval), DriveScrollModule (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local _, _, RenderResult3 = render()
		local ScrollStore = PageOfModule(RenderResult3.viewModel).scrollStore
		local GetCanvasPosition = ScrollStore.getCanvasPosition
		local v2 = 0
		
		function ScrollStore.getCanvasPosition(p1)
			-- upvalues: v2 (ref), GetCanvasPosition (copy)
			v2 += 1
			
			return GetCanvasPosition(p1)
		end
		
		local function v51()
			-- upvalues: v2 (ref)
			return v2
		end
		
		for i = 1, 20 do
			ActFunction(function()
				-- upvalues: DriveScrollModule (upval), ScrollStore (copy), i (copy)
				DriveScrollModule.scrollTo(ScrollStore, i)
			end)
			DeliverSignalsModule(true)
		end
		ExpectFunction(v51()).toBe(0)
	end)
	ItFunction("SHOULD tick a registered tracker once per distinct position", function()
		-- upvalues: render (upval), PageOfModule (upval), ActFunction (upval), DriveScrollModule (upval), ExpectFunction (upval)
		local _, _, RenderResult3 = render()
		local ScrollStore = PageOfModule(RenderResult3.viewModel).scrollStore
		local GetCanvasPositionFunction = ScrollStore.getCanvasPosition
		local v3 = 0
		
		function ScrollStore.getCanvasPosition(p1)
			-- upvalues: v3 (ref), GetCanvasPositionFunction (copy)
			v3 += 1
			
			return GetCanvasPositionFunction(p1)
		end
		
		local Registrations = PageOfModule(RenderResult3.viewModel).registrations
		local Count = 0
		local RegisterScrollTrackerResult = nil
		ActFunction(function()
			-- upvalues: RegisterScrollTrackerResult (ref), Registrations (copy), Count (ref)
			RegisterScrollTrackerResult = Registrations.registerScrollTracker(function()
				-- upvalues: Count (upval)
				return {
					onScrollTick = function()
						-- upvalues: Count (upval)
						Count += 1
					end,
					cleanup = function() end
				}
			end)
		end)
		
		for _, value in {
			10,
			10,
			20,
			20,
			30
		} do
			ActFunction(function()
				-- upvalues: DriveScrollModule (upval), ScrollStore (copy), value (copy)
				DriveScrollModule.scrollTo(ScrollStore, value)
			end)
		end
		ExpectFunction(Count).toBe(3)
		ActFunction(function()
			-- upvalues: RegisterScrollTrackerResult (ref)
			RegisterScrollTrackerResult()
		end)
	end)
end)