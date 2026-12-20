local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local GridBandViewModule = require(Parent.CollectionViews.Components.CollectionGrid.View.React.GridBandView)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GuiService = game:GetService("GuiService")
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SignalsModule = require(Parent.Signals)
local CollectionGridShowMoreRowModule = require(script.Parent.CollectionGridShowMoreRow)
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
local ItemDefinition = {
	name = "Item",
	viewModel = function(_)
		return {}
	end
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
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), List (copy), CollectionGridModule (copy), SignalsModule (copy), ItemListOfModule (copy), list (copy), ItemDefinition (copy)
	Callback({ viewport = Vector2.new(500, 800) })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	return ViewModelParentModule.createChild(CollectionGridModule.definition(), SignalsModule.createComputed(function()
		-- upvalues: ItemListOfModule (upval), list (upval), ItemDefinition (upval), RevealRows (copy), p1 (copy)
		local config = {
			columnCount = 2,
			items = ItemListOfModule(list),
			getItemHeight = function(): number
				return 2
			end,
			itemIdentity = function(p2): string
				return (tostring(p2))
			end,
			itemDefinition = ItemDefinition,
			itemInputs = function()
				return {}
			end,
			revealRows = RevealRows
		}
		local P2 = p1 or {}
		for i, value in P2 do
			config[i] = value
		end
		return config
	end))(false)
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

local function renderItem(_, p3, LayoutOrder, Ref)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		Name = `item{p3}`,
		Size = UDim2.fromScale(1, 1),
		LayoutOrder = LayoutOrder,
		ZIndex = -LayoutOrder,
		ref = Ref
	}), "item"
end

local function _(p3, p4)
	return p3.bands(false)[p4.key]
end

local function bandElement(Band)
	-- upvalues: TypedReactModule (copy), GridBandViewModule (copy), renderItem (copy)
	return TypedReactModule.createElement(GridBandViewModule, { band = Band, renderItem = renderItem })
end

local function withProviders(Root)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Root = Root })
end

