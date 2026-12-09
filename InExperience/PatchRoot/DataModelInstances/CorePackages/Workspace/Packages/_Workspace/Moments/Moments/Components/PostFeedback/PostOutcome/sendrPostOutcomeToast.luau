local Moments = script:FindFirstAncestor("Moments")
local HttpService = game:GetService("HttpService")
local ConstantsModule = require(Moments.Constants)
local Default = require(Moments.Parent.ToastNotificationsProtocol).ToastNotificationProtocol.default

local function _(p1, p2)
	local v1 = p1[p2]
	
	return if type(v1) == "string" and v1 ~= "" then v1 else nil
end

return {
	parse = function(p1)
		-- upvalues: HttpService (copy)
		local LifecycleData = p1.lifecycleData
		
		if type(LifecycleData) ~= "string" or LifecycleData == "" then
			return nil
		end
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), LifecycleData (copy)
			return HttpService:JSONDecode(LifecycleData)
		end)
		
		if not Success or type(Result) ~= "table" then
			return nil
		end
		local Status: string? = nil
		
		if Result.status == "Success" then
			Status = "Success"
		elseif Result.status == "Failed" then
			Status = "Failed"
		else
			if Result.status ~= "Moderated" then
				return nil
			end
			Status = "Moderated"
		end
		local CorrelationId = Result.correlationId
		local CorrelationId1 = if type(CorrelationId) == "string" and CorrelationId ~= "" then CorrelationId else nil
		
		if CorrelationId1 == nil then
			return nil
		else
			local FeedItemId = Result.feedItemId
			local FeedItemId1 = if type(FeedItemId) == "string" and FeedItemId ~= "" then FeedItemId else nil
			local Reason = Result.reason
			
			return {
				status = Status,
				correlationId = CorrelationId1,
				feedItemId = FeedItemId1,
				reason = if type(Reason) == "string" and Reason ~= "" then Reason else nil
			}
		end
	end,
	listen = function(Callback)
		-- upvalues: Default (copy), ConstantsModule (copy)
		local ListenToDisplayNotificationResult = Default:listenToDisplayNotification(function(p1)
			-- upvalues: ConstantsModule (upval), Callback (copy)
			if type(p1) ~= "table" then return end
			if p1.notificationType == ConstantsModule.PostOutcomeToastNotificationType then
				Callback(p1)
			end
		end)
		
		return function()
			-- upvalues: ListenToDisplayNotificationResult (copy)
			ListenToDisplayNotificationResult:Disconnect()
		end
	end,
	dismiss = function(p1): boolean
		-- upvalues: Default (copy)
		local NotificationId = p1.notificationId
		
		if NotificationId == nil then
			return false
		else
			Default:dismissNotification(NotificationId)
			
			return true
		end
	end
}