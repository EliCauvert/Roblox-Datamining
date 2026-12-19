local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GcProbeModule = require(script.Parent.gcProbe)
DescribeFunction("gcProbe", function()
	-- upvalues: ItFunction (copy), GcProbeModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD collect an unreachable value and keep a reachable one", function()
		-- upvalues: GcProbeModule (upval), ExpectFunction (upval)
		local config = { name = "held" }
		local WatchResult = GcProbeModule.watch(config)
		local Dropped = GcProbeModule.watch({ name = "dropped" })
		Dropped.waitUntilCollected()
		ExpectFunction(Dropped.isAlive()).toBe(false)
		ExpectFunction(WatchResult.isAlive()).toBe(true)
		ExpectFunction(config.name).toBe("held")
	end)
end)