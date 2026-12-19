local SubscribeModule = require(script:FindFirstAncestor("Friends").Parent.Realtime.subscribe)

return table.freeze({
	start = function(p1)
		-- upvalues: SubscribeModule (copy)
		local list = {
			SubscribeModule("FriendshipNotifications", {
				onEvent = function(p2, p3)
					-- upvalues: p1 (copy)
					p1.onFriendshipNotification(p2, p3)
				end
			})
		}
		
		return function()
			-- upvalues: list (copy)
			for _, value in list do
				value()
			end
		end
	end
})