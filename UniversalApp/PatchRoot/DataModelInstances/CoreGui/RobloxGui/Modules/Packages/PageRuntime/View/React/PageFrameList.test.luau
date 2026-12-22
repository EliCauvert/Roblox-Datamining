local Parent = script:FindFirstAncestor("PageRuntime").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local Callback2 = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ActFunction = ReactTestingLibraryModule.act
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local InstallFunction = v1.install
local Callback1 = TestEntriesModule(AfterEachFunction)
local Tbl = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Tbl (copy)
	ReactTestingLibraryModule.cleanup()
	table.clear(Tbl)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function StickyHeader(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = "Sticky", Size = UDim2.new(1, 0, 0, 30) })
end

local function Row(p1)
	-- upvalues: TypedReactModule (copy), Tbl (copy)
	return TypedReactModule.createElement("TextLabel", {
		Text = p1.item.key,
		Size = UDim2.new(1, 0, 0, if Tbl[p1.item.key] then 0 else 40),
		[TypedReactModule.Tag] = `data-testid=Row_{p1.item.key}`
	})
end

local function render(ChromeLayout, p1, p2)
	-- upvalues: Callback (copy), InstallFunction (copy), CreatePageFunction (copy), JsonAdapterModule (copy), SignalsModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Row (copy), PageOfModule (copy)
	Callback()
	InstallFunction()
	local Layout = { content = "list", composition = "none" }
	
	if p2 and p2.layout then
		for i, value in p2.layout do
			Layout[i] = value
		end
	end
	local Page = CreatePageFunction({
		definition = table.freeze({ name = "List", layout = Layout }),
		adapter = JsonAdapterModule
	})
	local Resource = Page
	
	if p2 and p2.isLoadingMore then
		local Copy = table.clone(Page)
		Copy.isLoadingMore = p2.isLoadingMore
		Resource = Copy
	end
	local List = {}
	local Signal, Signal2 = SignalsModule.createSignal(List)
	
	for i1 = 1, p1 or 3 do
		table.insert(List, {
			estimatedHeight = 40,
			key = `item{i1}`,
			placeholder = p2 ~= nil and (p2.realRowCount ~= nil and p2.realRowCount < i1)
		})
	end
	local ListOverscan = if p2 == nil then nil else p2.listOverscan
	local CallbackResult = Callback1({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Resource (ref), SignalsModule (upval), Signal (copy), ListOverscan (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Resource,
				create = function()
					-- upvalues: SignalsModule (upval), Signal (upval), ListOverscan (upval)
					return {
						listItems = SignalsModule.createComputed(function(p3)
							-- upvalues: Signal (upval)
							return Signal(p3)
						end),
						listOverscan = if ListOverscan == nil then nil else SignalsModule.createComputed(function()
							-- upvalues: ListOverscan (upval)
							return ListOverscan
						end)
					}
				end
			})
		end
	}, { chromeLayout = ChromeLayout })
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(700, 500),
			[TypedReactModule.Tag] = "data-testid=TestHost"
		}, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				fieldReaders = TestFieldReadersModule,
				entry = CallbackResult.entry,
				resource = Resource,
				row = Row,
				stickyHeader = if p2 then p2.StickyHeader else nil,
				viewModel = CallbackResult.viewModel
			})
		})
	})), PageOfModule(CallbackResult.viewModel).scrollStore, CallbackResult, Resource, Signal2
end

