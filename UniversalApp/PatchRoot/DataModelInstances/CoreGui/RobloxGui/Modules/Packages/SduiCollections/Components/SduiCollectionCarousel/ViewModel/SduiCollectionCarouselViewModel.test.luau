local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local SduiCollectionCarouselModule = require(Parent.SduiCollections.Components.SduiCollectionCarousel)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local SduiCollectionAnalyticsBuilderModule = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local Signal, Signal2 = SignalsModule.createSignal(0)
local config = { live = 0 }
local Tbl = {}
local Tbl1 = {}
local Component = {
	name = "AttachProbe",
	viewModel = function(p1)
		-- upvalues: SignalsModule (copy), config (copy), Tbl (copy), Tbl1 (copy), Signal (copy)
		local Signal1, Signal2 = SignalsModule.createSignal(false)
		p1.whileAttached(function(p2)
			-- upvalues: config (upval), p1 (copy), Tbl (upval), Tbl1 (upval), Signal (upval)
			config.live += 1
			local Index = p1.inputs(false).index
			Tbl[Index] = (Tbl[Index] or 0) + 1
			p2.onDispose(function()
				-- upvalues: config (upval)
				config.live -= 1
			end)
			p2.effect(function(p3)
				-- upvalues: p1 (upval), Tbl1 (upval), Signal (upval)
				local Index = p1.inputs(false).index
				Tbl1[Index] = Tbl1[Index] or {}
				table.insert(Tbl1[Index], Signal(p3))
			end)
		end)
		
		return {
			index = p1.inputs(false).index,
			expanded = Signal1,
			setExpanded = Signal2,
			attached = p1.attached
		}
	end
}

local function _()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), Component (copy)
	GetSduiNodeDefinitionsModule().register("AttachProbe", function()
		-- upvalues: InputsMappingFunction (upval), Component (upval)
		return {
			mapping = InputsMappingFunction({
				component = Component,
				inputs = function(p1, p2)
					return { index = p1.props(p2).index }
				end
			})
		}
	end)
end

DescribeFunction("CollectionCarousel attach", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), Component (copy), config (copy), Tbl (copy), Tbl1 (copy), Signal2 (copy), CreateViewModelParentModule (copy), SduiCollectionCarouselModule (copy), SignalsModule (copy), GetFunction (copy), ExpectFunction (copy)
	ItFunction("keeps a scrolled-out item with its state, disconnects its work, and re-syncs it on return", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), Component (upval), config (upval), Tbl (upval), Tbl1 (upval), Signal2 (upval), CreateViewModelParentModule (upval), SduiCollectionCarouselModule (upval), SignalsModule (upval), GetFunction (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		GetSduiNodeDefinitionsModule().register("AttachProbe", function()
			-- upvalues: InputsMappingFunction (upval), Component (upval)
			return {
				mapping = InputsMappingFunction({
					component = Component,
					inputs = function(p1, p2)
						return { index = p1.props(p2).index }
					end
				})
			}
		end)
		config.live = 0
		table.clear(Tbl)
		table.clear(Tbl1)
		Signal2(0)
		local Items = {}
		
		for _ = 1, 60 do
			table.insert(Items, {
				componentType = "AttachProbe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = function() end }
			})
		end
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local CarouselResult = ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, (SignalsModule.createSignal({
			index = 1,
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "CollectionCarousel",
				props = {},
				analyticsContext = {}
			},
			items = Items
		})))(false).carousel(false)
		local NewX = CarouselResult.itemSize(false)(false).X + CarouselResult.gutter(false)(false)
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.CanvasSize = UDim2.fromOffset(NewX * 60, 0)
		CarouselResult.onScrollingFrameChanged(ScrollFrame)
		local GetResult = GetFunction()
		
		local function probeOf(Index)
			-- upvalues: GetResult (copy)
			local ViewModel = nil
			
			local function walk(Component)
				-- upvalues: Index (copy), ViewModel (ref), walk (copy)
				if Component.name == "AttachProbe" and Component.viewModel.index == Index then
					ViewModel = Component.viewModel
				end
				for _, child in Component.children do
					walk(child)
				end
			end
			
			for _, Component in GetResult.roots() do
				if Component.name == "AttachProbe" and Component.viewModel.index == Index then
					ViewModel = Component.viewModel
				end
				for _, child in Component.children do
					walk(child)
				end
			end
			return ViewModel
		end
		
		ExpectFunction(CarouselResult.window(false)(false).startingIndex).toBe(1)
		ExpectFunction(CarouselResult.window(false)(false).endingIndex).toBeLessThan(60)
		local ProbeOfResult = probeOf(1)
		ProbeOfResult.setExpanded(true)
		ExpectFunction(ProbeOfResult.attached(false)).toBe(true)
		local Live = config.live
		ExpectFunction(Live).toBeGreaterThan(0)
		ExpectFunction(Tbl1[1]).toEqual({ 0 })
		ScrollFrame.CanvasPosition = Vector2.new(NewX * 30, 0)
		task.wait()
		ExpectFunction(CarouselResult.window(false)(false).startingIndex).toBeGreaterThan(1)
		ExpectFunction((probeOf(1))).toBe(ProbeOfResult)
		ExpectFunction(ProbeOfResult.attached(false)).toBe(false)
		ExpectFunction(ProbeOfResult.expanded(false)).toBe(true)
		ExpectFunction(config.live).toBe(Live)
		ExpectFunction(Tbl[1]).toBe(1)
		Signal2(5)
		ExpectFunction(Tbl1[1]).toEqual({ 0 })
		ScrollFrame.CanvasPosition = Vector2.new(0, 0)
		task.wait()
		ExpectFunction((probeOf(1))).toBe(ProbeOfResult)
		ExpectFunction(ProbeOfResult.attached(false)).toBe(true)
		ExpectFunction(ProbeOfResult.expanded(false)).toBe(true)
		ExpectFunction(Tbl1[1]).toEqual({ 0, 5 })
		ExpectFunction(config.live).toBe(Live)
		ExpectFunction(Tbl[1]).toBe(2)
		ViewModelParentModule2()
		ExpectFunction(config.live).toBe(0)
	end)
