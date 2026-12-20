local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateCollectionLayoutStoreModule = require(Parent.CollectionLayout.createCollectionLayoutStore)
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DriveScrollModule = require(Parent.Dev.PageRuntimeDev.driveScroll)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local PageScrollStoreModule = require(Parent.PageRuntime.PageScrollStore)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local list = {
	1, 2, 3, 4, 5, 6, 7
}
local ItemDefinition = {
	name = "Item",
	viewModel = function(p1)
		return { attached = p1.attached }
	end
}
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function createGrid(p1, p2)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), list (copy), ItemListOfModule (copy), CollectionGridModule (copy), ItemDefinition (copy)
	Callback({ viewport = Vector2.new(500, 800) })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(p2 or list)
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: ItemListOfModule (upval), Signal1 (copy)
		return ItemListOfModule(Signal1(p3))
	end)
	
	return ViewModelParentModule.createChild(CollectionGridModule.definition(), SignalsModule.createComputed(function(p3)
		-- upvalues: Computed (copy), ItemDefinition (upval), Signal (copy)
		return {
			columnCount = 2,
			items = Computed(p3),
			getItemHeight = function(): number
				return 2
			end,
			itemIdentity = function(p4): string
				return (tostring(p4))
			end,
			itemDefinition = ItemDefinition,
			itemInputs = function()
				return {}
			end,
			revealRows = Signal(p3),
			showMoreRowHeight = function(): number
				return 1
			end
		}
	end))(false), Signal2, Signal2_1
end

local function _(p1)
	local Kinds = {}
	
	for _, value in p1.listRows(false) do
		table.insert(Kinds, value.kind)
	end
	return Kinds
end

local function bandRows(p2)
	local List = {}
	
	for _, value in p2.listRows(false) do
		if value.kind == "band" then
			table.insert(List, value)
		end
	end
	return List
end

