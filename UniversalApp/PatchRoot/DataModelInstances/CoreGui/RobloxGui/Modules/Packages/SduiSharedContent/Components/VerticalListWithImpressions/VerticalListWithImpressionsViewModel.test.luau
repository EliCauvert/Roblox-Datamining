local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local SignalsModule = require(Parent.Signals)
local VerticalListWithImpressionsModule = require(Components.VerticalListWithImpressions)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function item(ComponentType)
	return {
		componentType = ComponentType,
		props = {},
		analyticsContext = { setLocalAnalyticsData = function() end }
	}
end

local function prepare()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	InstallTestEnvironmentModule()
	
	return CreateViewModelParentModule({ rootKey = "app" })
end

local function mountIn(p1, Items, p2, p3, p4)
	-- upvalues: VerticalListWithImpressionsModule (copy)
	local Copy = table.clone(VerticalListWithImpressionsModule.definition)
	
	if p4 then
		function Copy.viewModel()
			return {}
		end
	end
	return (p1.createChild(Copy, function()
		-- upvalues: p3 (copy), Items (copy), p2 (copy)
		local config = {
			debugName = "List",
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = p3 or function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "VerticalListWithImpressions",
				props = {},
				analyticsContext = {}
			},
			items = Items
		}
		local v1 = p2 or {}
		for i, value in v1 do
			config[i] = value
		end
		return config
	end)(false))
end

local function _(Items, p5, p6)
	-- upvalues: prepare (copy), VerticalListWithImpressionsModule (copy)
	local PrepareResult, PrepareResult2 = prepare()
	
	return PrepareResult.createChild(table.clone(VerticalListWithImpressionsModule.definition), function()
		-- upvalues: p6 (copy), Items (copy), p5 (copy)
		local config = {
			debugName = "List",
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = p6 or function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "VerticalListWithImpressions",
				props = {},
				analyticsContext = {}
			},
			items = Items
		}
		local v1 = p5 or {}
		for i, value in v1 do
			config[i] = value
		end
		return config
	end)(false), PrepareResult2
end

