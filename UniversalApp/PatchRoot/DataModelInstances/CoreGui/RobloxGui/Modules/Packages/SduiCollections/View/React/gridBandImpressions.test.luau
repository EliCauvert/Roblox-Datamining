local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FoundationModule = require(Parent.Foundation)
local CreatePulseModule = require(Parent.Pulse.createPulse)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ItemIndexOfModule = require(Parent.Dev.ImpressionsDev.itemIndexOf)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ActFunction = ReactTestingLibraryModule.act
local CollectionService = game:GetService("CollectionService")
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
Jest.mock(Parent.ServerConfiguredEvents.Collections.createCollectionImpressionSender, function()
	-- upvalues: List (copy)
	return function()
		-- upvalues: List (upval)
		return function()
			-- upvalues: List (upval)
			return function(Tbl)
				-- upvalues: List (upval)
				table.insert(List, table.clone(Tbl))
			end
		end
	end
end)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local GridBandRowModule = require(Parent.SduiCollections.View.React.ListRows.GridBandRow)

local function _(p1)
	-- upvalues: ActFunction (copy), StepFramesModule (copy)
	ActFunction(function()
		-- upvalues: StepFramesModule (upval), p1 (copy)
		StepFramesModule(4, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		p1.advance(2)
		StepFramesModule(4, "the engine's layout steps after the throttle", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
	end)
end

local function TileProbe()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromScale(1, 1) })
end

local List1 = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List1 (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List1 do
		value()
	end
	table.clear(List1)
	table.clear(List)
end)

local function flat()
	-- upvalues: List (copy)
	local List1 = {}
	
	for _, value in List do
		for _, value1 in value do
			table.insert(List1, value1)
		end
	end
	table.sort(List1)
	
	return List1
end

local function mount(X, p1)
	-- upvalues: Callback (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), GetSduiComponentViewsModule (copy), TileProbe (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), List1 (copy), CreatePulseModule (copy), CollectionItemSizeModule (copy), SduiCollectionGridModule (copy), SignalsModule (copy)
	local CallbackResult = Callback({ viewport = Vector2.new(X, 800) })
	CallbackResult.navigation.navigate("Home")
	GetSduiNodeDefinitionsModule().register("TileProbe", function()
		-- upvalues: InputsMappingFunction (upval)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = "TileProbe",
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
	GetSduiComponentViewsModule().register("TileProbe", function()
		-- upvalues: TileProbe (upval)
		return { component = TileProbe }
	end)
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app", entryKey = "entry" })
	table.insert(List1, ViewModelParentModule2)
	local Items = {}
	
	for i = 1, p1 do
		table.insert(Items, {
			componentType = "TileProbe",
			props = {},
			analyticsData = { tileType = "Game", universeId = i },
			analyticsContext = { setLocalAnalyticsData = function() end }
		})
	end
	local VerticalScrollingFrameRef = {
		current = nil,
		width = X,
		set = function() end
	}
	
	function VerticalScrollingFrameRef.set(Current)
		-- upvalues: VerticalScrollingFrameRef (copy)
		VerticalScrollingFrameRef.current = Current
	end
	
	local PulseModule = CreatePulseModule()
	
	return CallbackResult, ViewModelParentModule.createChild(SduiCollectionGridModule.definition, (SignalsModule.createSignal({
		index = 1,
		impressionsTag = "grid-impressions-tag",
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
		itemHeightFromWidth = UDim.new(1, 0),
		inherited = {
			verticalScrollingFrameRef = VerticalScrollingFrameRef,
			impressionsRequest = PulseModule.pulse
		}
	})))(false), VerticalScrollingFrameRef, PulseModule
end

local function bandRows(p2)
	local List = {}
	
	for _, value in p2.rows(false) do
		if value.kind == "band" then
			table.insert(List, value)
		end
	end
	return List
end

local function tree(p3, List, VerticalScrollingFrameRef)
	-- upvalues: TypedReactModule (copy), GridBandRowModule (copy), FoundationModule (copy)
	local Frames = {}
	
	for _, value in List do
		local v1 = p3[value.index]
		Frames[v1.key] = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, value.y),
			Size = UDim2.new(1, 0, 0, 10)
		}, {
			Band = TypedReactModule.createElement(GridBandRowModule, { isListRow = true, band = v1.view.band })
		})
	end
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Scroller = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(VerticalScrollingFrameRef.width, 800),
			ref = VerticalScrollingFrameRef.set
		}, Frames)
	})
