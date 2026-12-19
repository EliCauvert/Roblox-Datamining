local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local t = {}

local function ItemProbe(p1)
	-- upvalues: t (ref), TypedReactModule (copy), FoundationModule (copy)
	t[p1.testId] = p1
	
	return TypedReactModule.createElement(FoundationModule.View, { testId = p1.testId, Size = UDim2.fromOffset(10, 10) })
end

local v2 = nil

local function registerProbes()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), ItemProbe (copy), v2 (ref)
	GetSduiNodeDefinitionsModule().register("View", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("View", function()
		-- upvalues: ItemProbe (upval)
		return { component = ItemProbe }
	end)
	local Component = v2
	
	if Component then
		GetSduiNodeDefinitionsModule().register("Text", function()
			return {}
		end)
		GetSduiComponentViewsModule().register("Text", function()
			-- upvalues: Component (copy)
			return { component = Component }
		end)
	end
end

local function installHost(p1)
	-- upvalues: Callback (copy), Flags (copy), Parent (copy), registerProbes (copy)
	local CallbackResult = Callback(p1, { flags = Flags })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	registerProbes()
	
	return CallbackResult
end

local BuildAndValidateItemAnalyticsData = Jest.spyOn(require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder), "buildAndValidateItemAnalyticsData")
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (ref), t (ref), v2 (ref), BuildAndValidateItemAnalyticsData (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	List = {}
	t = {}
	v2 = nil
	BuildAndValidateItemAnalyticsData:mockClear()
end)
AfterAllFunction(function()
	-- upvalues: BuildAndValidateItemAnalyticsData (copy)
	BuildAndValidateItemAnalyticsData:mockRestore()
end)

local function createSduiContext()
	-- upvalues: Jest (copy)
	return {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
end

local function createItem(p1: number)
	-- upvalues: Jest (copy)
	return {
		__isClientBinding = true,
		componentType = "View",
		props = { testId = `item-{p1}` },
		analyticsData = { componentType = "View", id = `{1000 + p1}` },
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
end

local function createItems(p1)
	-- upvalues: createItem (copy)
	local t = {}
	
	for i = 1, p1 do
		t[i] = createItem(i)
	end
	return t
end

local function renderCarousel(HeaderComponents)
	-- upvalues: InstallFunction (copy), installHost (copy), createSduiContext (copy), createItems (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy), List (ref)
	InstallFunction()
	installHost({ viewport = Vector2.new(800, 600) })
	local SduiContext = createSduiContext()
	local Props = {
		index = 1,
		startRow = 1,
		collectionItemSize = "Small",
		items = createItems(3)
	}
	local NestedComponentConfigs = nil
	
	for i, headerComponent in HeaderComponents do
		if i == "headerComponent" then
			NestedComponentConfigs = { headerComponent = headerComponent }
		else
			Props[i] = headerComponent
		end
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(800, 400) }, {
			Carousel = TypedReactModule.createElement(SduiNodeModule, {
				node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
					debugName = "carousel",
					config = {
						__isClientBinding = true,
						componentType = "CollectionCarousel",
						props = Props,
						nestedComponentConfigs = NestedComponentConfigs,
						analyticsContext = {
							analyticsData = {
								collectionId = 42,
								collectionPosition = 1,
								contentType = "Game"
							},
							ancestorAnalyticsData = {}
						}
					},
					sduiContext = SduiContext
				})))(false)
			})
		})
	}))
	table.insert(List, ViewModelParentModule2)
	
	return RenderResult, { items = Props.items, sduiContext = SduiContext }
end