DescribeFunction("VerticalListWithImpressions", function()
	-- upvalues: ItFunction (copy), item (copy), prepare (copy), VerticalListWithImpressionsModule (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("SHOULD give each item node its list position", function()
		-- upvalues: item (upval), prepare (upval), VerticalListWithImpressionsModule (upval), ExpectFunction (upval)
		local Items = { item("Alpha"), (item("Beta")) }
		local PrepareResult, PrepareResult2 = prepare()
		local v1 = nil
		local v2 = nil
		local RowsResult = PrepareResult.createChild(table.clone(VerticalListWithImpressionsModule.definition), function()
			-- upvalues: v1 (copy), Items (copy), v2 (copy)
			local config = {
				debugName = "List",
				sduiContext = {
					appPage = "Home",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = v1 or function() end,
							reportCounter = function() end
						}
					}
				},
				analyticsContext = {},
				componentConfig = {
					componentType = "VerticalListWithImpressions",
					props = {},
					analyticsContext = {}
				},
				items = Items
			}
			local v3 = v2 or {}
			for i, value in v3 do
				config[i] = value
			end
			return config
		end)(false).rows(false)
		ExpectFunction(#RowsResult).toBe(2)
		ExpectFunction(RowsResult[1].identity).toBe("Item_1")
		ExpectFunction(RowsResult[2].identity).toBe("Item_2")
		local PropsResult = RowsResult[2].viewModel.props(false)
		ExpectFunction(PropsResult.index).toBe(2)
		ExpectFunction(PropsResult.layoutOrder).toBe(2)
		PrepareResult2()
	end)
	ItFunction("SHOULD keep its rows and give them the new sduiContext when only it changes", function()
		-- upvalues: prepare (upval), item (upval), SignalsModule (upval), VerticalListWithImpressionsModule (upval), ExpectFunction (upval)
		local PrepareResult, PrepareResult2 = prepare()
		local Items = { item("Alpha"), (item("Beta")) }
		
		local function makeContext(DataUpdatedTimestamp)
			return {
				appPage = "Home",
				dataUpdatedTimestamp = DataUpdatedTimestamp,
				dependencies = {
					logger = {
						reportError = function() end,
						reportCounter = function() end
					}
				}
			}
		end
		
		local Signal, Signal2 = SignalsModule.createSignal((makeContext(0)))
		local v3 = PrepareResult.createChild(VerticalListWithImpressionsModule.definition, function(p7)
			-- upvalues: Signal (copy), Items (copy)
			return {
				debugName = "List",
				sduiContext = Signal(p7),
				analyticsContext = {},
				componentConfig = {
					componentType = "VerticalListWithImpressions",
					props = {},
					analyticsContext = {}
				},
				items = Items
			}
		end)(false)
		local RowsResult = v3.rows(false)
		local ViewModel = RowsResult[1].viewModel
		Signal2((makeContext(1)))
		ExpectFunction(v3.rows(false)).toBe(RowsResult)
		ExpectFunction(v3.rows(false)[1].viewModel).toBe(ViewModel)
		ExpectFunction(ViewModel.sduiContext(false).dataUpdatedTimestamp).toBe(1)
		ExpectFunction(v3.rows(false)[2].viewModel.sduiContext(false).dataUpdatedTimestamp).toBe(1)
		PrepareResult2()
	end)
	ItFunction("SHOULD report an item with no component type and draw nothing for it", function()
		-- upvalues: item (upval), prepare (upval), VerticalListWithImpressionsModule (upval), ExpectFunction (upval)
		local List = {}
		local Items = { item(nil), (item("Alpha")) }
		
		local function v38(...)
			-- upvalues: List (copy)
			table.insert(List, { ... })
		end
		
		local PrepareResult, PrepareResult2 = prepare()
		local v3 = nil
		local RowsResult = PrepareResult.createChild(table.clone(VerticalListWithImpressionsModule.definition), function()
			-- upvalues: v38 (copy), Items (copy), v3 (copy)
			local config = {
				debugName = "List",
				sduiContext = {
					appPage = "Home",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = v38 or function() end,
							reportCounter = function() end
						}
					}
				},
				analyticsContext = {},
				componentConfig = {
					componentType = "VerticalListWithImpressions",
					props = {},
					analyticsContext = {}
				},
				items = Items
			}
			local v4 = v3 or {}
			for i, value in v4 do
				config[i] = value
			end
			return config
		end)(false).rows(false)
		ExpectFunction(#RowsResult).toBe(1)
		ExpectFunction(RowsResult[1].viewModel.props(false).index).toBe(2)
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, value[1])
		end
		ExpectFunction(table.find(List1, "NilComponentType")).never.toBeNil()
		PrepareResult2()
	end)
	ItFunction("SHOULD own the view node only when a view is given, with the container ref and the layout order", function()
		-- upvalues: item (upval), prepare (upval), VerticalListWithImpressionsModule (upval), ExpectFunction (upval)
		local Items = { (item("Alpha")) }
		local PrepareResult, PrepareResult2 = prepare()
		local v5 = nil
		local v6 = nil
		ExpectFunction(PrepareResult.createChild(table.clone(VerticalListWithImpressionsModule.definition), function()
			-- upvalues: v5 (copy), Items (copy), v6 (copy)
			local config = {
				debugName = "List",
				sduiContext = {
					appPage = "Home",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = v5 or function() end,
							reportCounter = function() end
						}
					}
				},
				analyticsContext = {},
				componentConfig = {
					componentType = "VerticalListWithImpressions",
					props = {},
					analyticsContext = {}
				},
				items = Items
			}
			local v7 = v6 or {}
			for i, value in v7 do
				config[i] = value
			end
			return config
		end)(false).viewNode(false)).toBeNil()
		PrepareResult2()
		local Items1 = { (item("Alpha")) }
		local config = { layoutOrder = 4, view = item("Wrapper") }
		local PrepareResult1, PrepareResult2_1 = prepare()
		local v8 = nil
		local v9 = PrepareResult1.createChild(table.clone(VerticalListWithImpressionsModule.definition), function()
			-- upvalues: v8 (copy), Items1 (copy), config (copy)
			local config = {
				debugName = "List",
				sduiContext = {
					appPage = "Home",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = v8 or function() end,
							reportCounter = function() end
						}
					}
				},
				analyticsContext = {},
				componentConfig = {
					componentType = "VerticalListWithImpressions",
					props = {},
					analyticsContext = {}
				},
				items = Items1
			}
			local v10 = config or {}
			for i, value in v10 do
				config[i] = value
			end
			return config
		end)(false)
		local ViewNodeResult = v9.viewNode(false)
		ExpectFunction(ViewNodeResult).never.toBeNil()
		local PropsResult = ViewNodeResult.props(false)
		ExpectFunction(PropsResult.layoutOrder).toBe(4)
		ExpectFunction(PropsResult.containerRef).toBe(v9.containerRef(false))
		local Frame = Instance.new("Frame")
		PropsResult.containerRef.current = Frame
		ExpectFunction(v9.containerRef(false).current).toBe(Frame)
		PrepareResult2_1()
	end)