end)
DescribeFunction("CollectionCarousel layout inputs", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), SduiCollectionCarouselModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD hand the carousel its layout order and automatic size", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SduiCollectionCarouselModule (upval), SignalsModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local CarouselResult = ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, (SignalsModule.createSignal({
			index = 1,
			layoutOrder = 3,
			itemHeightMode = "Uniform",
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "CollectionCarousel",
				props = {},
				analyticsContext = {}
			},
			items = {}
		})))(false).carousel(false)
		ExpectFunction(CarouselResult.LayoutOrder(false)).toBe(3)
		ExpectFunction(CarouselResult.AutomaticSize(false)).toBe(Enum.AutomaticSize.Y)
		ViewModelParentModule2()
	end)
end)
DescribeFunction("CollectionCarousel analytics context", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), SduiCollectionCarouselModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD install getCollectionData on a client-binding context before any impression is sent", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SduiCollectionCarouselModule (upval), SignalsModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local AnalyticsContext = {}
		ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, (SignalsModule.createSignal({
			index = 1,
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			analyticsContext = AnalyticsContext,
			componentConfig = {
				__isClientBinding = true,
				componentType = "CollectionCarousel",
				props = {},
				analyticsContext = {}
			},
			items = {}
		})))(false)
		ExpectFunction(AnalyticsContext:getCollectionData().totalNumberOfItems).toBe(0)
		ViewModelParentModule2()
	end)
end)
DescribeFunction("CollectionCarousel item node inputs", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), CreateViewModelParentModule (copy), SignalsModule (copy), SduiCollectionCarouselModule (copy), GetFunction (copy), ExpectFunction (copy)
	ItFunction("SHOULD give a mounted item the new selection order WHEN only the selection order base changes", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval), SignalsModule (upval), SduiCollectionCarouselModule (upval), GetFunction (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		local Component = {
			name = "OrderProbe",
			viewModel = function(p1)
				return {
					selectionOrder = function(p2)
						-- upvalues: p1 (copy)
						return p1.inputs(p2).selectionOrder
					end
				}
			end
		}
		GetSduiNodeDefinitionsModule().register("OrderProbe", function()
			-- upvalues: InputsMappingFunction (upval), Component (copy)
			return {
				mapping = InputsMappingFunction({
					component = Component,
					inputs = function(p1, p2)
						return { selectionOrder = p1.props(p2).selectionOrder }
					end
				})
			}
		end)
		local Items = {
			{
				componentType = "OrderProbe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = function() end }
			}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local Signal, Signal2 = SignalsModule.createSignal({
			index = 1,
			selectionOrderBase = 10,
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "CollectionCarousel",
				props = {},
				analyticsContext = {}
			},
			items = Items
		})
		ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, Signal)(false).carousel(false).onScrollingFrameChanged((Instance.new("ScrollingFrame")))
		
		local function orderProbe()
			-- upvalues: GetFunction (upval)
			local ViewModel = nil
			
			local function walk(Component)
				-- upvalues: ViewModel (ref), walk (copy)
				if Component.name == "OrderProbe" then
					ViewModel = Component.viewModel
				end
				for _, child in Component.children do
					walk(child)
				end
			end
			
			for _, Component in GetFunction().roots() do
				if Component.name == "OrderProbe" then
					ViewModel = Component.viewModel
				end
				for _, child in Component.children do
					walk(child)
				end
			end
			return ViewModel
		end
		
		ExpectFunction(orderProbe().selectionOrder(false)).toBe(11)
		local Copy = table.clone((Signal(false)))
		Copy.selectionOrderBase = 20
		Signal2(Copy)
		ExpectFunction(orderProbe().selectionOrder(false)).toBe(21)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD NOT build the item nodes' inputs again WHEN only a field they do not read changes", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval), SignalsModule (upval), SduiCollectionCarouselModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		local Count = 0
		local Component = {
			name = "CountProbe",
			viewModel = function(p1)
				return {
					selectionOrder = function(p2)
						-- upvalues: p1 (copy)
						return p1.inputs(p2).selectionOrder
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
						
						return { selectionOrder = p1.props(p2).selectionOrder }
					end
				})
			}
		end)
		local Items = {
			{
				componentType = "CountProbe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = function() end }
			}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local Signal, Signal2 = SignalsModule.createSignal({
			index = 1,
			selectionOrderBase = 10,
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "CollectionCarousel",
				props = {},
				analyticsContext = {}
			},
			items = Items
		})
		ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, Signal)(false).carousel(false).onScrollingFrameChanged(Instance.new("ScrollingFrame"))
		local Count1: number = Count
		ExpectFunction(Count1).toBeGreaterThan(0)
		local Copy = table.clone((Signal(false)))
		Copy.index = 2
		Signal2(Copy)
		ExpectFunction(Count).toBe(Count1)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD NOT build the item nodes' inputs again WHEN the list is cut by maxItemsToShow and only a field they do not read changes", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval), SignalsModule (upval), SduiCollectionCarouselModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		local Count = 0
		local Component = {
			name = "CountProbe",
			viewModel = function(p1)
				return {
					selectionOrder = function(p2)
						-- upvalues: p1 (copy)
						return p1.inputs(p2).selectionOrder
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
						
						return { selectionOrder = p1.props(p2).selectionOrder }
					end
				})
			}
		end)
		
		local function config()
			return {
				componentType = "CountProbe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = function() end }
			}
		end
		
		local Items = { config(), config(), (config()) }
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local Signal, Signal2 = SignalsModule.createSignal({
			index = 1,
			maxItemsToShow = 2,
			selectionOrderBase = 10,
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "CollectionCarousel",
				props = {},
				analyticsContext = {}
			},
			items = Items
		})
		ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, Signal)(false).carousel(false).onScrollingFrameChanged(Instance.new("ScrollingFrame"))
		local Count1: number = Count
		ExpectFunction(Count1).toBeGreaterThan(0)
		local Copy = table.clone((Signal(false)))
		Copy.index = 2
		Signal2(Copy)
		ExpectFunction(Count).toBe(Count1)
		ViewModelParentModule2()
	end)
