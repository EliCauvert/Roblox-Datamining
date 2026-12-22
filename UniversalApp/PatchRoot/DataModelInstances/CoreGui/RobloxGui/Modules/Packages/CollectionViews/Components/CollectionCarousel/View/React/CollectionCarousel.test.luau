local Parent = script:FindFirstAncestor("CollectionViews").Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local Jest = JestGlobalsModule.jest
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.Adaptivity.Input.getInputStore)
	
	return function()
		-- upvalues: v1 (upval), RequireActualResult (copy)
		return v1 or RequireActualResult()
	end
end)
local Tbl = {}
Jest.mock(Parent.SignalsReact, function()
	-- upvalues: Jest (copy), Parent (copy), Tbl (copy)
	local RequireActualResult = Jest.requireActual(Parent.SignalsReact)
	local Copy = table.clone(RequireActualResult)
	
	function Copy.useSignalBinding(p1, ...)
		-- upvalues: Tbl (upval), RequireActualResult (copy)
		table.insert(Tbl, p1)
		
		return RequireActualResult.useSignalBinding(p1, ...)
	end
	
	return Copy
end)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CalculateItemWidthModule = require(Parent.CollectionLayout.calculateItemWidth)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local PagedCarouselProblemsFunction = require(Parent.Dev.CollectionViewsDev.View.React.pagedCarouselProblems).pagedCarouselProblems
local DefinitionResult = CollectionCarouselModule.definition()
local CarouselPagingModule = require(script:FindFirstAncestor("CollectionViews").carouselPaging)
local EndThresholdModule = require(script:FindFirstAncestor("CollectionViews").endThreshold)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local ItemDefinition = {
	name = "Cell",
	viewModel = function(_)
		return {}
	end
}

local function renderItem(_, LayoutOrder, Size)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, { testId = "item", Size = Size, LayoutOrder = LayoutOrder }), "item"
end

local function getItemHeight(p1)
	return p1
end

local function range(p1)
	-- upvalues: ItemListOfModule (copy)
	local t = {}
	
	for i = 1, p1 do
		t[i] = i
	end
	return ItemListOfModule(t)
end

local v2 = nil
local v3 = nil

local function renderCarousel(List1, p2, Frame)
	-- upvalues: Callback (copy), v3 (ref), CreateFakeInputStoreModule (copy), ItemListOfModule (copy), ItemDefinition (copy), getItemHeight (copy), renderItem (copy), v1 (ref), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), DefinitionResult (copy), v2 (ref), RenderFunction (copy), TypedReactModule (copy), FoundationModule (copy), CollectionCarouselModule (copy), ActFunction (copy)
	local _, CallbackResult2 = Callback({ viewport = Vector2.new(500, 800) })
	v3 = CallbackResult2
	local P8 = p2 or CreateFakeInputStoreModule()
	local config = {
		items = ItemListOfModule({}),
		itemIdentity = function(_, p3): string
			return (tostring(p3))
		end,
		itemDefinition = ItemDefinition,
		itemInputs = function()
			return {}
		end,
		getItemHeight = getItemHeight
	}
	local RenderItemOverride = List1.renderItemOverride or renderItem
	for i, value in List1 do
		if i ~= "renderItemOverride" then
			config[i] = value
		end
	end
	v1 = P8
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local Signal, Signal2 = SignalsModule.createSignal(config)
	local Child = ViewModelParentModule.createChild(DefinitionResult, SignalsModule.createComputed(function(p3)
		-- upvalues: Signal (copy)
		return (Signal(p3))
	end))
	v2 = Child(false)
	
	return RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(500, 400)
		}, {
			Carousel = TypedReactModule.createElement(CollectionCarouselModule.react(), {
				viewModel = Child(false),
				renderItem = RenderItemOverride
			})
		})
	}), if Frame then { container = Frame } else nil), function(List)
		-- upvalues: config (copy), ActFunction (upval), Signal2 (copy)
		local Copy = table.clone(config)
		
		for i, value in List do
			Copy[i] = value
		end
		ActFunction(function()
			-- upvalues: Signal2 (upval), Copy (copy)
			Signal2(Copy)
		end)
	end
end

DescribeFunction("CollectionCarousel window", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), ItemListOfModule (copy), ExpectFunction (copy), range (copy)
	for _, value in {
		{ name = "no items", items = 0, columns = 2, expected = 0 },
		{
			name = "two items in two columns",
			items = 2,
			columns = 2,
			expected = 2
		},
		{
			name = "up to two screens of columns, all",
			items = 4,
			columns = 2,
			expected = 4
		},
		{
			name = "five in two columns, windowed at 2 + 6",
			items = 5,
			columns = 2,
			expected = 5
		},
		{
			name = "twenty in two columns, 2 + 6",
			items = 20,
			columns = 2,
			expected = 8
		},
		{
			name = "fewer items than columns",
			items = 1,
			columns = 3,
			expected = 1
		},
		{
			name = "one extra off screen",
			items = 20,
			columns = 2,
			offScreen = 1,
			expected = 3
		},
		{
			name = "-1 mounts every item",
			items = 20,
			columns = 2,
			offScreen = -1,
			expected = 20
		},
		{
			name = "scrolling off, only the columns",
			items = 20,
			columns = 2,
			scrolling = false,
			expected = 2
		}
	} do
		ItFunction(`mounts {value.expected}: {value.name}`, function()
			-- upvalues: renderCarousel (upval), value (copy), ItemListOfModule (upval), ExpectFunction (upval)
			local t = {}
			local t1 = {}
			
			for i = 1, value.items do
				t1[i] = i
			end
			t.items = ItemListOfModule(t1)
			t.columnCount = value.columns
			t.offScreenItemCount = value.offScreen
			t.scrollingEnabledOverride = value.scrolling
			ExpectFunction(#renderCarousel(t).queryAllByTestId("item")).toBe(value.expected)
		end)
	end
	ItFunction("reports the mounted range", function()
		-- upvalues: renderCarousel (upval), range (upval), ExpectFunction (upval)
		local List = {}
		renderCarousel({
			columnCount = 2,
			offScreenItemCount = 1,
			items = range(20),
			onViewableItemsChanged = function(p3, p4)
				-- upvalues: List (copy)
				table.insert(List, { p3, p4 })
			end
		})
		ExpectFunction(List[#List]).toEqual({ 1, 3 })
	end)
end)
DescribeFunction("CollectionCarousel window move", function()
	-- upvalues: ItFunction (copy), TypedReactModule (copy), FoundationModule (copy), renderCarousel (copy), range (copy), ActFunction (copy), Callback1 (copy), ExpectFunction (copy)
	ItFunction("does not re-render the items that stay mounted", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), renderCarousel (upval), range (upval), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
		local Tbl = {}
		local MemoResult = TypedReactModule.memo(function(p3)
			-- upvalues: Tbl (copy), TypedReactModule (upval), FoundationModule (upval)
			Tbl[p3.index] = (Tbl[p3.index] or 0) + 1
			
			return TypedReactModule.createElement(FoundationModule.View, { testId = "item", Size = p3.size })
		end)
		local ScrollingFrameRef = { current = nil }
		local Count = #renderCarousel({
			columnCount = 2,
			items = range(40),
			scrollingFrameRef = ScrollingFrameRef,
			renderItemOverride = function(_, Index, Size)
				-- upvalues: TypedReactModule (upval), MemoResult (copy)
				return TypedReactModule.createElement(MemoResult, { index = Index, size = Size }), "item"
			end
		}).queryAllByTestId("item")
		local Copy = table.clone(Tbl)
		ActFunction(function()
			-- upvalues: ScrollingFrameRef (copy)
			local Current = ScrollingFrameRef.current
			Current.CanvasPosition = Vector2.new(Current.CanvasSize.X.Offset / 40 * 4, 0)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), Tbl (copy), Count (copy)
			ExpectFunction(Tbl[Count + 1]).never.toBeNil()
		end)
		
		for i, value in Copy do
			ExpectFunction(Tbl[i]).toBe(value)
		end
	end)
