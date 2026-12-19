local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
Jest.mock(Parent.DiscoverySdui.Analytics.sendGameImpressionsForSdui, function()
	-- upvalues: FnResult (copy)
	return FnResult
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local SingleItemCollectionModule = require(Components.SingleItemCollection)
local SendSingleItemGameImpressionsModule = require(Components.SingleItemCollection.sendSingleItemGameImpressions)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function item(ComponentType, AnalyticsData)
	return {
		componentType = ComponentType,
		props = {},
		analyticsData = AnalyticsData,
		analyticsContext = { setLocalAnalyticsData = function() end }
	}
end

local function prepare()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	InstallTestEnvironmentModule()
	
	return CreateViewModelParentModule({ rootKey = "app" })
end

local function mountIn(p1, p2, p3)
	-- upvalues: SingleItemCollectionModule (copy)
	local Copy = table.clone(SingleItemCollectionModule.definition)
	
	if p3 then
		function Copy.viewModel()
			return {}
		end
	end
	return (p1.createChild(Copy, function()
		-- upvalues: p2 (copy)
		local config = {
			debugName = "Single",
			index = 3,
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "SingleItemCollection",
				props = {},
				analyticsContext = {}
			}
		}
		local v1 = p2 or {}
		for i, value in v1 do
			config[i] = value
		end
		return config
	end)(false))
end

local function _(p4)
	-- upvalues: prepare (copy), SingleItemCollectionModule (copy)
	local PrepareResult, PrepareResult2 = prepare()
	
	return PrepareResult.createChild(table.clone(SingleItemCollectionModule.definition), function()
		-- upvalues: p4 (copy)
		local config = {
			debugName = "Single",
			index = 3,
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "SingleItemCollection",
				props = {},
				analyticsContext = {}
			}
		}
		local v1 = p4 or {}
		for i, value in v1 do
			config[i] = value
		end
		return config
	end)(false), PrepareResult2
end

DescribeFunction("SingleItemCollection", function()
	-- upvalues: ItFunction (copy), item (copy), prepare (copy), SingleItemCollectionModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD build one node for its item at list position 1", function()
		-- upvalues: item (upval), prepare (upval), SingleItemCollectionModule (upval), ExpectFunction (upval)
		local config = { item = item("Alpha") }
		local PrepareResult, PrepareResult2 = prepare()
		local ItemNodeResult = PrepareResult.createChild(table.clone(SingleItemCollectionModule.definition), function()
			-- upvalues: config (copy)
			local config = {
				debugName = "Single",
				index = 3,
				sduiContext = {
					appPage = "Home",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = function() end,
							reportCounter = function() end
						}
					}
				},
				analyticsContext = {},
				componentConfig = {
					componentType = "SingleItemCollection",
					props = {},
					analyticsContext = {}
				}
			}
			local v1 = config or {}
			for i, value in v1 do
				config[i] = value
			end
			return config
		end)(false).itemNode(false)
		ExpectFunction(ItemNodeResult).never.toBeNil()
		ExpectFunction(ItemNodeResult.props(false).index).toBe(1)
		PrepareResult2()
	end)
	ItFunction("SHOULD build no node without an item", function()
		-- upvalues: prepare (upval), SingleItemCollectionModule (upval), ExpectFunction (upval)
		local PrepareResult, PrepareResult2 = prepare()
		local v1 = nil
		ExpectFunction(PrepareResult.createChild(table.clone(SingleItemCollectionModule.definition), function()
			-- upvalues: v1 (copy)
			local config = {
				debugName = "Single",
				index = 3,
				sduiContext = {
					appPage = "Home",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = function() end,
							reportCounter = function() end
						}
					}
				},
				analyticsContext = {},
				componentConfig = {
					componentType = "SingleItemCollection",
					props = {},
					analyticsContext = {}
				}
			}
			local v2 = v1 or {}
			for i, value in v2 do
				config[i] = value
			end
			return config
		end)(false).itemNode(false)).toBeNil()
		PrepareResult2()
	end)
