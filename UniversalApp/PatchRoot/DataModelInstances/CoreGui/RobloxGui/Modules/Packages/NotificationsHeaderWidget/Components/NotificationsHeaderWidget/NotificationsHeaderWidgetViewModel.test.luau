local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local OverrideHostScopeModule = require(Parent.Dev.HostDev.overrideHostScope)
local NotificationsHeaderWidgetStateStoreFakesModule = require(Parent.Dev.NotificationsHeaderWidgetDev.Generated.NotificationsHeaderWidgetStateStoreFakes)
local NotificationsHeaderWidgetViewModelModule = require(Components.NotificationsHeaderWidget.NotificationsHeaderWidgetViewModel)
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

DescribeFunction("NotificationsHeaderWidgetViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), NotificationsHeaderWidgetViewModelModule (copy), makeContext (copy), ExpectFunction (copy), NotificationsHeaderWidgetStateStoreFakesModule (copy), OverrideHostScopeModule (copy)
	ItFunction("SHOULD open the PortPlaceholder Dialog for NotificationStream on the press", function()
		-- upvalues: Callback (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		NotificationsHeaderWidgetViewModelModule((makeContext())).onActivated()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe("PortPlaceholder")
		ExpectFunction(Argument.routeParameters.surface).toBe("NotificationStream")
	end)
	ItFunction("SHOULD show the host-wide unread count as the badge and follow its changes", function()
		-- upvalues: Callback (upval), NotificationsHeaderWidgetStateStoreFakesModule (upval), OverrideHostScopeModule (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		Callback()
		local UnreadCountResult = NotificationsHeaderWidgetStateStoreFakesModule.UnreadCount({ unreadCount = 4 })
		OverrideHostScopeModule("NotificationsHeaderWidget.UnreadCount", UnreadCountResult)
		local NotificationsHeaderWidgetViewModelModuleResult = NotificationsHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(NotificationsHeaderWidgetViewModelModuleResult.badge(false)).toBe(4)
		UnreadCountResult.setUnreadCount(0)
		ExpectFunction(NotificationsHeaderWidgetViewModelModuleResult.badge(false)).toBe(0)
	end)
end)