end)
DescribeFunction("CollectionCarousel window step padding", function()
	-- upvalues: ItFunction (copy), TypedReactModule (copy), FoundationModule (copy), renderCarousel (copy), range (copy), ActFunction (copy), Callback1 (copy), ExpectFunction (copy)
	ItFunction("never changes the padding without the mounted items", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), renderCarousel (upval), range (upval), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
		local Flag = false
		
		local function Callback() end
		
		local MemoResult = TypedReactModule.memo(function(p3)
			-- upvalues: TypedReactModule (upval), Flag (ref), Callback (ref), FoundationModule (upval)
			TypedReactModule.useLayoutEffect(function()
				-- upvalues: Flag (upval), Callback (upval)
				if Flag then
					Callback()
				end
			end)
			
			return TypedReactModule.createElement(FoundationModule.View, {
				testId = "item",
				Size = p3.size,
				LayoutOrder = p3.index
			})
		end)
		local ScrollingFrameRef = { current = nil }
		local RenderCarouselResult = renderCarousel({
			columnCount = 2,
			items = range(60),
			scrollingFrameRef = ScrollingFrameRef,
			renderItemOverride = function(_, Index, Size)
				-- upvalues: TypedReactModule (upval), MemoResult (copy)
				return TypedReactModule.createElement(MemoResult, { index = Index, size = Size }), "item"
			end
		})
		local Current = ScrollingFrameRef.current
		local OffsetRatio = Current.CanvasSize.X.Offset / 60
		
		local function paddingFrame()
			-- upvalues: RenderCarouselResult (copy)
			local ItemEntry = RenderCarouselResult.queryAllByTestId("item")[1]
			
			for _, Frame in ItemEntry.Parent:GetChildren() do
				if Frame.ClassName == "Frame" and Frame ~= ItemEntry and Frame.LayoutOrder == 0 then
					return Frame
				end
			end
			return nil
		end
		
		local function _(): number
			-- upvalues: RenderCarouselResult (copy)
			local Smallest = 1e999
			
			for _, Frame in RenderCarouselResult.queryAllByTestId("item") do
				Smallest = math.min(Smallest, Frame.LayoutOrder)
			end
			return Smallest
		end
		
		ActFunction(function()
			-- upvalues: Current (copy), OffsetRatio (copy)
			Current.CanvasPosition = Vector2.new(OffsetRatio * 3, 0)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), paddingFrame (copy)
			ExpectFunction((paddingFrame())).never.toBeNil()
		end)
		local PaddingFrameResult = paddingFrame()
		local List = {}
		
		Callback = function()
			-- upvalues: RenderCarouselResult (copy), PaddingFrameResult (copy), OffsetRatio (copy), List (copy)
			local Smallest = 1e999
			
			for _, Frame in RenderCarouselResult.queryAllByTestId("item") do
				Smallest = math.min(Smallest, Frame.LayoutOrder)
			end
			local SmallestDelta = Smallest - 1
			local Offset = PaddingFrameResult.Size.X.Offset
			
			if OffsetRatio < math.abs(Offset - OffsetRatio * SmallestDelta) then
				table.insert(List, `padding {Offset} with items from {SmallestDelta + 1}`)
			end
		end
		
		local Connection = PaddingFrameResult:GetPropertyChangedSignal("Size"):Connect(Callback)
		Flag = true
		
		for i = 1, 4 do
			ActFunction(function()
				-- upvalues: Current (copy), OffsetRatio (copy), i (copy)
				Current.CanvasPosition = Vector2.new(OffsetRatio * (i * 3 + 3), 0)
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), RenderCarouselResult (copy), i (copy)
				local Smallest = 1e999
				
				for _, Frame in RenderCarouselResult.queryAllByTestId("item") do
					Smallest = math.min(Smallest, Frame.LayoutOrder)
				end
				ExpectFunction(Smallest).toBeGreaterThan(i + 3)
			end)
		end
		Flag = false
		Connection:Disconnect()
		ExpectFunction(List).toEqual({})
	end)
end)
DescribeFunction("CollectionCarousel window step cost", function()
	-- upvalues: ItFunction (copy), MeasureMountModule (copy), renderCarousel (copy), range (copy), TypedReactModule (copy), FoundationModule (copy), ActFunction (copy), Callback1 (copy), ExpectFunction (copy), ParityCostsModule (copy), AssertWithinCostModule (copy)
	ItFunction("renders at most the scroller and the row once per window step, and the carousel never", function()
		-- upvalues: MeasureMountModule (upval), renderCarousel (upval), range (upval), TypedReactModule (upval), FoundationModule (upval), ActFunction (upval), Callback1 (upval), ExpectFunction (upval), ParityCostsModule (upval), AssertWithinCostModule (upval)
		local Count = 0
		local ScrollingFrameRef = { current = nil }
		local Flag = false
		local v4 = nil
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: v4 (ref), renderCarousel (upval), range (upval), ScrollingFrameRef (copy), Flag (ref), Count (ref), TypedReactModule (upval), FoundationModule (upval)
			v4 = renderCarousel({
				columnCount = 2,
				items = range(60),
				scrollingFrameRef = ScrollingFrameRef,
				renderItemOverride = function(_, LayoutOrder, Size)
					-- upvalues: Flag (upval), Count (upval), TypedReactModule (upval), FoundationModule (upval)
					if Flag and LayoutOrder == 5 then
						Count += 1
					end
					return TypedReactModule.createElement(FoundationModule.View, { testId = "item", Size = Size, LayoutOrder = LayoutOrder }), "item"
				end
			})
		end, {
			ScrollingRowOfCollectionItems = "ScrollingRowOfCollectionItems"
		})
		local Current = ScrollingFrameRef.current
		local OffsetRatio = Current.CanvasSize.X.Offset / 60
		ActFunction(function()
			-- upvalues: Current (copy), OffsetRatio (copy)
			Current.CanvasPosition = Vector2.new(OffsetRatio * 2, 0)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), v4 (ref)
			ExpectFunction(#v4.queryAllByTestId("item")).toBeGreaterThan(0)
		end)
		Flag = true
		local ScrollingRowOfCollectionItems = MeasureMountModuleResult.renders.ScrollingRowOfCollectionItems or 0
		local CollectionCarouselView = MeasureMountModuleResult.renders.CollectionCarouselView or 0
		ExpectFunction(CollectionCarouselView).toBeGreaterThan(0)
		ExpectFunction(ScrollingRowOfCollectionItems).toBeGreaterThan(0)
		ActFunction(function()
			-- upvalues: Current (copy), OffsetRatio (copy)
			Current.CanvasPosition = Vector2.new(OffsetRatio * 3, 0)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), Count (ref)
			ExpectFunction(Count).toBeGreaterThan(0)
		end)
		Flag = false
		MeasureMountModuleResult.stop()
		local v5 = (MeasureMountModuleResult.renders.ScrollingRowOfCollectionItems or 0) - ScrollingRowOfCollectionItems
		local v6 = (MeasureMountModuleResult.renders.CollectionCarouselView or 0) - CollectionCarouselView
		local NewCount = v5 + Count
		local Scroll = ParityCostsModule["collection-views:modules/discovery/collection-views/src/Carousel/ScrollingRowOfCollectionItems.lua"].scroll
		AssertWithinCostModule(Scroll, { renders = NewCount })
		AssertWithinCostModule(ParityCostsModule["collection-views:modules/discovery/collection-views/src/Carousel/useHorizontalWindowStartIndex.lua"].scroll, { renders = NewCount })
		ExpectFunction(Count).toBeLessThanOrEqual(Scroll.ours.renders or 0)
		ExpectFunction(v6).toBe(0)
	end)
