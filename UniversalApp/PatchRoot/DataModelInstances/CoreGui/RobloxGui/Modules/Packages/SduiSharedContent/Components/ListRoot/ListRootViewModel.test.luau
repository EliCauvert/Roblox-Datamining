local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local SignalsModule = require(Parent.Signals)
local ListRootModule = require(Components.ListRoot)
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

local function mount(Alphas, p1, p2, p3)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), ListRootModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	local Copy = table.clone(ListRootModule.definition)
	
	if p2 then
		function Copy.viewModel()
			return {}
		end
	end
	return ViewModelParentModule.createChild(Copy, function()
		-- upvalues: p1 (copy), Alphas (copy), p3 (copy)
		local config = {
			debugName = "List",
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = p1 or function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "ListRoot",
				props = {},
				analyticsContext = {}
			},
			items = Alphas
		}
		local P4 = p3 or {}
		for i, value in P4 do
			config[i] = value
		end
		return config
	end)(false), ViewModelParentModule2
end

DescribeFunction("ListRoot", function()
	-- upvalues: ItFunction (copy), mount (copy), item (copy), ExpectFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), SignalsModule (copy), ListRootModule (copy), CountNodesModule (copy), AssertWithinCostModule (copy), ParityCostsModule (copy), CountOwnNodesModule (copy)
	ItFunction("SHOULD give each item node its list position", function()
		-- upvalues: mount (upval), item (upval), ExpectFunction (upval)
		local MountResult, MountResult2 = mount({ item("Alpha"), (item("Beta")) })
		local RowsResult = MountResult.rows(false)
		ExpectFunction(#RowsResult).toBe(2)
		ExpectFunction(RowsResult[1].identity).toBe("Item_1_Alpha")
		ExpectFunction(RowsResult[2].identity).toBe("Item_2_Beta")
		local PropsResult = RowsResult[2].viewModel.props(false)
		ExpectFunction(PropsResult.index).toBe(2)
		ExpectFunction(PropsResult.layoutOrder).toBe(2)
		MountResult2()
	end)
	ItFunction("SHOULD keep its rows and give them the new sduiContext when only it changes", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), item (upval), SignalsModule (upval), ListRootModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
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
		local v1 = ViewModelParentModule.createChild(ListRootModule.definition, function(p4)
			-- upvalues: Signal (copy), Items (copy)
			return {
				debugName = "List",
				sduiContext = Signal(p4),
				analyticsContext = {},
				componentConfig = {
					componentType = "ListRoot",
					props = {},
					analyticsContext = {}
				},
				items = Items
			}
		end)(false)
		local RowsResult = v1.rows(false)
		local ViewModel = RowsResult[1].viewModel
		Signal2((makeContext(1)))
		ExpectFunction(v1.rows(false)).toBe(RowsResult)
		ExpectFunction(v1.rows(false)[1].viewModel).toBe(ViewModel)
		ExpectFunction(ViewModel.sduiContext(false).dataUpdatedTimestamp).toBe(1)
		ExpectFunction(v1.rows(false)[2].viewModel.sduiContext(false).dataUpdatedTimestamp).toBe(1)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD report an item with no component type and draw nothing for it", function()
		-- upvalues: mount (upval), item (upval), ExpectFunction (upval)
		local List = {}
		local MountResult, MountResult2 = mount({ item(nil), (item("Alpha")) }, function(...)
			-- upvalues: List (copy)
			table.insert(List, { ... })
		end)
		local RowsResult = MountResult.rows(false)
		ExpectFunction(#RowsResult).toBe(1)
		ExpectFunction(RowsResult[1].viewModel.props(false).index).toBe(2)
		ExpectFunction(#List).toBe(1)
		MountResult2()
	end)
	ItFunction("SHOULD add the same nodes for each further item", function()
		-- upvalues: item (upval), CountNodesModule (upval), mount (upval), ExpectFunction (upval)
		local function nodesFor(p4)
			-- upvalues: item (upval), CountNodesModule (upval), mount (upval)
			local Alphas = {}
			
			for _ = 1, p4 do
				table.insert(Alphas, (item("Alpha")))
			end
			local function v40() end
			
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: mount (upval), Alphas (copy), v40 (ref)
				local MountResult, MountResult2 = mount(Alphas)
				v40 = MountResult2
				MountResult.rows(false)
			end)
			v40()
			
			return CountNodesModuleResult.computeds + CountNodesModuleResult.signals + CountNodesModuleResult.effects
		end
		
		local NodesForResult = nodesFor(1)
		local NodesForResult1 = nodesFor(3)
		ExpectFunction((NodesForResult1 - NodesForResult) * 3).toBe((nodesFor(6) - NodesForResult1) * 2)
	end)
	ItFunction("SHOULD add no node of its own per item beyond core's one computed per child node", function()
		-- upvalues: item (upval), CountNodesModule (upval), mount (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local function countsFor(p4)
			-- upvalues: item (upval), CountNodesModule (upval), mount (upval)
			local Alphas = {}
			
			for _ = 1, p4 do
				table.insert(Alphas, (item("Alpha")))
			end
			local function v51() end
			
			local Count = 0
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: mount (upval), Alphas (copy), v51 (ref), Count (ref)
				local MountResult, MountResult2 = mount(Alphas)
				v51 = MountResult2
				Count = #MountResult.rows(false)
			end)
			v51()
			
			return CountNodesModuleResult, Count
		end
		
		local CountsForResult, CountsForResult2 = countsFor(1)
		local CountsForResult1, CountsForResult2_1 = countsFor(6)
		local CountsForResultDelta = CountsForResult2_1 - CountsForResult2
		ExpectFunction(CountsForResultDelta).toBe(5)
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiListRoot.lua"].mount, {
			computeds = (CountsForResult1.computeds - CountsForResult.computeds - CountsForResultDelta) / CountsForResultDelta,
			signals = (CountsForResult1.signals - CountsForResult.signals) / CountsForResultDelta,
			effects = (CountsForResult1.effects - CountsForResult.effects) / CountsForResultDelta
		})
	end)
	ItFunction("SHOULD hold the fixed per-list nodes its parity row states", function()
		-- upvalues: CountOwnNodesModule (upval), mount (upval), ParityCostsModule (upval), ExpectFunction (upval)
		local Callback: () -> () = nil
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p4)
			-- upvalues: mount (upval), Callback (ref)
			return function()
				-- upvalues: mount (upval), p4 (copy), Callback (upval)
				local MountResult, MountResult2 = mount({}, nil, p4)
				Callback = MountResult2
				
				if not p4 then
					MountResult.rows(false)
				end
			end
		end)
		
		if Callback then
			Callback()
		end
		local Ours = ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiListRoot.lua"].mount.ours
		ExpectFunction(CountOwnNodesModuleResult).toEqual({
			signals = Ours.signals,
			computeds = Ours.computeds,
			effects = Ours.effects
		})
	end)
end)