DescribeFunction("CollectionGrid List rows", function()
	-- upvalues: ItFunction (copy), createGrid (copy), bandRows (copy), ExpectFunction (copy), list (copy), Callback (copy), PageScrollStoreModule (copy), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), ItemListOfModule (copy), CollectionGridModule (copy), CreateCollectionLayoutStoreModule (copy), ItemDefinition (copy), DriveScrollModule (copy)
	ItFunction("attaches a band's items while it is mounted and keeps their ViewModels when it is recycled", function()
		-- upvalues: createGrid (upval), bandRows (upval), ExpectFunction (upval), list (upval)
		local Grid = createGrid(nil)
		local BandRowsResultEntry = bandRows(Grid)[1]
		local ItemViewModelsResultEntry = Grid.itemViewModels(false)[1]
		ExpectFunction(ItemViewModelsResultEntry).never.toBeNil()
		ExpectFunction(ItemViewModelsResultEntry.attached(false)).toBe(false)
		local OnMountBandResult: () -> () = Grid.onMountBand(BandRowsResultEntry.key)
		ExpectFunction(ItemViewModelsResultEntry.attached(false)).toBe(true)
		ExpectFunction(Grid.itemViewModels(false)[#list].attached(false)).toBe(false)
		OnMountBandResult()
		ExpectFunction(ItemViewModelsResultEntry.attached(false)).toBe(false)
		Grid.onMountBand(BandRowsResultEntry.key)
		ExpectFunction(Grid.itemViewModels(false)[1]).toBe(ItemViewModelsResultEntry)
		ExpectFunction(ItemViewModelsResultEntry.attached(false)).toBe(true)
	end)
	ItFunction("inserts revealed bands before show more, keeps the earlier keys and targets the previous item (the last before the reveal)", function()
		-- upvalues: createGrid (upval), bandRows (upval), ExpectFunction (upval)
		local Grid = createGrid({ initialRows = 1, rowsPerReveal = 1, resetKey = "a" })
		local BandRowsResult = bandRows(Grid)
		local Kinds = {}
		
		for _, value in Grid.listRows(false) do
			table.insert(Kinds, value.kind)
		end
		ExpectFunction(Kinds).toEqual({ "band", "showMore" })
		ExpectFunction(Grid.hasMoreRows(false)).toBe(true)
		ExpectFunction(Grid.itemViewModels(false)[3]).toBeNil()
		Grid.onRevealMore(true)
		ExpectFunction(Grid.itemViewModels(false)[3]).never.toBeNil()
		local BandRowsResult1 = bandRows(Grid)
		ExpectFunction(#BandRowsResult1).toBe(#BandRowsResult + 1)
		ExpectFunction(BandRowsResult1[1].key).toBe(BandRowsResult[1].key)
		local Kinds1 = {}
		
		for _, value1 in Grid.listRows(false) do
			table.insert(Kinds1, value1.kind)
		end
		ExpectFunction(Kinds1).toEqual({ "band", "band", "showMore" })
		ExpectFunction(Grid.focusTarget(false)).toBe((tostring((BandRowsResult1[#BandRowsResult1].firstIndex - 1) * 2)))
		Grid.onFocusTargetTaken()
		ExpectFunction(Grid.focusTarget(false)).toBeNil()
		while Grid.hasMoreRows(false) do
			Grid.onRevealMore(false)
		end
		ExpectFunction(Grid.shownRowCount(false)).toBe(Grid.totalRowCount(false))
		ExpectFunction(Grid.focusTarget(false)).toBeNil()
		local Kinds2 = {}
		
		for _, value2 in Grid.listRows(false) do
			table.insert(Kinds2, value2.kind)
		end
		for _, kind in Kinds2 do
			ExpectFunction(kind).toBe("band")
		end
	end)
	ItFunction("starts again from the initial rows on a new reveal config, and clamps to dropped items", function()
		-- upvalues: createGrid (upval), ExpectFunction (upval)
		local Grid, Grid2, Grid3 = createGrid({ initialRows = 1, rowsPerReveal = 2, resetKey = "a" })
		Grid.onRevealMore(false)
		ExpectFunction(Grid.shownRowCount(false)).toBe(3)
		Grid2({ initialRows = 1, rowsPerReveal = 2, resetKey = "b" })
		ExpectFunction(Grid.shownRowCount(false)).toBe(1)
		Grid.onRevealMore(false)
		Grid3({ 1, 2 })
		ExpectFunction(Grid.totalRowCount(false)).toBe(1)
		ExpectFunction(Grid.shownRowCount(false)).toBe(1)
		ExpectFunction(Grid.hasMoreRows(false)).toBe(false)
	end)
	ItFunction("fires the end threshold from the page scroll at the last real row, once per items table", function()
		-- upvalues: Callback (upval), PageScrollStoreModule (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), ItemListOfModule (upval), CollectionGridModule (upval), CreateCollectionLayoutStoreModule (upval), ItemDefinition (upval), DriveScrollModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 100) })
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ page = { scrollStore = PageScrollStoreModuleResult } })
		table.insert(List, ViewModelParentModule2)
		local Tbl = {}
		
		for i = 1, 40 do
			Tbl[i] = i
		end
		local Signal, Signal2 = SignalsModule.createSignal(Tbl)
		local Computed = SignalsModule.createComputed(function(p3)
			-- upvalues: ItemListOfModule (upval), Signal (copy)
			return ItemListOfModule(Signal(p3))
		end)
		local Count = 0
		local GeometryResult = ViewModelParentModule.createChild(CollectionGridModule.definition(), SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy), CreateCollectionLayoutStoreModule (upval), ItemDefinition (upval), Count (ref)
			return {
				columnCount = 2,
				realItemCount = 10,
				items = Computed(p3),
				layoutStore = CreateCollectionLayoutStoreModule(function(): number
					return 300
				end, nil),
				getItemHeight = function(): number
					return 50
				end,
				itemIdentity = function(p4): string
					return (tostring(p4))
				end,
				itemDefinition = ItemDefinition,
				itemInputs = function()
					return {}
				end,
				onReachedThresholdFromEnd = function()
					-- upvalues: Count (upval)
					Count += 1
				end
			}
		end))(false).geometry(false)
		local NewItemHeight = GeometryResult.itemHeight + GeometryResult.rowGap
		local ScaledNewItemHeight = 5 * NewItemHeight
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(20 * NewItemHeight)
		ExpectFunction(Count).toBe(0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, ScaledNewItemHeight - 150)
		ExpectFunction(Count).toBe(0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, ScaledNewItemHeight - 100)
		ExpectFunction(Count).toBe(1)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, ScaledNewItemHeight - 110)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, ScaledNewItemHeight - 90)
		ExpectFunction(Count).toBe(1)
		Signal2(table.clone(Tbl))
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("waits for the content end to move before a longer items table fires the end threshold again", function()
		-- upvalues: Callback (upval), PageScrollStoreModule (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), ItemListOfModule (upval), CollectionGridModule (upval), CreateCollectionLayoutStoreModule (upval), ItemDefinition (upval), DriveScrollModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 100) })
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ page = { scrollStore = PageScrollStoreModuleResult } })
		table.insert(List, ViewModelParentModule2)
		
		local function numbers(p3)
			local t = {}
			
			for i = 1, p3 do
				t[i] = i
			end
			return t
		end
		
		local Signal, Signal2 = SignalsModule.createSignal((numbers(40)))
		local Computed = SignalsModule.createComputed(function(p4)
			-- upvalues: ItemListOfModule (upval), Signal (copy)
			return ItemListOfModule(Signal(p4))
		end)
		local Count = 0
		local GeometryResult = ViewModelParentModule.createChild(CollectionGridModule.definition(), SignalsModule.createComputed(function(p4)
			-- upvalues: Computed (copy), CreateCollectionLayoutStoreModule (upval), ItemDefinition (upval), Count (ref)
			return {
				columnCount = 2,
				items = Computed(p4),
				layoutStore = CreateCollectionLayoutStoreModule(function(): number
					return 300
				end, nil),
				getItemHeight = function(): number
					return 50
				end,
				itemIdentity = function(p5): string
					return (tostring(p5))
				end,
				itemDefinition = ItemDefinition,
				itemInputs = function()
					return {}
				end,
				onReachedThresholdFromEnd = function()
					-- upvalues: Count (upval)
					Count += 1
				end
			}
		end))(false).geometry(false)
		local NewItemHeight = GeometryResult.itemHeight + GeometryResult.rowGap
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(20 * NewItemHeight)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 20 * NewItemHeight - 100)
		ExpectFunction(Count).toBe(1)
		Signal2((numbers(80)))
		ExpectFunction(Count).toBe(1)
		PageScrollStoreModuleResult.setContentHeight(40 * NewItemHeight)
		ExpectFunction(Count).toBe(1)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 40 * NewItemHeight - 100)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("waits for the canvas to grow before a longer items table with placeholders fires the end threshold again", function()
		-- upvalues: Callback (upval), PageScrollStoreModule (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), ItemListOfModule (upval), CollectionGridModule (upval), CreateCollectionLayoutStoreModule (upval), ItemDefinition (upval), DriveScrollModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 100) })
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ page = { scrollStore = PageScrollStoreModuleResult } })
		table.insert(List, ViewModelParentModule2)
		
		local function numbers(p3)
			local t = {}
			
			for i = 1, p3 do
				t[i] = i
			end
			return t
		end
		
		local Signal, Signal2 = SignalsModule.createSignal((numbers(40)))
		local Computed = SignalsModule.createComputed(function(p4)
			-- upvalues: ItemListOfModule (upval), Signal (copy)
			return ItemListOfModule(Signal(p4))
		end)
		local Signal1, Signal2_1 = SignalsModule.createSignal(10)
		local Count = 0
		local GeometryResult = ViewModelParentModule.createChild(CollectionGridModule.definition(), SignalsModule.createComputed(function(p4)
			-- upvalues: Computed (copy), CreateCollectionLayoutStoreModule (upval), ItemDefinition (upval), Signal1 (copy), Count (ref)
			return {
				columnCount = 2,
				items = Computed(p4),
				layoutStore = CreateCollectionLayoutStoreModule(function(): number
					return 300
				end, nil),
				getItemHeight = function(): number
					return 50
				end,
				itemIdentity = function(p5): string
					return (tostring(p5))
				end,
				itemDefinition = ItemDefinition,
				itemInputs = function()
					return {}
				end,
				realItemCount = Signal1(p4),
				onReachedThresholdFromEnd = function()
					-- upvalues: Count (upval)
					Count += 1
				end
			}
		end))(false).geometry(false)
		local NewItemHeight = GeometryResult.itemHeight + GeometryResult.rowGap
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(20 * NewItemHeight)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 5 * NewItemHeight - 100)
		ExpectFunction(Count).toBe(1)
		Signal2_1(40)
		Signal2((numbers(80)))
		ExpectFunction(Count).toBe(1)
		PageScrollStoreModuleResult.setContentHeight(40 * NewItemHeight)
		ExpectFunction(Count).toBe(1)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 20 * NewItemHeight - 100)
		ExpectFunction(Count).toBe(2)
	end)