end)
DescribeFunction("CollectionCarousel items arriving", function()
	-- upvalues: ItFunction (copy), Callback (copy), v1 (ref), CreateFakeInputStoreModule (copy), SignalsModule (copy), range (copy), CreateViewModelParentModule (copy), List (copy), DefinitionResult (copy), ItemDefinition (copy), getItemHeight (copy), RenderFunction (copy), TypedReactModule (copy), FoundationModule (copy), CollectionCarouselModule (copy), WaitForLayoutModule (copy), ActFunction (copy), ExpectFunction (copy)
	ItFunction("keeps each drawn item's position and width, and the instance of the items whose slot stays, when more items arrive", function()
		-- upvalues: Callback (upval), v1 (upval), CreateFakeInputStoreModule (upval), SignalsModule (upval), range (upval), CreateViewModelParentModule (upval), List (upval), DefinitionResult (upval), ItemDefinition (upval), getItemHeight (upval), RenderFunction (upval), TypedReactModule (upval), FoundationModule (upval), CollectionCarouselModule (upval), WaitForLayoutModule (upval), ActFunction (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		v1 = CreateFakeInputStoreModule()
		local Signal, Signal2 = SignalsModule.createSignal(range(4))
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local RenderResult = RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Root = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(500, 400)
			}, {
				Carousel = TypedReactModule.createElement(CollectionCarouselModule.react(), {
					viewModel = ViewModelParentModule.createChild(DefinitionResult, SignalsModule.createComputed(function(p3)
						-- upvalues: Signal (copy), ItemDefinition (upval), getItemHeight (upval)
						return {
							columnCount = 3,
							items = Signal(p3),
							itemIdentity = function(_, p4): string
								return (tostring(p4))
							end,
							itemDefinition = ItemDefinition,
							itemInputs = function()
								return {}
							end,
							getItemHeight = getItemHeight
						}
					end))(false),
					renderItem = function(_, LayoutOrder, Size)
						-- upvalues: TypedReactModule (upval), FoundationModule (upval)
						return TypedReactModule.createElement(FoundationModule.View, {
							Size = Size,
							LayoutOrder = LayoutOrder,
							testId = `item-{LayoutOrder}`
						}), "item"
					end
				})
			})
		}))
		
		local function read()
			-- upvalues: RenderResult (copy)
			local t = {}
			
			for i = 1, 4 do
				local ByTestId = RenderResult.getByTestId(`item-{i}`)
				t[i] = {
					instance = ByTestId,
					position = ByTestId.AbsolutePosition,
					size = ByTestId.AbsoluteSize
				}
			end
			return t
		end
		
		WaitForLayoutModule(RenderResult.container)
		local ReadResult = read()
		ActFunction(function()
			-- upvalues: Signal2 (copy), range (upval)
			Signal2(range(8))
		end)
		WaitForLayoutModule(RenderResult.container)
		ExpectFunction(#RenderResult.queryAllByTestId("item-8")).toBe(1)
		local ReadResult1 = read()
		
		for i = 1, 4 do
			if i < 4 then
				ExpectFunction(ReadResult1[i].instance).toBe(ReadResult[i].instance)
			end
			ExpectFunction(ReadResult1[i].position).toEqual(ReadResult[i].position)
			ExpectFunction(ReadResult1[i].size).toEqual(ReadResult[i].size)
		end
	end)
