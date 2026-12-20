local Parent = script:FindFirstAncestor("Components").Parent.Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)

return function(p1)
	-- upvalues: Parent (copy), RuntimeHostModule (copy)
	p1.whileAttached(function(_) end)
	
	return {
		badge = require(Parent.NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount,
		onActivated = function()
			-- upvalues: RuntimeHostModule (upval)
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "NotificationStream" }
			})
		end
	}
end