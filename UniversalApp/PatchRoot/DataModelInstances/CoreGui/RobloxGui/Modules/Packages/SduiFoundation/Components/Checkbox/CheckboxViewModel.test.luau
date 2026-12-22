local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local SignalsModule = require(Parent.Signals)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CheckboxModule = require(Components.Checkbox)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback({})
end)

local function create(p1, p2)
	-- upvalues: CreateViewModelParentModule (copy), CheckboxModule (copy), SignalsModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	
	return ViewModelParentModule.createChild(p2 or CheckboxModule.definition, (SignalsModule.createSignal(p1)))(false), ViewModelParentModule2
end

DescribeFunction("Checkbox ViewModel", function()
	-- upvalues: ItFunction (copy), Jest (copy), create (copy), ExpectFunction (copy), CheckboxModule (copy), CountNodesModule (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD start from the template's isChecked and run the action with the new state on each toggle", function()
		-- upvalues: Jest (upval), create (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local CreateResult, CreateResult2 = create({ label = "A", isChecked = true, onActivated = FnResult })
		ExpectFunction(CreateResult.isChecked(false)).toBe(true)
		CreateResult.onToggle(false)
		ExpectFunction(CreateResult.isChecked(false)).toBe(false)
		ExpectFunction(FnResult).toHaveBeenLastCalledWith(nil, nil, { isChecked = false })
		CreateResult.onToggle(true)
		ExpectFunction(CreateResult.isChecked(false)).toBe(true)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		CreateResult2()
	end)
	ItFunction("SHOULD not throw on a toggle when the template has no action", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2 = create({ label = "A" })
		ExpectFunction(CreateResult.isChecked(false)).toBe(false)
		ExpectFunction(function()
			-- upvalues: CreateResult (copy)
			CreateResult.onToggle(true)
		end).never.toThrow()
		ExpectFunction(CreateResult.isChecked(false)).toBe(true)
		CreateResult2()
	end)
	ItFunction("SHOULD own one signal, at or under lua-apps' one useState, and no computed or effect", function()
		-- upvalues: CheckboxModule (upval), create (upval), CountNodesModule (upval), AssertWithinCostModule (upval), ParityCostsModule (upval), ExpectFunction (upval)
		local Copy = table.clone(CheckboxModule.definition)
		
		function Copy.viewModel()
			return {}
		end
		
		local _, CreateResult2 = create({ label = "A", isChecked = true }, Copy)
		CreateResult2()
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: create (upval), Copy (copy)
			local _, CreateResult2 = create({ label = "A", isChecked = true }, Copy)
			CreateResult2()
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: create (upval)
			local _, CreateResult2 = create({ label = "A", isChecked = true })
			CreateResult2()
		end)
		local config = {
			signals = CountNodesModuleResult1.signals - CountNodesModuleResult.signals,
			computeds = CountNodesModuleResult1.computeds - CountNodesModuleResult.computeds,
			effects = CountNodesModuleResult1.effects - CountNodesModuleResult.effects
		}
		AssertWithinCostModule(ParityCostsModule["sdui-foundation:modules/server-driven-ui/sdui-foundation/src/Components/SduiCheckbox.lua"].mount, {
			signals = config.signals,
			computeds = config.computeds,
			effects = config.effects
		})
		ExpectFunction(config).toEqual({
			signals = ParityCostsModule["sdui-foundation:modules/server-driven-ui/sdui-foundation/src/Components/SduiCheckbox.lua"].mount.ours.signals,
			computeds = ParityCostsModule["sdui-foundation:modules/server-driven-ui/sdui-foundation/src/Components/SduiCheckbox.lua"].mount.ours.computeds,
			effects = ParityCostsModule["sdui-foundation:modules/server-driven-ui/sdui-foundation/src/Components/SduiCheckbox.lua"].mount.ours.effects
		})
	end)
end)