local Parent = script:FindFirstAncestor("SduiCollections").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Tbl = {}
local Tbl1 = {}
local SduiCollectionItemFrameView = Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView
JestGlobalsModule.jest.mock(SduiCollectionItemFrameView, function()
	-- upvalues: JestGlobalsModule (copy), SduiCollectionItemFrameView (copy), Parent (copy), Tbl (copy), Tbl1 (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(SduiCollectionItemFrameView)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return TypedReactModule.memo(function(p1)
		-- upvalues: Tbl (upval), Tbl1 (upval), TypedReactModule (copy), RequireActualResult (copy)
		local Index = p1.record.index
		Tbl[Index] = (Tbl[Index] or 0) + 1
		
		if Tbl1[Index] == nil then
			Tbl1[Index] = p1.node ~= nil
		end
		return TypedReactModule.createElement(RequireActualResult, p1)
	end)
end)
JestGlobalsModule.jest.mock(Parent.PageRuntime.attachComponentImpressions, function()
	return function()
		return {
			stamp = function()
				return nil
			end,
			request = function() end
		}
	end
end)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local SignalsReactModule = require(Parent.SignalsReact)
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateSduiGridBandsModule = require(Parent.SduiCollections.Components.SduiCollectionGrid.ViewModel.createSduiGridBands)
local CreateItemRecordsModule = require(Parent.SduiCollections.createItemRecords)
local GridBandRowModule = require(Parent.SduiCollections.View.React.ListRows.GridBandRow)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local list = {
	1, 2, 3, 4, 5, 6, 7, 8
}
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function createGrid(RevealRows, p1)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), List (copy), list (copy), CreateItemRecordsModule (copy), CollectionGridModule (copy), SignalsModule (copy), CreateSduiGridBandsModule (copy)
	Callback({ viewport = Vector2.new(500, 800) })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local ItemRecordsModule = CreateItemRecordsModule({
		items = function(p2)
			-- upvalues: p1 (copy), list (upval)
			return if p1 then p1.items(p2) else list
		end,
		nodeByIdentity = function()
			return {}
		end,
		zIndexOf = function(p2: number): number
			return 100 - p2 * 3
		end
	})
	local v1 = ViewModelParentModule.createChild(CollectionGridModule.definition(), (SignalsModule.createComputed(function(p2)
		-- upvalues: ItemRecordsModule (copy), p1 (copy), RevealRows (copy)
		return {
			items = ItemRecordsModule.itemRecords(p2),
			columnCount = if p1 then p1.columns(p2) else 2,
			getItemHeight = function(): number
				return 2
			end,
			itemIdentity = function(p3): string
				return (tostring(p3))
			end,
			revealRows = RevealRows
		}
	end)))(false)
	local SduiGridBandsModule = CreateSduiGridBandsModule({
		grid = function()
			-- upvalues: v1 (copy)
			return v1
		end,
		nodeOf = ItemRecordsModule.nodeOf,
		spanOf = function()
			return function()
				return nil
			end
		end,
		cellGeometry = function()
			return { gutter = 8, verticalGap = 8 }
		end,
		stamp = function()
			return nil
		end
	})
	
	return v1, function(p2)
		-- upvalues: SduiGridBandsModule (copy)
		return SduiGridBandsModule.recordOf(p2, false)
	end
end

local function isBound(ViewModel, Key)
	return ViewModel.isBandBound(false)(Key, false)
end

local function bandRows(ViewModel)
	local List = {}
	
	for _, value in ViewModel.listRows(false) do
		if value.kind == "band" then
			table.insert(List, value)
		end
	end
	return List
end

local function withProviders(Element)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Root = Element })
end