DescribeFunction("SduiCollectionCarousel", function()
	-- upvalues: ItFunction (copy), renderCarousel (copy), ExpectFunction (copy), t (ref), BuildAndValidateItemAnalyticsData (copy), createItem (copy), createItems (copy), v2 (ref)
	ItFunction("SHOULD render each item through the renderer with its index, selection order and analytics data", function()
		-- upvalues: renderCarousel (upval), ExpectFunction (upval), t (upval), BuildAndValidateItemAnalyticsData (upval)
		local RenderCarouselResult, RenderCarouselResult2 = renderCarousel({ selectionOrderBase = 100 })
		
		for i = 1, 3 do
			ExpectFunction(RenderCarouselResult.queryByTestId(`item-{i}`)).never.toBeNil()
			local Entry = t[`item-{i}`]
			ExpectFunction(Entry.index).toBe(i)
			ExpectFunction(Entry.selectionOrder).toBe(i + 100)
			ExpectFunction(RenderCarouselResult2.items[i].analyticsContext.setLocalAnalyticsData).toHaveBeenCalledWith(RenderCarouselResult2.items[i].analyticsContext, {
				itemComponentType = "View",
				componentType = "View",
				itemPosition = i
			})
		end
		local t1 = {}
		
		for _, call in BuildAndValidateItemAnalyticsData.mock.calls do
			t1[call[4].itemPosition] = true
		end
		ExpectFunction(t1).toEqual({ [1] = true, [2] = true, [3] = true })
	end)
	ItFunction("SHOULD give no selection order with disableSelectionOrder", function()
		-- upvalues: renderCarousel (upval), ExpectFunction (upval), t (upval)
		renderCarousel({ selectionOrderBase = 100, disableSelectionOrder = true })
		ExpectFunction(t["item-1"].selectionOrder).toBeNil()
	end)
	ItFunction("SHOULD cut the items at maxItemsToShow and append the overflow item", function()
		-- upvalues: createItem (upval), renderCarousel (upval), createItems (upval), ExpectFunction (upval)
		local Item = createItem(9)
		Item.props.testId = "overflow"
		local RenderCarouselResult = renderCarousel({
			maxItemsToShow = 2,
			items = createItems(4),
			overflowItem = Item
		})
		ExpectFunction(RenderCarouselResult.queryByTestId("item-1")).never.toBeNil()
		ExpectFunction(RenderCarouselResult.queryByTestId("item-2")).never.toBeNil()
		ExpectFunction(RenderCarouselResult.queryByTestId("item-3")).toBeNil()
		ExpectFunction(RenderCarouselResult.queryByTestId("overflow")).never.toBeNil()
	end)
	ItFunction("SHOULD report an item without componentType with its error context", function()
		-- upvalues: renderCarousel (upval), createItem (upval), ExpectFunction (upval)
		local RenderCarouselResult, RenderCarouselResult2 = renderCarousel({
			items = {
				createItem(1),
				{
					__isClientBinding = true,
					errorContext = {
						fullName = "Home.Feed.Collection.Unknown[456]",
						rctPath = "Feed.Collection.Unknown",
						templateId = "unknown-template"
					}
				}
			}
		})
		ExpectFunction(RenderCarouselResult.queryByTestId("item-1")).never.toBeNil()
		ExpectFunction(RenderCarouselResult2.sduiContext.dependencies.logger.reportError).toHaveBeenCalledWith("NilComponentType", {
			componentType = "CollectionCarousel",
			message = "Nil componentType in CollectionCarousel.renderItem at index 2",
			fullName = "Home.Feed.Collection.Unknown[456]",
			rctPath = "Feed.Collection.Unknown",
			templateId = "unknown-template",
			name = ExpectFunction.any("string")
		}, "Home")
	end)
	ItFunction("SHOULD hand the header the collection's local props", function()
		-- upvalues: v2 (upval), renderCarousel (upval), ExpectFunction (upval)
		local Props = nil
		
		v2 = function(p2)
			-- upvalues: Props (ref)
			Props = p2
			
			return nil
		end
		
		renderCarousel({
			startRow = 3,
			index = 2,
			headerComponent = {
				__isClientBinding = true,
				componentType = "Text",
				props = {}
			}
		})
		ExpectFunction(Props.sideMargin).toBe(0)
		ExpectFunction(Props.startRow).toBe(3)
		ExpectFunction(Props.index).toBe(2)
	end)
end)