local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SduiSponsoredTwoByOneTileModule = require(DiscoverySdui.Mappings.SduiSponsoredTwoByOneTile)
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function untracked(_)
	return function() end
end

local function createNode(p1, FnResult)
	local config = {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	}
	
	return {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		sduiContext = function()
			-- upvalues: config (copy)
			return config
		end
	}
end

local function tileProps(p1)
	local config = {
		contentType = "Game",
		universeId = "100",
		rootPlaceId = "200",
		nativeAdData = "ad-1",
		analyticsContext = { analyticsData = {}, ancestorAnalyticsData = {} }
	}
	local P3 = p1 or {}
	for i, value in P3 do
		config[i] = value
	end
	return config
end

local config = {
	inputs = function(p2, p3)
		return table.clone((p2.props(p3)))
	end,
	configs = function(p2, p3)
		local PropsResult = p2.props(p3)
		
		return {
			hiddenStateComponent = PropsResult.hiddenStateComponent,
			overflowMenuComponent = PropsResult.overflowMenuComponent
		}
	end
}
DescribeFunction("SponsoredTwoByOneTile wrapper", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), ItFunction (copy), Jest (copy), tileProps (copy), createNode (copy), SduiSponsoredTwoByOneTileModule (copy), config (copy), untracked (copy), ExpectFunction (copy), SduiErrorsModule (copy), CreateTestDisplayStoreModule (copy), CreateViewModelParentModule (copy), SignalsModule (copy), CountNodesModule (copy)
	BeforeEachFunction(function()
		-- upvalues: Callback (upval)
		Callback()
	end)
	ItFunction("SHOULD report InvalidProps once for a tile with no destination, and again only when its destination changes", function()
		-- upvalues: Jest (upval), tileProps (upval), createNode (upval), SduiSponsoredTwoByOneTileModule (upval), config (upval), untracked (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local FnResult = Jest.fn()
		local TilePropsResult = tileProps({ contentType = "AdLink", clickoutUrl = "" })
		local Node = createNode(TilePropsResult, FnResult)
		local Callback: (any, any) -> () = assert(SduiSponsoredTwoByOneTileModule.create(Node, config).inputs)
		Callback(Node, untracked)
		Callback(Node, untracked)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe(SduiErrorsModule.SduiErrorType.InvalidProps)
		ExpectFunction(FnResult.mock.calls[1][3]).toBe("Home")
		TilePropsResult.titleText = "Another title"
		Callback(Node, untracked)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		TilePropsResult.contentType = "Video"
		Callback(Node, untracked)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
	end)
	ItFunction("SHOULD give the join a play intent that carries the ad id the sponsored click is recorded under", function()
		-- upvalues: createNode (upval), tileProps (upval), Jest (upval), SduiSponsoredTwoByOneTileModule (upval), config (upval), untracked (upval), ExpectFunction (upval)
		local Node = createNode(tileProps({ launchDataOverride = "launch" }), Jest.fn())
		local GamePlayIntentResult = assert(SduiSponsoredTwoByOneTileModule.create(Node, config).inputs)(Node, untracked).gamePlayIntent()
		ExpectFunction(GamePlayIntentResult.nativeAdData).toBe("ad-1")
		ExpectFunction(GamePlayIntentResult.launchData).toBe("launch")
		ExpectFunction(GamePlayIntentResult.placeId).toBe("200")
	end)
	ItFunction("SHOULD give the join a new play intent when the ad it records changes", function()
		-- upvalues: tileProps (upval), createNode (upval), Jest (upval), SduiSponsoredTwoByOneTileModule (upval), config (upval), untracked (upval), ExpectFunction (upval)
		local TilePropsResult = tileProps()
		local Node = createNode(TilePropsResult, Jest.fn())
		local Callback = assert(SduiSponsoredTwoByOneTileModule.create(Node, config).inputs)
		local CallbackResult = Callback(Node, untracked)
		TilePropsResult.nativeAdData = "ad-2"
		local CallbackResult1 = Callback(Node, untracked)
		ExpectFunction(CallbackResult1.gamePlayIntent).never.toBe(CallbackResult.gamePlayIntent)
		ExpectFunction(CallbackResult1.gamePlayIntent().nativeAdData).toBe("ad-2")
	end)
	ItFunction("SHOULD give the hidden state the tile's GuiObject, to land the gamepad selection on after an undo", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), tileProps (upval), createNode (upval), Jest (upval), SduiSponsoredTwoByOneTileModule (upval), config (upval), untracked (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Node = createNode(tileProps({
			hiddenStateComponent = {
				componentType = "Probe",
				props = {},
				analyticsContext = {}
			}
		}), Jest.fn())
		
		function Node.nested()
			return nil
		end
		
		function Node.childConfigs()
			return { nested = {} }
		end
		
		local function v32()
			return {
				isHidden = function(): boolean
					return true
				end,
				overflowMenu = function()
					return nil
				end
			}
		end
		
		local NewSduiSponsoredTwoByOneTile = SduiSponsoredTwoByOneTileModule.create(Node, config)
		local Frame = Instance.new("Frame")
		assert(NewSduiSponsoredTwoByOneTile.inputs)(Node, untracked).onGuiObjectChanged(Frame)
		ExpectFunction(NewSduiSponsoredTwoByOneTile.slotNodes(ViewModelParentModule, Node, v32).hiddenStateComponent(false).props(false).parentRef.current).toBe(Frame)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD keep the tile's GuiObject for the hidden state when the hidden state's config arrives after the tile mounted", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), tileProps (upval), createNode (upval), Jest (upval), SduiSponsoredTwoByOneTileModule (upval), config (upval), untracked (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local TilePropsResult = tileProps()
		local Node = createNode(TilePropsResult, Jest.fn())
		
		function Node.nested()
			return nil
		end
		
		function Node.childConfigs()
			return { nested = {} }
		end
		
		local function v39()
			return {
				isHidden = function(): boolean
					return true
				end,
				overflowMenu = function()
					return nil
				end
			}
		end
		
		local NewSduiSponsoredTwoByOneTile = SduiSponsoredTwoByOneTileModule.create(Node, config)
		local Frame = Instance.new("Frame")
		assert(NewSduiSponsoredTwoByOneTile.inputs)(Node, untracked).onGuiObjectChanged(Frame)
		TilePropsResult.hiddenStateComponent = {
			componentType = "Probe",
			props = {},
			analyticsContext = {}
		}
		ExpectFunction(NewSduiSponsoredTwoByOneTile.slotNodes(ViewModelParentModule, Node, v39).hiddenStateComponent(false).props(false).parentRef.current).toBe(Frame)
		ViewModelParentModule2()
	end)
	
	local function slotCounts(p2, Enabled)
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), tileProps (upval), createNode (upval), Jest (upval), SignalsModule (upval), SduiSponsoredTwoByOneTileModule (upval), config (upval), CountNodesModule (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local HiddenStateComponent = {
			componentType = "Probe",
			props = {},
			analyticsContext = {}
		}
		local Node = createNode(tileProps({
			hiddenStateComponent = HiddenStateComponent,
			overflowMenuComponent = HiddenStateComponent
		}), Jest.fn())
		
		function Node.nested()
			return nil
		end
		
		function Node.childConfigs()
			return { nested = {} }
		end
		
		local Signal, Signal2 = SignalsModule.createSignal(false)
		
		local function _(IsHidden)
			-- upvalues: p2 (copy)
			return function()
				-- upvalues: IsHidden (copy), p2 (upval)
				return {
					isHidden = IsHidden,
					overflowMenu = function()
						-- upvalues: p2 (upval)
						return if p2 then {
							hasOverflowButton = true,
							shouldShowAnchor = false,
							menu = {}
						} else nil
					end
				}
			end
		end
		
		local Effects = {}
		
		local function readSlots(IsHidden)
			-- upvalues: SduiSponsoredTwoByOneTileModule (upval), Node (copy), config (upval), ViewModelParentModule (copy), p2 (copy), SignalsModule (upval), Effects (copy)
			local SlotNodesResult = SduiSponsoredTwoByOneTileModule.create(Node, config).slotNodes(ViewModelParentModule, Node, function()
				-- upvalues: IsHidden (copy), p2 (upval)
				return {
					isHidden = IsHidden,
					overflowMenu = function()
						-- upvalues: p2 (upval)
						return if p2 then {
							hasOverflowButton = true,
							shouldShowAnchor = false,
							menu = {}
						} else nil
					end
				}
			end)
			table.insert(Effects, (SignalsModule.createEffect(function(p3)
				-- upvalues: SlotNodesResult (copy)
				SlotNodesResult.hiddenStateComponent(p3)
				SlotNodesResult.overflowMenuComponent(p3)
			end)))
		end
		
		readSlots((SignalsModule.createSignal(false)))
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: readSlots (copy), Signal (copy), Enabled (copy), Signal2 (copy)
			readSlots(Signal)
			
			if Enabled == true then
				Signal2(true)
			end
		end)
		
		for _, effect in Effects do
			effect()
		end
		ViewModelParentModule2()
		CountNodesModuleResult.effects -= 1
		
		return CountNodesModuleResult
	end
	
	ItFunction("SHOULD add no reactive node for its configured slots while the tile is idle", function()
		-- upvalues: ExpectFunction (upval), slotCounts (copy)
		ExpectFunction((slotCounts(false))).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
	ItFunction("SHOULD add one computed and no signal or effect while the tile shows its overflow menu", function()
		-- upvalues: ExpectFunction (upval), slotCounts (copy)
		ExpectFunction((slotCounts(true))).toEqual({ signals = 0, computeds = 1, effects = 0 })
	end)
	ItFunction("SHOULD add one computed and no signal or effect once the tile shows its hidden state", function()
		-- upvalues: ExpectFunction (upval), slotCounts (copy)
		ExpectFunction((slotCounts(false, true))).toEqual({ signals = 0, computeds = 1, effects = 0 })
	end)
	ItFunction("SHOULD give a reader that re-enters a slot while its node is being made the same node", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), tileProps (upval), createNode (upval), Jest (upval), SignalsModule (upval), SduiSponsoredTwoByOneTileModule (upval), config (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local HiddenStateComponent = {
			componentType = "Probe",
			props = {},
			analyticsContext = {}
		}
		local Node = createNode(tileProps({
			hiddenStateComponent = HiddenStateComponent,
			overflowMenuComponent = HiddenStateComponent
		}), Jest.fn())
		
		function Node.nested()
			return nil
		end
		
		function Node.childConfigs()
			return { nested = {} }
		end
		
		local Signal = SignalsModule.createSignal(false)
		local SlotNodesResult = SduiSponsoredTwoByOneTileModule.create(Node, config).slotNodes(ViewModelParentModule, Node, function()
			-- upvalues: Signal (copy)
			return {
				isHidden = Signal,
				overflowMenu = function()
					return {
						hasOverflowButton = true,
						shouldShowAnchor = false,
						menu = {}
					}
				end
			}
		end)
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: SlotNodesResult (copy), List (copy)
			SlotNodesResult.hiddenStateComponent(p3)
			table.insert(List, SlotNodesResult.overflowMenuComponent(p3) or false)
		end)
		ExpectFunction(#List).toBeGreaterThan(0)
		
		for _, value in List do
			ExpectFunction(value).never.toBe(false)
			ExpectFunction(value).toBe(List[1])
		end
		Effect()
		ViewModelParentModule2()
	end)
end)