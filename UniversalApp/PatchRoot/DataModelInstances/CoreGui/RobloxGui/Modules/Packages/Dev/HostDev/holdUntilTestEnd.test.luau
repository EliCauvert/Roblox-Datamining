local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GcProbeModule = require(script.Parent.TestHelpers.gcProbe)
local HoldUntilTestEndModule = require(script.Parent.holdUntilTestEnd)
DescribeFunction("holdUntilTestEnd", function()
	-- upvalues: ItFunction (copy), HoldUntilTestEndModule (copy), GcProbeModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep a held value alive through collection and release it after the test", function()
		-- upvalues: HoldUntilTestEndModule (upval), GcProbeModule (upval), ExpectFunction (upval)
		local List = {}
		local WatchResult = GcProbeModule.watch(HoldUntilTestEndModule(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)({ name = "held" }))
		GcProbeModule.watch({ name = "dropped" }).waitUntilCollected()
		ExpectFunction(WatchResult.isAlive()).toBe(true)
		
		for _, value in List do
			value()
		end
		WatchResult.waitUntilCollected()
		ExpectFunction(WatchResult.isAlive()).toBe(false)
	end)
end)