end)
DescribeFunction("CollectionCarousel inputs", function()
	-- upvalues: ItFunction (copy), CreateFakeInputStoreModule (copy), renderCarousel (copy), range (copy), ExpectFunction (copy), ActFunction (copy), ReactTestingLibraryModule (copy), ItemListOfModule (copy)
	local function findNamed(p3, ChildName)
		return p3.container:FindFirstChild(ChildName, true)
	end
	
	ItFunction("mounts scroll buttons only with hover controls, unless overridden", function()
		-- upvalues: CreateFakeInputStoreModule (upval), renderCarousel (upval), range (upval), ExpectFunction (upval), findNamed (copy), ActFunction (upval), ReactTestingLibraryModule (upval)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		local RenderCarouselResult = renderCarousel({ columnCount = 2, items = range(10) }, FakeInputStoreModule)
		ExpectFunction(findNamed(RenderCarouselResult, "LeftScrollButton")).never.toBeNil()
		ActFunction(function()
			-- upvalues: FakeInputStoreModule (copy)
			FakeInputStoreModule.setShowsHoverControls(false)
		end)
		ExpectFunction(findNamed(RenderCarouselResult, "LeftScrollButton")).toBeNil()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(findNamed(renderCarousel({
			columnCount = 2,
			shouldShowScrollButtonsOverride = true,
			items = range(10)
		}, FakeInputStoreModule), "LeftScrollButton")).never.toBeNil()
	end)
	ItFunction("draws the header's subtitle as a link with its chevron only when it has a handler", function()
		-- upvalues: CreateFakeInputStoreModule (upval), renderCarousel (upval), ItemListOfModule (upval), ExpectFunction (upval)
		local RenderCarouselResult = renderCarousel({
			columnCount = 2,
			subtitle = "Recommended",
			items = ItemListOfModule({ [1] = 1, [2] = 2, [3] = 3 }),
			onActivateSubtitle = function() end
		}, (CreateFakeInputStoreModule()))
		ExpectFunction(RenderCarouselResult.queryByText("Recommended")).never.toBeNil()
		ExpectFunction(RenderCarouselResult.queryByTestId("--text-icon-row-icon")).never.toBeNil()
		ExpectFunction(RenderCarouselResult.queryByTestId("--section-header-subtitle")).never.toBeNil()
	end)
end)
DescribeFunction("carousel scrolling", function()
	-- upvalues: TypedReactModule (copy), EndThresholdModule (copy), CarouselPagingModule (copy), RenderFunction (copy), Callback1 (copy), ExpectFunction (copy), ItFunction (copy), ActFunction (copy), DeliverSignalsModule (copy)
	local function Probe(p3)
		-- upvalues: TypedReactModule (upval), EndThresholdModule (upval), CarouselPagingModule (upval)
		TypedReactModule.useEffect(function()
			-- upvalues: p3 (copy), EndThresholdModule (upval), CarouselPagingModule (upval)
			local Current = p3.scrollingFrameRef.current
			
			if Current == nil then
				return nil
			else
				local WatchResult = EndThresholdModule().watch(Current, 25, p3.onReached)
				local CarouselPagingModuleResult = CarouselPagingModule(function()
					-- upvalues: Current (copy), p3 (upval)
					return {
						itemCount = 10,
						columnCount = 1,
						canShowScrollButtons = true,
						scrollDurationSec = 0,
						frame = Current,
						spacePerItem = p3.spacePerItem or 100
					}
				end)
				CarouselPagingModuleResult.sync()
				local AttachResult = CarouselPagingModuleResult.attach(Current)
				p3.handlersRef.current = CarouselPagingModuleResult
				
				return function()
					-- upvalues: WatchResult (copy), AttachResult (copy)
					WatchResult()
					AttachResult()
				end
			end
		end, {})
		
		return TypedReactModule.createElement("ScrollingFrame", {
			BackgroundTransparency = 1,
			ScrollBarThickness = 0,
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(100, 100),
			CanvasSize = UDim2.fromOffset(1000, 100),
			ref = p3.scrollingFrameRef
		})
	end
	
	local function renderProbe(SpacePerItem)
		-- upvalues: RenderFunction (upval), TypedReactModule (upval), Probe (copy), Callback1 (upval), ExpectFunction (upval)
		local ScrollingFrameRef = { current = nil }
		local HandlersRef = { current = nil }
		local Count = 0
		RenderFunction(TypedReactModule.createElement(Probe, {
			scrollingFrameRef = ScrollingFrameRef,
			onReached = function()
				-- upvalues: Count (ref)
				Count += 1
			end,
			handlersRef = HandlersRef,
			spacePerItem = SpacePerItem
		}))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), ScrollingFrameRef (copy)
			ExpectFunction(ScrollingFrameRef.current.AbsoluteWindowSize.X).toBe(100)
		end)
		
		return ScrollingFrameRef.current, HandlersRef, function()
			-- upvalues: Count (ref)
			return Count
		end
	end
	
	ItFunction("calls the end threshold once per entry into the zone", function()
		-- upvalues: renderProbe (copy), ActFunction (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local RenderProbeResult, _, RenderProbeResult3 = renderProbe()
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasPosition = Vector2.new(876, 0)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasPosition = Vector2.new(880, 0)
		end)
		DeliverSignalsModule()
		ExpectFunction(RenderProbeResult3()).toBe(1)
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasPosition = Vector2.new(865, 0)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasPosition = Vector2.new(876, 0)
		end)
		DeliverSignalsModule()
		ExpectFunction(RenderProbeResult3()).toBe(2)
	end)
	ItFunction("pages right by the visible columns and enables left", function()
		-- upvalues: renderProbe (copy), ExpectFunction (upval), ActFunction (upval), Callback1 (upval)
		local RenderProbeResult, RenderProbeResult2 = renderProbe()
		ExpectFunction(RenderProbeResult2.current.isLeftEnabled(false)).toBe(false)
		ExpectFunction(RenderProbeResult2.current.isRightEnabled(false)).toBe(true)
		ActFunction(function()
			-- upvalues: RenderProbeResult2 (copy)
			RenderProbeResult2.current.scrollRight()
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderProbeResult (copy)
			ExpectFunction(RenderProbeResult.CanvasPosition.X).toBe(100)
		end)
		ExpectFunction(RenderProbeResult2.current.isLeftEnabled(false)).toBe(true)
	end)
	ItFunction("pages from where a native scroll left the canvas, not from the last paged index", function()
		-- upvalues: renderProbe (copy), ActFunction (upval), DeliverSignalsModule (upval), ExpectFunction (upval), Callback1 (upval)
		local RenderProbeResult, RenderProbeResult2 = renderProbe()
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasPosition = Vector2.new(300, 0)
		end)
		DeliverSignalsModule()
		ExpectFunction(RenderProbeResult2.current.isLeftEnabled(false)).toBe(true)
		ActFunction(function()
			-- upvalues: RenderProbeResult2 (copy)
			RenderProbeResult2.current.scrollRight()
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderProbeResult (copy)
			ExpectFunction(RenderProbeResult.CanvasPosition.X).toBe(400)
		end)
	end)
	ItFunction("SHOULD stay where the user stopped WHEN the canvas grows after a scroll to the end", function()
		-- upvalues: renderProbe (copy), ActFunction (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local RenderProbeResult, RenderProbeResult2 = renderProbe(110)
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasPosition = Vector2.new(900, 0)
		end)
		DeliverSignalsModule()
		ExpectFunction(RenderProbeResult2.current.isRightEnabled(false)).toBe(false)
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasSize = UDim2.fromOffset(1200, 100)
		end)
		DeliverSignalsModule()
		ExpectFunction(RenderProbeResult.CanvasPosition.X).toBe(900)
		ExpectFunction(RenderProbeResult2.current.isRightEnabled(false)).toBe(true)
	end)
	ItFunction("SHOULD page to an item slot from an off-slot canvas position", function()
		-- upvalues: renderProbe (copy), ActFunction (upval), DeliverSignalsModule (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderProbeResult, RenderProbeResult2 = renderProbe()
		ActFunction(function()
			-- upvalues: RenderProbeResult (copy)
			RenderProbeResult.CanvasPosition = Vector2.new(150, 0)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: RenderProbeResult2 (copy)
			RenderProbeResult2.current.scrollRight()
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderProbeResult (copy)
			ExpectFunction(RenderProbeResult.CanvasPosition.X % 100).toBe(0)
		end)
	end)
end)
DescribeFunction("CollectionCarousel first frame", function()
	-- upvalues: ItFunction (copy), List (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), renderCarousel (copy), range (copy), ActFunction (copy)
	ItFunction("draws its row where it ends up, from placeholders to content, at every width", function()
		-- upvalues: List (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), renderCarousel (upval), range (upval), ActFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Callback = nil
		ExpectFunction(FindLayoutShiftModule(function(XOffset)
			-- upvalues: ScreenGui (copy), renderCarousel (upval), range (upval), Callback (ref)
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(XOffset, 400)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			local _, RenderCarouselResult2 = renderCarousel({ realItemCount = 0, columnCount = 2, items = range(6) }, nil, Frame)
			Callback = RenderCarouselResult2
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ActFunction,
			states = {
				{
					name = "content",
					apply = function()
						-- upvalues: Callback (ref)
						Callback({ realItemCount = 6 })
					end
				}
			}
		})).toEqual({})
	end)
end)
DescribeFunction("CollectionCarousel peek", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), ItemListOfModule (copy), GetCompositionLayoutModule (copy), ExpectFunction (copy), CalculateItemWidthModule (copy)
	ItFunction("draws the composition layout's peek without a collectionItemSize, at a narrow width", function()
		-- upvalues: renderCarousel (upval), ItemListOfModule (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval), CalculateItemWidthModule (upval)
		local RenderCarouselResult = renderCarousel({
			columnCount = 2,
			items = ItemListOfModule({ [1] = 1, [2] = 2, [3] = 3 })
		})
		local Layout = GetCompositionLayoutModule().getLayout(false)
		ExpectFunction(Layout.carouselPeek > 0).toBe(true)
		ExpectFunction(RenderCarouselResult.getAllByTestId("item")[1].AbsoluteSize.X).toBeCloseTo(CalculateItemWidthModule(2, Layout.gutter, 0, 500, Layout), 1)
	end)
