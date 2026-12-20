local Parent = script:FindFirstAncestor("SduiCollections").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local PageCarouselFunction = require(Parent.Dev.CollectionViewsDev.View.React.pagedCarouselProblems).pageCarousel
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SduiCollectionCarouselModule = require(Parent.SduiCollections.Components.SduiCollectionCarousel)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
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

local function Tile(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, { testId = p1.testId, Size = UDim2.fromScale(1, 1) })
end

local function item(p1)
	-- upvalues: Jest (copy)
	return {
		__isClientBinding = true,
		componentType = "View",
		props = { testId = `tile-{p1}` },
		analyticsData = { componentType = "View", id = `{p1}` },
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
end

ItFunction("SHOULD draw every tile in view with its content, at its slot, on every frame of the arrow pages", function()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Tile (copy), Jest (copy), item (copy), CreateViewModelParentModule (copy), List (copy), SduiCollectionCarouselModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), WaitForLayoutModule (copy), PageCarouselFunction (copy), ExpectFunction (copy)
	Callback({ viewport = Vector2.new(500, 800) })
	InstallTestEnvironmentModule()
	GetSduiNodeDefinitionsModule().register("View", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("View", function()
		-- upvalues: Tile (upval)
		return { component = Tile }
	end)
	local SduiContext = {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
	local Items = {}
	
	for i = 1, 16 do
		Items[i] = item(i)
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local ViewModel = ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, SignalsModule.createComputed(function()
		-- upvalues: SduiContext (copy), Items (copy)
		return {
			index = 1,
			title = "Title",
			sduiContext = SduiContext,
			analyticsContext = {
				analyticsData = { collectionId = 1 },
				ancestorAnalyticsData = {}
			},
			componentConfig = {
				__isClientBinding = true,
				componentType = "CollectionCarousel",
				props = {}
			},
			items = Items
		}
	end))(false)
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(500, 400) }, {
			Carousel = TypedReactModule.createElement(SduiCollectionCarouselModule.react(), { viewModel = ViewModel })
		})
	}))
	WaitForLayoutModule(RenderResult.container)
	local PageCarouselResult = PageCarouselFunction(ReactTestingLibraryModule.act, ViewModel.carousel(false), function(p1)
		-- upvalues: RenderResult (copy)
		return (RenderResult.queryByTestId(`tile-{p1}`))
	end, 16)
	ExpectFunction(table.concat(PageCarouselResult, "\n", 1, (math.min(#PageCarouselResult, 40)))).toBe("")
end, 30000)