end

local function bandTiles(p4, p5, p6, p7)
	local v2 = p5[p6]
	local ItemsPerRowResult = p4.grid(false).itemsPerRow(false)
	local List = {}
	
	for i = (v2.view.band.firstIndex - 1) * ItemsPerRowResult + 1, math.min(v2.view.band.lastIndex * ItemsPerRowResult, p7 or 60) do
		table.insert(List, i)
	end
	return List
end

local function render(p8, p9, p10, p11)
	-- upvalues: bandRows (copy), ReactTestingLibraryModule (copy), tree (copy), ActFunction (copy), StepFramesModule (copy)
	local BandRowsResult = bandRows(p9)
	local RenderResult = ReactTestingLibraryModule.render(tree(BandRowsResult, p11, p10))
	ActFunction(function()
		-- upvalues: StepFramesModule (upval), p8 (copy)
		StepFramesModule(4, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		p8.advance(2)
		StepFramesModule(4, "the engine's layout steps after the throttle", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
	end)
	
	return RenderResult, function(p12)
		-- upvalues: RenderResult (copy), tree (upval), BandRowsResult (copy), p10 (copy), p8 (copy), ActFunction (upval), StepFramesModule (upval)
		RenderResult.rerender(tree(BandRowsResult, p12, p10))
		ActFunction(function()
			-- upvalues: StepFramesModule (upval), p8 (copy)
			StepFramesModule(4, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			p8.advance(2)
			StepFramesModule(4, "the engine's layout steps after the throttle", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
		end)
	end
end

for _, Width in { 390, 1200 } do
	ItFunction(`(a) SHOULD impress band 8 once WHEN it is bound from an estimate off screen, unbound by the measure, and bound on screen later ({Width})`, function()
		-- upvalues: mount (copy), Width (copy), bandRows (copy), render (copy), ExpectFunction (copy), flat (copy), bandTiles (copy)
		local MountResult, MountResult2, MountResult3 = mount(Width, 60)
		local BandRowsResult = bandRows(MountResult2)
		local _, RenderResult2 = render(MountResult, MountResult2, MountResult3, { { index = 1, y = 300 }, { index = 8, y = 5000 } })
		ExpectFunction((flat())).toEqual((bandTiles(MountResult2, BandRowsResult, 1)))
		RenderResult2({ { index = 1, y = 300 } })
		RenderResult2({ { index = 1, y = 300 }, { index = 8, y = 500 } })
		local BandTilesResult = bandTiles(MountResult2, BandRowsResult, 1)
		
		for _, value in bandTiles(MountResult2, BandRowsResult, 8) do
			table.insert(BandTilesResult, value)
		end
		table.sort(BandTilesResult)
		ExpectFunction((flat())).toEqual(BandTilesResult)
	end)
	ItFunction(`(a2) SHOULD impress band 8 once WHEN it is bound on screen from the estimate, unbound by the measure, and bound again ({Width})`, function()
		-- upvalues: mount (copy), Width (copy), bandRows (copy), render (copy), bandTiles (copy), ExpectFunction (copy), flat (copy)
		local MountResult, MountResult2, MountResult3 = mount(Width, 60)
		local BandRowsResult = bandRows(MountResult2)
		local _, RenderResult2 = render(MountResult, MountResult2, MountResult3, { { index = 8, y = 300 } })
		RenderResult2({})
		RenderResult2({ { index = 8, y = 300 } })
		local BandTilesResult = bandTiles(MountResult2, BandRowsResult, 8)
		table.sort(BandTilesResult)
		ExpectFunction((flat())).toEqual(BandTilesResult)
	end)
	ItFunction(`(a3) SHOULD impress band 8 WHEN its only bound band is released and another binds with no time between ({Width})`, function()
		-- upvalues: mount (copy), Width (copy), bandRows (copy), render (copy), bandTiles (copy), ExpectFunction (copy), flat (copy)
		local MountResult, MountResult2, MountResult3 = mount(Width, 60)
		local BandRowsResult = bandRows(MountResult2)
		local _, RenderResult2 = render(MountResult, MountResult2, MountResult3, { { index = 1, y = 300 } })
		RenderResult2({ { index = 8, y = 300 } })
		local BandTilesResult = bandTiles(MountResult2, BandRowsResult, 1)
		
		for _, value in bandTiles(MountResult2, BandRowsResult, 8) do
			table.insert(BandTilesResult, value)
		end
		table.sort(BandTilesResult)
		ExpectFunction((flat())).toEqual(BandTilesResult)
	end)
	ItFunction(`(c) SHOULD impress each band once WHEN a bound slot is reused for another band index ({Width})`, function()
		-- upvalues: mount (copy), Width (copy), bandRows (copy), TypedReactModule (copy), GridBandRowModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ActFunction (copy), StepFramesModule (copy), bandTiles (copy), ExpectFunction (copy), flat (copy)
		local MountResult, MountResult2, MountResult3 = mount(Width, 60)
		local BandRowsResult = bandRows(MountResult2)
		
		local function recycled(p8)
			-- upvalues: TypedReactModule (upval), GridBandRowModule (upval), BandRowsResult (copy), FoundationModule (upval), MountResult3 (copy)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Scroller = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(MountResult3.width, 800),
					ref = MountResult3.set
				}, {
					Slot = TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(0, 300),
						Size = UDim2.new(1, 0, 0, 10)
					}, {
						Band = TypedReactModule.createElement(GridBandRowModule, { isListRow = true, band = BandRowsResult[p8].view.band })
					})
				})
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(recycled(3))
		ActFunction(function()
			-- upvalues: StepFramesModule (upval), MountResult (copy)
			StepFramesModule(4, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			MountResult.advance(2)
			StepFramesModule(4, "the engine's layout steps after the throttle", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
		end)
		RenderResult.rerender(recycled(8))
		ActFunction(function()
			-- upvalues: StepFramesModule (upval), MountResult (copy)
			StepFramesModule(4, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			MountResult.advance(2)
			StepFramesModule(4, "the engine's layout steps after the throttle", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
		end)
		local BandTilesResult = bandTiles(MountResult2, BandRowsResult, 3)
		
		for _, value in bandTiles(MountResult2, BandRowsResult, 8) do
			table.insert(BandTilesResult, value)
		end
		table.sort(BandTilesResult)
		ExpectFunction((flat())).toEqual(BandTilesResult)
	end)
	ItFunction(`(d) SHOULD keep a band bound WHEN its key is mounted twice and one View lets go ({Width})`, function()
		-- upvalues: mount (copy), Width (copy), bandRows (copy), TypedReactModule (copy), GridBandRowModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ActFunction (copy), StepFramesModule (copy), ExpectFunction (copy)
		local MountResult, MountResult2, MountResult3 = mount(Width, 60)
		local BandRowsResult = bandRows(MountResult2)
		local Band = BandRowsResult[8].view.band
		
		local function two(p8)
			-- upvalues: TypedReactModule (upval), GridBandRowModule (upval), Band (copy), FoundationModule (upval), MountResult3 (copy)
			local Frames = {}
			
			for _, value in { "First", "Second" } do
				if value == "Second" or p8 then
					Frames[value] = TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(0, 300),
						Size = UDim2.new(1, 0, 0, 10)
					}, {
						Band = TypedReactModule.createElement(GridBandRowModule, { isListRow = true, band = Band })
					})
				end
			end
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Scroller = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(MountResult3.width, 800),
					ref = MountResult3.set
				}, Frames)
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(two(true))
		ActFunction(function()
			-- upvalues: StepFramesModule (upval), MountResult (copy)
			StepFramesModule(4, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			MountResult.advance(2)
			StepFramesModule(4, "the engine's layout steps after the throttle", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
		end)
		RenderResult.rerender(two(false))
		ActFunction(function()
			-- upvalues: StepFramesModule (upval), MountResult (copy)
			StepFramesModule(4, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			MountResult.advance(2)
			StepFramesModule(4, "the engine's layout steps after the throttle", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
		end)
		ExpectFunction(MountResult2.grid(false).isBandBound(false)(BandRowsResult[8].key, false)).toBe(true)
		ExpectFunction(MountResult2.grid(false).isDrawnAsList(false)(false)).toBe(true)
	end)
end
ItFunction("(f) SHOULD keep row 8 tagged and impressed once WHEN band 9's recycled View is re-pointed at row 8 and back", function()
	-- upvalues: mount (copy), bandRows (copy), TypedReactModule (copy), GridBandRowModule (copy), FoundationModule (copy), CollectionService (copy), ItemIndexOfModule (copy), ReactTestingLibraryModule (copy), ActFunction (copy), StepFramesModule (copy), bandTiles (copy), ExpectFunction (copy), flat (copy)
	local MountResult, MountResult2, MountResult3 = mount(1200, 100)
	local BandRowsResult = bandRows(MountResult2)
	
	local function recycledSlot(p8)
		-- upvalues: BandRowsResult (copy), TypedReactModule (upval), GridBandRowModule (upval), FoundationModule (upval), MountResult3 (copy)
		local Frames = {}
		
		for i = 1, 8 do
			Frames[BandRowsResult[i].key] = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, i + 300),
				Size = UDim2.new(1, 0, 0, 10)
			}, {
				Band = TypedReactModule.createElement(GridBandRowModule, { isListRow = true, band = BandRowsResult[i].view.band })
			})
		end
		Frames.Recycled = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, 309),
			Size = UDim2.new(1, 0, 0, 10)
		}, {
			Band = TypedReactModule.createElement(GridBandRowModule, { isListRow = true, band = BandRowsResult[p8].view.band })
		})
		
		return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Scroller = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(MountResult3.width, 800),
				ref = MountResult3.set
			}, Frames)
		})
	end
	
	local function taggedIndexes()
		-- upvalues: CollectionService (upval), ItemIndexOfModule (upval)
		local List = {}
		
		for _, value in CollectionService:GetTagged("grid-impressions-tag") do
			local ItemIndexOfModuleResult = ItemIndexOfModule(value)
			
			if ItemIndexOfModuleResult ~= nil then
				table.insert(List, ItemIndexOfModuleResult)
			end
		end
		table.sort(List)
		
		return List
	end
	
	local RenderResult = ReactTestingLibraryModule.render(recycledSlot(9))
	ActFunction(function()
		-- upvalues: StepFramesModule (upval), MountResult (copy)
		StepFramesModule(4, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		MountResult.advance(2)
		StepFramesModule(4, "the engine's layout steps after the throttle", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
	end)
	RenderResult.rerender(recycledSlot(8))
	ActFunction(function()
		-- upvalues: StepFramesModule (upval), MountResult (copy)
		StepFramesModule(4, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		MountResult.advance(2)
		StepFramesModule(4, "the engine's layout steps after the throttle", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
	end)
	RenderResult.rerender(recycledSlot(9))
	ActFunction(function()
		-- upvalues: StepFramesModule (upval), MountResult (copy)
		StepFramesModule(4, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		MountResult.advance(2)
		StepFramesModule(4, "the engine's layout steps after the throttle", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
	end)
	local List = taggedIndexes()
	
	for _, value in bandTiles(MountResult2, BandRowsResult, 8, 100) do
		ExpectFunction(table.find(List, value)).never.toBeNil()
	end
	local FlatResult = flat()
	
	for _, value1 in bandTiles(MountResult2, BandRowsResult, 8, 100) do
		local Count = 0
		
		for _, value2 in FlatResult do
			if value2 == value1 then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end
end)
ItFunction("(e) SHOULD build no node WHEN every band unbinds and binds again", function()
	-- upvalues: mount (copy), render (copy), CountNodesModule (copy), ExpectFunction (copy)
	local MountResult, MountResult2, MountResult3 = mount(390, 60)
	local List = {}
	
	for i = 1, 8 do
		table.insert(List, { index = i, y = i + 300 })
	end
	local _, RenderResult2 = render(MountResult, MountResult2, MountResult3, List)
	ExpectFunction((CountNodesModule(function()
		-- upvalues: RenderResult2 (copy), List (copy)
		RenderResult2({})
		RenderResult2(List)
	end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
end)