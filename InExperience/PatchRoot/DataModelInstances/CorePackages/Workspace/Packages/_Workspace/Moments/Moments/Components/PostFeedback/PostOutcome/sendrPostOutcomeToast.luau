-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local ToastNotificationsProtocolModule = require(Parent.ToastNotificationsProtocol)
local ConstantsModule = require(Moments.Constants)
local Default = ToastNotificationsProtocolModule.ToastNotificationProtocol.default

local function readOptionalString(p1, p2) --[[ Line: 34 | Recovered 3 calls inlined by the compiler ]]
	local v1 = p1[p2]
	
	return if type(v1) == "string" and v1 ~= "" then v1 else nil
end

return {
	parse = function(p1)
		-- upvalues: HttpService (copy), readOptionalString (copy)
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
		local CorrelationId = readOptionalString(Result, "correlationId")
		
		if CorrelationId == nil then
			return nil
		else
			local FeedItemId = readOptionalString(Result, "feedItemId")
			
			return {
				status = Status,
				correlationId = CorrelationId,
				feedItemId = FeedItemId,
				reason = readOptionalString(Result, "reason")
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