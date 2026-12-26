-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local MessageBusService = game:GetService("MessageBusService")
local FFlagMomentsPostOutcomeShareAnalyticsModule = require(Moments.Flags.FFlagMomentsPostOutcomeShareAnalytics)
local ToastNotificationsMessageId = MessageBusService:GetMessageId("ToastNotifications", "MomentPostOutcomeShare")

return function(p1)
	-- upvalues: FFlagMomentsPostOutcomeShareAnalyticsModule (copy), Moments (copy), MessageBusService (copy), ToastNotificationsMessageId (copy)
	local v1 = nil
	local Callback = nil
	
	if FFlagMomentsPostOutcomeShareAnalyticsModule then
		local T = {}
		v1 = T
		local SendrPostOutcomeToastModule = require(Moments.Components.PostFeedback.PostOutcome.sendrPostOutcomeToast)
		Callback = SendrPostOutcomeToastModule.listen(function(p2)
			-- upvalues: SendrPostOutcomeToastModule (copy), T (copy)
			local ParseResult = SendrPostOutcomeToastModule.parse(p2)
			
			if ParseResult ~= nil and ParseResult.feedItemId ~= nil then
				T[string.lower(ParseResult.feedItemId)] = {
					notificationId = p2.notificationId,
					correlationId = ParseResult.correlationId
				}
			end
		end)
	end
	local SubscribeResult = MessageBusService:Subscribe(ToastNotificationsMessageId, function(p2)
		-- upvalues: p1 (copy), FFlagMomentsPostOutcomeShareAnalyticsModule (upval), v1 (ref)
		if p1.shouldIgnore ~= nil and p1.shouldIgnore() then return end
		local FeedItemId = if type(p2) == "table" then p2.feedItemId else nil
		local ShareMomentFromDeepLinkModule: (any) -> () = require(script.Parent.shareMomentFromDeepLink)
		
		if FFlagMomentsPostOutcomeShareAnalyticsModule then
			local v2 = if v1 == nil or type(FeedItemId) ~= "string" then nil else v1[string.lower(FeedItemId)]
			ShareMomentFromDeepLinkModule({
				surface = "toast",
				feedItemId = if type(FeedItemId) == "string" then FeedItemId else nil,
				localize = p1.localize,
				showAppToast = p1.showToast,
				notificationId = if v2 == nil then nil else v2.notificationId,
				correlationId = if v2 == nil then nil else v2.correlationId,
				universeId = if p1.getUniverseId == nil then nil else p1.getUniverseId()
			})
		else
			ShareMomentFromDeepLinkModule({
				feedItemId = if type(FeedItemId) == "string" then FeedItemId else nil,
				localize = p1.localize,
				showAppToast = p1.showToast
			})
		end
	end, false, false)
	
	return function()
		-- upvalues: SubscribeResult (copy), FFlagMomentsPostOutcomeShareAnalyticsModule (upval), Callback (ref)
		SubscribeResult:Disconnect()
		
		if FFlagMomentsPostOutcomeShareAnalyticsModule and Callback ~= nil then
			Callback()
		end
	end
end