DescribeFunction("GridBandRow", function()
	-- upvalues: ItFunction (copy), createGrid (copy), bandRows (copy), ExpectFunction (copy), withProviders (copy), TypedReactModule (copy), GridBandRowModule (copy), RenderFunction (copy), isBound (copy), GetFocusManagerFunction (copy), List (copy), ActFunction (copy)
	ItFunction("fills every cell with its item record before it mounts and keeps its Instances when recycled to another band", function()
		-- upvalues: createGrid (upval), bandRows (upval), ExpectFunction (upval), withProviders (upval), TypedReactModule (upval), GridBandRowModule (upval), RenderFunction (upval), isBound (upval)
		local Grid, Grid2 = createGrid(nil)
		local BandRowsResult = bandRows(Grid)
		local GridResult = Grid2(BandRowsResult[1])
		local GridResult1 = Grid2(BandRowsResult[2])
		
		for i1, value in { GridResult, GridResult1 } do
			local BandRowsResultEntry = BandRowsResult[i1]
			local CellsResult = value.cells(false)
			
			for i = 1, value.columns * (BandRowsResultEntry.lastIndex - BandRowsResultEntry.firstIndex + 1) do
				ExpectFunction(CellsResult[i]).never.toBeNil()
			end
		end
		ExpectFunction(GridResult.cells(false)[1].record).never.toBe(GridResult1.cells(false)[#GridResult1.cells(false)].record)
		
		local function tree(Band)
			-- upvalues: withProviders (upval), TypedReactModule (upval), GridBandRowModule (upval)
			return withProviders(TypedReactModule.createElement(GridBandRowModule, { band = Band }))
		end
		
		local RenderResult = RenderFunction(tree(GridResult))
		local Container = RenderResult.container
		
		local function find(ChildName)
			-- upvalues: Container (copy)
			return Container:FindFirstChild(ChildName, true)
		end
		
		local Children = {}
		
		for i2 = 1, 2 do
			Children[i2] = Container:FindFirstChild(`slot{i2}`, true)
			ExpectFunction(Children[i2]).never.toBeNil()
		end
		ExpectFunction(isBound(Grid, BandRowsResult[1].key)).toBe(true)
		ExpectFunction(isBound(Grid, BandRowsResult[2].key)).toBe(false)
		local Count = 0
		
		local function count(Descendant)
			-- upvalues: Count (ref)
			if string.match(Descendant.Name, "^slot") then
				Count += 1
			end
		end
		
		local DescendantAddedConnection = Container.DescendantAdded:Connect(count)
		local DescendantRemovingConnection = Container.DescendantRemoving:Connect(count)
		RenderResult.rerender(tree(GridResult1))
		DescendantAddedConnection:Disconnect()
		DescendantRemovingConnection:Disconnect()
		ExpectFunction(Count).toBe(0)
		
		for i3 = 1, 2 do
			ExpectFunction(find(`slot{i3}`)).toBe(Children[i3])
		end
		ExpectFunction(isBound(Grid, BandRowsResult[2].key)).toBe(true)
		ExpectFunction(isBound(Grid, BandRowsResult[1].key)).toBe(false)
	end)
	ItFunction("requests focus on the previous tile when its band mounts, then takes the target when the request ends", function()
		-- upvalues: createGrid (upval), GetFocusManagerFunction (upval), List (upval), bandRows (upval), TypedReactModule (upval), GridBandRowModule (upval), withProviders (upval), RenderFunction (upval), ExpectFunction (upval), ActFunction (upval)
		local Grid, Grid2 = createGrid({ initialRows = 1, rowsPerReveal = 1, resetKey = "a" })
		local List1 = {}
		local FocusManager = GetFocusManagerFunction()
		local RequestFocus = FocusManager.requestFocus
		
		function FocusManager.requestFocus(p1, Callback: (any) -> ())
			-- upvalues: List1 (copy)
			table.insert(List1, p1)
			Callback(true)
			
			return function() end
		end
		
		table.insert(List, function()
			-- upvalues: FocusManager (copy), RequestFocus (copy)
			FocusManager.requestFocus = RequestFocus
		end)
		local t = {}
		
		local function tree()
			-- upvalues: bandRows (upval), Grid (copy), t (copy), Grid2 (copy), TypedReactModule (upval), GridBandRowModule (upval), withProviders (upval)
			local Elements = {}
			
			for _, value in bandRows(Grid) do
				t[value.key] = Grid2(value)
				Elements[value.key] = TypedReactModule.createElement(GridBandRowModule, { band = t[value.key] })
			end
			return withProviders(TypedReactModule.createElement("Frame", nil, Elements))
		end
		
		local RenderResult = RenderFunction(tree())
		ExpectFunction(#List1).toBe(0)
		ActFunction(function()
			-- upvalues: Grid (copy)
			Grid.onRevealMore(true)
		end)
		RenderResult.rerender(tree())
		local BandRowsResultEntry = bandRows(Grid)[1]
		local Key = RenderResult.container:FindFirstChild(BandRowsResultEntry.key, true)
		ExpectFunction(Key).never.toBeNil()
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(List1[1].Parent).toBe(Key)
		ExpectFunction(List1[1].Name).toBe(`slot{t[BandRowsResultEntry.key].columns * (BandRowsResultEntry.lastIndex - BandRowsResultEntry.firstIndex + 1)}`)
		ExpectFunction(Grid.focusTarget(false)).toBeNil()
	end)
end)
DescribeFunction("CollectionGrid container (Scroll mode and nested grids)", function()
	-- upvalues: withProviders (copy), TypedReactModule (copy), CollectionGridModule (copy), GridBandRowModule (copy), ItFunction (copy), createGrid (copy), RenderFunction (copy), bandRows (copy), ExpectFunction (copy), list (copy), isBound (copy), SignalsModule (copy), List (copy), GetFocusManagerFunction (copy), ActFunction (copy), FindLayoutShiftModule (copy), Callback (copy)
	local function tiles(Container, List, p1)
		local List1 = {}
		
		for _, value in List do
			local Key = Container:FindFirstChild(value.key, true)
			
			for i = 1, p1 do
				local Child = Key:FindFirstChild(`slot{i}`, true)
				
				if Child then
					table.insert(List1, Child)
				end
			end
		end
		return List1
	end
	
	local function containerTree(ViewModel, Callback, p2)
		-- upvalues: withProviders (upval), TypedReactModule (upval), CollectionGridModule (upval), GridBandRowModule (upval)
		return withProviders(TypedReactModule.createElement(CollectionGridModule.react(), {
			viewModel = ViewModel,
			renderRow = function(p3)
				-- upvalues: p2 (copy), Callback (copy), TypedReactModule (upval), GridBandRowModule (upval)
				if p3.kind == "band" then
					p2[p3.key] = Callback(p3)
					
					return TypedReactModule.createElement(GridBandRowModule, { band = p2[p3.key] })
				else
					return nil
				end
			end
		}))
	end
	
	ItFunction("mounts every band on its first frame, each with every cell filled", function()
		-- upvalues: createGrid (upval), RenderFunction (upval), containerTree (copy), bandRows (upval), ExpectFunction (upval), list (upval), isBound (upval)
		local Grid, Grid2 = createGrid(nil)
		local Container = RenderFunction(containerTree(Grid, Grid2, {})).container
		local BandRowsResult = bandRows(Grid)
		ExpectFunction(#BandRowsResult).toBe(#list // 2)
		
		for _, value in BandRowsResult do
			local Key = Container:FindFirstChild(value.key, true)
			ExpectFunction(Key).never.toBeNil()
			ExpectFunction(Key:FindFirstChild("slot1", true)).never.toBeNil()
		end
		ExpectFunction(Grid.hasBoundBands(false)(false)).toBe(true)
		ExpectFunction(isBound(Grid, BandRowsResult[#BandRowsResult].key)).toBe(true)
	end)
	ItFunction("never binds a container's bands as List rows, at any point of the mount", function()
		-- upvalues: createGrid (upval), SignalsModule (upval), List (upval), RenderFunction (upval), containerTree (copy), ExpectFunction (upval)
		local Grid, Grid2 = createGrid(nil)
		local Flag = false
		table.insert(List, (SignalsModule.createEffect(function(p2)
			-- upvalues: Grid (copy), Flag (ref)
			if Grid.isDrawnAsList(p2)(p2) then
				Flag = true
			end
		end)))
		RenderFunction(containerTree(Grid, Grid2, {}))
		ExpectFunction(Grid.hasBoundBands(false)(false)).toBe(true)
		ExpectFunction(Flag).toBe(false)
	end)
	ItFunction("stacks every tile and every row above the ones after it", function()
		-- upvalues: createGrid (upval), RenderFunction (upval), containerTree (copy), bandRows (upval), ExpectFunction (upval), list (upval)
		local Grid, Grid2 = createGrid(nil)
		local Container = RenderFunction(containerTree(Grid, Grid2, {})).container
		local BandRowsResult = bandRows(Grid)
		local List = {}
		local ZIndex = 1e999
		
		for _, value in BandRowsResult do
			local Key = Container:FindFirstChild(value.key, true)
			ExpectFunction(Key.ZIndex < ZIndex).toBe(true)
			ZIndex = Key.ZIndex
			table.insert(List, Key:FindFirstChild(`slot{1}`, true).ZIndex)
			table.insert(List, Key:FindFirstChild(`slot{2}`, true).ZIndex)
		end
		ExpectFunction(#List).toBe(#list)
		
		for i = 2, #List do
			ExpectFunction(List[i] < List[i - 1]).toBe(true)
		end
	end)
	ItFunction("mounts the revealed band after show more and requests focus on the previous tile", function()
		-- upvalues: createGrid (upval), GetFocusManagerFunction (upval), List (upval), RenderFunction (upval), containerTree (copy), ExpectFunction (upval), bandRows (upval), ActFunction (upval)
		local Grid, Grid2 = createGrid({ initialRows = 1, rowsPerReveal = 1, resetKey = "a" })
		local List1 = {}
		local FocusManager = GetFocusManagerFunction()
		local RequestFocus = FocusManager.requestFocus
		
		function FocusManager.requestFocus(p2, Callback: (any) -> ())
			-- upvalues: List1 (copy)
			table.insert(List1, p2)
			Callback(true)
			
			return function() end
		end
		
		table.insert(List, function()
			-- upvalues: FocusManager (copy), RequestFocus (copy)
			FocusManager.requestFocus = RequestFocus
		end)
		local t = {}
		local Container = RenderFunction(containerTree(Grid, Grid2, t)).container
		ExpectFunction(#bandRows(Grid)).toBe(1)
		ExpectFunction(#List1).toBe(0)
		ActFunction(function()
			-- upvalues: Grid (copy)
			Grid.onRevealMore(true)
		end)
		ExpectFunction(Container:FindFirstChild(bandRows(Grid)[2].key, true)).never.toBeNil()
		ExpectFunction(#List1).toBe(1)
		local BandRowsResultEntry = bandRows(Grid)[1]
		ExpectFunction(List1[1].Name).toBe(`slot{t[BandRowsResultEntry.key].columns * (BandRowsResultEntry.lastIndex - BandRowsResultEntry.firstIndex + 1)}`)
		ExpectFunction(Grid.focusTarget(false)).toBeNil()
	end)
	ItFunction("keeps the cell Instances of the bands that survive a column change", function()
		-- upvalues: SignalsModule (upval), createGrid (upval), list (upval), RenderFunction (upval), containerTree (copy), bandRows (upval), tiles (copy), ExpectFunction (upval), ActFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(2)
		local Grid, Grid2 = createGrid(nil, {
			items = function()
				-- upvalues: list (upval)
				return list
			end,
			columns = function(p2)
				-- upvalues: Signal (copy)
				return Signal(p2)
			end
		})
		local Container = RenderFunction(containerTree(Grid, Grid2, {})).container
		local BandRowsResult = bandRows(Grid)
		local TilesResult = tiles(Container, BandRowsResult, 4)
		ExpectFunction(#TilesResult).toBe(#list)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(4)
		end)
		local BandRowsResult1 = bandRows(Grid)
		ExpectFunction(#BandRowsResult1).toBe(#list // 4)
		ExpectFunction(#tiles(Container, BandRowsResult1, 4)).toBe(#list)
		
		for i, value in BandRowsResult1 do
			ExpectFunction(value.key).toBe(BandRowsResult[i].key)
		end
		for _, value1 in tiles(Container, BandRowsResult1, 2) do
			ExpectFunction(table.find(TilesResult, value1)).never.toBeNil()
		end
	end)
	ItFunction("draws its bands where they end up, from the first frame, at every width", function()
		-- upvalues: List (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), SignalsModule (upval), list (upval), createGrid (upval), Callback (upval), RenderFunction (upval), containerTree (copy), ActFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Callback1 = nil
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: SignalsModule (upval), list (upval), Callback1 (ref), createGrid (upval), Callback (upval), ScreenGui (copy), RenderFunction (upval), containerTree (upval)
			local Signal, Signal2 = SignalsModule.createSignal(list)
			Callback1 = Signal2
			local Grid, Grid2 = createGrid(nil, {
				items = function(p2)
					-- upvalues: Signal (copy)
					return Signal(p2)
				end,
				columns = function(): number
					return 2
				end
			})
			Callback({ viewport = Vector2.new(X, 800) })
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(X, 800)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			RenderFunction(containerTree(Grid, Grid2, {}), { container = Frame })
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ActFunction,
			states = {
				{
					name = "more rows",
					apply = function()
						-- upvalues: Callback1 (ref), list (upval)
						Callback1(table.move(list, 1, #list, 1, { 9, 10, 11, 12 }))
					end
				}
			}
		})).toEqual({})
	end)
end)
DescribeFunction("GridBandRow re-render budget", function()
	-- upvalues: SignalsModule (copy), ItFunction (copy), createGrid (copy), bandRows (copy), withProviders (copy), TypedReactModule (copy), GridBandRowModule (copy), RenderFunction (copy), ExpectFunction (copy), Tbl (copy)
	local function freshRecord(Tbl, List, FocusSlot, OnFocusCellMounted)
		-- upvalues: SignalsModule (upval)
		local Copy = table.clone(Tbl)
		local Copy1 = table.clone(Tbl.cells(false))
		
		for i, value in List do
			Copy1[i] = value
		end
		Copy.cells = SignalsModule.createComputed(function()
			-- upvalues: Copy1 (copy)
			return Copy1
		end)
		Copy.focusSlot = FocusSlot
		
		if OnFocusCellMounted then
			Copy.onFocusCellMounted = OnFocusCellMounted
		end
		return Copy
	end
	
	ItFunction("keeps the focus cell's ref across re-renders, so focus is requested once (lua-apps ceiling: 0 extra renders)", function()
		-- upvalues: createGrid (upval), bandRows (upval), freshRecord (copy), withProviders (upval), TypedReactModule (upval), GridBandRowModule (upval), RenderFunction (upval), ExpectFunction (upval)
		local Grid, Grid2 = createGrid(nil)
		local GridResult = Grid2(bandRows(Grid)[1])
		local Count = 0
		
		local function onFocusCellMounted()
			-- upvalues: Count (ref)
			Count += 1
		end
		
		local function tree()
			-- upvalues: freshRecord (upval), GridResult (copy), onFocusCellMounted (copy), withProviders (upval), TypedReactModule (upval), GridBandRowModule (upval)
			return withProviders(TypedReactModule.createElement(GridBandRowModule, {
				band = freshRecord(GridResult, {}, 1, onFocusCellMounted)
			}))
		end
		
		local RenderResult = RenderFunction(tree())
		ExpectFunction(Count).toBe(1)
		RenderResult.rerender(tree())
		RenderResult.rerender(tree())
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("renders only the items whose record changed, or that gain or lose focus (lua-apps ceiling: 1 item, 0 when none)", function()
		-- upvalues: createGrid (upval), bandRows (upval), withProviders (upval), TypedReactModule (upval), GridBandRowModule (upval), freshRecord (copy), Tbl (upval), RenderFunction (upval), ExpectFunction (upval)
		local Grid, Grid2 = createGrid(nil)
		local BandRowsResult = bandRows(Grid)
		local GridResult = Grid2(BandRowsResult[1])
		local GridResult1 = Grid2(BandRowsResult[#BandRowsResult])
		
		local function onFocusCellMounted() end
		
		local function tree(p2, FocusSlot)
			-- upvalues: withProviders (upval), TypedReactModule (upval), GridBandRowModule (upval), freshRecord (upval), GridResult (copy), onFocusCellMounted (copy)
			return withProviders(TypedReactModule.createElement(GridBandRowModule, {
				band = freshRecord(GridResult, p2, FocusSlot, onFocusCellMounted)
			}))
		end
		
		local Copy = table.clone(Tbl)
		
		local function renderedSince()
			-- upvalues: Tbl (upval), Copy (ref)
			local List = {}
			
			for i, value in Tbl do
				if value ~= (Copy[i] or 0) then
					table.insert(List, i)
				end
			end
			table.sort(List)
			Copy = table.clone(Tbl)
			
			return List
		end
		
		local NewFirstIndex = (GridResult1.firstIndex - 1) * GridResult1.columns + 1
		local CellsResultEntry = GridResult1.cells(false)[1]
		local RenderResult = RenderFunction(tree({}, nil))
		renderedSince()
		RenderResult.rerender(tree({ [2] = CellsResultEntry }, nil))
		ExpectFunction((renderedSince())).toEqual({ NewFirstIndex })
		RenderResult.rerender(tree({ [2] = CellsResultEntry }, nil))
		ExpectFunction((renderedSince())).toEqual({})
		local Index = GridResult.cells(false)[1].record.index
		RenderResult.rerender(tree({ [2] = CellsResultEntry }, 1))
		ExpectFunction((renderedSince())).toEqual({ Index })
		RenderResult.rerender(tree({ [2] = CellsResultEntry }, 2))
		local List = { Index, NewFirstIndex }
		table.sort(List)
		ExpectFunction((renderedSince())).toEqual(List)
	end)
end)
DescribeFunction("GridBandRow cost (the SDUI grid, a band is a record)", function()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), GetSduiComponentViewsModule (copy), TypedReactModule (copy), CreateViewModelParentModule (copy), List (copy), CollectionItemSizeModule (copy), SduiCollectionGridModule (copy), ItFunction (copy), CountNodesModule (copy), ExpectFunction (copy), SignalsReactModule (copy), Tbl (copy), Tbl1 (copy), GridBandRowModule (copy), withProviders (copy), RenderFunction (copy)
	local function mountSduiGrid(p2)
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), CreateViewModelParentModule (upval), List (upval), CollectionItemSizeModule (upval), SduiCollectionGridModule (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		GetSduiNodeDefinitionsModule().register("CostProbe", function()
			-- upvalues: InputsMappingFunction (upval)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = "CostProbe",
						viewModel = function()
							return {}
						end
					},
					inputs = function()
						return {}
					end
				})
			}
		end)
		GetSduiComponentViewsModule().register("CostProbe", function()
			-- upvalues: TypedReactModule (upval)
			return {
				component = function(_)
					-- upvalues: TypedReactModule (upval)
					return TypedReactModule.createElement("TextLabel", { Text = "probe" })
				end
			}
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		table.insert(List, ViewModelParentModule2)
		local Items = {}
		
		for i = 1, p2 do
			table.insert(Items, {
				componentType = "CostProbe",
				props = {},
				analyticsData = { tileType = "Game", universeId = i },
				analyticsContext = { setLocalAnalyticsData = function() end }
			})
		end
		local config = {
			index = 1,
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			analyticsContext = {
				analyticsData = { collectionId = 7, collectionPosition = 1 }
			},
			componentConfig = {
				componentType = "CollectionGrid",
				props = {},
				analyticsContext = {}
			},
			items = Items,
			collectionItemSize = CollectionItemSizeModule.Small,
			itemHeightFromWidth = UDim.new(1, 0)
		}
		local v1 = ViewModelParentModule.createChild(SduiCollectionGridModule.definition, function()
			-- upvalues: config (copy)
			return config
		end)(false)
		local Bands = {}
		
		for _, value in v1.rows(false) do
			if value.kind == "band" then
				table.insert(Bands, value.view.band)
			end
		end
		return v1, Bands, v1.grid(false).itemsPerRow(false)
	end
	
	ItFunction("builds no band ViewModel or memo for a band row, and a mounted band subscribes once and renders once", function()
		-- upvalues: CountNodesModule (upval), mountSduiGrid (copy), List (upval), ExpectFunction (upval), SignalsReactModule (upval), Tbl (upval), Tbl1 (upval), TypedReactModule (upval), GridBandRowModule (upval), withProviders (upval), RenderFunction (upval)
		local function mountCounts(p3)
			-- upvalues: CountNodesModule (upval), mountSduiGrid (upval), List (upval)
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: mountSduiGrid (upval), p3 (copy)
				mountSduiGrid(p3)
			end)
			
			for _, value in List do
				value()
			end
			table.clear(List)
			
			return {
				computeds = CountNodesModuleResult.computeds,
				effects = CountNodesModuleResult.effects
			}
		end
		
		local _, _, MountSduiGridResult3 = mountSduiGrid(1)
		mountCounts(MountSduiGridResult3)
		local MountCountsResult = mountCounts(MountSduiGridResult3 * 3)
		ExpectFunction((mountCounts(MountSduiGridResult3 * 6))).toEqual(MountCountsResult)
		ExpectFunction(MountCountsResult.computeds).toBeLessThanOrEqual(60)
		ExpectFunction(MountCountsResult.effects).toBeLessThanOrEqual(17)
		local _, MountSduiGridResult2 = mountSduiGrid(MountSduiGridResult3 + 2)
		ExpectFunction(#MountSduiGridResult2).toBe(2)
		local Count = 0
		local t = {}
		local config = {
			state = SignalsReactModule.useSignalState,
			binding = SignalsReactModule.useSignalBinding
		}
		
		function SignalsReactModule.useSignalState(Cells, ...)
			-- upvalues: MountSduiGridResult2 (copy), t (copy), config (copy)
			for _, value in MountSduiGridResult2 do
				if Cells == value.cells then
					t[value.key] = (t[value.key] or 0) + 1
				end
			end
			return config.state(Cells, ...)
		end
		
		function SignalsReactModule.useSignalBinding(BandSize, ...)
			-- upvalues: MountSduiGridResult2 (copy), Count (ref), config (copy)
			if BandSize == MountSduiGridResult2[1].bandSize then
				Count += 1
			end
			return config.binding(BandSize, ...)
		end
		
		table.insert(List, function()
			-- upvalues: SignalsReactModule (copy), config (copy)
			local Binding = config.binding
			SignalsReactModule.useSignalState = config.state
			SignalsReactModule.useSignalBinding = Binding
		end)
		table.clear(Tbl)
		table.clear(Tbl1)
		local MemoResult = TypedReactModule.memo(GridBandRowModule)
		
		local function tree(p4)
			-- upvalues: MountSduiGridResult2 (copy), TypedReactModule (upval), MemoResult (copy), withProviders (upval)
			local Elements = {}
			
			for i = 1, p4 do
				Elements[MountSduiGridResult2[i].key] = TypedReactModule.createElement(MemoResult, { isListRow = true, band = MountSduiGridResult2[i] })
			end
			return withProviders(TypedReactModule.createElement("Frame", nil, Elements))
		end
		
		local function _(p5): number
			return #p5.queryAllByText("probe")
		end
		
		local RenderResult = RenderFunction(tree(1))
		ExpectFunction(#RenderResult.queryAllByText("probe")).toBe(MountSduiGridResult3)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(t[MountSduiGridResult2[1].key]).toBe(1)
		
		for i = 1, MountSduiGridResult3 + 2 do
			ExpectFunction(Tbl[i]).toBe(if i <= MountSduiGridResult3 then 1 else nil)
		end
		ExpectFunction(t[MountSduiGridResult2[2].key]).toBeNil()
		
		for i1 = 1, MountSduiGridResult3 + 2 do
			ExpectFunction(Tbl1[i1]).toBe(i1 <= MountSduiGridResult3 or nil)
		end
		RenderResult.rerender(tree(2))
		ExpectFunction(#RenderResult.queryAllByText("probe")).toBe(MountSduiGridResult3 + 2)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(t[MountSduiGridResult2[2].key]).toBe(1)
		ExpectFunction(t[MountSduiGridResult2[1].key]).toBe(1)
		
		for i2 = 1, MountSduiGridResult3 do
			ExpectFunction(Tbl[i2]).toBe(1)
		end
	end)
end)