end)
DescribeFunction("SingleItemCollection legacy game impressions", function()
	-- upvalues: SendSingleItemGameImpressionsModule (copy), ItFunction (copy), FnResult (copy), item (copy), ExpectFunction (copy)
	local config = { appPage = "Home" }
	local config1 = { setLocalAnalyticsData = function() end }
	local config2 = { sortId = "s1" }
	local config3 = { universeId = 5 }
	
	local function send(Alpha)
		-- upvalues: SendSingleItemGameImpressionsModule (upval), config3 (copy), config1 (copy), config2 (copy), config (copy)
		SendSingleItemGameImpressionsModule({ 1 }, { [1] = config3 }, { Alpha }, config1, config2, 2, config, "tag")
	end
	
	ItFunction("SHOULD NOT send for an item with no universe", function()
		-- upvalues: FnResult (upval), send (copy), item (upval), ExpectFunction (upval)
		FnResult.mockClear()
		send((item("Alpha", { name = "x" })))
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD send once, for the one item, when it names a universe", function()
		-- upvalues: FnResult (upval), item (upval), send (copy), ExpectFunction (upval), config3 (copy), config1 (copy), config2 (copy), config (copy)
		FnResult.mockClear()
		local Alpha = item("Alpha", { universeId = 5 })
		send(Alpha)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		local Unpacked, Unpacked2, Unpacked3, Unpacked4, Unpacked5, Unpacked6, Unpacked7, _, Unpacked9, Unpacked10 = table.unpack(FnResult.mock.calls[1])
		ExpectFunction(Unpacked).toEqual({ 1 })
		ExpectFunction(Unpacked2[1]).toBe(config3)
		ExpectFunction(Unpacked3[1]).toBe(Alpha)
		ExpectFunction(Unpacked4).toBe(config1)
		ExpectFunction(Unpacked5).toBe(config2)
		ExpectFunction(Unpacked6).toBe(2)
		ExpectFunction(Unpacked7).toBe(config)
		ExpectFunction(Unpacked9).toBe(1)
		ExpectFunction(Unpacked10).toBe("tag")
	end)
end)
DescribeFunction("SingleItemCollection node budget", function()
	-- upvalues: CountOwnNodesModule (copy), prepare (copy), mountIn (copy), item (copy), ItFunction (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	local function countsFor(p5)
		-- upvalues: CountOwnNodesModule (upval), prepare (upval), mountIn (upval), item (upval)
		local List = {}
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p6)
			-- upvalues: prepare (upval), List (copy), p5 (copy), mountIn (upval), item (upval)
			local PrepareResult, PrepareResult2 = prepare()
			table.insert(List, PrepareResult2)
			
			return function()
				-- upvalues: p5 (upval), mountIn (upval), PrepareResult (copy), item (upval), p6 (copy)
				for _ = 1, p5 do
					mountIn(PrepareResult, { item = item("Alpha") }, p6)
				end
			end
		end)
		
		for _, value in List do
			value()
		end
		return CountOwnNodesModuleResult
	end
	
	ItFunction("SHOULD add the same number of nodes of its own for each collection", function()
		-- upvalues: countsFor (copy), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local CountsForResult = countsFor(1)
		local CountsForResult1 = countsFor(3)
		local CountsForResult2 = countsFor(6)
		ExpectFunction((CountsForResult1.computeds - CountsForResult.computeds) * 5).toBe((CountsForResult2.computeds - CountsForResult.computeds) * 2)
		ExpectFunction((CountsForResult1.signals - CountsForResult.signals) * 5).toBe((CountsForResult2.signals - CountsForResult.signals) * 2)
		ExpectFunction((CountsForResult1.effects - CountsForResult.effects) * 5).toBe((CountsForResult2.effects - CountsForResult.effects) * 2)
		AssertWithinCostModule(ParityCostsModule["sdui-collections:modules/discovery/server-driven-ui/src/Content/SduiSingleItemCollection.lua"].mount, {
			signals = (CountsForResult2.signals - CountsForResult.signals) / 5,
			computeds = (CountsForResult2.computeds - CountsForResult.computeds) / 5,
			effects = (CountsForResult2.effects - CountsForResult.effects) / 5
		})
	end)
end)