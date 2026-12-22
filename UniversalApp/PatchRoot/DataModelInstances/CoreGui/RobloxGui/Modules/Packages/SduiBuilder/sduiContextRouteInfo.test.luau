local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local JestGlobalsModule = require(SduiBuilder.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiContextRouteInfoModule = require(SduiBuilder.sduiContextRouteInfo)
DescribeFunction("deriveSduiContext", function()
	-- upvalues: ItFunction (copy), SduiContextRouteInfoModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD scope a frozen clone and keep the owners link through both clones", function()
		-- upvalues: SduiContextRouteInfoModule (upval), ExpectFunction (upval)
		local Frozen = table.freeze({ route = table.freeze({ appPage = "Games" }) })
		local Logger = {}
		local FreezeResult = SduiContextRouteInfoModule.freeze({ appPage = "Games", dependencies = { logger = Logger } }, Frozen)
		local Logger1 = {}
		local Logger2 = {}
		local DeriveResult = SduiContextRouteInfoModule.derive(FreezeResult, { dependencies = { logger = Logger1 } })
		local DeriveResult1 = SduiContextRouteInfoModule.derive(DeriveResult, { dependencies = { logger = Logger2 } })
		ExpectFunction(DeriveResult1.dependencies.logger).toBe(Logger2)
		ExpectFunction(DeriveResult.dependencies.logger).toBe(Logger1)
		ExpectFunction(FreezeResult.dependencies.logger).toBe(Logger)
		ExpectFunction(DeriveResult1.appPage).toBe("Games")
		
		for _, value in { FreezeResult, DeriveResult, DeriveResult1 } do
			ExpectFunction(table.isfrozen(value)).toBe(true)
			ExpectFunction(SduiContextRouteInfoModule.routeInfoOf(value)).toBe(Frozen)
		end
	end)
	ItFunction("SHOULD have no owners for a context the edge adapter did not build", function()
		-- upvalues: ExpectFunction (upval), SduiContextRouteInfoModule (upval)
		ExpectFunction(SduiContextRouteInfoModule.routeInfoOf({ appPage = "Games" })).toBe(nil)
	end)
end)