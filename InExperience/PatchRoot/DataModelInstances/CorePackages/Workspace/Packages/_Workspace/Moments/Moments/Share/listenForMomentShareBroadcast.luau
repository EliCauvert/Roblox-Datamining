local MessageBusService = game:GetService("MessageBusService")
local ToastNotificationsMessageId = MessageBusService:GetMessageId("ToastNotifications", "MomentPostOutcomeShare")

return function(p1)
	-- upvalues: MessageBusService (copy), ToastNotificationsMessageId (copy)
	local SubscribeResult = MessageBusService:Subscribe(ToastNotificationsMessageId, function(p2)
		-- upvalues: p1 (copy)
		if p1.shouldIgnore == nil or not p1.shouldIgnore() then
			local FeedItemId = if type(p2) == "table" then p2.feedItemId else nil
			require(script.Parent.shareMomentFromDeepLink)({
				feedItemId = if type(FeedItemId) == "string" then FeedItemId else nil,
				localize = p1.localize,
				showAppToast = p1.showToast
			})
			
			return
		end
	end, false, false)
	
	return function()
		-- upvalues: SubscribeResult (copy)
		SubscribeResult:Disconnect()
	end
end