end)
DescribeFunction("CollectionCarousel container peek", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), range (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), ActFunction (copy), v3 (ref), ReactTestingLibraryModule (copy), v2 (ref), ExpectFunction (copy), GetCompositionLayoutModule (copy), ItemListOfModule (copy), Callback (copy)
	for _, value in { { size = "Small" }, { size = "Medium" } } do
		local Size = value.size
		ItFunction(`SHOULD peek the composition's peek for a {Size} carousel in a 544 container on a 1280 viewport`, function()
			-- upvalues: renderCarousel (upval), range (upval), Size (copy), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), ActFunction (upval), v3 (upval), ReactTestingLibraryModule (upval), v2 (upval), ExpectFunction (upval), GetCompositionLayoutModule (upval)
			renderCarousel({ items = range(20), collectionItemSize = Size })
			local ScopedCollectionLayoutStoreModule = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), SignalsModule.createSignal(544))
			ActFunction(function()
				-- upvalues: v3 (upval)
				v3.setViewportSize(Vector2.new(1280, 800))
			end)
			ReactTestingLibraryModule.cleanup()
			renderCarousel({
				items = range(20),
				collectionItemSize = Size,
				layoutStore = ScopedCollectionLayoutStoreModule
			})
			ActFunction(function()
				-- upvalues: v3 (upval)
				v3.setViewportSize(Vector2.new(1280, 800))
			end)
			local v4 = v2.layout(false)(false)
			ExpectFunction(GetCompositionLayoutModule().getLayout(false).carouselPeek).toBe(0)
			ExpectFunction(v4.carouselPeek > 0).toBe(true)
		end)
	end
	ItFunction("SHOULD peek the same for one item as for twenty", function()
		-- upvalues: renderCarousel (upval), ItemListOfModule (upval), v2 (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local List = {}
		
		for _, value in { 1, 20 } do
			local config = { collectionItemSize = "Small", columnCount = 3 }
			local t = {}
			
			for i = 1, value do
				t[i] = i
			end
			config.items = ItemListOfModule(t)
			renderCarousel(config)
			table.insert(List, v2.layout(false)(false).itemSize.X)
			ReactTestingLibraryModule.cleanup()
		end
		ExpectFunction(List[1]).toBe(List[2])
	end)
	ItFunction("SHOULD leave a full-width carousel unchanged at every breakpoint", function()
		-- upvalues: Callback (upval), v3 (upval), renderCarousel (upval), range (upval), ActFunction (upval), ExpectFunction (upval), v2 (upval), GetCompositionLayoutModule (upval), ReactTestingLibraryModule (upval)
		for _, X in {
			340, 500, 599, 601, 900, 1280, 1920
		} do
			local _, CallbackResult2 = Callback({ viewport = Vector2.new(X, 800) })
			v3 = CallbackResult2
			renderCarousel({ collectionItemSize = "Small", items = range(20) })
			ActFunction(function()
				-- upvalues: v3 (upval), X (copy)
				v3.setViewportSize(Vector2.new(X, 800))
			end)
			ExpectFunction(v2.layout(false)(false).carouselPeek).toBe(GetCompositionLayoutModule().getLayout(false).carouselPeek)
			ReactTestingLibraryModule.cleanup()
		end
	end)
end)
DescribeFunction("CollectionCarousel gutter", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), range (copy), Callback1 (copy), v2 (ref), ExpectFunction (copy), ActFunction (copy), GetCompositionLayoutModule (copy), v3 (ref), GetMainCollectionLayoutStoreModule (copy), CalculateItemWidthModule (copy)
	ItFunction("SHOULD re-sync the canvas to the same item WHEN the gutter changes with no columnGap input", function()
		-- upvalues: renderCarousel (upval), range (upval), Callback1 (upval), v2 (upval), ExpectFunction (upval), ActFunction (upval), GetCompositionLayoutModule (upval), v3 (upval), GetMainCollectionLayoutStoreModule (upval), CalculateItemWidthModule (upval)
		renderCarousel({ columnCount = 2, items = range(20) })
		local Current = nil
		Callback1(function()
			-- upvalues: Current (ref), v2 (upval), ExpectFunction (upval)
			Current = v2.scrollerRef().current
			ExpectFunction(Current).never.toBeNil()
			ExpectFunction(Current.AbsoluteWindowSize.X).toBeGreaterThan(0)
		end)
		ActFunction(function()
			-- upvalues: v2 (upval)
			v2.onScrollRight()
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), Current (ref)
			ExpectFunction(Current.CanvasPosition.X).toBeGreaterThan(0)
		end)
		ExpectFunction(v2.gutter(false)(false)).toBe(GetCompositionLayoutModule().getLayout(false).gutter)
		local Layout = GetCompositionLayoutModule().getLayout(false)
		ActFunction(function()
			-- upvalues: v3 (upval)
			v3.setViewportSize(Vector2.new(1300, 800))
		end)
		local Layout1 = GetCompositionLayoutModule().getLayout(false)
		ExpectFunction(Layout1.gutter).never.toBe(Layout.gutter)
		local ItemWidthModule = CalculateItemWidthModule(2, Layout1.gutter, 0, GetMainCollectionLayoutStoreModule().getContainerWidth(false), Layout1)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), Current (ref), ItemWidthModule (copy), Layout1 (copy)
			ExpectFunction(Current.CanvasPosition.X).toBeCloseTo(2 * (ItemWidthModule + Layout1.gutter), 1)
		end)
	end)
end)
DescribeFunction("CollectionCarousel native scroll with hidden buttons", function()
	-- upvalues: ItFunction (copy), CreateFakeInputStoreModule (copy), renderCarousel (copy), range (copy), ActFunction (copy), Callback1 (copy), v2 (ref), ExpectFunction (copy), DeliverSignalsModule (copy)
	ItFunction("SHOULD keep the canvas WHEN the buttons show after a native scroll made while they were hidden", function()
		-- upvalues: CreateFakeInputStoreModule (upval), renderCarousel (upval), range (upval), ActFunction (upval), Callback1 (upval), v2 (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		renderCarousel({ columnCount = 2, items = range(20) }, FakeInputStoreModule)
		ActFunction(function()
			-- upvalues: FakeInputStoreModule (copy)
			FakeInputStoreModule.setShowsHoverControls(false)
		end)
		local Current = nil
		Callback1(function()
			-- upvalues: Current (ref), v2 (upval), ExpectFunction (upval)
			Current = v2.scrollerRef().current
			ExpectFunction(Current).never.toBeNil()
			ExpectFunction(Current.AbsoluteWindowSize.X).toBeGreaterThan(0)
		end)
		ActFunction(function()
			-- upvalues: Current (ref)
			Current.CanvasPosition = Vector2.new(300, 0)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: FakeInputStoreModule (copy)
			FakeInputStoreModule.setShowsHoverControls(true)
		end)
		DeliverSignalsModule()
		ExpectFunction(Current.CanvasPosition.X).toBe(300)
	end)
end)
DescribeFunction("CollectionCarousel uniform item height", function()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), ItFunction (copy), List (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), renderCarousel (copy), ItemListOfModule (copy), ActFunction (copy)
	local function renderTallItem(_, LayoutOrder: number, p3)
		-- upvalues: TypedReactModule (upval), FoundationModule (upval)
		return TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = LayoutOrder,
			Size = p3:map(function(p4): UDim2
				return UDim2.new(p4.X, UDim.new(0, 0))
			end),
			AutomaticSize = Enum.AutomaticSize.Y,
			testId = `item-{LayoutOrder}`
		}, {
			Content = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.new(1, 0, 0, LayoutOrder * 40) })
		}), "item"
	end
	
	ItFunction("stretches every item to the row's tallest on the first frame, at every width", function()
		-- upvalues: List (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), renderCarousel (upval), ItemListOfModule (upval), renderTallItem (copy), ActFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local v5 = nil
		ExpectFunction(FindLayoutShiftModule(function(XOffset)
			-- upvalues: ScreenGui (copy), v5 (ref), renderCarousel (upval), ItemListOfModule (upval), renderTallItem (upval)
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(XOffset, 600)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			v5 = renderCarousel({
				columnCount = 3,
				uniformItemHeight = true,
				items = ItemListOfModule({ [1] = 1, [2] = 2, [3] = 3 }),
				AutomaticSize = Enum.AutomaticSize.Y,
				getItemHeight = function(): number
					return 0
				end,
				renderItemOverride = renderTallItem
			}, nil, Frame)
			
			return Frame
		end, { widths = { 500, 1200 }, act = ActFunction })).toEqual({})
		
		for i = 1, 3 do
			ExpectFunction(v5.getByTestId(`item-{i}`).AbsoluteSize.Y).toBe(120)
		end
	end)
