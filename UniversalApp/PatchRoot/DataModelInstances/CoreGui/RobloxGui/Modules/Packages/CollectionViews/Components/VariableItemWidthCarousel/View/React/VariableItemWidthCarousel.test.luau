local Parent = script:FindFirstAncestor("CollectionViews").Parent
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
local Count = 0
Jest.mock(Parent.CollectionViews.View.React.CarouselScrollButtons, function()
	-- upvalues: Jest (copy), Parent (copy), Count (ref)
	local RequireActualResult = Jest.requireActual(Parent.CollectionViews.View.React.CarouselScrollButtons)
	local RequireActualResult1 = Jest.requireActual(Parent.TypedReact.TypedReact)
	
	return RequireActualResult1.memo(function(p1)
		-- upvalues: Count (upval), RequireActualResult1 (copy), RequireActualResult (copy)
		Count += 1
		
		return RequireActualResult1.createElement(RequireActualResult, p1)
	end)
end)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local VariableItemWidthCarouselModule = require(Parent.CollectionViews.Components.VariableItemWidthCarousel)
local DefinitionResult = VariableItemWidthCarouselModule.definition()
local VariableItemWidthPagingModule = require(script:FindFirstAncestor("CollectionViews").variableItemWidthPaging)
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

local function calculateItemWidth(_): number
	return 100
end

local Count1 = 0

local function renderItem(_, LayoutOrder)
	-- upvalues: Count1 (ref), TypedReactModule (copy), FoundationModule (copy)
	if LayoutOrder == 1 then
		Count1 += 1
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		key = `item-{LayoutOrder}`,
		LayoutOrder = LayoutOrder,
		Size = UDim2.fromOffset(100, 50),
		testId = `item-{LayoutOrder}`
	}), `item-{LayoutOrder}`
end

local v2 = nil

local function renderCarousel(List1, p1)
	-- upvalues: ItemListOfModule (copy), ItemDefinition (copy), calculateItemWidth (copy), Callback (copy), v1 (ref), CreateViewModelParentModule (copy), List (copy), DefinitionResult (copy), SignalsModule (copy), v2 (ref), RenderFunction (copy), TypedReactModule (copy), FoundationModule (copy), VariableItemWidthCarouselModule (copy), renderItem (copy)
	local config = {
		itemHeight = 50,
		itemPadding = 10,
		items = ItemListOfModule({ 1, 2, 3 }),
		itemIdentity = function(_, p2): string
			return (tostring(p2))
		end,
		itemDefinition = ItemDefinition,
		itemInputs = function()
			return {}
		end,
		calculateItemWidth = calculateItemWidth,
		scrollingFrameRef = { current = nil }
	}
	
	for i, value in List1 do
		config[i] = value
	end
	Callback({ viewport = Vector2.new(500, 800) })
	v1 = p1
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local Child = ViewModelParentModule.createChild(DefinitionResult, SignalsModule.createComputed(function()
		-- upvalues: config (copy)
		return config
	end))
	v2 = Child(false)
	
	return RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(500, 400)
		}, {
			Carousel = TypedReactModule.createElement(VariableItemWidthCarouselModule.react(), { viewModel = Child(false), renderItem = renderItem })
		})
	}))
end