end)
DescribeFunction("CollectionGrid item height", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), CollectionGridModule (copy), ItemListOfModule (copy), list (copy), ItemDefinition (copy), bandRows (copy), ExpectFunction (copy)
	ItFunction("SHOULD follow a new getItemHeight closure", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), CollectionGridModule (upval), ItemListOfModule (upval), list (upval), ItemDefinition (upval), bandRows (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local Signal, Signal2 = SignalsModule.createSignal({
			measure = function(_): number
				return 2
			end
		})
		local v1 = ViewModelParentModule.createChild(CollectionGridModule.definition(), SignalsModule.createComputed(function(p3)
			-- upvalues: ItemListOfModule (upval), list (upval), Signal (copy), ItemDefinition (upval)
			return {
				columnCount = 2,
				items = ItemListOfModule(list),
				getItemHeight = Signal(p3).measure,
				itemIdentity = function(p4): string
					return (tostring(p4))
				end,
				itemDefinition = ItemDefinition,
				itemInputs = function()
					return {}
				end
			}
		end))(false)
		local EstimatedHeight: number = bandRows(v1)[1].estimatedHeight
		Signal2({
			measure = function(_): number
				return 50
			end
		})
		ExpectFunction(bandRows(v1)[1].estimatedHeight).toBe(EstimatedHeight + 48)
	end)
end)