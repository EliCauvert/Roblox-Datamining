local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local SupportsGamepadBumperNavigationModule = require(script.Parent.supportsGamepadBumperNavigation)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function withFlag(FFlagAddGamepadBumperNavigation3)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), SupportsGamepadBumperNavigationModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagAddGamepadBumperNavigation3 = FFlagAddGamepadBumperNavigation3
	Callback({ flags = DefaultHostFlagsModuleResult })
	
	return SupportsGamepadBumperNavigationModule()
end

DescribeFunction("supportsGamepadBumperNavigation", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), withFlag (copy)
	ItFunction("is true when the flag is on", function()
		-- upvalues: ExpectFunction (upval), withFlag (upval)
		ExpectFunction(withFlag(true)).toBe(true)
	end)
	ItFunction("is false when the flag is off", function()
		-- upvalues: ExpectFunction (upval), withFlag (upval)
		ExpectFunction(withFlag(false)).toBe(false)
	end)
end)