end)
DescribeFunction("CollectionCarousel item impressions data", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), SduiCollectionAnalyticsBuilderModule (copy), CreateViewModelParentModule (copy), SignalsModule (copy), SduiCollectionCarouselModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold exact data for the items with a node only, and build it again WHEN the context changes", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), SduiCollectionAnalyticsBuilderModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), SduiCollectionCarouselModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		GetSduiNodeDefinitionsModule().register("PlainImpressionProbe", function()
			return {}
		end)
		local BuildAndValidateItemAnalyticsDataFunction = SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData
		local t = {}
		local t1 = {}
		local t2 = {}
		
		function SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData(...)
			-- upvalues: t (copy), t1 (copy), t2 (copy), BuildAndValidateItemAnalyticsDataFunction (copy)
			local Selected = select(4, ...)
			local ItemPosition = Selected.itemPosition
			t[ItemPosition] = (t[ItemPosition] or 0) + 1
			t1[ItemPosition] = select(1, ...)
			t2[ItemPosition] = table.clone(Selected)
			
			return BuildAndValidateItemAnalyticsDataFunction(...)
		end
		
		local Items = {}
		
		for _ = 1, 60 do
			table.insert(Items, {
				componentType = "PlainImpressionProbe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = function() end }
			})
		end
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local SduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}
		local Signal, Signal2 = SignalsModule.createSignal({
			index = 1,
			sduiContext = SduiContext,
			analyticsContext = {},
			componentConfig = {
				componentType = "CollectionCarousel",
				props = {},
				analyticsContext = {}
			},
			items = Items
		})
		local CarouselResult = ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, Signal)(false).carousel(false)
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.CanvasSize = UDim2.fromOffset((CarouselResult.itemSize(false)(false).X + CarouselResult.gutter(false)(false)) * 60, 0)
		CarouselResult.onScrollingFrameChanged(ScrollFrame)
		local List = {}
		
		for i in t do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(#List > 0 and #List < 60).toBe(true)
		
		for _, ItemPosition in List do
			ExpectFunction(t2[ItemPosition]).toEqual({
				itemComponentType = "PlainImpressionProbe",
				componentType = "PlainImpressionProbe",
				itemPosition = ItemPosition
			})
			ExpectFunction(t1[ItemPosition]).toBe(SduiContext)
		end
		local SduiContext1 = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}
		local Copy = table.clone((Signal(false)))
		Copy.sduiContext = SduiContext1
		Signal2(Copy)
		
		for i1 in t do
			ExpectFunction(table.find(List, i1) ~= nil).toBe(true)
		end
		for _, Item in List do
			ExpectFunction({ item = Item, builds = t[Item] }).toEqual({ builds = 2, item = Item })
			ExpectFunction(t1[Item]).toBe(SduiContext1)
		end
		SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData = BuildAndValidateItemAnalyticsDataFunction
		ViewModelParentModule2()
	end)
end)