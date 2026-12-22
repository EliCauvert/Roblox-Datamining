local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local GridBandViewModule = require(Parent.CollectionViews.Components.CollectionGrid.View.React.GridBandView)
local RowOfCollectionItemsModule = require(Parent.CollectionViews.Components.CollectionCarousel.View.React.RowOfCollectionItems)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function createGrid(p1, RevealRows)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), List (copy), CollectionGridModule (copy), SignalsModule (copy), ItemListOfModule (copy)
	Callback({ viewport = Vector2.new(500, 800) })
	local t = {}
	
	for i = 1, p1 do
		t[i] = i
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	return ViewModelParentModule.createChild(CollectionGridModule.definition(), SignalsModule.createComputed(function()
		-- upvalues: ItemListOfModule (upval), t (copy), RevealRows (copy)
		return {
			columnCount = 2,
			items = ItemListOfModule(t),
			getItemHeight = function(): number
				return 2
			end,
			itemIdentity = function(p2): string
				return (tostring(p2))
			end,
			itemDefinition = {
				name = "Item",
				viewModel = function(_)
					return {}
				end
			},
			itemInputs = function()
				return {}
			end,
			revealRows = RevealRows
		}
	end))(false)
end

local function newCounter()
	-- upvalues: TypedReactModule (copy)
	local t = {}
	local MemoResult = TypedReactModule.memo(function(p2)
		-- upvalues: t (copy), TypedReactModule (upval)
		t[p2.index] = (t[p2.index] or 0) + 1
		
		return TypedReactModule.createElement("Frame", { Size = p2.size })
	end)
	
	return t, function(_, Index, _)
		-- upvalues: TypedReactModule (upval), MemoResult (copy)
		return TypedReactModule.createElement(MemoResult, { index = Index, size = UDim2.fromScale(1, 1) }), "item"
	end
end

local function _(ViewModel, RenderItem)
	-- upvalues: TypedReactModule (copy), GridBandViewModule (copy)
	return TypedReactModule.memo(function(p2)
		-- upvalues: TypedReactModule (upval), GridBandViewModule (upval), ViewModel (copy), RenderItem (copy)
		return if p2.row.kind == "band" then TypedReactModule.createElement(GridBandViewModule, {
			band = ViewModel.bands(false)[p2.row.key],
			renderItem = RenderItem
		}) else nil
	end)
end

local function withProviders(Element)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Root = Element })
end

local function unchanged(p2, p3, List)
	-- upvalues: ExpectFunction (copy)
	for _, value in List do
		ExpectFunction(p3[value]).toBe(p2[value])
	end
end