end)
DescribeFunction("VerticalListWithImpressions node budget", function()
	-- upvalues: item (copy), CountOwnNodesModule (copy), prepare (copy), mountIn (copy), ItFunction (copy), ExpectFunction (copy), ParityCostsModule (copy), AssertWithinCostModule (copy)
	local function countsFor(p7)
		-- upvalues: item (upval), CountOwnNodesModule (upval), prepare (upval), mountIn (upval)
		local Alphas = {}
		
		for _ = 1, p7 do
			table.insert(Alphas, (item("Alpha")))
		end
		local List = {}
		local Count = 0
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p8)
			-- upvalues: prepare (upval), List (copy), mountIn (upval), Alphas (copy), Count (ref)
			local PrepareResult, PrepareResult2 = prepare()
			table.insert(List, PrepareResult2)
			
			return function()
				-- upvalues: mountIn (upval), PrepareResult (copy), Alphas (upval), p8 (copy), Count (upval)
				local MountInResult = mountIn(PrepareResult, Alphas, nil, nil, p8)
				
				if not p8 then
					Count = #MountInResult.rows(false)
				end
			end
		end)
		
		for _, value in List do
			value()
		end
		return CountOwnNodesModuleResult, Count
	end
	
	ItFunction("SHOULD hold the fixed per-list nodes its parity row states, and add none of its own per item", function()
		-- upvalues: countsFor (copy), ExpectFunction (upval), ParityCostsModule (upval), AssertWithinCostModule (upval)
		local CountsForResult, CountsForResult2 = countsFor(1)
		local CountsForResult1, CountsForResult2_1 = countsFor(6)
		local CountsForResultDelta = CountsForResult2_1 - CountsForResult2
		ExpectFunction(CountsForResultDelta).toBe(5)
		local Ours = ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiVerticalListWithImpressions.lua"].mount.ours
		ExpectFunction({
			signals = CountsForResult.signals,
			computeds = CountsForResult.computeds,
			effects = CountsForResult.effects
		}).toEqual({
			signals = Ours.signals,
			computeds = Ours.computeds,
			effects = Ours.effects
		})
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiVerticalListWithImpressions.lua"].mount, {
			signals = (CountsForResult1.signals - CountsForResult.signals) / CountsForResultDelta,
			computeds = (CountsForResult1.computeds - CountsForResult.computeds - CountsForResultDelta) / CountsForResultDelta,
			effects = (CountsForResult1.effects - CountsForResult.effects) / CountsForResultDelta
		})
	end)
end)