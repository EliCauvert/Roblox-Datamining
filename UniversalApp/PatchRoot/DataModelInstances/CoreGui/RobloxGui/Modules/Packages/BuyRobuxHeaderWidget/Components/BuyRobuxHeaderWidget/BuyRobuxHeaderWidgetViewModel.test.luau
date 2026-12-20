local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BuyRobuxHeaderWidgetViewModelModule = require(Components.BuyRobuxHeaderWidget.BuyRobuxHeaderWidgetViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function makeContext()
	return {
		inputs = function()
			return {}
		end,
		whileAttached = function() end
	}
end

local function _(p1)
	for _, call in p1.calls do
		if call.method == "showDialog" then
			return call.arguments[1]
		end
	end
	return nil
end

DescribeFunction("BuyRobuxHeaderWidgetViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), BuyRobuxHeaderWidgetViewModelModule (copy), makeContext (copy), ExpectFunction (copy)
	ItFunction("SHOULD open the PortPlaceholder Dialog for PurchaseRobux on the press", function()
		-- upvalues: Callback (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		BuyRobuxHeaderWidgetViewModelModule((makeContext())).onActivated()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe("PortPlaceholder")
		ExpectFunction(Argument.routeParameters.surface).toBe("PurchaseRobux")
	end)
end)