DescribeFunction("CollectionGrid render cache", function()
	-- upvalues: ItFunction (copy), createGrid (copy), newCounter (copy), TypedReactModule (copy), GridBandViewModule (copy), RenderFunction (copy), withProviders (copy), CollectionGridModule (copy), ExpectFunction (copy), ActFunction (copy), unchanged (copy)
	ItFunction("Scroll mode: moving CanvasPosition re-renders no tile", function()
		-- upvalues: createGrid (upval), newCounter (upval), TypedReactModule (upval), GridBandViewModule (upval), RenderFunction (upval), withProviders (upval), CollectionGridModule (upval), ExpectFunction (upval), ActFunction (upval)
		local Grid = createGrid(12)
		local Counter, Counter2 = newCounter()
		local MemoResult = TypedReactModule.memo(function(p4)
			-- upvalues: TypedReactModule (upval), GridBandViewModule (upval), Grid (copy), Counter2 (copy)
			return if p4.row.kind == "band" then TypedReactModule.createElement(GridBandViewModule, {
				band = Grid.bands(false)[p4.row.key],
				renderItem = Counter2
			}) else nil
		end)
		local Ref = { current = nil }
		RenderFunction(withProviders(TypedReactModule.createElement("ScrollingFrame", { ref = Ref, CanvasSize = UDim2.fromOffset(0, 2000) }, {
			Grid = TypedReactModule.createElement(CollectionGridModule.react(), {
				viewModel = Grid,
				renderRow = function(Row)
					-- upvalues: TypedReactModule (upval), MemoResult (copy)
					return TypedReactModule.createElement(MemoResult, { row = Row })
				end
			})
		})))
		local Copy = table.clone(Counter)
		ExpectFunction(next(Copy) ~= nil).toBe(true)
		ActFunction(function()
			-- upvalues: Ref (copy)
			Ref.current.CanvasPosition = Vector2.new(0, 400)
		end)
		
		for i, value in Copy do
			ExpectFunction(Counter[i]).toBe(value)
		end
	end)
	ItFunction("Scroll mode: revealing a row leaves the existing tiles alone", function()
		-- upvalues: createGrid (upval), newCounter (upval), TypedReactModule (upval), GridBandViewModule (upval), RenderFunction (upval), withProviders (upval), CollectionGridModule (upval), ExpectFunction (upval), ActFunction (upval)
		local Grid = createGrid(8, { initialRows = 1, rowsPerReveal = 1, resetKey = "a" })
		local Counter, Counter2 = newCounter()
		local MemoResult = TypedReactModule.memo(function(p4)
			-- upvalues: TypedReactModule (upval), GridBandViewModule (upval), Grid (copy), Counter2 (copy)
			return if p4.row.kind == "band" then TypedReactModule.createElement(GridBandViewModule, {
				band = Grid.bands(false)[p4.row.key],
				renderItem = Counter2
			}) else nil
		end)
		RenderFunction(withProviders(TypedReactModule.createElement(CollectionGridModule.react(), {
			viewModel = Grid,
			renderRow = function(Row)
				-- upvalues: TypedReactModule (upval), MemoResult (copy)
				return TypedReactModule.createElement(MemoResult, { row = Row })
			end
		})))
		local Copy = table.clone(Counter)
		ExpectFunction(next(Copy) ~= nil).toBe(true)
		ActFunction(function()
			-- upvalues: Grid (copy)
			Grid.onRevealMore(false)
		end)
		ExpectFunction(Counter[3]).never.toBeNil()
		
		for i, value in Copy do
			ExpectFunction(Counter[i]).toBe(value)
		end
	end)
	ItFunction("List mode: moving the page scroller one band leaves the bands that stay mounted alone", function()
		-- upvalues: createGrid (upval), newCounter (upval), TypedReactModule (upval), GridBandViewModule (upval), withProviders (upval), RenderFunction (upval), ExpectFunction (upval), unchanged (upval)
		local Grid = createGrid(12)
		local Counter, Counter2 = newCounter()
		local MemoResult = TypedReactModule.memo(function(p4)
			-- upvalues: TypedReactModule (upval), GridBandViewModule (upval), Grid (copy), Counter2 (copy)
			return if p4.row.kind == "band" then TypedReactModule.createElement(GridBandViewModule, {
				band = Grid.bands(false)[p4.row.key],
				renderItem = Counter2
			}) else nil
		end)
		
		local function window(p4, p5)
			-- upvalues: Grid (copy), TypedReactModule (upval), MemoResult (copy), withProviders (upval)
			local Elements = {}
			local Count = 0
			
			for _, Row in Grid.listRows(false) do
				if Row.kind == "band" then
					Count += 1
					
					if p4 <= Count and Count <= p5 then
						Elements[Row.key] = TypedReactModule.createElement(MemoResult, { row = Row })
					end
				end
			end
			return withProviders(TypedReactModule.createElement("Frame", nil, Elements))
		end
		
		local Copy = table.clone(Counter)
		RenderFunction(window(1, 3)).rerender(window(2, 4))
		ExpectFunction(Counter[7]).never.toBeNil()
		unchanged(Copy, Counter, { 3, 4, 5, 6 })
	end)
end)
DescribeFunction("Band and row re-render budget (lua-apps ceilings: 1 item when one changes, 0 when none does)", function()
	-- upvalues: TypedReactModule (copy), ItFunction (copy), Callback (copy), SignalsModule (copy), withProviders (copy), GridBandViewModule (copy), RenderFunction (copy), ActFunction (copy), ExpectFunction (copy), ItemListOfModule (copy), RowOfCollectionItemsModule (copy)
	local function newItemCounter()
		-- upvalues: TypedReactModule (upval)
		local t = {}
		local MemoResult = TypedReactModule.memo(function(p4)
			-- upvalues: t (copy), TypedReactModule (upval)
			t[p4.index] = (t[p4.index] or 0) + 1
			
			return TypedReactModule.createElement("Frame", {
				LayoutOrder = p4.slot,
				ZIndex = -p4.slot,
				ref = p4.focusRef,
				Size = p4.itemSize
			})
		end)
		
		return t, function(ViewModel, Index, Slot, FocusRef, ItemSize)
			-- upvalues: TypedReactModule (upval), MemoResult (copy)
			return TypedReactModule.createElement(MemoResult, {
				index = Index,
				viewModel = ViewModel,
				slot = Slot,
				focusRef = FocusRef,
				itemSize = ItemSize
			}), "item"
		end
	end
	
	local function rendered(p4, p5)
		local List = {}
		
		for i = 1, 9 do
			if (p5[i] or 0) ~= (p4[i] or 0) then
				table.insert(List, i)
			end
		end
		return List
	end
	
	local Tbl = {}
	
	for i = 1, 9 do
		Tbl[i] = { id = i }
	end
	local function _(List)
		-- upvalues: Tbl (copy)
		local Copy = table.clone(Tbl)
		
		if List then
			for i, value in List do
				Copy[i] = value
			end
		end
		return Copy
	end
	
	ItFunction("grid band: one changed cell renders 1 item; a focus move renders only the cells gaining or losing focus", function()
		-- upvalues: Callback (upval), newItemCounter (copy), Tbl (copy), SignalsModule (upval), withProviders (upval), TypedReactModule (upval), GridBandViewModule (upval), RenderFunction (upval), ActFunction (upval), rendered (copy), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local ItemCounter, ItemCounter2 = newItemCounter()
		
		local function onFocusCellMounted() end
		
		local function _(p6)
			return function()
				-- upvalues: p6 (copy)
				return p6
			end
		end
		
		local _UDim2 = UDim2.fromOffset(10, 10)
		
		local function CellPadding()
			-- upvalues: _UDim2 (copy)
			return _UDim2
		end
		
		local _UDim2_1 = UDim2.fromScale(0.25, 0)
		
		local function CellSize()
			-- upvalues: _UDim2_1 (copy)
			return _UDim2_1
		end
		
		local _UDim2_2 = UDim2.fromScale(1, 0)
		
		local function BandSize()
			-- upvalues: _UDim2_2 (copy)
			return _UDim2_2
		end
		
		local function cellsOf(Entry)
			return {
				[1] = Entry[1],
				[2] = Entry[2],
				[3] = Entry[3],
				[4] = Entry[4],
				[5] = Entry[5],
				[6] = Entry[6],
				[7] = Entry[7],
				[8] = Entry[8]
			}
		end
		
		local Signal, Signal2 = SignalsModule.createSignal((cellsOf((table.clone(Tbl)))))
		
		local function onFrameChanged() end
		
		local function bandProps(FocusSlot)
			-- upvalues: Signal (copy), CellPadding (copy), CellSize (copy), BandSize (copy), onFrameChanged (copy), onFocusCellMounted (copy), ItemCounter2 (copy)
			return {
				band = {
					key = "grid:band1",
					firstIndex = 1,
					lastIndex = 2,
					columns = 4,
					cells = Signal,
					cellPadding = CellPadding,
					cellSize = CellSize,
					bandSize = BandSize,
					onFrameChanged = onFrameChanged,
					focusSlot = FocusSlot,
					onFocusCellMounted = onFocusCellMounted
				},
				renderItem = ItemCounter2
			}
		end
		
		local function tree(p6)
			-- upvalues: withProviders (upval), TypedReactModule (upval), GridBandViewModule (upval)
			return withProviders(TypedReactModule.createElement(GridBandViewModule, p6))
		end
		
		local RenderResult = RenderFunction(tree((bandProps(nil))))
		
		local function step(p6, FocusSlot)
			-- upvalues: ItemCounter (copy), ActFunction (upval), Signal2 (copy), cellsOf (copy), RenderResult (copy), tree (copy), bandProps (copy), rendered (upval)
			local Copy = table.clone(ItemCounter)
			ActFunction(function()
				-- upvalues: Signal2 (upval), cellsOf (upval), p6 (copy)
				Signal2((cellsOf(p6)))
			end)
			RenderResult.rerender(tree((bandProps(FocusSlot))))
			
			return (rendered(Copy, ItemCounter))
		end
		
		local config = { [3] = { id = 99 } }
		local Copy = table.clone(Tbl)
		
		if config then
			for i, value in config do
				Copy[i] = value
			end
		end
		ExpectFunction((step(Copy, nil))).toEqual({ 3 })
		ExpectFunction((step(Copy, nil))).toEqual({})
		ExpectFunction((step(Copy, 1))).toEqual({ 1 })
		ExpectFunction((step(Copy, 1))).toEqual({})
		ExpectFunction((step(Copy, 2))).toEqual({ 1, 2 })
	end)
	ItFunction("carousel row: one changed item renders 1; none changed renders 0; a window end +1 renders only the new item", function()
		-- upvalues: newItemCounter (copy), TypedReactModule (upval), ItemListOfModule (upval), SignalsModule (upval), withProviders (upval), RowOfCollectionItemsModule (upval), RenderFunction (upval), Tbl (copy), rendered (copy), ExpectFunction (upval)
		local ItemCounter, ItemCounter2 = newItemCounter()
		
		local function renderItem(p6, p7, p8)
			-- upvalues: ItemCounter2 (copy)
			return ItemCounter2(p6, p7, p7, nil, p8)
		end
		
		local Binding = TypedReactModule.createBinding(Vector2.new(100, 50))
		local Binding1 = TypedReactModule.createBinding(8)
		local Identities = {}
		
		for i = 1, 9 do
			Identities[i] = `id{i}`
		end
		local function rowProps(ItemViewModels, EndingIndex)
			-- upvalues: ItemListOfModule (upval), Binding1 (copy), Binding (copy), SignalsModule (upval), Identities (copy), renderItem (copy)
			local config = {
				startingIndex = 1,
				renderCount = 9,
				itemViewModels = ItemViewModels,
				itemRecords = ItemListOfModule({}),
				endingIndex = EndingIndex
			}
			
			return {
				uniformItemHeight = false,
				gutter = Binding1,
				itemSize = Binding,
				mountedItems = SignalsModule.createComputed(function()
					-- upvalues: config (copy)
					return config
				end),
				identities = Identities,
				renderItem = renderItem
			}
		end
		
		local function tree(p6)
			-- upvalues: withProviders (upval), TypedReactModule (upval), RowOfCollectionItemsModule (upval)
			return withProviders(TypedReactModule.createElement(RowOfCollectionItemsModule, p6))
		end
		
		local RenderResult = RenderFunction(tree((rowProps(table.clone(Tbl), 8))))
		
		local function _(p6)
			-- upvalues: ItemCounter (copy), RenderResult (copy), tree (copy), rendered (upval)
			local Copy = table.clone(ItemCounter)
			RenderResult.rerender(tree(p6))
			
			return (rendered(Copy, ItemCounter))
		end
		
		local config = { [3] = { id = 99 } }
		local Copy = table.clone(Tbl)
		
		if config then
			for i1, value in config do
				Copy[i1] = value
			end
		end
		local Copy1 = table.clone(ItemCounter)
		RenderResult.rerender(tree((rowProps(Copy, 8))))
		ExpectFunction((rendered(Copy1, ItemCounter))).toEqual({ 3 })
		local Copy2 = table.clone(ItemCounter)
		RenderResult.rerender(tree((rowProps(table.clone(Copy), 8))))
		ExpectFunction((rendered(Copy2, ItemCounter))).toEqual({})
		local Copy3 = table.clone(ItemCounter)
		RenderResult.rerender(tree((rowProps(table.clone(Copy), 9))))
		ExpectFunction((rendered(Copy3, ItemCounter))).toEqual({ 9 })
	end)
end)
DescribeFunction("Band mount budget (a band is a record: no band ViewModel)", function()
	-- upvalues: ItFunction (copy), createGrid (copy), newCounter (copy), TypedReactModule (copy), GridBandViewModule (copy), CountNodesModule (copy), RenderFunction (copy), withProviders (copy), CollectionGridModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("each additional band adds one computed and no ViewModel", function()
		-- upvalues: createGrid (upval), newCounter (upval), TypedReactModule (upval), GridBandViewModule (upval), CountNodesModule (upval), RenderFunction (upval), withProviders (upval), CollectionGridModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function mountCounts(p6: number)
			-- upvalues: createGrid (upval), newCounter (upval), TypedReactModule (upval), GridBandViewModule (upval), CountNodesModule (upval), RenderFunction (upval), withProviders (upval), CollectionGridModule (upval), ReactTestingLibraryModule (upval)
			local Grid = createGrid(p6 * 2)
			local _, Counter2 = newCounter()
			local MemoResult = TypedReactModule.memo(function(p7)
				-- upvalues: TypedReactModule (upval), GridBandViewModule (upval), Grid (copy), Counter2 (copy)
				return if p7.row.kind == "band" then TypedReactModule.createElement(GridBandViewModule, {
					band = Grid.bands(false)[p7.row.key],
					renderItem = Counter2
				}) else nil
			end)
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: RenderFunction (upval), withProviders (upval), TypedReactModule (upval), CollectionGridModule (upval), Grid (copy), MemoResult (copy)
				RenderFunction(withProviders(TypedReactModule.createElement(CollectionGridModule.react(), {
					viewModel = Grid,
					renderRow = function(Row)
						-- upvalues: TypedReactModule (upval), MemoResult (upval)
						return TypedReactModule.createElement(MemoResult, { row = Row })
					end
				})))
			end)
			ReactTestingLibraryModule.cleanup()
			
			return CountNodesModuleResult
		end
		
		mountCounts(1)
		local MountCountsResult = mountCounts(1)
		local MountCountsResult1 = mountCounts(30)
		ExpectFunction(MountCountsResult1.computeds - MountCountsResult.computeds).toBeLessThanOrEqual(29)
		ExpectFunction(MountCountsResult1.effects).toBe(MountCountsResult.effects)
	end)
