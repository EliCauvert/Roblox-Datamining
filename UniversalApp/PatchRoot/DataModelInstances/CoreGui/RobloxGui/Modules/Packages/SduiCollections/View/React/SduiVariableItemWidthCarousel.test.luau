local Parent = script:FindFirstAncestor("SduiCollections").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SduiVariableItemWidthCarouselModule = require(Parent.SduiCollections.Components.SduiVariableItemWidthCarousel)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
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

local function ItemProbe(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, { testId = p1.testId, Size = UDim2.fromOffset(120, 40) })
end

local function item(p1)
	-- upvalues: Jest (copy)
	return {
		__isClientBinding = true,
		componentType = "View",
		props = { testId = `item-{p1}` },
		analyticsData = { componentType = "View", id = `{p1}` },
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
end

local function mount(X, Container)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), ItemProbe (copy), Jest (copy), item (copy), CreateViewModelParentModule (copy), List (copy), SduiVariableItemWidthCarouselModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	Callback({ viewport = Vector2.new(X, 600) })
	InstallTestEnvironmentModule()
	GetSduiNodeDefinitionsModule().register("View", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("View", function()
		-- upvalues: ItemProbe (upval)
		return { component = ItemProbe }
	end)
	local SduiContext = {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
	local Items = {
		[1] = item(1),
		[2] = item(2),
		[3] = item(3),
		[4] = item(4),
		[5] = item(5),
		[6] = item(6)
	}
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(X, 400) }, {
			Carousel = TypedReactModule.createElement(SduiVariableItemWidthCarouselModule.react(), {
				viewModel = ViewModelParentModule.createChild(SduiVariableItemWidthCarouselModule.definition, SignalsModule.createComputed(function()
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
							componentType = "VariableItemWidthCarousel",
							props = {}
						},
						items = Items
					}
				end))(false)
			})
		})
	}), { container = Container })
end

DescribeFunction("VariableItemWidthCarousel first frame", function()
	-- upvalues: ItFunction (copy), List (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), mount (copy), ReactTestingLibraryModule (copy)
	ItFunction("draws its row where it ends up, at every width", function()
		-- upvalues: List (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), mount (upval), ReactTestingLibraryModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		ExpectFunction(FindLayoutShiftModule(function(XOffset)
			-- upvalues: ScreenGui (copy), mount (upval)
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(XOffset, 400)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			mount(XOffset, Frame)
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act
		})).toEqual({})
	end)
end)
DescribeFunction("VariableItemWidthCarousel layout inputs", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), List (copy), SduiVariableItemWidthCarouselModule (copy), SignalsModule (copy), Jest (copy), ExpectFunction (copy)
	ItFunction("SHOULD hand the carousel its layout order and position", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), List (upval), SduiVariableItemWidthCarouselModule (upval), SignalsModule (upval), Jest (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local CarouselResult = ViewModelParentModule.createChild(SduiVariableItemWidthCarouselModule.definition, (SignalsModule.createSignal({
			index = 1,
			layoutOrder = 5,
			sduiContext = {
				appPage = "Home",
				dependencies = { logger = { reportError = Jest.fn() } }
			},
			analyticsContext = {
				analyticsData = { collectionId = 1 },
				ancestorAnalyticsData = {}
			},
			componentConfig = {
				__isClientBinding = true,
				componentType = "VariableItemWidthCarousel",
				props = {}
			},
			items = {},
			position = UDim2.fromOffset(1, 2)
		})))(false).carousel(false)
		ExpectFunction(CarouselResult.LayoutOrder(false)).toBe(5)
		ExpectFunction(CarouselResult.Position(false)).toEqual(UDim2.fromOffset(1, 2))
	end)