end)
DescribeFunction("CollectionCarousel container width cost", function()
	-- upvalues: ItFunction (copy), Tbl (copy), TypedReactModule (copy), FoundationModule (copy), renderCarousel (copy), ItemListOfModule (copy), ExpectFunction (copy), v2 (ref)
	ItFunction("SHOULD bind the layout (the container width inside it) once and render the carousel once at mount", function()
		-- upvalues: Tbl (upval), TypedReactModule (upval), FoundationModule (upval), renderCarousel (upval), ItemListOfModule (upval), ExpectFunction (upval), v2 (upval)
		table.clear(Tbl)
		local Count = 0
		ExpectFunction(#renderCarousel({
			columnCount = 2,
			items = ItemListOfModule({ [1] = 1, [2] = 2 }),
			renderItemOverride = function(_, _, Size)
				-- upvalues: Count (ref), TypedReactModule (upval), FoundationModule (upval)
				Count += 1
				
				return TypedReactModule.createElement(FoundationModule.View, { testId = "item", Size = Size }), "item"
			end
		}).queryAllByTestId("item")).toBe(2)
		ExpectFunction(Count).toBeLessThanOrEqual(2)
		ExpectFunction(#Tbl).toBe(1)
		ExpectFunction(Tbl[1]).toBe(v2.layout(false))
	end)
end)
DescribeFunction("CollectionCarousel item size", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), ItemListOfModule (copy), Callback1 (copy), ExpectFunction (copy), v2 (ref)
	ItFunction("SHOULD follow a new getItemHeight closure", function()
		-- upvalues: renderCarousel (upval), ItemListOfModule (upval), Callback1 (upval), ExpectFunction (upval), v2 (upval)
		local RenderCarouselResult, RenderCarouselResult2 = renderCarousel({
			columnCount = 2,
			items = ItemListOfModule({ [1] = 1, [2] = 2 })
		})
		local Y = 0
		Callback1(function()
			-- upvalues: Y (ref), RenderCarouselResult (copy), ExpectFunction (upval)
			Y = RenderCarouselResult.queryAllByTestId("item")[1].AbsoluteSize.Y
			ExpectFunction(Y).toBeGreaterThan(0)
		end)
		RenderCarouselResult2({
			getItemHeight = function(p3: number): number
				return p3 + 40
			end
		})
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderCarouselResult (copy), Y (ref)
			ExpectFunction(RenderCarouselResult.queryAllByTestId("item")[1].AbsoluteSize.Y).toBe(Y + 40)
		end)
		ExpectFunction(v2.itemSize(false)(false).Y).toBe(Y + 40)
	end)
end)
DescribeFunction("CollectionCarousel uniform item height cost", function()
	-- upvalues: ItFunction (copy), TypedReactModule (copy), FoundationModule (copy), List (copy), MeasureMountModule (copy), renderCarousel (copy), ItemListOfModule (copy), WaitForLayoutModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD subscribe no item to its size and render no more than lua-apps does at mount and on resize", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), List (upval), MeasureMountModule (upval), renderCarousel (upval), ItemListOfModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
		local t = {}
		
		local function renderCounted(_, LayoutOrder: number, p3)
			-- upvalues: t (copy), TypedReactModule (upval), FoundationModule (upval)
			t[LayoutOrder] = (t[LayoutOrder] or 0) + 1
			
			return TypedReactModule.createElement(FoundationModule.View, {
				Size = p3:map(function(p4): UDim2
					return UDim2.new(p4.X, UDim.new(0, 0))
				end),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = LayoutOrder
			}, {
				Content = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.new(1, 0, 0, LayoutOrder * 40) })
			}), "item"
		end
		
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(500, 600)
		Frame.BackgroundTransparency = 1
		Frame.Parent = ScreenGui
		local v5 = nil
		local Success, Result = pcall(function()
			-- upvalues: v5 (ref), MeasureMountModule (upval), renderCarousel (upval), ItemListOfModule (upval), renderCounted (copy), Frame (copy), WaitForLayoutModule (upval), ExpectFunction (upval), t (copy)
			v5 = MeasureMountModule(function()
				-- upvalues: renderCarousel (upval), ItemListOfModule (upval), renderCounted (upval), Frame (upval)
				renderCarousel({
					columnCount = 3,
					uniformItemHeight = true,
					items = ItemListOfModule({ [1] = 1, [2] = 2, [3] = 3 }),
					AutomaticSize = Enum.AutomaticSize.Y,
					getItemHeight = function(): number
						return 0
					end,
					renderItemOverride = renderCounted
				}, nil, Frame)
			end, { RowOfCollectionItems = "RowOfCollectionItems" })
			WaitForLayoutModule(Frame)
			ExpectFunction(v5.sizeSubscriptions.RowOfCollectionItems or 0).toBe(0)
			
			local function _(): number
				-- upvalues: t (upval)
				return (math.max(math.max(math.max(0, t[1] or 0), t[2] or 0), t[3] or 0))
			end
			
			local Largest = math.max(math.max(math.max(0, t[1] or 0), t[2] or 0), t[3] or 0)
			ExpectFunction(Largest - 1).toBeLessThanOrEqual(1)
			Frame.Size = UDim2.fromOffset(1200, 600)
			WaitForLayoutModule(Frame)
			ExpectFunction(math.max(math.max(math.max(0, t[1] or 0), t[2] or 0), t[3] or 0) - Largest).toBeLessThanOrEqual(2)
			ExpectFunction(v5.sizeSubscriptions.RowOfCollectionItems or 0).toBe(0)
		end)
		
		if v5 ~= nil then
			v5.stop()
		end
		if not Success then
			error(Result, 0)
		end
	end)
