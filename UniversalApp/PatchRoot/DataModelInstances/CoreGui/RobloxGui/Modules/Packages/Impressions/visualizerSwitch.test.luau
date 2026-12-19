local Parent = script:FindFirstAncestor("Impressions").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GetVisualizerSwitchModule = require(script.Parent.getVisualizerSwitch)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function _()
	-- upvalues: DefaultHostFlagsModule (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	
	return Copy
end

DescribeFunction("VisualizerSwitch", function()
	-- upvalues: ItFunction (copy), Callback (copy), DefaultHostFlagsModule (copy), ExpectFunction (copy), GetVisualizerSwitchModule (copy)
	ItFunction("starts off with the flag off", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModule (upval), ExpectFunction (upval), GetVisualizerSwitchModule (upval)
		Callback({ flags = table.clone(DefaultHostFlagsModule()) })
		ExpectFunction(GetVisualizerSwitchModule.get().getIsEnabled(false)).toBe(false)
	end)
	ItFunction("starts at the flag, follows a runtime set, and restarts from the flag on a new host", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModule (upval), GetVisualizerSwitchModule (upval), ExpectFunction (upval)
		local Copy = table.clone(DefaultHostFlagsModule())
		Copy.FFlagDebugEnableImpressionsVisualizer = true
		Callback({ flags = Copy })
		local GetResult = GetVisualizerSwitchModule.get()
		ExpectFunction(GetResult.getIsEnabled(false)).toBe(true)
		GetResult.setIsEnabled(false)
		ExpectFunction(GetVisualizerSwitchModule.get().getIsEnabled(false)).toBe(false)
		local Copy1 = table.clone(DefaultHostFlagsModule())
		Copy1.FFlagDebugEnableImpressionsVisualizer = true
		Callback({ flags = Copy1 })
		ExpectFunction(GetVisualizerSwitchModule.get().getIsEnabled(false)).toBe(true)
	end)
end)