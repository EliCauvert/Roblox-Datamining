local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SeeAllTileModule = require(Parent.CollectionViews.Components.SeeAllTile)
local SduiSeeAllTileModule = require(SduiSharedContent.Mappings.SduiSeeAllTile)
local SlotOverlayModule = require(SduiSharedContent.Components.SlotOverlay)
local TileFooterModule = require(Parent.Tile.Components.TileFooter)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local NodeProps = {
	leftIconComponent = "leftIconComponent",
	rightIconComponent = "rightIconComponent"
}
local NodeProps1 = {
	bottomLeftSlot = "bottomLeftSlot",
	bottomMiddleSlot = "bottomMiddleSlot",
	bottomRightSlot = "bottomRightSlot",
	centerLeftSlot = "centerLeftSlot",
	centerMiddleSlot = "centerMiddleSlot",
	centerRightSlot = "centerRightSlot",
	topLeftSlot = "topLeftSlot",
	topMiddleSlot = "topMiddleSlot",
	topRightSlot = "topRightSlot"
}

local function register(p1, p2, ReactResult)
	-- upvalues: GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), CreateSduiNodeModule (copy)
	local SduiNodeDefinitionsModule = GetSduiNodeDefinitionsModule()
	local SduiComponentViewsModule = GetSduiComponentViewsModule()
	local Inputs = p2.inputs
	local NodeProps = p2.nodeProps
	
	local function renderedInputs(p3, p4)
		-- upvalues: NodeProps (copy)
		local Copy = table.clone(p3.props(p4))
		local NodeProps1 = NodeProps or {}
		for i in NodeProps1 do
			Copy[i] = nil
		end
		return Copy
	end
	
	for _, value in { p1, `{p1}Bare` } do
		SduiNodeDefinitionsModule.register(value, function()
			-- upvalues: CreateSduiNodeModule (upval), Inputs (copy), renderedInputs (copy), NodeProps (copy)
			return {
				mapping = CreateSduiNodeModule.viewMapping({
					inputs = Inputs,
					renderedInputs = renderedInputs,
					nodeProps = NodeProps
				})
			}
		end)
	end
	SduiComponentViewsModule.register(p1, function()
		-- upvalues: ReactResult (copy)
		return { component = ReactResult }
	end)
	SduiComponentViewsModule.register(`{p1}Bare`, function()
		return {
			component = function()
				return nil
			end
		}
	end)
end

local function node(ComponentType, Props)
	return {
		debugName = "root",
		config = {
			componentType = ComponentType,
			props = Props,
			analyticsContext = {}
		},
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}
	}
end

local function _(ComponentType, Props, Enabled)
	-- upvalues: CreateViewModelParentModule (copy), SignalsModule (copy), node (copy), MeasureMountModule (copy), CreateSduiNodeModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	local function once()
		-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType (copy), Props (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
		local v1, v2 = CreateViewModelParentModule()
		local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType, Props)))
		
		return MeasureMountModule(function()
			-- upvalues: CreateSduiNodeModule (upval), v1 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
				node = CreateSduiNodeModule.childNode(v1, Signal)(false)
			})))
		end), Signal2, v2, function()
			-- upvalues: Signal2 (copy), Signal (copy)
			Signal2(table.clone(Signal(false)))
		end
	end
	
	local OnceResult, OnceResult2, OnceResult3, OnceResult4 = once()
	
	if Enabled == true then
		return OnceResult, OnceResult2, OnceResult3, OnceResult4
	else
		OnceResult.stop()
		ReactTestingLibraryModule.cleanup()
		OnceResult3()
		
		return once()
	end
end

local Restore: (() -> ())? = nil

local function startCountingReactEffects()
	-- upvalues: TypedReactModule (copy), Restore (ref)
	local Count = 0
	local config = {
		useEffect = TypedReactModule.useEffect,
		useLayoutEffect = TypedReactModule.useLayoutEffect
	}
	
	for i, value in config do
		TypedReactModule[i] = function(...)
			-- upvalues: Count (ref), value (copy)
			Count += 1
			
			return value(...)
		end
	end
	Restore = function()
		-- upvalues: config (copy), TypedReactModule (copy), Restore (upval)
		for i, value in config do
			TypedReactModule[i] = value
		end
		Restore = nil
	end
	
	return function()
		-- upvalues: config (copy), TypedReactModule (copy), Restore (upval), Count (ref)
		for i, value in config do
			TypedReactModule[i] = value
		end
		Restore = nil
		
		return Count
	end