end)
DescribeFunction("CollectionCarousel offset restore", function()
	-- upvalues: CreateViewModelParentModule (copy), List (copy), ItemListOfModule (copy), ItemDefinition (copy), getItemHeight (copy), DefinitionResult (copy), SignalsModule (copy), Callback (copy), renderItem (copy), TypedReactModule (copy), FoundationModule (copy), RenderFunction (copy), Callback1 (copy), ExpectFunction (copy), ItFunction (copy), ActFunction (copy)
	local ScrollingRowOfCollectionItemsModule = require(script.Parent.ScrollingRowOfCollectionItems)
	
	local function carouselViewModel(OnChange)
		-- upvalues: CreateViewModelParentModule (upval), List (upval), ItemListOfModule (upval), ItemDefinition (upval), getItemHeight (upval), DefinitionResult (upval), SignalsModule (upval)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		
		return ViewModelParentModule.createChild(DefinitionResult, (SignalsModule.createSignal({
			items = ItemListOfModule({}),
			itemIdentity = function(_, p3): string
				return (tostring(p3))
			end,
			itemDefinition = ItemDefinition,
			itemInputs = function()
				return {}
			end,
			getItemHeight = getItemHeight,
			onChangeCanvasPosition = OnChange
		})))(false)
	end
	
	local function harness()
		-- upvalues: Callback (upval), SignalsModule (upval), ItemListOfModule (upval), renderItem (upval), TypedReactModule (upval), FoundationModule (upval), ScrollingRowOfCollectionItemsModule (copy), carouselViewModel (copy), RenderFunction (upval), Callback1 (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local Frame = nil
		local Reported = {}
		
		local function onChange()
			-- upvalues: Reported (copy), Frame (ref)
			table.insert(Reported, Frame.CanvasPosition.X)
		end
		
		local function propsFor(p3)
			-- upvalues: Frame (ref), SignalsModule (upval), ItemListOfModule (upval), renderItem (upval), TypedReactModule (upval)
			return {
				columnCount = 2,
				isScrollingEnabled = true,
				totalItemsOnCanvas = 20,
				sizingItemCount = 20,
				uniformItemHeight = true,
				onScrollingFrameChanged = function(p4)
					-- upvalues: Frame (upval), p3 (copy)
					Frame = p4
					p3.onScrollingFrameChanged(p4)
				end,
				onCanvasPositionChanged = p3.onCanvasPositionChanged,
				mountedItems = SignalsModule.createComputed(function()
					-- upvalues: ItemListOfModule (upval)
					return {
						startingIndex = 1,
						endingIndex = 0,
						renderCount = 4,
						itemViewModels = {},
						itemRecords = ItemListOfModule({})
					}
				end),
				renderItem = renderItem,
				gutter = TypedReactModule.createBinding(8),
				itemSize = TypedReactModule.createBinding(Vector2.new(100, 100))
			}
		end
		
		local function tree(p3)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), ScrollingRowOfCollectionItemsModule (upval)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Root = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(500, 400)
				}, {
					Row = TypedReactModule.createElement(ScrollingRowOfCollectionItemsModule, p3)
				})
			})
		end
		
		local RenderResult = RenderFunction(tree((propsFor((carouselViewModel(onChange))))))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), Frame (ref)
			ExpectFunction(Frame).never.toBeNil()
			ExpectFunction(Frame.AbsoluteWindowSize.X).toBeGreaterThan(0)
		end)
		
		return {
			reported = Reported,
			frame = Frame,
			handTo = function(X)
				-- upvalues: carouselViewModel (upval), onChange (copy), Reported (copy), RenderResult (copy), tree (copy), propsFor (copy)
				local CarouselViewModelResult = carouselViewModel(onChange)
				CarouselViewModelResult.onCanvasPositionChanged({ CanvasPosition = Vector2.new(X, 0) })
				table.clear(Reported)
				RenderResult.rerender(tree((propsFor(CarouselViewModelResult))))
			end
		}
	end
	
	ItFunction("the View hands the frame and its position events to the ViewModel", function()
		-- upvalues: RenderFunction (upval), TypedReactModule (upval), FoundationModule (upval), ScrollingRowOfCollectionItemsModule (copy), SignalsModule (upval), ItemListOfModule (upval), renderItem (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local List = {}
		local ScrollFrame = nil
		RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Root = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(500, 400)
			}, {
				Row = TypedReactModule.createElement(ScrollingRowOfCollectionItemsModule, {
					columnCount = 2,
					isScrollingEnabled = true,
					totalItemsOnCanvas = 20,
					sizingItemCount = 20,
					uniformItemHeight = true,
					onScrollingFrameChanged = function(p3)
						-- upvalues: List (copy), ScrollFrame (ref)
						table.insert(List, "frame")
						ScrollFrame = p3
					end,
					onCanvasPositionChanged = function()
						-- upvalues: List (copy)
						table.insert(List, "position")
					end,
					mountedItems = SignalsModule.createComputed(function()
						-- upvalues: ItemListOfModule (upval)
						return {
							startingIndex = 1,
							endingIndex = 0,
							renderCount = 4,
							itemViewModels = {},
							itemRecords = ItemListOfModule({})
						}
					end),
					renderItem = renderItem,
					gutter = TypedReactModule.createBinding(8),
					itemSize = TypedReactModule.createBinding(Vector2.new(100, 100))
				})
			})
		}))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), ScrollFrame (ref)
			ExpectFunction(ScrollFrame).never.toBeNil()
		end)
		ActFunction(function()
			-- upvalues: ScrollFrame (ref)
			ScrollFrame.CanvasPosition = Vector2.new(5, 0)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), List (copy)
			ExpectFunction(table.find(List, "position")).never.toBeNil()
		end)
	end)
	ItFunction("restores a reused frame's offset once, so a clamped offset does not swallow later scrolls", function()
		-- upvalues: harness (copy), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local HarnessResult = harness()
		HarnessResult.handTo(1000000)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HarnessResult (copy)
			ExpectFunction(HarnessResult.frame.CanvasPosition.X).toBeGreaterThan(0)
		end)
		table.clear(HarnessResult.reported)
		ActFunction(function()
			-- upvalues: HarnessResult (copy)
			HarnessResult.frame.CanvasPosition = Vector2.new(5, 0)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HarnessResult (copy)
			ExpectFunction(HarnessResult.reported[#HarnessResult.reported]).toBe(5)
		end)
		ExpectFunction(HarnessResult.frame.CanvasPosition.X).toBe(5)
	end)
	ItFunction("keeps a reused frame's offset when the recycler moves the frame after the commit", function()
		-- upvalues: harness (copy), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
		local HarnessResult = harness()
		HarnessResult.handTo(240)
		ActFunction(function()
			-- upvalues: HarnessResult (copy)
			HarnessResult.frame.Parent = nil
			HarnessResult.frame.Parent = HarnessResult.frame.Parent
			HarnessResult.frame.CanvasPosition = Vector2.zero
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HarnessResult (copy)
			ExpectFunction(HarnessResult.frame.CanvasPosition.X).toBe(240)
		end)
		
		for _, value in HarnessResult.reported do
			ExpectFunction(value).toBe(240)
		end
	end)
	ItFunction("keeps a user scroll after a reused frame already sat at the new ViewModel's offset", function()
		-- upvalues: harness (copy), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
		local HarnessResult = harness()
		ActFunction(function()
			-- upvalues: HarnessResult (copy)
			HarnessResult.frame.CanvasPosition = Vector2.new(240, 0)
		end)
		HarnessResult.handTo(240)
		ActFunction(function()
			-- upvalues: HarnessResult (copy)
			HarnessResult.frame.CanvasPosition = Vector2.new(5, 0)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HarnessResult (copy)
			ExpectFunction(HarnessResult.reported[#HarnessResult.reported]).toBe(5)
		end)
		ExpectFunction(HarnessResult.frame.CanvasPosition.X).toBe(5)
	end)
	ItFunction("clamps a saved offset past the end, and a recycler zero restores the clamp, never reporting 0", function()
		-- upvalues: harness (copy), ExpectFunction (upval), ActFunction (upval), Callback1 (upval)
		local HarnessResult = harness()
		local Largest = math.max(0, HarnessResult.frame.CanvasSize.X.Offset - HarnessResult.frame.AbsoluteWindowSize.X)
		ExpectFunction(Largest).toBeGreaterThan(0)
		HarnessResult.handTo(1000000)
		ActFunction(function()
			-- upvalues: HarnessResult (copy)
			HarnessResult.frame.Parent = nil
			HarnessResult.frame.Parent = HarnessResult.frame.Parent
			HarnessResult.frame.CanvasPosition = Vector2.zero
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HarnessResult (copy), Largest (copy)
			ExpectFunction(HarnessResult.frame.CanvasPosition.X).toBe(Largest)
		end)
		
		for _, value in HarnessResult.reported do
			ExpectFunction(value).toBe(Largest)
		end
	end)
	ItFunction("puts a new ViewModel with offset 0 at 0 on a frame the previous one scrolled", function()
		-- upvalues: harness (copy), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
		local HarnessResult = harness()
		ActFunction(function()
			-- upvalues: HarnessResult (copy)
			HarnessResult.frame.CanvasPosition = Vector2.new(300, 0)
		end)
		HarnessResult.handTo(0)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HarnessResult (copy)
			ExpectFunction(HarnessResult.frame.CanvasPosition.X).toBe(0)
		end)
	end)
end)
DescribeFunction("CollectionCarousel draw order", function()
	-- upvalues: ItFunction (copy), Callback (copy), v1 (ref), CreateFakeInputStoreModule (copy), PagedCarouselProblemsFunction (copy), ReactTestingLibraryModule (copy), renderItem (copy), ExpectFunction (copy)
	ItFunction("draws every item at its slot when renderItem applies the row's slot", function()
		-- upvalues: Callback (upval), v1 (upval), CreateFakeInputStoreModule (upval), PagedCarouselProblemsFunction (upval), ReactTestingLibraryModule (upval), renderItem (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		v1 = CreateFakeInputStoreModule()
		local PagedCarouselProblemsResult = PagedCarouselProblemsFunction(ReactTestingLibraryModule, { renderItem = renderItem })
		ExpectFunction(table.concat(PagedCarouselProblemsResult, "\n", 1, (math.min(#PagedCarouselProblemsResult, 40)))).toBe("")
	end, 30000)
end)
DescribeFunction("CollectionCarousel item mounts", function()
	-- upvalues: ItFunction (copy), Callback (copy), v1 (ref), CreateFakeInputStoreModule (copy), TypedReactModule (copy), FoundationModule (copy), PagedCarouselProblemsFunction (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("mounts 9 items at mount and 3 more over a full right and left paging, never one per page", function()
		-- upvalues: Callback (upval), v1 (upval), CreateFakeInputStoreModule (upval), TypedReactModule (upval), FoundationModule (upval), PagedCarouselProblemsFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		v1 = CreateFakeInputStoreModule()
		local Count = 0
		
		local function CountedItem(p3)
			-- upvalues: TypedReactModule (upval), Count (ref), FoundationModule (upval)
			TypedReactModule.useEffect(function()
				-- upvalues: Count (upval)
				Count += 1
			end, {})
			
			return TypedReactModule.createElement(FoundationModule.View, {
				testId = "item",
				Size = p3.itemSize,
				LayoutOrder = p3.index
			})
		end
		
		local PagedCarouselProblemsResult = PagedCarouselProblemsFunction(ReactTestingLibraryModule, {
			renderItem = function(_, Index, ItemSize)
				-- upvalues: TypedReactModule (upval), CountedItem (copy)
				return TypedReactModule.createElement(CountedItem, { itemSize = ItemSize, index = Index }), "item"
			end
		})
		ExpectFunction(table.concat(PagedCarouselProblemsResult, "\n", 1, (math.min(#PagedCarouselProblemsResult, 40)))).toBe("")
		ExpectFunction(Count).toBe(12)
	end, 30000)
end)
DescribeFunction("CollectionCarousel node budget", function()
	-- upvalues: Parent (copy), ItFunction (copy), SignalsModule (copy), Tbl (copy), renderCarousel (copy), ItemListOfModule (copy), v2 (ref), ExpectFunction (copy), CountOwnNodesModule (copy), Callback (copy), GetMainCollectionLayoutStoreModule (copy), GetCompositionLayoutModule (copy), v1 (ref), CreateFakeInputStoreModule (copy), CreateViewModelParentModule (copy), List (copy), DefinitionResult (copy), ItemDefinition (copy), getItemHeight (copy)
	local config = { signals = 4, computeds = 12, effects = 7 }
	local config1 = { signals = 4, computeds = 12, effects = 7 }
	local PlatformFlagsAllOnProbe, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")
	assert(PlatformFlagsAllOnProbe, "PlatformFlagsAllOnProbe is not readable: the flag mode cannot be told")
	local config2 = { layoutSources = 6, viewBindings = 1 }
	local config3 = { layoutSources = 6, viewBindings = 1 }
	ItFunction("SHOULD hold the spacing's subscriptions at the measured count", function()
		-- upvalues: SignalsModule (upval), Tbl (upval), renderCarousel (upval), ItemListOfModule (upval), v2 (upval), ExpectFunction (upval), PlatformFlagsAllOnProbe2 (copy), config3 (copy), config2 (copy)
		local CreateComputedFunction = SignalsModule.createComputed
		local t = {}
		
		function SignalsModule.createComputed(Callback, ...)
			-- upvalues: CreateComputedFunction (copy), t (copy)
			local t1 = {}
			local Computed = CreateComputedFunction(function(Callback1)
				-- upvalues: Callback (copy), t1 (copy)
				return Callback(function(Key)
					-- upvalues: t1 (upval), Callback1 (copy)
					t1[Key] = true
					
					return Callback1(Key)
				end)
			end, ...)
			t[Computed] = t1
			
			return Computed
		end
		
		table.clear(Tbl)
		local Success, Result = pcall(renderCarousel, {
			columnCount = 2,
			items = ItemListOfModule({ [1] = 1, [2] = 2 })
		})
		SignalsModule.createComputed = CreateComputedFunction
		assert(Success, Result)
		local LayoutResult: (any) -> () = v2.layout(false)
		LayoutResult(false)
		local LayoutSources = 0
		local Entry = t[LayoutResult] or {}
		for _ in Entry do
			LayoutSources += 1
		end
		ExpectFunction({ layoutSources = LayoutSources, viewBindings = #Tbl }).toEqual(if PlatformFlagsAllOnProbe2 == true then config3 else config2)
	end)
	ItFunction("SHOULD build only its own signals, computeds and effects", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), GetMainCollectionLayoutStoreModule (upval), GetCompositionLayoutModule (upval), v1 (upval), CreateFakeInputStoreModule (upval), CreateViewModelParentModule (upval), List (upval), DefinitionResult (upval), ItemListOfModule (upval), ItemDefinition (upval), getItemHeight (upval), ExpectFunction (upval), PlatformFlagsAllOnProbe2 (copy), config1 (copy), config (copy)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), GetMainCollectionLayoutStoreModule (upval), GetCompositionLayoutModule (upval), v1 (upval), CreateFakeInputStoreModule (upval), CreateViewModelParentModule (upval), List (upval), DefinitionResult (upval), ItemListOfModule (upval), ItemDefinition (upval), getItemHeight (upval)
			Callback({ viewport = Vector2.new(500, 800) })
			GetMainCollectionLayoutStoreModule()
			GetCompositionLayoutModule()
			v1 = CreateFakeInputStoreModule()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, ViewModelParentModule2)
			local Copy = table.clone(DefinitionResult)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			local config = {
				items = ItemListOfModule({}),
				itemIdentity = function(_, p4): string
					return (tostring(p4))
				end,
				itemDefinition = ItemDefinition,
				itemInputs = function()
					return {}
				end,
				getItemHeight = getItemHeight
			}
			
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), config (copy)
				ViewModelParentModule.createChild(Copy, function()
					-- upvalues: config (upval)
					return config
				end)(false)
			end
		end)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(6)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(7)
		ExpectFunction(CountOwnNodesModuleResult).toEqual(if PlatformFlagsAllOnProbe2 == true then config1 else config)
	end)
end)
DescribeFunction("CollectionCarousel mount", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), ItemListOfModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	ItFunction("renders the Container and View once: the scroller's ref callback does not re-render them", function()
		-- upvalues: renderCarousel (upval), ItemListOfModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local Count = 0
		renderCarousel({
			columnCount = 2,
			items = ItemListOfModule({ [1] = 1, [2] = 2 }),
			renderItemOverride = function(_, p3, Size)
				-- upvalues: Count (ref), TypedReactModule (upval), FoundationModule (upval)
				if p3 == 1 then
					Count += 1
				end
				return TypedReactModule.createElement(FoundationModule.View, { testId = "item", Size = Size }), "item"
			end
		})
		ExpectFunction(Count).toBe(1)
	end)
end)