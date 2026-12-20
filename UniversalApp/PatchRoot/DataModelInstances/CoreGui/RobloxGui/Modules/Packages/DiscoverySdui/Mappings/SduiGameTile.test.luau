local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local SduiGameTileModule = require(DiscoverySdui.Mappings.SduiGameTile)

local function baseOf(_)
	return {
		inputs = function(p1, p2)
			return table.clone((p1.props(p2)))
		end,
		configs = function(p1, p2)
			local PropsResult = p1.props(p2)
			
			return {
				directActionComponent = PropsResult.directActionComponent,
				focusNavigationActionsComponent = PropsResult.focusNavigationActionsComponent,
				hiddenStateComponent = PropsResult.hiddenStateComponent,
				overflowMenuComponent = PropsResult.overflowMenuComponent
			}
		end
	}
end

local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("GameTile wrapper", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateTestDisplayStoreModule (copy), CreateViewModelParentModule (copy), SignalsModule (copy), SduiGameTileModule (copy), baseOf (copy), ExpectFunction (copy), CountNodesModule (copy)
	ItFunction("SHOULD build the hidden-state node while hidden, the same node for another game", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), SduiGameTileModule (upval), baseOf (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local _1, _12 = SignalsModule.createSignal("1")
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local HiddenStateComponent = {
			componentType = "Probe",
			props = {},
			analyticsContext = {}
		}
		local config = {
			props = function(p1)
				-- upvalues: _1 (copy), HiddenStateComponent (copy)
				return {
					universeId = _1(p1),
					hiddenStateComponent = HiddenStateComponent
				}
			end,
			sduiContext = function()
				return {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			end,
			nested = function()
				return nil
			end,
			childConfigs = function()
				return { nested = {} }
			end
		}
		local SlotNodesResult = SduiGameTileModule.create(config, (baseOf(config))).slotNodes(ViewModelParentModule, config, (SignalsModule.createComputed(function(p1)
			-- upvalues: _1 (copy), Signal (copy)
			_1(p1)
			
			return {
				isHidden = Signal,
				overflowMenu = function()
					return nil
				end,
				selection = function()
					return {
						isSelected = function(): boolean
							return false
						end,
						selectedGuiObject = function()
							return nil
						end
					}
				end,
				hasFriendInGame = function(): boolean
					return false
				end,
				shouldUseServerActiveFriendsFooter = function(): boolean
					return false
				end
			}
		end)))
		local HiddenStateComponentResult = SlotNodesResult.hiddenStateComponent(false)
		ExpectFunction(HiddenStateComponentResult).never.toBeNil()
		_12("2")
		local HiddenStateComponentResult1 = SlotNodesResult.hiddenStateComponent(false)
		ExpectFunction(HiddenStateComponentResult1).never.toBeNil()
		ExpectFunction(HiddenStateComponentResult1).toBe(HiddenStateComponentResult)
		Signal2(false)
		ExpectFunction(SlotNodesResult.hiddenStateComponent(false)).toBeNil()
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD cost a built hidden-state slot no more than lua-apps' child subtree, or report both columns", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), CountNodesModule (upval), SduiGameTileModule (upval), baseOf (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Signal = SignalsModule.createSignal(true)
		local config = {
			props = function()
				return {
					universeId = "1",
					hiddenStateComponent = {
						componentType = "Probe",
						props = {},
						analyticsContext = {}
					}
				}
			end,
			sduiContext = function()
				return {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			end,
			nested = function()
				return nil
			end,
			childConfigs = function()
				return { nested = {} }
			end
		}
		local Computed = SignalsModule.createComputed(function()
			-- upvalues: Signal (copy)
			return {
				isHidden = Signal,
				overflowMenu = function()
					return nil
				end,
				selection = function()
					return {
						isSelected = function(): boolean
							return false
						end,
						selectedGuiObject = function()
							return nil
						end
					}
				end,
				hasFriendInGame = function(): boolean
					return false
				end,
				useServerActiveFriendsFooter = function(): boolean
					return false
				end
			}
		end)
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: SduiGameTileModule (upval), config (copy), baseOf (upval), ViewModelParentModule (copy), Computed (copy), ExpectFunction (upval)
			ExpectFunction(SduiGameTileModule.create(config, (baseOf(config))).slotNodes(ViewModelParentModule, config, Computed).hiddenStateComponent(false)).never.toBeNil()
		end)
		ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(1)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD build no node, computed or effect for slots the server did not configure", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), SduiGameTileModule (upval), baseOf (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local config = {
			props = function()
				return { universeId = "1" }
			end,
			sduiContext = function()
				return {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			end,
			nested = function()
				return nil
			end,
			childConfigs = function()
				return { nested = {} }
			end
		}
		
		local function v31()
			return nil
		end
		
		local SlotNodesResult = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: SlotNodesResult (ref), SduiGameTileModule (upval), config (copy), baseOf (upval), ViewModelParentModule (copy), v31 (copy), ExpectFunction (upval)
			SlotNodesResult = SduiGameTileModule.create(config, (baseOf(config))).slotNodes(ViewModelParentModule, config, v31)
			
			for _, value in SlotNodesResult do
				ExpectFunction(value(false)).toBeNil()
			end
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD read a slot's one config, never the whole table, while the slot is unconfigured", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), baseOf (upval), SduiGameTileModule (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local config = {
			props = function()
				return { universeId = "1" }
			end,
			sduiContext = function()
				return {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			end,
			nested = function()
				return nil
			end,
			childConfigs = function()
				return { nested = {} }
			end
		}
		
		local function v36()
			return nil
		end
		
		local BaseOfResult = baseOf(config)
		local Count = 0
		local ConfigsFunction = BaseOfResult.configs
		
		function BaseOfResult.configs(...)
			-- upvalues: Count (ref), ConfigsFunction (copy)
			Count += 1
			
			return ConfigsFunction(...)
		end
		
		local SlotNodesResult = SduiGameTileModule.create(config, BaseOfResult).slotNodes(ViewModelParentModule, config, v36)
		local Count1: number = Count
		
		for _ = 1, 3 do
			for _, value in SlotNodesResult do
				ExpectFunction(value(false)).toBeNil()
			end
		end
		ExpectFunction(Count).toBe(Count1)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD cost the overflow slot no more nodes than lua-apps' SduiTileOverflowMenu hooks", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), SduiGameTileModule (upval), baseOf (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		
		local function measure()
			-- upvalues: CreateViewModelParentModule (upval), CountNodesModule (upval), SduiGameTileModule (upval), baseOf (upval), ExpectFunction (upval)
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			local config = {
				props = function()
					return {
						universeId = "1",
						overflowMenuComponent = {
							componentType = "Probe",
							props = {},
							analyticsContext = {}
						}
					}
				end,
				sduiContext = function()
					return {
						appPage = "Home",
						dependencies = {
							logger = { reportError = function() end }
						}
					}
				end,
				nested = function()
					return nil
				end,
				childConfigs = function()
					return { nested = {} }
				end
			}
			
			local function v46()
				return {
					isHidden = function(): boolean
						return false
					end,
					overflowMenu = function()
						return {
							isDirectActionApplicable = false,
							hasOverflowButton = true,
							shouldShowAnchor = false,
							menu = {}
						}
					end
				}
			end
			
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: SduiGameTileModule (upval), config (copy), baseOf (upval), ViewModelParentModule (copy), v46 (copy), ExpectFunction (upval)
				ExpectFunction(SduiGameTileModule.create(config, (baseOf(config))).slotNodes(ViewModelParentModule, config, v46).overflowMenuComponent(false)).never.toBeNil()
			end)
			ViewModelParentModule2()
			
			return CountNodesModuleResult
		end
		
		measure()
		local MeasureResult = measure()
		ExpectFunction(MeasureResult.signals).toBeLessThanOrEqual(1)
		ExpectFunction(MeasureResult.computeds).toBeLessThanOrEqual(1)
		ExpectFunction(MeasureResult.effects).toBeLessThanOrEqual(6)
	end)
	ItFunction("SHOULD draw the overflow slot once its conditional config resolves after the tile was made", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), SduiGameTileModule (upval), baseOf (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local config = {
			props = function(p1)
				-- upvalues: Signal (copy)
				return { universeId = "1", overflowMenuComponent = Signal(p1) }
			end,
			sduiContext = function()
				return {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			end,
			nested = function()
				return nil
			end,
			childConfigs = function()
				return { nested = {} }
			end
		}
		local SlotNodesResult = SduiGameTileModule.create(config, (baseOf(config))).slotNodes(ViewModelParentModule, config, function()
			return {
				isHidden = function(): boolean
					return false
				end,
				overflowMenu = function()
					return {
						isDirectActionApplicable = false,
						hasOverflowButton = true,
						shouldShowAnchor = false,
						menu = {}
					}
				end
			}
		end)
		ExpectFunction(SlotNodesResult.overflowMenuComponent(false)).toBeNil()
		Signal2({
			componentType = "Probe",
			props = {},
			analyticsContext = {}
		})
		ExpectFunction(SlotNodesResult.overflowMenuComponent(false)).never.toBeNil()
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD show no early-access state on the hover PlayButton of a tile without a CTA button", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), SignalsModule (upval), SduiGameTileModule (upval), baseOf (upval), ExpectFunction (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local config = {
			props = function()
				return { universeId = "1", placeId = "2" }
			end,
			sduiContext = function()
				return {
					appPage = "ExperienceDetail",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			end,
			nested = function()
				return nil
			end,
			childConfigs = function()
				return { nested = {} }
			end
		}
		local InputsResult = nil
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: InputsResult (ref), SduiGameTileModule (upval), config (copy), baseOf (upval)
			InputsResult = SduiGameTileModule.create(config, (baseOf(config))).inputs(config, p1)
		end)
		ExpectFunction(InputsResult.hoverPlayButtonInputs).never.toBeNil()
		ExpectFunction(InputsResult.hoverPlayButtonInputs({
			variant = "fill",
			onActivatedEffect = function() end
		}).enableEarlyAccessState).toBe(false)
		Effect()
	end)
end)