DescribeFunction("VariableItemWidthCarousel", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), CreateFakeInputStoreModule (copy), ExpectFunction (copy), Jest (copy), ActFunction (copy), v2 (ref), ReactTestingLibraryModule (copy)
	local function findNamed(p2, ChildName)
		return p2.container:FindFirstChild(ChildName, true)
	end
	
	ItFunction("renders every item and the subtitle", function()
		-- upvalues: renderCarousel (upval), CreateFakeInputStoreModule (upval), ExpectFunction (upval)
		local RenderCarouselResult = renderCarousel({ subtitle = "Options" }, CreateFakeInputStoreModule())
		
		for i = 1, 3 do
			ExpectFunction(RenderCarouselResult.queryByTestId(`item-{i}`)).never.toBeNil()
		end
		ExpectFunction(RenderCarouselResult.queryByText("Options")).never.toBeNil()
	end)
	ItFunction("reads the item widths from the caller only when a paging button is pressed", function()
		-- upvalues: Jest (upval), renderCarousel (upval), CreateFakeInputStoreModule (upval), ExpectFunction (upval), ActFunction (upval), v2 (upval)
		local FnResult = Jest.fn(function(_): number
			return 100
		end)
		renderCarousel({ calculateItemWidth = FnResult }, CreateFakeInputStoreModule())
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ActFunction(function()
			-- upvalues: v2 (upval)
			v2.onScrollRight()
		end)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
	end)
	ItFunction("mounts scroll buttons only when asked for, and with hover controls", function()
		-- upvalues: CreateFakeInputStoreModule (upval), renderCarousel (upval), ExpectFunction (upval), findNamed (copy), ReactTestingLibraryModule (upval), ActFunction (upval)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		ExpectFunction(findNamed(renderCarousel({}, FakeInputStoreModule), "LeftScrollButton")).toBeNil()
		ReactTestingLibraryModule.cleanup()
		local RenderCarouselResult = renderCarousel({ scrollButtonsEnabled = true }, FakeInputStoreModule)
		ExpectFunction(findNamed(RenderCarouselResult, "LeftScrollButton")).never.toBeNil()
		ActFunction(function()
			-- upvalues: FakeInputStoreModule (copy)
			FakeInputStoreModule.setShowsHoverControls(false)
		end)
		ExpectFunction(findNamed(RenderCarouselResult, "LeftScrollButton")).toBeNil()
	end)
	ItFunction("hides scroll buttons when the preferred input is Directional, unless spatial", function()
		-- upvalues: CreateFakeInputStoreModule (upval), renderCarousel (upval), ActFunction (upval), ExpectFunction (upval), findNamed (copy)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		local RenderCarouselResult = renderCarousel({ scrollButtonsEnabled = true }, FakeInputStoreModule)
		ActFunction(function()
			-- upvalues: FakeInputStoreModule (copy)
			FakeInputStoreModule.setPreferredInput("Directional")
		end)
		ExpectFunction(findNamed(RenderCarouselResult, "LeftScrollButton")).toBeNil()
		ActFunction(function()
			-- upvalues: FakeInputStoreModule (copy)
			FakeInputStoreModule.setUsesSpatialLayout(true)
		end)
		ExpectFunction(findNamed(RenderCarouselResult, "LeftScrollButton")).never.toBeNil()
	end)
end)

local function _(Tbl)
	local Copy = table.clone(Tbl)
	Copy[0] = 0
	
	return Copy
end

DescribeFunction("VariableItemWidthCarousel scroll render budget", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), CreateFakeInputStoreModule (copy), v2 (ref), ActFunction (copy), ExpectFunction (copy), Count1 (ref), Count (ref)
	ItFunction("SHOULD render the View and the scroll buttons once each per enabled flip (2, lua-apps' ceiling is 2)", function()
		-- upvalues: renderCarousel (upval), CreateFakeInputStoreModule (upval), v2 (upval), ActFunction (upval), ExpectFunction (upval), Count1 (upval), Count (upval)
		renderCarousel({ scrollButtonsEnabled = true }, CreateFakeInputStoreModule())
		local v3 = v2
		local config = {
			AbsoluteCanvasSize = Vector2.new(1000, 50),
			AbsoluteSize = Vector2.new(500, 50)
		}
		local config1 = {
			AbsoluteCanvasSize = Vector2.new(400, 50),
			AbsoluteSize = Vector2.new(500, 50)
		}
		ActFunction(function()
			-- upvalues: v3 (copy), config1 (copy)
			v3.onScrollingFrameChanged(config1)
			v3.onAbsoluteWindowSizeChanged(config1)
		end)
		ExpectFunction(v3.isRightEnabled(false)).toBe(false)
		local Count2 = Count1
		local Count3 = Count
		ActFunction(function()
			-- upvalues: v3 (copy), config (copy)
			v3.onScrollingFrameChanged(config)
			v3.onAbsoluteWindowSizeChanged(config)
		end)
		ExpectFunction(v3.isRightEnabled(false)).toBe(true)
		ExpectFunction({ view = Count1 - Count2, buttons = Count - Count3 }).toEqual({ view = 1, buttons = 1 })
	end)
