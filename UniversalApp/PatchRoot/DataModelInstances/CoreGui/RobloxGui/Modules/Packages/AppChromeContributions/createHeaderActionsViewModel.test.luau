local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateHeaderActionsViewModelModule = require(script.Parent.createHeaderActionsViewModel)
local Route = require(Parent.PortPlaceholder.Generated.PortPlaceholderDefinition).route
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function _(p1)
	for _, call in p1.calls do
		if call.method == "showDialog" then
			return call.arguments[1]
		end
	end
	return nil
end

DescribeFunction("createHeaderActionsViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateHeaderActionsViewModelModule (copy), ExpectFunction (copy), Route (copy)
	ItFunction("SHOULD open the PortPlaceholder Dialog for the notification stream on the notifications press", function()
		-- upvalues: Callback (upval), CreateHeaderActionsViewModelModule (upval), ExpectFunction (upval), Route (upval)
		local CallbackResult = Callback()
		CreateHeaderActionsViewModelModule().notifications.onActivated()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe(Route)
		ExpectFunction(Argument.routeParameters.surface).toBe("NotificationStream")
	end)
	ItFunction("SHOULD open the PortPlaceholder Dialog for the purchase surface on the buyRobux press", function()
		-- upvalues: Callback (upval), CreateHeaderActionsViewModelModule (upval), ExpectFunction (upval), Route (upval)
		local CallbackResult = Callback()
		CreateHeaderActionsViewModelModule().buyRobux.onActivated()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe(Route)
		ExpectFunction(Argument.routeParameters.surface).toBe("PurchaseRobux")
	end)
end)