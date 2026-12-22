local Parent = script:FindFirstAncestor("CollectionViews").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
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
local ItemDefinition = {
	name = "Cell",
	viewModel = function(_)
		return {}
	end
}

local function getItemHeight(p1: number): number
	return p1 * 1.5 + 60
end

local function _()
	-- upvalues: GetCompositionLayoutModule (copy)
	return GetCompositionLayoutModule().getLayout(false).margin
end

local function items()
	local t = {}
	
	for i = 1, 60 do
		t[i] = i
	end
	return t
end

local function mount(DefinitionResult, ReactResult, List1, p1)
	-- upvalues: Callback (copy), GetCompositionLayoutModule (copy), CreateScopedCollectionLayoutStoreModule (copy), SignalsModule (copy), ItemListOfModule (copy), items (copy), ItemDefinition (copy), getItemHeight (copy), CreateViewModelParentModule (copy), List (copy), TypedReactModule (copy), FoundationModule (copy), RenderFunction (copy), ActFunction (copy)
	Callback({ viewport = Vector2.new(1200, 800) })
	local Margin: number = GetCompositionLayoutModule().getLayout(false).margin
	local XOffset = 1200 - Margin * 2
	local config = {
		testId = "collection",
		items = ItemListOfModule((items())),
		itemIdentity = function(_, p2): string
			return (tostring(p2))
		end,
		itemDefinition = ItemDefinition,
		itemInputs = function()
			return {}
		end,
		getItemHeight = getItemHeight,
		layoutStore = CreateScopedCollectionLayoutStoreModule(nil, (SignalsModule.createSignal(XOffset)))
	}
	
	for i, value in List1 do
		config[i] = value
	end
	local Ref = { current = nil }
	
	if p1 then
		config.verticalScrollingFrameRef = Ref
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local Frame = TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(XOffset, 600)
	}, {
		Collection = TypedReactModule.createElement(ReactResult, {
			viewModel = ViewModelParentModule.createChild(DefinitionResult, SignalsModule.createComputed(function()
				-- upvalues: config (copy)
				return config
			end))(false),
			renderItem = function(_, _, Size)
				-- upvalues: TypedReactModule (upval), FoundationModule (upval)
				return TypedReactModule.createElement(FoundationModule.View, { testId = "item", Size = Size }), "item"
			end
		})
	})
	local ScrollingFrame = if p1 then TypedReactModule.createElement("ScrollingFrame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(1200 - Margin * 2, 400),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(),
		ref = Ref
	}, { Content = Frame }) else Frame
	local v1 = nil
	local RenderResult = RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Host = TypedReactModule.createElement(function()
			-- upvalues: TypedReactModule (upval), v1 (ref), ScrollingFrame (copy)
			local UseStateResult, UseStateResult2 = TypedReactModule.useState(false)
			
			v1 = function()
				-- upvalues: UseStateResult2 (copy)
				UseStateResult2(true)
			end
			
			return if UseStateResult then ScrollingFrame else nil
		end)
	}))
	ActFunction(v1)
	
	return RenderResult, function()
		task.wait()
	end
end

local _ = function(p2, p3)
	return p2.getByTestId(p3).AbsoluteSize.Y
end

local function itemHeights(p2)
	local List = {}
	
	for _, Frame in p2.queryAllByTestId("item") do
		table.insert(List, Frame.AbsoluteSize.Y)
	end
	return List
end

DescribeFunction("first presented frame", function()
	-- upvalues: ItFunction (copy), mount (copy), CollectionCarouselModule (copy), itemHeights (copy), ExpectFunction (copy)
	ItFunction("gives a carousel its measured height, so the row below does not move", function()
		-- upvalues: mount (upval), CollectionCarouselModule (upval), itemHeights (upval), ExpectFunction (upval)
		local MountResult, MountResult2 = mount(CollectionCarouselModule.definition(), CollectionCarouselModule.react(), { subtitle = "Carousel" }, false)
		local Y = MountResult.getByTestId("collection").AbsoluteSize.Y
		local ItemHeightsResult = itemHeights(MountResult)
		ExpectFunction(#ItemHeightsResult).toBeGreaterThan(0)
		MountResult2()
		ExpectFunction(MountResult.getByTestId("collection").AbsoluteSize.Y).toBe(Y)
		ExpectFunction((itemHeights(MountResult))).toEqual(ItemHeightsResult)
	end)
end)