end)
DescribeFunction("variableItemWidthPaging", function()
	-- upvalues: ItFunction (copy), VariableItemWidthPagingModule (copy), ExpectFunction (copy)
	local Copy = table.clone({
		100, 100, 100, 100, 100, 100
	})
	Copy[0] = 0
	ItFunction("pages by the items fully shown and tracks the right edge of the target item", function()
		-- upvalues: VariableItemWidthPagingModule (upval), Copy (copy), ExpectFunction (upval)
		local Target = VariableItemWidthPagingModule.getTarget(1, 0, 6, Copy, 10, 250)
		ExpectFunction(Target.scrollIndex).toBe(2)
		ExpectFunction(Target.canvasX).toBe(220)
		local Target1 = VariableItemWidthPagingModule.getTarget(-1, 2, 6, Copy, 10, 250)
		ExpectFunction(Target1.scrollIndex).toBe(0)
		ExpectFunction(Target1.canvasX).toBe(0)
	end)
	ItFunction("moves by at least one item and clamps the index to the last page", function()
		-- upvalues: ExpectFunction (upval), VariableItemWidthPagingModule (upval), Copy (copy)
		ExpectFunction(VariableItemWidthPagingModule.getTarget(1, 0, 6, Copy, 10, 50).scrollIndex).toBe(1)
		ExpectFunction(VariableItemWidthPagingModule.getTarget(1, 4, 6, Copy, 10, 250).scrollIndex).toBe(4)
	end)
	ItFunction("adds no padding for an unmeasured item and clamps the canvas", function()
		-- upvalues: ExpectFunction (upval), VariableItemWidthPagingModule (upval)
		local Copy = table.clone({ 100, 0, 100 })
		Copy[0] = 0
		ExpectFunction(VariableItemWidthPagingModule.getTarget(1, 0, 3, Copy, 10, 150).canvasX).toBe(110)
		ExpectFunction(VariableItemWidthPagingModule.clampCanvasX(500, 330, 250)).toBe(80)
		ExpectFunction(VariableItemWidthPagingModule.clampCanvasX(-5, 330, 250)).toBe(0)
	end)
end)
DescribeFunction("VariableItemWidthCarousel node budget", function()
	-- upvalues: ItemListOfModule (copy), ItemDefinition (copy), calculateItemWidth (copy), CountOwnNodesModule (copy), Callback (copy), v1 (ref), CreateFakeInputStoreModule (copy), CreateViewModelParentModule (copy), List (copy), VariableItemWidthCarouselModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function measure(List1)
		-- upvalues: ItemListOfModule (upval), ItemDefinition (upval), calculateItemWidth (upval), CountOwnNodesModule (upval), Callback (upval), v1 (upval), CreateFakeInputStoreModule (upval), CreateViewModelParentModule (upval), List (upval), VariableItemWidthCarouselModule (upval)
		local config = {
			itemHeight = 50,
			itemPadding = 10,
			items = ItemListOfModule({}),
			itemIdentity = function(_, p2): string
				return (tostring(p2))
			end,
			itemDefinition = ItemDefinition,
			itemInputs = function()
				return {}
			end,
			calculateItemWidth = calculateItemWidth,
			scrollingFrameRef = { current = nil }
		}
		
		for i, value in List1 do
			config[i] = value
		end
		return CountOwnNodesModule(function(p2)
			-- upvalues: Callback (upval), v1 (upval), CreateFakeInputStoreModule (upval), CreateViewModelParentModule (upval), List (upval), VariableItemWidthCarouselModule (upval), config (copy)
			Callback({ viewport = Vector2.new(500, 800) })
			v1 = CreateFakeInputStoreModule()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, ViewModelParentModule2)
			local Copy = table.clone(VariableItemWidthCarouselModule.definition())
			
			if p2 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), config (upval)
				ViewModelParentModule.createChild(Copy, function()
					-- upvalues: config (upval)
					return config
				end)(false)
			end
		end)
	end
	
	ItFunction("SHOULD build the ViewModel's own nodes, and the header's on top", function()
		-- upvalues: measure (copy), ExpectFunction (upval)
		local MeasureResult = measure({})
		local Title = measure({ title = "Title" })
		ExpectFunction(MeasureResult.signals).toBeLessThanOrEqual(3)
		ExpectFunction(Title.signals - MeasureResult.signals).toBeLessThanOrEqual(1)
		ExpectFunction(Title.computeds - MeasureResult.computeds).toBeLessThanOrEqual(2)
	end)
end)