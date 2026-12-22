local Parent = script:FindFirstAncestor("NotificationsHeaderWidget").Parent
local ObserveUserModule = require(Parent.Data.observeUser)
local SubscribeModule = require(Parent.Realtime.subscribe)
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)

return function(p1)
	-- upvalues: ObserveUserModule (copy), DelayWhileActiveModule (copy), SubscribeModule (copy)
	local Host = p1.host
	local Store = p1.store
	
	local function fetch()
		-- upvalues: Store (copy)
		Store.fetch():catch(function() end)
	end
	
	local function _(p2): number
		return tonumber(if type(p2) == "table" then p2.badgeString else nil) or 0
	end
	
	return {
		start = function()
			-- upvalues: ObserveUserModule (upval), Host (copy), DelayWhileActiveModule (upval), fetch (copy), SubscribeModule (upval), Store (copy)
			local ObserveUserModuleResult = ObserveUserModule(Host.identity, function()
				-- upvalues: DelayWhileActiveModule (upval), fetch (upval)
				return DelayWhileActiveModule(0, fetch)
			end)
			local UpdateNotificationBadge = SubscribeModule("UpdateNotificationBadge", {
				onEvent = function(p2, p3)
					-- upvalues: Store (upval)
					if p3 == "NotificationIcon" then
						Store.setUnreadCount(tonumber(if type(p2) == "table" then p2.badgeString else nil) or 0)
					end
				end
			})
			local NotificationStream = SubscribeModule("NotificationStream", {
				onEvent = function(_, p2)
					-- upvalues: Store (upval)
					if p2 == "NotificationsRead" then
						Store.setUnreadCount(0)
						
						return
					else
						Store.refetch()
					end
				end,
				onResync = function(p2)
					-- upvalues: Store (upval)
					if p2 == "resumed" or p2 == "missedEvents" then
						Store.refetch()
					end
				end
			})
			
			return function()
				-- upvalues: ObserveUserModuleResult (copy), UpdateNotificationBadge (copy), NotificationStream (copy)
				ObserveUserModuleResult()
				UpdateNotificationBadge()
				NotificationStream()
			end
		end
	}
end