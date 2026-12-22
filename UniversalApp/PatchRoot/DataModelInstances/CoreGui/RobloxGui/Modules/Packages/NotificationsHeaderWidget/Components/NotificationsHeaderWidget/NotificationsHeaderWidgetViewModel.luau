local Parent = script:FindFirstAncestor("Components").Parent.Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local NotificationsAnalyticsModule = require(Parent.NotificationsHeaderWidget.NotificationsAnalytics)

return function(p1)
	-- upvalues: Parent (copy), NotificationsAnalyticsModule (copy), RuntimeHostModule (copy)
	local GetUnreadCountFunction = require(Parent.NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount
	local GetRestrictedFunction = require(Parent.NotificationsHeaderWidget.Generated.StateStores.FriendRestrictionStateStore).get().getRestricted
	local v1 = nil
	p1.whileAttached(function(p2)
		-- upvalues: GetUnreadCountFunction (copy), v1 (ref), NotificationsAnalyticsModule (upval)
		p2.effect(function(p3)
			-- upvalues: GetUnreadCountFunction (upval), v1 (upval), NotificationsAnalyticsModule (upval)
			local UnreadCount: number = GetUnreadCountFunction(p3)
			
			if UnreadCount > 0 and UnreadCount ~= v1 then
				NotificationsAnalyticsModule.logOpenCTAShown(UnreadCount)
			end
			v1 = UnreadCount
		end)
	end)
	
	return {
		badge = function(p2)
			-- upvalues: GetRestrictedFunction (copy), GetUnreadCountFunction (copy)
			return if GetRestrictedFunction(p2) then 0 else GetUnreadCountFunction(p2)
		end,
		onActivated = function()
			-- upvalues: NotificationsAnalyticsModule (upval), GetUnreadCountFunction (copy), RuntimeHostModule (upval)
			NotificationsAnalyticsModule.logOpenContent(GetUnreadCountFunction(false))
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "NotificationStream" }
			})
		end
	}
end