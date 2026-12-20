local Parent = script:FindFirstAncestor("MarginFixture").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local HoldUntilTestEndModule = require(Parent.Dev.HostDev.holdUntilTestEnd)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local NavigationStructureOfModule = require(Parent.AppShell.navigationStructureOf)
local OpenHeldRouteModule = require(script.Parent.openHeldRoute)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Callback1 = HoldUntilTestEndModule(JestGlobalsModule.afterEach)
DescribeFunction("openHeldRoute", function()
	-- upvalues: ItFunction (copy), Callback (copy), NavigationStructureOfModule (copy), Callback1 (copy), OpenHeldRouteModule (copy), ExpectFunction (copy)
	ItFunction("navigates to a page the app holds", function()
		-- upvalues: Callback (upval), NavigationStructureOfModule (upval), Callback1 (upval), OpenHeldRouteModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		NavigationStructureOfModule.register(CallbackResult, Callback1({
			canOpen = function(p1): boolean
				return p1 == "Held"
			end
		}))
		OpenHeldRouteModule("Held")
		ExpectFunction(CallbackResult.recorded.navigations).toEqual({ { method = "navigate", route = "Held" } })
	end)
	ItFunction("opens nothing for a page the app does not hold", function()
		-- upvalues: Callback (upval), NavigationStructureOfModule (upval), Callback1 (upval), OpenHeldRouteModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		NavigationStructureOfModule.register(CallbackResult, Callback1({
			canOpen = function(p1): boolean
				return p1 == "Held"
			end
		}))
		OpenHeldRouteModule("Unheld")
		ExpectFunction(CallbackResult.recorded.navigations).toEqual({})
	end)
	ItFunction("opens nothing when the host has no navigation structure", function()
		-- upvalues: Callback (upval), OpenHeldRouteModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		OpenHeldRouteModule("Held")
		ExpectFunction(CallbackResult.recorded.navigations).toEqual({})
	end)
end)