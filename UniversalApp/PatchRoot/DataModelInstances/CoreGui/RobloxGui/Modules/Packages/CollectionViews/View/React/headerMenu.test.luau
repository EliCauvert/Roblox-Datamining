local Parent = script:FindFirstAncestor("CollectionViews").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local SignalsModule = require(Parent.Signals)
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local VariableItemWidthCarouselModule = require(Parent.CollectionViews.Components.VariableItemWidthCarousel)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback2 = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
local ItemDefinition = {
	name = "Cell",
	viewModel = function(_)
		return {}
	end
}

local function _(Id, Text)
	return {
		id = Id,
		text = Text,
		onActivated = function() end
	}
end

local _ = function(LayoutOrder, Size)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		Size = Size,
		LayoutOrder = LayoutOrder,
		key = `item-{LayoutOrder}`
	})
end

local list = {
	{
		name = "CollectionCarousel",
		definition = CollectionCarouselModule.definition(),
		view = CollectionCarouselModule.react,
		inputs = function()
			-- upvalues: ItemListOfModule (copy), ItemDefinition (copy)
			return {
				columnCount = 2,
				items = ItemListOfModule({ 1, 2 }),
				itemIdentity = function(_, p1): string
					return (tostring(p1))
				end,
				itemDefinition = ItemDefinition,
				itemInputs = function()
					return {}
				end,
				getItemHeight = function(): number
					return 50
				end
			}
		end,
		renderItem = function(_, LayoutOrder, Size)
			-- upvalues: TypedReactModule (copy), FoundationModule (copy)
			return TypedReactModule.createElement(FoundationModule.View, {
				Size = Size,
				LayoutOrder = LayoutOrder,
				key = `item-{LayoutOrder}`
			}), `item-{LayoutOrder}`
		end
	},
	{
		name = "VariableItemWidthCarousel",
		definition = VariableItemWidthCarouselModule.definition(),
		view = VariableItemWidthCarouselModule.react,
		inputs = function()
			-- upvalues: ItemListOfModule (copy), ItemDefinition (copy)
			return {
				itemHeight = 50,
				itemPadding = 10,
				items = ItemListOfModule({ 1, 2 }),
				itemIdentity = function(_, p1): string
					return (tostring(p1))
				end,
				itemDefinition = ItemDefinition,
				itemInputs = function()
					return {}
				end,
				calculateItemWidth = function(): number
					return 100
				end,
				scrollingFrameRef = { current = nil }
			}
		end,
		renderItem = function(_, LayoutOrder)
			-- upvalues: TypedReactModule (copy), FoundationModule (copy)
			return TypedReactModule.createElement(FoundationModule.View, {
				Size = UDim2.fromOffset(100, 50),
				LayoutOrder = LayoutOrder,
				key = `item-{LayoutOrder}`
			}), `item-{LayoutOrder}`
		end
	}
}
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function mount(p1, List1, XOffset, Frame)
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), List (copy), CreateViewModelParentModule (copy), TypedReactModule (copy), SignalsModule (copy), ActFunction (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local _, CallbackResult2 = Callback({ viewport = Vector2.new(XOffset or 500, 800) })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	table.insert(List, function()
		-- upvalues: AppShellModule (copy), CallbackResult2 (copy)
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame1 = Frame
	
	if Frame1 == nil then
		local Frame2 = Instance.new("Frame")
		Frame2.Size = UDim2.fromOffset(XOffset or 500, 600)
		Frame2.BackgroundTransparency = 1
		Frame2.Parent = ScreenGui
		Frame1 = Frame2
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
	local Flag = false
	
	local function disposeViewModels()
		-- upvalues: Flag (ref), ViewModelParentModule2 (copy)
		if not Flag then
			Flag = true
			ViewModelParentModule2()
		end
	end
	
	table.insert(List, disposeViewModels)
	local config = {
		shell = AppShellModule,
		viewModels = {},
		disposeViewModels = disposeViewModels
	}
	local List2 = {}
	local config1 = {
		Layout = TypedReactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder })
	}
	
	for LayoutOrder, value in List1 do
		local InputsResult = p1.inputs()
		InputsResult.testId = `carousel-{LayoutOrder}`
		
		for i, value1 in value do
			InputsResult[i] = value1
		end
		local Signal, Signal2 = SignalsModule.createSignal(InputsResult)
		local ViewModel = ViewModelParentModule.createChild(p1.definition, Signal)(false)
		table.insert(config.viewModels, ViewModel)
		table.insert(List2, function(List)
			-- upvalues: InputsResult (copy), ActFunction (upval), Signal2 (copy)
			local Copy = table.clone(InputsResult)
			
			for i, value in List do
				Copy[i] = value
			end
			ActFunction(function()
				-- upvalues: Signal2 (upval), Copy (copy)
				Signal2(Copy)
			end)
		end)
		config1[`Carousel{LayoutOrder}`] = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = LayoutOrder
		}, {
			Carousel = TypedReactModule.createElement(p1.view(), { viewModel = ViewModel, renderItem = p1.renderItem })
		})
	end
	function config.set(p2, p3)
		-- upvalues: List2 (copy)
		List2[p2](p3)
	end
	
	config.result = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame1 }, {
		Root = TypedReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 0) }, config1)
	}), { container = Frame1 })
	
	return config