DescribeFunction("GridBandView", function()
	-- upvalues: ItFunction (copy), createGrid (copy), bandRows (copy), RenderFunction (copy), withProviders (copy), bandElement (copy), ExpectFunction (copy), GetFocusManagerFunction (copy), List (copy), TypedReactModule (copy), GridBandViewModule (copy), renderItem (copy), ActFunction (copy)
	ItFunction("draws an item per column slot and keeps its Instances when recycled to another band", function()
		-- upvalues: createGrid (upval), bandRows (upval), RenderFunction (upval), withProviders (upval), bandElement (upval), ExpectFunction (upval)
		local Grid = createGrid(nil)
		local BandRowsResult = bandRows(Grid)
		local list = {
			Grid.bands(false)[BandRowsResult[1].key],
			Grid.bands(false)[BandRowsResult[2].key]
		}
		local RenderResult = RenderFunction(withProviders(bandElement(list[1])))
		local Container = RenderResult.container
		local Children = {}
		
		for i = 1, 2 do
			Children[i] = Container:FindFirstChild(`item{i}`, true)
			ExpectFunction(Children[i]).never.toBeNil()
			ExpectFunction(Children[i].LayoutOrder).toBe(i)
		end
		ExpectFunction(Container:FindFirstChild(`item{3}`, true)).toBeNil()
		ExpectFunction(Grid.isBandBound(false)(BandRowsResult[1].key, false)).toBe(true)
		RenderResult.rerender(withProviders(bandElement(list[2])))
		ExpectFunction(Grid.isBandBound(false)(BandRowsResult[2].key, false)).toBe(true)
		ExpectFunction(Grid.isBandBound(false)(BandRowsResult[1].key, false)).toBe(false)
		
		for i1 = 1, 2 do
			ExpectFunction(Children[i1].Parent).never.toBeNil()
			ExpectFunction(Children[i1].Name).toBe(`item{2 + i1}`)
		end
	end)
	ItFunction("requests focus on the previous item itself, then takes the focus target when the request ends", function()
		-- upvalues: createGrid (upval), GetFocusManagerFunction (upval), List (upval), bandRows (upval), TypedReactModule (upval), GridBandViewModule (upval), renderItem (upval), withProviders (upval), RenderFunction (upval), ExpectFunction (upval), ActFunction (upval)
		local Grid = createGrid({ initialRows = 1, rowsPerReveal = 1, resetKey = "a" })
		local List1 = {}
		local FocusManager = GetFocusManagerFunction()
		local RequestFocus = FocusManager.requestFocus
		
		function FocusManager.requestFocus(p3, Callback: (any) -> ())
			-- upvalues: List1 (copy)
			table.insert(List1, p3)
			Callback(true)
			
			return function() end
		end
		
		table.insert(List, function()
			-- upvalues: FocusManager (copy), RequestFocus (copy)
			FocusManager.requestFocus = RequestFocus
		end)
		
		local function tree()
			-- upvalues: bandRows (upval), Grid (copy), TypedReactModule (upval), GridBandViewModule (upval), renderItem (upval), withProviders (upval)
			local Elements = {}
			
			for _, value in bandRows(Grid) do
				Elements[value.key] = TypedReactModule.createElement(GridBandViewModule, {
					band = Grid.bands(false)[value.key],
					renderItem = renderItem
				})
			end
			return withProviders(TypedReactModule.createElement("Frame", nil, Elements))
		end
		
		local RenderResult = RenderFunction(tree())
		ExpectFunction(#List1).toBe(0)
		local BandsResultEntry = Grid.bands(false)[bandRows(Grid)[1].key]
		ActFunction(function()
			-- upvalues: Grid (copy)
			Grid.onRevealMore(true)
		end)
		local ScaledFirstIndex = (bandRows(Grid)[2].firstIndex - 1) * 2
		RenderResult.rerender(tree())
		ExpectFunction(Grid.bands(false)[bandRows(Grid)[1].key].cells).toBe(BandsResultEntry.cells)
		ExpectFunction(Grid.bands(false)[bandRows(Grid)[1].key].onFrameChanged).toBe(BandsResultEntry.onFrameChanged)
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(List1[1].Name).toBe(`item{ScaledFirstIndex}`)
		ExpectFunction(List1[1]).toBe(RenderResult.container:FindFirstChild(`item{ScaledFirstIndex}`, true))
		ExpectFunction(Grid.focusTarget(false)).toBeNil()
	end)
end)
DescribeFunction("CollectionGridShowMoreRow", function()
	-- upvalues: createGrid (copy), ExpectFunction (copy), RenderFunction (copy), withProviders (copy), TypedReactModule (copy), CollectionGridShowMoreRowModule (copy), ItFunction (copy), GuiService (copy), Callback1 (copy)
	local function renderShowMore(List)
		-- upvalues: createGrid (upval), ExpectFunction (upval), RenderFunction (upval), withProviders (upval), TypedReactModule (upval), CollectionGridShowMoreRowModule (upval)
		local Grid = createGrid({ initialRows = 1, rowsPerReveal = 1, resetKey = "a" })
		local Row = nil
		
		for _, value in Grid.listRows(false) do
			if value.kind == "showMore" then
				Row = value
			end
		end
		ExpectFunction(Row.estimatedHeight > 0).toBe(true)
		
		return Grid, RenderFunction(withProviders(TypedReactModule.createElement(CollectionGridShowMoreRowModule, {
			row = Row,
			text = Grid.showMoreText(false),
			onRevealMore = function(p3)
				-- upvalues: List (copy), Grid (copy)
				table.insert(List, p3)
				
				return Grid.onRevealMore(p3)
			end
		}))).getByTestId("grid-show-more")
	end
	
	ItFunction("reveals with focus on activation while a control is selected", function()
		-- upvalues: renderShowMore (copy), GuiService (upval), Callback1 (upval), ExpectFunction (upval)
		local t = {}
		local RenderShowMoreResult, RenderShowMoreResult2 = renderShowMore(t)
		GuiService.SelectedCoreObject = RenderShowMoreResult2
		Callback1(RenderShowMoreResult2)
		GuiService.SelectedCoreObject = nil
		ExpectFunction(t).toEqual({ true })
		ExpectFunction(RenderShowMoreResult.shownRowCount(false)).toBe(2)
	end)
	ItFunction("moves focus to the nearest focusable item before the reveal when the last one is a blank cell", function()
		-- upvalues: createGrid (upval), ExpectFunction (upval)
		local Grid = createGrid({ initialRows = 1, rowsPerReveal = 1, resetKey = "a" }, {
			isItemFocusable = function(p3): boolean
				return p3 ~= 2
			end
		})
		Grid.onRevealMore(true)
		ExpectFunction(Grid.focusTarget(false)).toBe("1")
	end)
	ItFunction("leaves the focus target unset when every item up to the reveal, the first included, is a blank cell", function()
		-- upvalues: createGrid (upval), ExpectFunction (upval)
		local Grid = createGrid({ initialRows = 1, rowsPerReveal = 1, resetKey = "a" }, {
			isItemFocusable = function(): boolean
				return false
			end
		})
		Grid.onRevealMore(true)
		ExpectFunction(Grid.focusTarget(false)).toBeNil()
	end)
	ItFunction("reveals without moving focus when nothing is selected", function()
		-- upvalues: renderShowMore (copy), GuiService (upval), Callback1 (upval), ExpectFunction (upval)
		local t = {}
		local RenderShowMoreResult, RenderShowMoreResult2 = renderShowMore(t)
		GuiService.SelectedCoreObject = nil
		Callback1(RenderShowMoreResult2)
		ExpectFunction(t).toEqual({ false })
		ExpectFunction(RenderShowMoreResult.shownRowCount(false)).toBe(2)
		ExpectFunction(RenderShowMoreResult.focusTarget(false)).toBeNil()
	end)
end)
DescribeFunction("CollectionGrid node budget", function()
	-- upvalues: ItFunction (copy), CountOwnNodesModule (copy), Callback (copy), GetInputStoreModule (copy), CreateViewModelParentModule (copy), List (copy), CollectionGridModule (copy), ItemListOfModule (copy), ItemDefinition (copy), ExpectFunction (copy)
	ItFunction("SHOULD build the grid's own nodes", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), GetInputStoreModule (upval), CreateViewModelParentModule (upval), List (upval), CollectionGridModule (upval), ItemListOfModule (upval), ItemDefinition (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), GetInputStoreModule (upval), CreateViewModelParentModule (upval), List (upval), CollectionGridModule (upval), ItemListOfModule (upval), ItemDefinition (upval)
			Callback({ viewport = Vector2.new(500, 800) })
			GetInputStoreModule()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, ViewModelParentModule2)
			local Copy = table.clone(CollectionGridModule.definition())
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), ItemListOfModule (upval), ItemDefinition (upval), p3 (copy)
				local v1 = ViewModelParentModule.createChild(Copy, function()
					-- upvalues: ItemListOfModule (upval), ItemDefinition (upval)
					return {
						columnCount = 2,
						items = ItemListOfModule({}),
						getItemHeight = function(): number
							return 2
						end,
						itemIdentity = function(p4): string
							return (tostring(p4))
						end,
						itemDefinition = ItemDefinition,
						itemInputs = function()
							return {}
						end
					}
				end)(false)
				
				if not p3 then
					v1.listRows(false)
				end
			end
		end)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(18)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(29)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(1)
	end)
end)