end)
DescribeFunction("VariableItemWidthCarousel item nodes", function()
	-- upvalues: ItFunction (copy), List (copy), Callback (copy), InstallTestEnvironmentModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), ItemProbe (copy), Jest (copy), item (copy), CreateViewModelParentModule (copy), SignalsModule (copy), SduiVariableItemWidthCarouselModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy), InputsMappingFunction (copy)
	ItFunction("SHOULD NOT report an invalid item again WHEN only a field the item nodes do not read changes", function()
		-- upvalues: List (upval), Callback (upval), InstallTestEnvironmentModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), ItemProbe (upval), Jest (upval), item (upval), CreateViewModelParentModule (upval), SignalsModule (upval), SduiVariableItemWidthCarouselModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		GetSduiNodeDefinitionsModule().register("View", function()
			return {}
		end)
		GetSduiComponentViewsModule().register("View", function()
			-- upvalues: ItemProbe (upval)
			return { component = ItemProbe }
		end)
		local FnResult = Jest.fn()
		local SduiContext = {
			appPage = "Home",
			dataUpdatedTimestamp = 0,
			dependencies = {
				logger = { reportError = FnResult, reportCounter = Jest.fn() }
			}
		}
		local Items = {
			item(1),
			{
				__isClientBinding = true,
				props = {},
				analyticsContext = {}
			}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local Title, Title2 = SignalsModule.createSignal({
			index = 1,
			title = "Title",
			sduiContext = SduiContext,
			analyticsContext = {
				analyticsData = { collectionId = 1 },
				ancestorAnalyticsData = {}
			},
			componentConfig = {
				__isClientBinding = true,
				componentType = "VariableItemWidthCarousel",
				props = {}
			},
			items = Items
		})
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(800, 400) }, {
				Carousel = TypedReactModule.createElement(SduiVariableItemWidthCarouselModule.react(), {
					viewModel = ViewModelParentModule.createChild(SduiVariableItemWidthCarouselModule.definition, Title)(false)
				})
			})
		}), { container = ScreenGui })
		
		local function _(): number
			-- upvalues: FnResult (copy)
			local Count = 0
			
			for _, call in FnResult.mock.calls do
				if call[1] == "NilComponentType" then
					Count += 1
				end
			end
			return Count
		end
		
		local Count = 0
		
		for _, call in FnResult.mock.calls do
			if call[1] == "NilComponentType" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBeGreaterThan(0)
		local Copy = table.clone((Title(false)))
		Copy.title = "Another title"
		Title2(Copy)
		local Count1 = 0
		
		for _, call1 in FnResult.mock.calls do
			if call1[1] == "NilComponentType" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(Count)
	end)
	ItFunction("SHOULD NOT build the item nodes' inputs again WHEN only a field they do not read changes", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), Jest (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), SduiVariableItemWidthCarouselModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		local Count = 0
		local Component = {
			name = "CountProbe",
			viewModel = function(p1)
				return {
					title = function(p2)
						-- upvalues: p1 (copy)
						return p1.inputs(p2).title
					end
				}
			end
		}
		GetSduiNodeDefinitionsModule().register("CountProbe", function()
			-- upvalues: InputsMappingFunction (upval), Component (copy), Count (ref)
			return {
				mapping = InputsMappingFunction({
					component = Component,
					inputs = function(p1, p2)
						-- upvalues: Count (upval)
						Count += 1
						
						return { title = p1.props(p2).title }
					end
				})
			}
		end)
		local SduiContext = {
			appPage = "Home",
			dataUpdatedTimestamp = 0,
			dependencies = {
				logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
			}
		}
		local Items = {
			{
				__isClientBinding = true,
				componentType = "CountProbe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = Jest.fn() }
			}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local Title, Title2 = SignalsModule.createSignal({
			index = 1,
			title = "Title",
			sduiContext = SduiContext,
			analyticsContext = {
				analyticsData = { collectionId = 1 },
				ancestorAnalyticsData = {}
			},
			componentConfig = {
				__isClientBinding = true,
				componentType = "VariableItemWidthCarousel",
				props = {}
			},
			items = Items
		})
		ViewModelParentModule.createChild(SduiVariableItemWidthCarouselModule.definition, Title)(false).carousel(false).onScrollingFrameChanged(Instance.new("ScrollingFrame"))
		local Count1: number = Count
		ExpectFunction(Count1).toBeGreaterThan(0)
		local Copy = table.clone((Title(false)))
		Copy.title = "Another title"
		Title2(Copy)
		ExpectFunction(Count).toBe(Count1)
	end)
end)