DescribeFunction("PageFrame List content", function()
	-- upvalues: ItFunction (copy), render (copy), Callback2 (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), ActFunction (copy), GetStoreModule (copy), PageOfModule (copy), DeliverSignalsModule (copy), StickyHeader (copy), SignalsModule (copy), Tbl (copy), DescribeFunction (copy), CreateChromeLayoutStoreModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), TestFieldReadersModule (copy), Row (copy)
	ItFunction("keeps `listOverscan` more entries bound beyond the viewport than the default", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local function boundRows(ListOverscan): number
			-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
			local RenderResult = render(nil, 40, { listOverscan = ListOverscan })
			local Count = 0
			Callback2(function()
				-- upvalues: Count (ref), RenderResult (copy), ExpectFunction (upval)
				Count = 0
				
				for i = 1, 40 do
					if RenderResult.queryByTestId(`Row_item{i}`) ~= nil then
						Count += 1
					end
				end
				ExpectFunction(Count).toBeGreaterThan(0)
			end)
			ReactTestingLibraryModule.cleanup()
			
			return Count
		end
		
		ExpectFunction((boundRows(4))).toBe(boundRows(nil) + 3)
	end)
	ItFunction("binds `listOverscan` entries on each side of the viewport mid-list", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval), ReactTestingLibraryModule (upval)
		local function boundRows(ListOverscan): number
			-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval), ReactTestingLibraryModule (upval)
			local RenderResult, RenderResult2 = render(nil, 80, { listOverscan = ListOverscan })
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
				ExpectFunction(RenderResult2.getScrollingFrame(false)).never.toBeNil()
			end)
			ActFunction(function()
				-- upvalues: RenderResult2 (copy)
				RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, 1200)
			end)
			local Count = 0
			Callback2(function()
				-- upvalues: Count (ref), RenderResult (copy), ExpectFunction (upval)
				Count = 0
				
				for i = 1, 80 do
					if RenderResult.queryByTestId(`Row_item{i}`) ~= nil then
						Count += 1
					end
				end
				ExpectFunction(Count).toBeGreaterThan(0)
			end)
			ReactTestingLibraryModule.cleanup()
			
			return Count
		end
		
		ExpectFunction((boundRows(4))).toBe(boundRows(1) + 6)
	end)
	ItFunction("renders the rows in the List frame, with no PageScroller", function()
		-- upvalues: render (upval), ExpectFunction (upval), Callback2 (upval)
		local RenderResult = render()
		ExpectFunction(RenderResult.queryByTestId("PageScroller")).toBeNil()
		ExpectFunction(RenderResult.queryByTestId("PageList")).never.toBeNil()
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("Row_item1")).never.toBeNil()
		end)
	end)
	ItFunction("gaps rows by the declared itemSpacing token: the second row sits one gap below the first, the first has none", function()
		-- upvalues: render (upval), Callback2 (upval), GetStoreModule (upval), ExpectFunction (upval)
		local RenderResult = render(nil, 3, { layout = { itemSpacing = "Gap.Large" } })
		Callback2(function()
			-- upvalues: RenderResult (copy), GetStoreModule (upval), ExpectFunction (upval)
			local PageListPlacementByTestId = RenderResult.getByTestId("PageListPlacement")
			local RowItem1ByTestId = RenderResult.getByTestId("Row_item1")
			local RowItem2ByTestId = RenderResult.getByTestId("Row_item2")
			local Large = GetStoreModule().getTokens(false).Gap.Large
			ExpectFunction(Large > 0).toBe(true)
			ExpectFunction(RowItem1ByTestId.AbsolutePosition.Y - PageListPlacementByTestId.AbsolutePosition.Y).toBe(0)
			ExpectFunction(RowItem2ByTestId.AbsolutePosition.Y - RowItem1ByTestId.AbsolutePosition.Y).toBe(RowItem1ByTestId.AbsoluteSize.Y + Large)
		end)
	end)
	ItFunction("binds the list's ScrollingFrame to the page's scroll store", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval)
		local RenderResult, RenderResult2 = render()
		Callback2(function()
			-- upvalues: RenderResult2 (copy), ExpectFunction (upval), RenderResult (copy)
			local ScrollingFrame = RenderResult2.getScrollingFrame(false)
			ExpectFunction(ScrollingFrame.ClassName).toBe("ScrollingFrame")
			ExpectFunction(ScrollingFrame:IsAncestorOf(RenderResult.getByTestId("Row_item1"))).toBe(true)
		end)
	end)
	ItFunction("mounts pull to refresh over the List frame, and a tab re-tap at the top runs the refresh with cause tab-retap", function()
		-- upvalues: render (upval), ExpectFunction (upval), PageOfModule (upval), ActFunction (upval), DeliverSignalsModule (upval)
		local RenderResult, _, RenderResult3 = render(nil, 3, { layout = { pullToRefresh = true } })
		ExpectFunction(RenderResult.queryByTestId("PullToRefresh")).never.toBeNil()
		local List = {}
		local Registrations = PageOfModule(RenderResult3.viewModel).registrations
		ActFunction(function()
			-- upvalues: Registrations (copy), List (copy)
			Registrations.registerRefresh(function(p3)
				-- upvalues: List (upval)
				table.insert(List, p3)
				
				return nil
			end)
		end)
		local RetapTargetResult = RenderResult3.retapTarget()
		ExpectFunction(RetapTargetResult.scrollToTop()).toBe(false)
		ActFunction(function()
			-- upvalues: RetapTargetResult (copy)
			RetapTargetResult.refresh({ cause = "tab-retap" })
		end)
		DeliverSignalsModule(true)
		ExpectFunction(List).toEqual({ "tab-retap" })
	end)
	ItFunction("has no pull to refresh row without the declaration", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render(nil, 3).queryByTestId("PullToRefresh")).toBeNil()
	end)
	ItFunction("pins a sticky header above the List frame, which does not scroll it", function()
		-- upvalues: render (upval), StickyHeader (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		local RenderResult, RenderResult2 = render(nil, 30, { layout = { sticky = true }, StickyHeader = StickyHeader })
		local StickyByText = RenderResult.getByText("Sticky")
		local PageListByTestId = RenderResult.getByTestId("PageList")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy), PageListByTestId (copy), StickyByText (copy)
			ExpectFunction(RenderResult2.getScrollingFrame(false)).never.toBeNil()
			ExpectFunction(StickyByText.AbsolutePosition.Y + StickyByText.AbsoluteSize.Y <= PageListByTestId.AbsolutePosition.Y).toBe(true)
		end)
		local Y = StickyByText.AbsolutePosition.Y
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, 300)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getScrollingFrame(false).CanvasPosition.Y).toBe(300)
		end)
		ExpectFunction(StickyByText.AbsolutePosition.Y).toBe(Y)
	end)
	ItFunction("starts the feed's registered scroll tracker on the List scroller and ticks it on a canvas move only", function()
		-- upvalues: render (upval), PageOfModule (upval), ActFunction (upval), Callback2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local RenderResult, RenderResult2, RenderResult3 = render(nil, 40)
		local Count = 0
		local Count1 = 0
		local List = {}
		local Registrations = PageOfModule(RenderResult3.viewModel).registrations
		ActFunction(function()
			-- upvalues: Registrations (copy), List (copy), Count (ref), Count1 (ref)
			Registrations.registerScrollTracker(function(p3)
				-- upvalues: List (upval), Count (upval), Count1 (upval)
				table.insert(List, p3)
				
				return {
					onScrollTick = function()
						-- upvalues: Count (upval)
						Count += 1
					end,
					cleanup = function()
						-- upvalues: Count1 (upval)
						Count1 += 1
					end
				}
			end)
		end)
		local ScrollingFrame = nil
		Callback2(function()
			-- upvalues: ScrollingFrame (ref), RenderResult2 (copy), ExpectFunction (upval), List (copy)
			ScrollingFrame = RenderResult2.getScrollingFrame(false)
			ExpectFunction(ScrollingFrame).never.toBeNil()
			ExpectFunction(#List).toBe(1)
		end)
		ExpectFunction(List[1]).toBe(ScrollingFrame)
		ExpectFunction(Count).toBe(0)
		ActFunction(function()
			-- upvalues: ScrollingFrame (ref)
			ScrollingFrame.CanvasPosition = Vector2.new(0, 120)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), Count (ref)
			ExpectFunction(Count).toBe(1)
		end)
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(Count1).toBe(1)
		ExpectFunction(RenderResult).never.toBeNil()
	end)
	ItFunction("fires the registered end-reached once, after the first window is measured, not on the estimated canvas", function()
		-- upvalues: render (upval), ActFunction (upval), SignalsModule (upval), ExpectFunction (upval), Callback2 (upval)
		local _, RenderResult2 = render(nil, 3)
		local Count = 0
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Count (ref), SignalsModule (upval)
			RenderResult2.registerEndReached({
				threshold = 5000,
				onEndReached = function()
					-- upvalues: Count (upval)
					Count += 1
				end,
				enabled = SignalsModule.createComputed(function(): boolean
					return true
				end),
				realContentEnd = SignalsModule.createComputed(function()
					return nil
				end)
			})
		end)
		ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(false)
		ExpectFunction(RenderResult2.getIsEndReached(false)).toBe(false)
		ExpectFunction(Count).toBe(0)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
		end)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("draws a trailing spinner below the rows while a next page loads, moving no row, and ends it with the page", function()
		-- upvalues: SignalsModule (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local RenderResult = render(nil, 3, { isLoadingMore = Signal })
		local RowItem3ByTestId = nil
		local AbsolutePosition = nil
		Callback2(function()
			-- upvalues: RowItem3ByTestId (ref), RenderResult (copy), AbsolutePosition (ref), ExpectFunction (upval)
			RowItem3ByTestId = RenderResult.getByTestId("Row_item3")
			AbsolutePosition = RowItem3ByTestId.AbsolutePosition
			ExpectFunction(RenderResult.queryByTestId("PageLoadingMore")).toBeNil()
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(true)
		end)
		Callback2(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), RowItem3ByTestId (ref), AbsolutePosition (ref)
			ExpectFunction(RowItem3ByTestId.AbsolutePosition.Y + RowItem3ByTestId.AbsoluteSize.Y <= RenderResult.getByTestId("PageLoadingMore").AbsolutePosition.Y).toBe(true)
			ExpectFunction(RowItem3ByTestId.AbsolutePosition).toEqual(AbsolutePosition)
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(false)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("PageLoadingMore")).toBeNil()
		end)
	end)
	ItFunction("settles the content with a zero-height row in the first window", function()
		-- upvalues: Tbl (upval), render (upval), Callback2 (upval), ExpectFunction (upval)
		Tbl.item2 = true
		local _, RenderResult2 = render(nil, 5)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
		end)
	end)
	ItFunction("settles the content of a List with no rows", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval)
		local _, RenderResult2 = render(nil, 0)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
		end)
	end)
	ItFunction("ends the real content at the last row before the trailing placeholders, once it is measured", function()
		-- upvalues: render (upval), ActFunction (upval), SignalsModule (upval), Callback2 (upval), ExpectFunction (upval)
		local _, RenderResult2 = render(nil, 25, { realRowCount = 20 })
		local Count = 0
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Count (ref), SignalsModule (upval)
			RenderResult2.registerEndReached({
				threshold = 0,
				onEndReached = function()
					-- upvalues: Count (upval)
					Count += 1
				end,
				enabled = SignalsModule.createComputed(function(): boolean
					return true
				end),
				realContentEnd = SignalsModule.createComputed(function()
					return nil
				end)
			})
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
		end)
		local ScrollingFrame = RenderResult2.getScrollingFrame(false)
		ActFunction(function()
			-- upvalues: ScrollingFrame (copy)
			ScrollingFrame.CanvasPosition = Vector2.new(0, 800 - ScrollingFrame.AbsoluteWindowSize.Y + 5)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), Count (ref)
			ExpectFunction(Count).toBe(1)
		end)
		ExpectFunction(ScrollingFrame.CanvasPosition.Y + ScrollingFrame.AbsoluteWindowSize.Y < ScrollingFrame.AbsoluteCanvasSize.Y).toBe(true)
	end)
	ItFunction("unsettles the content on a refresh and settles it again once measured", function()
		-- upvalues: render (upval), ActFunction (upval), SignalsModule (upval), Callback2 (upval), ExpectFunction (upval)
		local _, RenderResult2, _, RenderResult4 = render(nil, 3)
		local Count = 0
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Count (ref), SignalsModule (upval)
			RenderResult2.registerEndReached({
				threshold = 5000,
				onEndReached = function()
					-- upvalues: Count (upval)
					Count += 1
				end,
				enabled = SignalsModule.createComputed(function(): boolean
					return true
				end),
				realContentEnd = SignalsModule.createComputed(function()
					return nil
				end)
			})
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
		end)
		ExpectFunction(Count).toBe(1)
		local t = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: RenderResult2 (copy), t (copy)
			t[#t + 1] = RenderResult2.getIsContentSettled(p3)
		end)
		ActFunction(function()
			-- upvalues: RenderResult4 (copy)
			RenderResult4.refresh()
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
		end)
		Effect()
		ExpectFunction(t).toEqual({ true, false, true })
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("measures the rows a refresh brings, which are new keys, before it settles the content again", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), Tbl (upval), ActFunction (upval)
		local RenderResult, RenderResult2, _, RenderResult4, RenderResult5 = render(nil, 3)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
		end)
		Tbl.fresh1 = true
		ActFunction(function()
			-- upvalues: RenderResult5 (copy), RenderResult4 (copy)
			RenderResult5({
				{ key = "fresh1", estimatedHeight = 40 },
				{ key = "fresh2", estimatedHeight = 40 },
				{ key = "fresh3", estimatedHeight = 40 }
			})
			RenderResult4.refresh()
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy), RenderResult (copy)
			ExpectFunction(RenderResult2.getIsContentSettled(false)).toBe(true)
			ExpectFunction(RenderResult.queryByTestId("Row_fresh1")).never.toBeNil()
		end)
		ExpectFunction(RenderResult.getByTestId("Row_fresh2").AbsolutePosition.Y).toBe(RenderResult.getByTestId("Row_fresh1").AbsolutePosition.Y)
	end)
	DescribeFunction("chrome scroll-away", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), ItFunction (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		local function _()
			-- upvalues: CreateChromeLayoutStoreModule (upval)
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			ChromeLayoutStoreModule.setHeight(56)
			ChromeLayoutStoreModule.setScrollAwayHeight(56)
			ChromeLayoutStoreModule.setLiveHeight(56)
			
			return ChromeLayoutStoreModule
		end
		
		ItFunction("lays the top spacer out at its real size on the first frame at the top", function()
			-- upvalues: CreateChromeLayoutStoreModule (upval), render (upval), Callback2 (upval), ExpectFunction (upval)
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			ChromeLayoutStoreModule.setHeight(56)
			ChromeLayoutStoreModule.setScrollAwayHeight(56)
			ChromeLayoutStoreModule.setLiveHeight(56)
			local RenderResult = render(ChromeLayoutStoreModule, 10)
			Callback2(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval)
				ExpectFunction(RenderResult.getByTestId("Row_item1").AbsolutePosition.Y - RenderResult.getByTestId("PageListPlacement").AbsolutePosition.Y).toBe(56)
			end)
		end)
		ItFunction("keeps the rows' absolute positions while the chrome scrolls away; only the clip edge moves", function()
			-- upvalues: CreateChromeLayoutStoreModule (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			ChromeLayoutStoreModule.setHeight(56)
			ChromeLayoutStoreModule.setScrollAwayHeight(56)
			ChromeLayoutStoreModule.setLiveHeight(56)
			local RenderResult, RenderResult2 = render(ChromeLayoutStoreModule, 30)
			local PageListByTestId = RenderResult.getByTestId("PageList")
			local ScrollingFrame = nil
			Callback2(function()
				-- upvalues: ScrollingFrame (ref), RenderResult2 (copy), ExpectFunction (upval), RenderResult (copy), PageListByTestId (copy)
				ScrollingFrame = RenderResult2.getScrollingFrame(false)
				ExpectFunction(ScrollingFrame).never.toBeNil()
				ExpectFunction(RenderResult.getByTestId("Row_item1")).never.toBeNil()
				ExpectFunction(PageListByTestId.AbsoluteSize.X).toBeGreaterThan(0)
			end)
			ActFunction(function()
				-- upvalues: ScrollingFrame (ref)
				ScrollingFrame.CanvasPosition = Vector2.new(0, 400)
			end)
			local ItemName = nil
			local Y = nil
			local Y1 = nil
			Callback2(function()
				-- upvalues: ExpectFunction (upval), ScrollingFrame (ref), RenderResult (copy), PageListByTestId (copy), ItemName (ref), Y (ref), Y1 (ref)
				ExpectFunction(ScrollingFrame.CanvasPosition.Y).toBe(400)
				local QueryByTestIdResult = nil
				
				for i = 1, 30 do
					QueryByTestIdResult = RenderResult.queryByTestId(`Row_item{i}`)
					
					if QueryByTestIdResult == nil or PageListByTestId.AbsolutePosition.Y > QueryByTestIdResult.AbsolutePosition.Y then
						continue
					end
					ItemName = `item{i}`
					Y = QueryByTestIdResult.AbsolutePosition.Y
					break
				end
				ExpectFunction(ItemName).never.toBeNil()
				Y1 = PageListByTestId.AbsolutePosition.Y
			end)
			
			for _, value in { 42, 28, 14, 0 } do
				ActFunction(function()
					-- upvalues: ChromeLayoutStoreModule (copy), value (copy)
					ChromeLayoutStoreModule.setLiveHeight(value)
				end)
				Callback2(function()
					-- upvalues: ExpectFunction (upval), PageListByTestId (copy), value (copy)
					ExpectFunction(PageListByTestId.AbsolutePosition.Y).toBe(value)
				end)
				ExpectFunction(PageListByTestId.AbsolutePosition.Y < Y1).toBe(true)
				Y1 = PageListByTestId.AbsolutePosition.Y
				ExpectFunction(RenderResult.getByTestId(`Row_{ItemName}`).AbsolutePosition.Y).toBe(Y)
				ExpectFunction(ScrollingFrame.CanvasPosition.Y).toBe(400)
			end
		end)
	end)
	DescribeFunction("content bleed", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), ItFunction (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval), TypedReactModule (upval), FoundationModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), Row (upval)
		local function clippedTop(p3, ScrollingFrame): number
			local TestHostByTestId = p3.getByTestId("TestHost")
			local Largest = -1e999
			
			for _, Frame in {
				p3.getByTestId("PageList"),
				p3.getByTestId("PageListPlacement"),
				ScrollingFrame
			} do
				if Frame.ClipsDescendants then
					Largest = math.max(Largest, Frame.AbsolutePosition.Y - TestHostByTestId.AbsolutePosition.Y)
				end
			end
			return Largest
		end
		
		local function bleedChrome(Top: number)
			-- upvalues: CreateChromeLayoutStoreModule (upval)
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			ChromeLayoutStoreModule.setContentBleed({ bottom = 0, top = Top })
			ChromeLayoutStoreModule.setHeight(Top + 56)
			ChromeLayoutStoreModule.setScrollAwayHeight(56)
			ChromeLayoutStoreModule.setLiveHeight(56)
			
			return ChromeLayoutStoreModule
		end
		
		ItFunction("draws the list's clip from the host's top at rest and with the bar scrolled away", function()
			-- upvalues: bleedChrome (copy), render (upval), Callback2 (upval), ExpectFunction (upval), clippedTop (copy), ActFunction (upval)
			local BleedChromeResult = bleedChrome(48)
			local RenderResult, RenderResult2 = render(BleedChromeResult, 30)
			local ScrollingFrame = nil
			Callback2(function()
				-- upvalues: ScrollingFrame (ref), RenderResult2 (copy), ExpectFunction (upval), RenderResult (copy), clippedTop (upval)
				ScrollingFrame = RenderResult2.getScrollingFrame(false)
				ExpectFunction(ScrollingFrame).never.toBeNil()
				ExpectFunction(RenderResult.getByTestId("Row_item1")).never.toBeNil()
				ExpectFunction(ScrollingFrame.AbsoluteSize.X).toBeGreaterThan(0)
				ExpectFunction((clippedTop(RenderResult, ScrollingFrame))).toBe(0)
			end)
			ActFunction(function()
				-- upvalues: BleedChromeResult (copy)
				BleedChromeResult.setLiveHeight(0)
			end)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), clippedTop (upval), RenderResult (copy), ScrollingFrame (ref)
				ExpectFunction((clippedTop(RenderResult, ScrollingFrame))).toBe(0)
			end)
		end)
		ItFunction("keeps the List's focus-scroll top inset set when the bleed goes from on to off", function()
			-- upvalues: bleedChrome (copy), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval), TypedReactModule (upval), FoundationModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), Row (upval)
			local BleedChromeResult = bleedChrome(48)
			local RenderResult, RenderResult2, RenderResult3, RenderResult4 = render(BleedChromeResult, 30)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(RenderResult.getByTestId("Row_item1")).never.toBeNil()
			end)
			local ScrollToSelection = RenderResult2.scrollToSelection
			local SetTopInsetFunction = ScrollToSelection.setTopInset
			local Clears = {}
			
			function ScrollToSelection.setTopInset(p4)
				-- upvalues: Clears (copy), SetTopInsetFunction (copy)
				table.insert(Clears, if p4 == nil then "clear" else "set")
				SetTopInsetFunction(p4)
			end
			
			local Copy = table.clone(RenderResult3.entry)
			Copy.contentBleedTop = 0
			ActFunction(function()
				-- upvalues: BleedChromeResult (copy), RenderResult (copy), TypedReactModule (upval), FoundationModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), Copy (copy), RenderResult4 (copy), Row (upval), RenderResult3 (copy)
				BleedChromeResult.setContentBleed({ top = 0, bottom = 0 })
				BleedChromeResult.setHeight(56)
				RenderResult.rerender(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
					Host = TypedReactModule.createElement("Frame", {
						Size = UDim2.fromOffset(700, 500),
						[TypedReactModule.Tag] = "data-testid=TestHost"
					}, {
						Page = TypedReactModule.createElement(PageFrameModule, {
							fieldReaders = TestFieldReadersModule,
							entry = Copy,
							resource = RenderResult4,
							row = Row,
							viewModel = RenderResult3.viewModel
						})
					})
				}))
			end)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), Clears (copy)
				ExpectFunction(Clears[#Clears]).never.toBe("clear")
			end)
		end)
		ItFunction("keeps the clip below the bar with no bleed", function()
			-- upvalues: bleedChrome (copy), render (upval), Callback2 (upval), ExpectFunction (upval), clippedTop (copy)
			local RenderResult, RenderResult2 = render(bleedChrome(0), 30)
			Callback2(function()
				-- upvalues: RenderResult2 (copy), ExpectFunction (upval), clippedTop (upval), RenderResult (copy)
				local ScrollingFrame = RenderResult2.getScrollingFrame(false)
				ExpectFunction(ScrollingFrame).never.toBeNil()
				ExpectFunction(ScrollingFrame.AbsoluteSize.X).toBeGreaterThan(0)
				ExpectFunction((clippedTop(RenderResult, ScrollingFrame))).toBe(56)
			end)
		end)
	end)
end)