end

DescribeFunction("SDUI view-only nodes", function()
	-- upvalues: AfterEachFunction (copy), Restore (ref), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), register (copy), NodeProps (copy), TileFooterModule (copy), CreateViewModelParentModule (copy), SignalsModule (copy), node (copy), MeasureMountModule (copy), CreateSduiNodeModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy), ExpectFunction (copy), NodeProps1 (copy), SlotOverlayModule (copy), SduiSeeAllTileModule (copy), SeeAllTileModule (copy), startCountingReactEffects (copy)
	AfterEachFunction(function()
		-- upvalues: Restore (upval), ReactTestingLibraryModule (upval)
		if Restore ~= nil then
			Restore()
		end
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD mount a TileFooter with one memoized View render and no node of the component's own", function()
		-- upvalues: Callback (upval), register (upval), NodeProps (upval), TileFooterModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		Callback()
		register("TileFooter", { nodeProps = NodeProps }, TileFooterModule.react())
		local config = { leftText = "Artist", rightText = "Plays" }
		local ComponentType = "TileFooterBare"
		
		local function once()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v1, v2 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v1 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v1, Signal)(false)
				})))
			end), Signal2, v2, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end
		
		local OnceResult, _, OnceResult3, _ = once()
		OnceResult.stop()
		ReactTestingLibraryModule.cleanup()
		OnceResult3()
		local OnceResult1, _, OnceResult3_1 = once()
		OnceResult1.stop()
		ReactTestingLibraryModule.cleanup()
		OnceResult3_1()
		local ComponentType1 = "TileFooter"
		
		local function once1()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType1 (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v1, v2 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType1, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v1 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v1, Signal)(false)
				})))
			end), Signal2, v2, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end
		
		local OnceResult2, _, OnceResult3_2, _ = once1()
		OnceResult2.stop()
		ReactTestingLibraryModule.cleanup()
		OnceResult3_2()
		local OnceResult4, OnceResult2_1, OnceResult3_3, OnceResult4_1 = once1()
		ExpectFunction(OnceResult4.renders).toEqual({ TileFooterView = 1 })
		ExpectFunction(OnceResult4.nodes).toEqual({ signals = 1, computeds = 2, effects = 1 })
		ExpectFunction(OnceResult4.nodes).toEqual(OnceResult1.nodes)
		ReactTestingLibraryModule.act(OnceResult4_1)
		ExpectFunction(OnceResult4.renders.TileFooterView).toBe(1)
		ReactTestingLibraryModule.act(function()
			-- upvalues: OnceResult2_1 (copy), node (upval)
			OnceResult2_1((node("TileFooter", { leftText = "Artist", rightText = "Plays 2" })))
		end)
		ExpectFunction(OnceResult4.renders.TileFooterView).toBe(2)
		OnceResult4.stop()
		OnceResult3_3()
	end)
	ItFunction("SHOULD mount a SlotOverlay with one memoized View render and no node of the component's own", function()
		-- upvalues: Callback (upval), register (upval), NodeProps1 (upval), SlotOverlayModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		Callback()
		register("SlotOverlay", { nodeProps = NodeProps1 }, SlotOverlayModule.react())
		local config = { padding = 4 }
		local ComponentType = "SlotOverlayBare"
		
		local function once()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v1, v2 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v1 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v1, Signal)(false)
				})))
			end), Signal2, v2, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end
		
		local OnceResult, _, OnceResult3, _ = once()
		OnceResult.stop()
		ReactTestingLibraryModule.cleanup()
		OnceResult3()
		local OnceResult1, _, OnceResult3_1 = once()
		OnceResult1.stop()
		ReactTestingLibraryModule.cleanup()
		OnceResult3_1()
		local ComponentType1 = "SlotOverlay"
		
		local function once1()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType1 (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v1, v2 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType1, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v1 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v1, Signal)(false)
				})))
			end), Signal2, v2, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end
		
		local OnceResult2, _, OnceResult3_2, _ = once1()
		OnceResult2.stop()
		ReactTestingLibraryModule.cleanup()
		OnceResult3_2()
		local OnceResult4, _, OnceResult3_3 = once1()
		ExpectFunction(OnceResult4.renders).toEqual({ SlotOverlayView = 1 })
		ExpectFunction(OnceResult4.nodes).toEqual({ signals = 1, computeds = 2, effects = 1 })
		ExpectFunction(OnceResult4.nodes).toEqual(OnceResult1.nodes)
		OnceResult4.stop()
		OnceResult3_3()
	end)
	ItFunction("SHOULD mount a SeeAllTile with one memoized View render and no computed or effect of the component's own", function()
		-- upvalues: Callback (upval), register (upval), SduiSeeAllTileModule (upval), SeeAllTileModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval), startCountingReactEffects (upval), ExpectFunction (upval)
		Callback({
			localeTables = {
				["en-us"] = { ["Feature.Home.ActionSeeAll"] = "See all" }
			}
		})
		register("SeeAllTile", { inputs = SduiSeeAllTileModule.inputs }, SeeAllTileModule.react())
		local config = { layoutOrder = 1 }
		local ComponentType = "SeeAllTileBare"
		local v1, _, v2, _ = (function()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v3, v4 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v3 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v3, Signal)(false)
				})))
			end), Signal2, v4, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end)()
		v1.stop()
		ReactTestingLibraryModule.cleanup()
		v2()
		local ComponentType1 = "SeeAllTile"
		local v3, _, v4, _ = (function()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType1 (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v5, v6 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType1, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v5 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v5, Signal)(false)
				})))
			end), Signal2, v6, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end)()
		local Nodes = v3.nodes
		local Renders = v3.renders
		v3.stop()
		ReactTestingLibraryModule.cleanup()
		v4()
		local StartCountingReactEffectsResult = startCountingReactEffects()
		local ComponentType2 = "SeeAllTileBare"
		local v5, _, v6, _ = (function()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType2 (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v7, v8 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType2, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v7 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v7, Signal)(false)
				})))
			end), Signal2, v8, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end)()
		local StartCountingReactEffectsResultResult = StartCountingReactEffectsResult()
		v5.stop()
		ReactTestingLibraryModule.cleanup()
		v6()
		local StartCountingReactEffectsResult1 = startCountingReactEffects()
		local ComponentType3 = "SeeAllTile"
		local v7, _, v8, _ = (function()
			-- upvalues: CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), ComponentType3 (copy), config (copy), MeasureMountModule (upval), CreateSduiNodeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
			local v9, v10 = CreateViewModelParentModule()
			local Signal, Signal2 = SignalsModule.createSignal((node(ComponentType3, config)))
			
			return MeasureMountModule(function()
				-- upvalues: CreateSduiNodeModule (upval), v9 (copy), Signal (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, {
					node = CreateSduiNodeModule.childNode(v9, Signal)(false)
				})))
			end), Signal2, v10, function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(table.clone(Signal(false)))
			end
		end)()
		local StartCountingReactEffectsResultResult1 = StartCountingReactEffectsResult1()
		v7.stop()
		ReactTestingLibraryModule.cleanup()
		v8()
		ExpectFunction(StartCountingReactEffectsResultResult1 - StartCountingReactEffectsResultResult).toBeLessThanOrEqual(7)
		ExpectFunction(StartCountingReactEffectsResultResult1 - StartCountingReactEffectsResultResult).toBeGreaterThanOrEqual(6)
		ExpectFunction(Renders).toEqual({ SeeAllTileView = 1 })
		ExpectFunction(Nodes.signals - v1.nodes.signals).toBe(3)
		ExpectFunction(Nodes.computeds - v1.nodes.computeds).toBe(1)
		ExpectFunction(Nodes.effects).toBe(v1.nodes.effects)
	end)
	ItFunction("SHOULD keep a slotless SeeAllTile's view identity across reads while no source changed", function()
		-- upvalues: Callback (upval), register (upval), SduiSeeAllTileModule (upval), SeeAllTileModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), node (upval), CreateSduiNodeModule (upval), ExpectFunction (upval)
		Callback({
			localeTables = {
				["en-us"] = { ["Feature.Home.ActionSeeAll"] = "See all" }
			}
		})
		register("SeeAllTile", { inputs = SduiSeeAllTileModule.inputs }, SeeAllTileModule.react())
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local v1 = CreateSduiNodeModule.childNode(ViewModelParentModule, (SignalsModule.createSignal((node("SeeAllTile", { layoutOrder = 1, icon = { imageSet = "x" } })))))(false)
		local ViewResult = v1.view(false)
		ExpectFunction(v1.view(false)).toBe(ViewResult)
		ExpectFunction(v1.view(false).viewProps).toBe(ViewResult.viewProps)
		ViewModelParentModule2()
	end)
end)