end)
DescribeFunction("Grid mount render count", function()
	-- upvalues: ItFunction (copy), createGrid (copy), newCounter (copy), TypedReactModule (copy), GridBandViewModule (copy), RenderFunction (copy), withProviders (copy), CollectionGridModule (copy), ExpectFunction (copy)
	ItFunction("a grid mounts with one render of its View", function()
		-- upvalues: createGrid (upval), newCounter (upval), TypedReactModule (upval), GridBandViewModule (upval), RenderFunction (upval), withProviders (upval), CollectionGridModule (upval), ExpectFunction (upval)
		local Grid = createGrid(12)
		local Counter, Counter2 = newCounter()
		local MemoResult = TypedReactModule.memo(function(p6)
			-- upvalues: TypedReactModule (upval), GridBandViewModule (upval), Grid (copy), Counter2 (copy)
			return if p6.row.kind == "band" then TypedReactModule.createElement(GridBandViewModule, {
				band = Grid.bands(false)[p6.row.key],
				renderItem = Counter2
			}) else nil
		end)
		local Count = 0
		RenderFunction(withProviders(TypedReactModule.createElement(CollectionGridModule.react(), {
			viewModel = Grid,
			renderRow = function(Row)
				-- upvalues: Count (ref), TypedReactModule (upval), MemoResult (copy)
				if Row.kind == "band" and Row.key == "grid:band1" then
					Count += 1
				end
				return TypedReactModule.createElement(MemoResult, { row = Row })
			end
		})))
		ExpectFunction(next(Counter) ~= nil).toBe(true)
		ExpectFunction(Count).toBe(1)
	end)
end)