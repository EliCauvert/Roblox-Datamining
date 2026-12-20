local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local ActionBarModule = require(Components.ActionBar)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
local Mount = ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiActionBar.lua"].mount

local function item()
	return {
		componentType = "Text",
		props = { text = "Item" },
		analyticsContext = {}
	}
end

local function mount(Items, p1, Callback1, Callback2)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), ActionBarModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		rootKey = "app",
		defaultFocusRef = function() end
	})
	local Copy = table.clone(ActionBarModule.definition)
	
	if p1 then
		function Copy.viewModel()
			return {}
		end
	end
	local SduiContext = {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = {
				reportError = function() end,
				reportCounter = function() end
			}
		}
	}
	
	return ViewModelParentModule.createChild(Copy, function(p2)
		-- upvalues: Callback2 (copy), SduiContext (copy), Items (copy), Callback1 (copy), ViewModelParentModule (copy)
		return {
			debugName = "Bar",
			rowTag = if Callback2 then Callback2(p2) else nil,
			sduiContext = SduiContext,
			items = Items,
			footer = if Callback1 then Callback1(ViewModelParentModule) else nil
		}
	end)(false), ViewModelParentModule2, ViewModelParentModule
end

local function countsFor(p1)
	-- upvalues: item (copy), CountNodesModule (copy), mount (copy)
	local Items = {}
	
	for _ = 1, p1 do
		table.insert(Items, (item()))
	end
	local function v22() end
	
	local Count = 0
	local CountNodesModuleResult = CountNodesModule(function()
		-- upvalues: mount (upval), Items (copy), v22 (ref), Count (ref)
		local MountResult, MountResult2 = mount(Items)
		v22 = MountResult2
		Count = #MountResult.rows(false)
	end)
	v22()
	
	return CountNodesModuleResult, Count
end

DescribeFunction("ActionBar", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), mount (copy), ExpectFunction (copy), countsFor (copy), AssertWithinCostModule (copy), Mount (copy), CountOwnNodesModule (copy)
	ItFunction("SHOULD not reconcile the items when only a presentation input changes", function()
		-- upvalues: SignalsModule (upval), mount (upval), ExpectFunction (upval)
		local Count = 0
		local self = setmetatable({
			componentType = "Text",
			props = { text = "Item" },
			analyticsContext = {}
		}, {
			__index = function()
				-- upvalues: Count (ref)
				Count += 1
				
				return nil
			end
		})
		local Row, Row2 = SignalsModule.createSignal("row")
		local MountResult, MountResult2 = mount({ self }, false, nil, Row)
		MountResult.rows(false)
		local Count1: number = Count
		Row2("row gap-large")
		MountResult.rows(false)
		MountResult2()
		ExpectFunction(Count1).toBeGreaterThan(0)
		ExpectFunction(Count).toBe(Count1)
	end)
	ItFunction("SHOULD add no node of its own per item beyond core's one computed per child node", function()
		-- upvalues: countsFor (upval), ExpectFunction (upval), AssertWithinCostModule (upval), Mount (upval)
		local CountsForResult, CountsForResult2 = countsFor(1)
		local CountsForResult1, CountsForResult2_1 = countsFor(6)
		local CountsForResultDelta = CountsForResult2_1 - CountsForResult2
		ExpectFunction(CountsForResultDelta).toBe(5)
		AssertWithinCostModule(Mount, {
			computeds = (CountsForResult1.computeds - CountsForResult.computeds - CountsForResultDelta) / CountsForResultDelta,
			signals = (CountsForResult1.signals - CountsForResult.signals) / CountsForResultDelta,
			effects = (CountsForResult1.effects - CountsForResult.effects) / CountsForResultDelta
		})
	end)
	ItFunction("SHOULD hold the fixed per-bar nodes its parity row states", function()
		-- upvalues: CountOwnNodesModule (upval), mount (upval), ExpectFunction (upval), Mount (upval)
		local Callback: () -> () = nil
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p2)
			-- upvalues: mount (upval), Callback (ref)
			return function()
				-- upvalues: mount (upval), p2 (copy), Callback (upval)
				local MountResult, MountResult2 = mount({}, p2)
				Callback = MountResult2
				
				if not p2 then
					MountResult.rows(false)
				end
			end
		end)
		
		if Callback then
			Callback()
		end
		ExpectFunction(CountOwnNodesModuleResult.signals or 0).toBeLessThanOrEqual(Mount.ours.signals or 0)
		ExpectFunction(CountOwnNodesModuleResult.computeds or 0).toBeLessThanOrEqual(Mount.ours.computeds or 0)
		ExpectFunction(CountOwnNodesModuleResult.effects or 0).toBeLessThanOrEqual(Mount.ours.effects or 0)
		ExpectFunction((CountOwnNodesModuleResult.computeds or 0) + (CountOwnNodesModuleResult.effects or 0)).toBeGreaterThan(0)
	end)
end)
DescribeFunction("ActionBar default focus", function()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), ChildNodeFunction (copy), SignalsModule (copy), mount (copy), item (copy), ItFunction (copy), ExpectFunction (copy)
	local List = {}
	local Count = 0
	
	local function footerNode(p2, p3)
		-- upvalues: Count (ref), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), List (copy), ChildNodeFunction (upval), SignalsModule (upval)
		Count += 1
		local FooterName: string = `Footer{Count}`
		GetSduiNodeDefinitionsModule().register(FooterName, function()
			-- upvalues: InputsMappingFunction (upval), FooterName (copy), p3 (copy), List (upval)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = FooterName,
						viewModel = function(p4)
							-- upvalues: p3 (upval), List (upval)
							if p3 then
								p4.defaultFocus({ self = true })
							end
							local t = {}
							table.insert(List, t)
							
							return t
						end
					},
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		
		return ChildNodeFunction(p2, (SignalsModule.createSignal({
			config = {
				componentType = FooterName,
				props = {},
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			debugName = FooterName
		})))(false)
	end
	
	local function targetOf(p2)
		-- upvalues: List (copy), mount (upval), item (upval), footerNode (copy)
		table.clear(List)
		local MountResult, MountResult2, MountResult3 = mount({ item(), (item()) }, false, function(p3)
			-- upvalues: footerNode (upval), p2 (copy)
			return footerNode(p3, p2)
		end)
		MountResult3.defaultFocus({
			target = function()
				-- upvalues: MountResult (copy)
				return MountResult
			end
		})
		local DefaultFocusTargetResult = MountResult3.defaultFocusTarget(false)
		MountResult2()
		
		return DefaultFocusTargetResult
	end
	
	ItFunction("SHOULD give a focusable footer initial focus when no item takes it", function()
		-- upvalues: targetOf (copy), ExpectFunction (upval), List (copy)
		ExpectFunction((targetOf(true))).toBe(List[1])
	end)
	ItFunction("SHOULD give no initial focus when neither the items nor the footer take it", function()
		-- upvalues: ExpectFunction (upval), targetOf (copy)
		ExpectFunction((targetOf(false))).toBeNil()
	end)
end)