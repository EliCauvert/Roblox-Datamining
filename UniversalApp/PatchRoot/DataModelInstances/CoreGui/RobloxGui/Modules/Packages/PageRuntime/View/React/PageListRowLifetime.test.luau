local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
JestGlobalsModule.jest.isolateModules(function()
	-- upvalues: Parent (copy)
	require(Parent.ViewRecyclerReact)
end)
local ViewRecyclerReact08 = game:SetFastFlagForTesting("ViewRecyclerReact08", true)
local ViewRecyclerReact084 = game:SetFastFlagForTesting("ViewRecyclerReact084", true)
JestGlobalsModule.afterAll(function()
	-- upvalues: ViewRecyclerReact08 (copy), ViewRecyclerReact084 (copy)
	game:SetFastFlagForTesting("ViewRecyclerReact08", ViewRecyclerReact08)
	game:SetFastFlagForTesting("ViewRecyclerReact084", ViewRecyclerReact084)
end)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local List = {}
local Callback4 = nil
JestGlobalsModule.jest.mock(Parent.ViewRecyclerReact, function()
	-- upvalues: JestGlobalsModule (copy), Parent (copy), Callback4 (ref), List (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(Parent.ViewRecyclerReact)
	local Copy = table.clone(RequireActualResult)
	
	function Copy.useMeasuredLayout(Tbl)
		-- upvalues: Callback4 (upval), List (upval), RequireActualResult (copy)
		local GetEstimatedItemLengthFunction = Tbl.getEstimatedItemLength
		local Copy = table.clone(Tbl)
		Callback4 = GetEstimatedItemLengthFunction
		
		function Copy.getEstimatedItemLength(p1)
			-- upvalues: GetEstimatedItemLengthFunction (copy), List (upval)
			local EstimatedItemLength = GetEstimatedItemLengthFunction(p1)
			
			if p1.kind == "top" and List[#List] ~= p1 then
				table.insert(List, p1)
			end
			return EstimatedItemLength
		end
		
		return RequireActualResult.useMeasuredLayout(Copy)
	end
	
	return Copy
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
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
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local ImpressionFramesModule = require(Parent.Impressions.impressionFrames)
local Callback3 = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ActFunction = ReactTestingLibraryModule.act
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local InstallFunction = v1.install
local Callback2 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local Callback = nil
local Tbl = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Tbl (copy), Callback (ref)
	ReactTestingLibraryModule.cleanup()
	table.clear(Tbl)
	Callback = nil
end)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function Row(p1)
	-- upvalues: Callback (ref), TypedReactModule (copy), Tbl (copy)
	if Callback then
		Callback(p1.item.key)
	end
	return TypedReactModule.createElement("TextLabel", {
		Text = p1.item.key,
		Size = UDim2.new(1, 0, 0, if Tbl[p1.item.key] then 0 else 40),
		[TypedReactModule.Tag] = `data-testid=Row_{p1.item.key}`
	})
end

local function render(ChromeLayout, p1, p2)
	-- upvalues: Callback1 (copy), InstallFunction (copy), CreatePageFunction (copy), JsonAdapterModule (copy), SignalsModule (copy), Callback2 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Row (copy), PageOfModule (copy)
	Callback1()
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
	local CallbackResult = Callback2({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Resource (ref), SignalsModule (upval), Signal (copy), p2 (copy), ListOverscan (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Resource,
				create = function()
					-- upvalues: SignalsModule (upval), Signal (upval), p2 (upval), ListOverscan (upval)
					return {
						listItems = SignalsModule.createComputed(function(p3)
							-- upvalues: Signal (upval)
							return Signal(p3)
						end),
						listMounts = if p2 == nil then nil else p2.mounts,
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

local function loggedMounts()
	-- upvalues: CreateMountedKeysModule (copy)
	local MountedKeysModule = CreateMountedKeysModule()
	local t = {}
	local config = {
		mounts = 0,
		releases = 0,
		mountsByKey = {},
		releasesByKey = {}
	}
	local Copy = table.clone(MountedKeysModule)
	
	function Copy.mount(Key)
		-- upvalues: MountedKeysModule (copy), t (copy), config (copy)
		local MountResult = MountedKeysModule.mount(Key)
		t[Key] = (t[Key] or 0) + 1
		config.mounts += 1
		config.mountsByKey[Key] = (config.mountsByKey[Key] or 0) + 1
		
		return function()
			-- upvalues: t (upval), Key (copy), config (upval), MountResult (copy)
			if t[Key] ~= nil then
				t[Key] -= 1
				
				if t[Key] == 0 then
					t[Key] = nil
				end
				config.releases += 1
				config.releasesByKey[Key] = (config.releasesByKey[Key] or 0) + 1
			end
			MountResult()
		end
	end
	
	return Copy, t, config
end

local function _(List)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	return List1
end

local function rowRootCounts()
	-- upvalues: ImpressionFramesModule (copy)
	local Count = 0
	local Count1 = 0
	
	for _, rowRoot in ImpressionFramesModule.tables().rowRoots do
		Count1 += 1
		
		if rowRoot(false) then
			Count += 1
		end
	end
	return Count, Count1
end

local _ = function(p3, Y)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p3 (copy), Y (copy)
		p3.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
	end)
end

DescribeFunction("PageFrame List row lifetime", function()
	-- upvalues: ItFunction (copy), loggedMounts (copy), render (copy), Callback3 (copy), ExpectFunction (copy), ActFunction (copy), ImpressionFramesModule (copy), rowRootCounts (copy), Callback (ref), List (copy), CreateChromeLayoutStoreModule (copy), Callback4 (ref)
	ItFunction("holds a mount only for keys whose View shows them, after the window moves away and back", function()
		-- upvalues: loggedMounts (upval), render (upval), Callback3 (upval), ExpectFunction (upval), ActFunction (upval)
		local LoggedMountsResult, LoggedMountsResult2 = loggedMounts()
		local RenderResult, RenderResult2 = render(nil, 80, { mounts = LoggedMountsResult })
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy), RenderResult (copy)
			ExpectFunction(RenderResult2.getScrollingFrame(false)).never.toBeNil()
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		local Y = 2400
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).toBeNil()
		end)
		local List = {}
		
		for i in LoggedMountsResult2 do
			table.insert(List, i)
		end
		for _, value in List do
			ExpectFunction(RenderResult.queryByTestId(`Row_{value}`)).never.toBeNil()
		end
		ExpectFunction(LoggedMountsResult2.item1).toBeNil()
		local Y1 = 0
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y1 (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y1)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		ExpectFunction(LoggedMountsResult2.item1).never.toBeNil()
		local List1 = {}
		
		for i1 in LoggedMountsResult2 do
			table.insert(List1, i1)
		end
		for _, value1 in List1 do
			ExpectFunction(RenderResult.queryByTestId(`Row_{value1}`)).never.toBeNil()
		end
	end)
	ItFunction("does not render the page again for a same-key return; the mount count follows the View", function()
		-- upvalues: loggedMounts (upval), render (upval), Callback3 (upval), ExpectFunction (upval), ActFunction (upval)
		local LoggedMountsResult, LoggedMountsResult2, LoggedMountsResult3 = loggedMounts()
		local RenderResult, RenderResult2 = render(nil, 80, { mounts = LoggedMountsResult })
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		local Y = 2400
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).toBeNil()
		end)
		ExpectFunction(LoggedMountsResult3.releases).toBeGreaterThan(0)
		local Y1 = 0
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y1 (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y1)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).never.toBeNil()
		end)
		
		for _, value in LoggedMountsResult2 do
			ExpectFunction(value).toBe(1)
		end
	end)
	ItFunction("A pooled row's root reports it is not showing; the showing row roots are exactly the rows with a live mount", function()
		-- upvalues: loggedMounts (upval), render (upval), Callback3 (upval), ExpectFunction (upval), ImpressionFramesModule (upval), rowRootCounts (upval), ActFunction (upval)
		local LoggedMountsResult, LoggedMountsResult2 = loggedMounts()
		local RenderResult, RenderResult2 = render(nil, 80, { mounts = LoggedMountsResult })
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		
		local function showingRowKeys()
			-- upvalues: ImpressionFramesModule (upval), RenderResult (copy)
			local t = {}
			
			for i, rowRoot in ImpressionFramesModule.tables().rowRoots do
				if rowRoot(false) then
					for i1 = 1, 80 do
						local QueryByTestIdResult = RenderResult.queryByTestId(`Row_item{i1}`)
						
						if QueryByTestIdResult ~= nil and i:IsAncestorOf(QueryByTestIdResult) then
							t[`item{i1}`] = true
						end
					end
				end
			end
			return t
		end
		
		local function expectShowingEqualsLive()
			-- upvalues: showingRowKeys (copy), ExpectFunction (upval), LoggedMountsResult2 (copy)
			local ShowingRowKeysResult = showingRowKeys()
			
			for i in ShowingRowKeysResult do
				ExpectFunction(LoggedMountsResult2[i]).never.toBeNil()
			end
			for i1 in LoggedMountsResult2 do
				ExpectFunction(ShowingRowKeysResult[i1]).toBe(true)
			end
		end
		
		expectShowingEqualsLive()
		local _, RowRootCountsResult2 = rowRootCounts()
		ExpectFunction(RowRootCountsResult2).toBeGreaterThan(0)
		local Y = 2400
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).toBeNil()
		end)
		local _, RowRootCountsResult2_1 = rowRootCounts()
		ExpectFunction(RowRootCountsResult2_1).toBeGreaterThanOrEqual(RowRootCountsResult2)
		ExpectFunction(showingRowKeys().item1).toBeNil()
		expectShowingEqualsLive()
	end)
	ItFunction("At every Row render no root reports showing without a live mount for the row it drew", function()
		-- upvalues: loggedMounts (upval), Callback (upval), rowRootCounts (upval), render (upval), Callback3 (upval), ExpectFunction (upval), ActFunction (upval)
		local LoggedMountsResult, LoggedMountsResult2 = loggedMounts()
		local Count = 0
		local Count1 = 0
		
		Callback = function()
			-- upvalues: Count (ref), rowRootCounts (upval), LoggedMountsResult2 (copy), Count1 (ref)
			Count += 1
			local RowRootCountsResult = rowRootCounts()
			local List = {}
			
			for i in LoggedMountsResult2 do
				table.insert(List, i)
			end
			if #List < RowRootCountsResult then
				Count1 += 1
			end
		end
		
		local RenderResult, RenderResult2 = render(nil, 80, { mounts = LoggedMountsResult })
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		local Y = 2400
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).toBeNil()
		end)
		local Y1 = 0
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y1 (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y1)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).never.toBeNil()
		end)
		ExpectFunction(Count).toBeGreaterThan(0)
		ExpectFunction(Count1).toBe(0)
	end)
	ItFunction("A pooled row's same-key return mounts once more and releases once, and renders at most once", function()
		-- upvalues: loggedMounts (upval), Callback (upval), render (upval), Callback3 (upval), ExpectFunction (upval), ActFunction (upval)
		local LoggedMountsResult, LoggedMountsResult2, LoggedMountsResult3 = loggedMounts()
		local t = {}
		
		Callback = function(Key)
			-- upvalues: t (copy)
			t[Key] = (t[Key] or 0) + 1
		end
		
		local RenderResult, RenderResult2 = render(nil, 80, { mounts = LoggedMountsResult })
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		local Y = 2400
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).toBeNil()
		end)
		ExpectFunction(LoggedMountsResult3.releasesByKey.item1).toBe(1)
		local Item1: number = t.item1
		local Y1 = 0
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y1 (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y1)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).never.toBeNil()
		end)
		ExpectFunction(LoggedMountsResult3.mountsByKey.item1).toBe(2)
		ExpectFunction(LoggedMountsResult3.releasesByKey.item1).toBe(1)
		ExpectFunction(t.item1).toBeLessThanOrEqual(Item1 + 1)
	end)
	ItFunction("errors nothing when a key leaves the data while its View is pooled", function()
		-- upvalues: loggedMounts (upval), render (upval), Callback3 (upval), ExpectFunction (upval), ActFunction (upval)
		local LoggedMountsResult, LoggedMountsResult2 = loggedMounts()
		local RenderResult, RenderResult2, _, _, RenderResult5 = render(nil, 80, { mounts = LoggedMountsResult })
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		local Y = 2400
		ActFunction(function()
			-- upvalues: RenderResult2 (copy), Y (copy)
			RenderResult2.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (copy)
			ExpectFunction(LoggedMountsResult2.item1).toBeNil()
		end)
		local List = {}
		
		for i = 41, 80 do
			table.insert(List, { estimatedHeight = 40, key = `item{i}` })
		end
		ExpectFunction(function()
			-- upvalues: RenderResult5 (copy), List (copy), Callback3 (upval), ExpectFunction (upval), LoggedMountsResult2 (copy)
			RenderResult5(List)
			Callback3(function()
				-- upvalues: ExpectFunction (upval), LoggedMountsResult2 (upval)
				ExpectFunction(LoggedMountsResult2.item1).toBeNil()
			end)
		end).never.toThrow()
	end)
	ItFunction("estimates the head at the chrome's height after it changes, and keeps the head entry across an items change", function()
		-- upvalues: List (upval), CreateChromeLayoutStoreModule (upval), render (upval), Callback3 (upval), ExpectFunction (upval), ActFunction (upval), Callback4 (upval)
		table.clear(List)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(20)
		local RenderResult, RenderResult2, _, _, RenderResult5 = render(ChromeLayoutStoreModule, 5)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy), RenderResult2 (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
			ExpectFunction(RenderResult2.getScrollingFrame(false)).never.toBeNil()
		end)
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			ChromeLayoutStoreModule.setHeight(90)
		end)
		local List1 = {}
		
		for i = 1, 6 do
			table.insert(List1, { estimatedHeight = 40, key = `item{i}` })
		end
		RenderResult5(List1)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item6")).never.toBeNil()
		end)
		local Entry = List[#List]
		ExpectFunction(Entry).never.toBeNil()
		ExpectFunction(Callback4(Entry)).toBe(90)
		ExpectFunction(#List).toBe(1)
	end)
	ItFunction("an inset change rebinds only the bottom entry, and the entry stays at zero", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), render (upval), Callback3 (upval), ExpectFunction (upval), Callback (upval), ActFunction (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setBottomInset(60)
		local Count = 0
		local RenderResult, RenderResult2 = render(ChromeLayoutStoreModule, 30)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("Row_item1")).never.toBeNil()
		end)
		local ScrollingFrame = RenderResult2.getScrollingFrame(false)
		local RowItem1ByTestId = RenderResult.getByTestId("Row_item1")
		local Y = ScrollingFrame.AbsoluteCanvasSize.Y
		
		Callback = function()
			-- upvalues: Count (ref)
			Count += 1
		end
		
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			ChromeLayoutStoreModule.setBottomInset(100)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), ScrollingFrame (copy), Y (copy)
			ExpectFunction(ScrollingFrame.AbsoluteCanvasSize.Y).toBe(Y + 40)
		end)
		ExpectFunction(Count).toBe(0)
		ExpectFunction(RenderResult.getByTestId("Row_item1")).toBe(RowItem1ByTestId)
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			ChromeLayoutStoreModule.setBottomInset(0)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), ScrollingFrame (copy), Y (copy)
			ExpectFunction(ScrollingFrame.AbsoluteCanvasSize.Y).toBe(Y - 60)
		end)
		ExpectFunction(Count).toBe(0)
		ExpectFunction(RenderResult.getByTestId("Row_item1")).toBe(RowItem1ByTestId)
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			ChromeLayoutStoreModule.setBottomInset(60)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), ScrollingFrame (copy), Y (copy)
			ExpectFunction(ScrollingFrame.AbsoluteCanvasSize.Y).toBe(Y)
		end)
		ExpectFunction(Count).toBe(0)
	end)
end)