end

local _ = function(p2)
	return p2.result.queryAllByTestId("--foundation-icon-button")
end

for _, value in list do
	DescribeFunction(`{value.name} header menu`, function()
		-- upvalues: ItFunction (copy), mount (copy), value (copy), ExpectFunction (copy), WaitForLayoutModule (copy), Callback1 (copy), Callback2 (copy), ReactTestingLibraryModule (copy), FindLayoutShiftModule (copy), List (copy), ActFunction (copy)
		ItFunction("draws no button for an absent or an empty headerMenuItems, and one for a list", function()
			-- upvalues: mount (upval), value (upval), ExpectFunction (upval)
			local MountResult = mount(value, {
				{ title = "Games", subtitle = "Recommended" },
				{
					title = "Games",
					subtitle = "Recommended",
					headerMenuItems = {}
				},
				{
					title = "Games",
					subtitle = "Recommended",
					headerMenuItems = {
						{
							id = 1,
							text = "Settings",
							onActivated = function() end
						}
					}
				}
			})
			ExpectFunction(#MountResult.result.queryAllByTestId("--foundation-icon-button")).toBe(1)
			ExpectFunction(MountResult.viewModels[1].headerMenu(false)).toBeNil()
			ExpectFunction(MountResult.viewModels[2].headerMenu(false)).toBeNil()
			ExpectFunction(MountResult.viewModels[3].headerMenu(false)).never.toBeNil()
		end)
		ItFunction("follows the list as it arrives and empties", function()
			-- upvalues: mount (upval), value (upval), ExpectFunction (upval)
			local MountResult = mount(value, { { title = "Games", subtitle = "Recommended" } })
			ExpectFunction(#MountResult.result.queryAllByTestId("--foundation-icon-button")).toBe(0)
			MountResult.set(1, {
				headerMenuItems = {
					{
						id = 1,
						text = "Settings",
						onActivated = function() end
					}
				}
			})
			ExpectFunction(#MountResult.result.queryAllByTestId("--foundation-icon-button")).toBe(1)
			MountResult.set(1, { headerMenuItems = {} })
			ExpectFunction(#MountResult.result.queryAllByTestId("--foundation-icon-button")).toBe(0)
		end)
		ItFunction("gives each header its own menu: opening one closes the other, and each has its own key", function()
			-- upvalues: mount (upval), value (upval), WaitForLayoutModule (upval), ExpectFunction (upval), Callback1 (upval), Callback2 (upval)
			local MountResult = mount(value, {
				{
					title = "A",
					headerMenuItems = {
						{
							id = 1,
							text = "First",
							onActivated = function() end
						}
					}
				},
				{
					title = "B",
					headerMenuItems = {
						{
							id = 2,
							text = "Second",
							onActivated = function() end
						},
						{
							id = 3,
							text = "Third",
							onActivated = function() end
						}
					}
				}
			})
			WaitForLayoutModule(MountResult.result.container)
			local FoundationIconButton = MountResult.result.queryAllByTestId("--foundation-icon-button")
			ExpectFunction(#FoundationIconButton).toBe(2)
			table.sort(FoundationIconButton, function(A, B): boolean
				return A.AbsolutePosition.Y < B.AbsolutePosition.Y
			end)
			Callback1(FoundationIconButton[1])
			local OpenKeyResult = MountResult.shell.tethered.openKey(false)
			ExpectFunction(OpenKeyResult).never.toBeNil()
			Callback2(function()
				-- upvalues: ExpectFunction (upval), MountResult (copy)
				ExpectFunction(#MountResult.result.getAllByTestId("--foundation-menu-item")).toBe(1)
			end)
			Callback1(FoundationIconButton[2])
			local OpenKeyResult1 = MountResult.shell.tethered.openKey(false)
			ExpectFunction(OpenKeyResult1).never.toBeNil()
			ExpectFunction(OpenKeyResult1).never.toBe(OpenKeyResult)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), MountResult (copy)
				ExpectFunction(#MountResult.result.getAllByTestId("--foundation-menu-item")).toBe(2)
			end)
		end)
		ItFunction("builds no menu when the collection has no header", function()
			-- upvalues: mount (upval), value (upval), ExpectFunction (upval)
			local MountResult = mount(value, {
				{
					headerMenuItems = {
						{
							id = 1,
							text = "Settings",
							onActivated = function() end
						}
					}
				}
			})
			ExpectFunction(MountResult.viewModels[1].header(false)).toBeNil()
			ExpectFunction(MountResult.viewModels[1].headerMenu(false)).toBeNil()
			ExpectFunction(#MountResult.result.queryAllByTestId("--foundation-icon-button")).toBe(0)
		end)
		ItFunction("is as tall with a menu as without, with and without a subtitle row, at every width", function()
			-- upvalues: mount (upval), value (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
			for _, value1 in { 320, 500, 1200 } do
				for _, value2 in { "Recommended", false } do
					local config = { title = "Games", subtitle = value2 or nil }
					local MountResult = mount(value, { config }, value1)
					WaitForLayoutModule(MountResult.result.container)
					local Y = MountResult.result.getByTestId("carousel-1").AbsoluteSize.Y
					ReactTestingLibraryModule.cleanup()
					local Copy = table.clone(config)
					Copy.headerMenuItems = {
						{
							id = 1,
							text = "Settings",
							onActivated = function() end
						}
					}
					local MountResult1 = mount(value, { Copy }, value1)
					WaitForLayoutModule(MountResult1.result.container)
					ExpectFunction(#MountResult1.result.queryAllByTestId("--foundation-icon-button")).toBe(1)
					ExpectFunction(MountResult1.result.getByTestId("carousel-1").AbsoluteSize.Y).toBe(Y)
					ReactTestingLibraryModule.cleanup()
				end
			end
		end)
		ItFunction("draws its first frame where it ends up, with a menu, at every width", function()
			-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), List (upval), mount (upval), value (upval), ActFunction (upval)
			ExpectFunction(FindLayoutShiftModule(function(XOffset)
				-- upvalues: List (upval), mount (upval), value (upval)
				local ScreenGui = Instance.new("ScreenGui")
				ScreenGui.Parent = game:GetService("CoreGui")
				table.insert(List, function()
					-- upvalues: ScreenGui (copy)
					ScreenGui:Destroy()
				end)
				local Frame = Instance.new("Frame")
				Frame.Size = UDim2.fromOffset(XOffset, 600)
				Frame.BackgroundTransparency = 1
				Frame.Parent = ScreenGui
				mount(value, {
					{
						title = "Games",
						subtitle = "Recommended",
						headerMenuItems = {
							{
								id = 1,
								text = "Settings",
								onActivated = function() end
							}
						}
					}
				}, XOffset, Frame)
				
				return Frame
			end, { widths = { 320, 1200 }, act = ActFunction })).toEqual({})
		end)
	end)
end
DescribeFunction("CollectionGrid header menu", function()
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), CollectionGridModule (copy), ItemListOfModule (copy), ItemDefinition (copy), ItFunction (copy), ExpectFunction (copy)
	local function createGrid(Tbl)
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), List (upval), SignalsModule (upval), CollectionGridModule (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local Signal, Signal2 = SignalsModule.createSignal(Tbl)
		
		return ViewModelParentModule.createChild(CollectionGridModule.definition(), Signal)(false), function(List)
			-- upvalues: Tbl (copy), Signal2 (copy)
			local Copy = table.clone(Tbl)
			
			for i, value in List do
				Copy[i] = value
			end
			Signal2(Copy)
		end
	end
	
	local function gridInputs()
		-- upvalues: ItemListOfModule (upval), ItemDefinition (upval)
		return {
			columnCount = 2,
			title = "Games",
			items = ItemListOfModule({ 1, 2 }),
			getItemHeight = function(): number
				return 2
			end,
			itemIdentity = function(p2): string
				return (tostring(p2))
			end,
			itemDefinition = ItemDefinition,
			itemInputs = function()
				return {}
			end
		}
	end
	
	ItFunction("exposes a menu only while headerMenuItems is a non-empty list", function()
		-- upvalues: createGrid (copy), gridInputs (copy), ExpectFunction (upval)
		local Grid, Grid2 = createGrid((gridInputs()))
		ExpectFunction(Grid.headerMenu(false)).toBeNil()
		Grid2({ headerMenuItems = {} })
		ExpectFunction(Grid.headerMenu(false)).toBeNil()
		Grid2({
			headerMenuItems = {
				{
					id = 1,
					text = "Settings",
					onActivated = function() end
				}
			}
		})
		ExpectFunction(Grid.headerMenu(false)).never.toBeNil()
		Grid2({ headerMenuItems = {} })
		ExpectFunction(Grid.headerMenu(false)).toBeNil()
	end)
end)
DescribeFunction("collection header menu node budget", function()
	-- upvalues: CountOwnNodesModule (copy), Callback (copy), GetMainCollectionLayoutStoreModule (copy), GetCompositionLayoutModule (copy), CreateViewModelParentModule (copy), List (copy), list (copy), ItemListOfModule (copy), ItemDefinition (copy), CollectionGridModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function measure(Definition, Base, p2)
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), GetMainCollectionLayoutStoreModule (upval), GetCompositionLayoutModule (upval), CreateViewModelParentModule (upval), List (upval)
		return CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), GetMainCollectionLayoutStoreModule (upval), GetCompositionLayoutModule (upval), CreateViewModelParentModule (upval), List (upval), Base (copy), p2 (copy), Definition (copy)
			Callback({ viewport = Vector2.new(500, 800) })
			GetMainCollectionLayoutStoreModule()
			GetCompositionLayoutModule()
			local v1, v2 = CreateViewModelParentModule()
			table.insert(List, v2)
			local Copy = table.clone(Base)
			
			for i, value in p2 do
				Copy[i] = value
			end
			local Copy1 = table.clone(Definition)
			
			if p3 then
				function Copy1.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v1 (copy), Copy1 (copy), Copy (copy)
				v1.createChild(Copy1, function()
					-- upvalues: Copy (upval)
					return Copy
				end)(false)
			end
		end)
	end
	
	local config = {
		CollectionCarousel = {
			bare = { signals = 16, computeds = 13, effects = 7 },
			titled = { signals = 17, computeds = 14, effects = 8 }
		},
		VariableItemWidthCarousel = {
			bare = { signals = 15, computeds = 7, effects = 3 },
			titled = { signals = 16, computeds = 8, effects = 4 }
		},
		CollectionGrid = {
			bare = { signals = 18, computeds = 11, effects = 1 },
			titled = { signals = 19, computeds = 12, effects = 2 }
		}
	}
	
	local function bases()
		-- upvalues: list (upval), ItemListOfModule (upval), ItemDefinition (upval), CollectionGridModule (upval)
		local InputsResult = list[1].inputs()
		local InputsResult1 = list[2].inputs()
		local Base = {
			columnCount = 2,
			items = ItemListOfModule({}),
			getItemHeight = function(): number
				return 2
			end,
			itemIdentity = function(_, p3): string
				return (tostring(p3))
			end,
			itemDefinition = ItemDefinition,
			itemInputs = function()
				return {}
			end
		}
		InputsResult.items = ItemListOfModule({})
		InputsResult1.items = ItemListOfModule({})
		
		return {
			CollectionCarousel = { definition = list[1].definition, base = InputsResult },
			VariableItemWidthCarousel = { definition = list[2].definition, base = InputsResult1 },
			CollectionGrid = {
				definition = CollectionGridModule.definition(),
				base = Base
			}
		}
	end
	
	local config1 = {
		CollectionCarousel = true,
		VariableItemWidthCarousel = true
	}
	
	for i, value in config do
		ItFunction(`SHOULD add only the menu child's nodes for a closed menu on a {i}, under lua-apps' hooks`, function()
			-- upvalues: bases (copy), i (copy), CountOwnNodesModule (upval), Callback (upval), GetMainCollectionLayoutStoreModule (upval), GetCompositionLayoutModule (upval), CreateViewModelParentModule (upval), List (upval), value (copy), ExpectFunction (upval), config1 (copy)
			local BasesResultEntry = bases()[i]
			local Definition = BasesResultEntry.definition
			local Base = BasesResultEntry.base
			local config = {
				title = "Games",
				subtitle = "Recommended",
				headerMenuItems = {
					{
						id = 1,
						text = "Settings",
						onActivated = function() end
					}
				}
			}
			local CountOwnNodesModuleResult = CountOwnNodesModule(function(p3)
				-- upvalues: Callback (upval), GetMainCollectionLayoutStoreModule (upval), GetCompositionLayoutModule (upval), CreateViewModelParentModule (upval), List (upval), Base (copy), config (copy), Definition (copy)
				Callback({ viewport = Vector2.new(500, 800) })
				GetMainCollectionLayoutStoreModule()
				GetCompositionLayoutModule()
				local v1, v2 = CreateViewModelParentModule()
				table.insert(List, v2)
				local Copy = table.clone(Base)
				
				for i, value in config do
					Copy[i] = value
				end
				local Copy1 = table.clone(Definition)
				
				if p3 then
					function Copy1.viewModel()
						return {}
					end
				end
				return function()
					-- upvalues: v1 (copy), Copy1 (copy), Copy (copy)
					v1.createChild(Copy1, function()
						-- upvalues: Copy (upval)
						return Copy
					end)(false)
				end
			end)
			local config2 = {
				signals = CountOwnNodesModuleResult.signals - value.titled.signals,
				computeds = CountOwnNodesModuleResult.computeds - value.titled.computeds,
				effects = CountOwnNodesModuleResult.effects - value.titled.effects
			}
			ExpectFunction(config2).toEqual({
				signals = 1,
				effects = 0,
				computeds = 0 + (if config1[i] then 1 else 0)
			})
			ExpectFunction(config2.signals).toBeLessThanOrEqual(5)
			ExpectFunction(config2.computeds).toBeLessThanOrEqual(7)
			ExpectFunction(config2.effects).toBeLessThanOrEqual(4)
		end)
	end
	for i1, value1 in config do
		ItFunction(`SHOULD build no node more than before for a {i1} without a menu`, function()
			-- upvalues: bases (copy), i1 (copy), ExpectFunction (upval), measure (copy), value1 (copy)
			local BasesResultEntry = bases()[i1]
			ExpectFunction(measure(BasesResultEntry.definition, BasesResultEntry.base, {})).toEqual(value1.bare)
			ExpectFunction(measure(BasesResultEntry.definition, BasesResultEntry.base, { title = "Games", subtitle = "Recommended" })).toEqual(value1.titled)
			ExpectFunction(measure(BasesResultEntry.definition, BasesResultEntry.base, {
				title = "Games",
				subtitle = "Recommended",
				headerMenuItems = {}
			})).toEqual(value1.titled)
		end)
	end
end)