-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local GetAppLoadedStoreModule = require(AppChat.Stores.GetAppLoadedStore)
local RoactChatAnalyticsModule = require(AppChat.LegacyAnalytics.RoactChatAnalytics)
local NewResult = require(AppChat.Logger):new(script.Name)
local NewResult1 = require(Parent.Analytics).Analytics.new((game:GetService("RbxAnalyticsService")))
local AppChatNetworkingModule = require(Parent.AppChatNetworking)

return function()
	-- upvalues: NewResult (copy), AppChatNetworkingModule (copy), RoactChatAnalyticsModule (copy), NewResult1 (copy), GetAppLoadedStoreModule (copy)
	NewResult:info("Fetching chat metadata...")
	
	return function(p1)
		-- upvalues: AppChatNetworkingModule (upval), NewResult (upval), RoactChatAnalyticsModule (upval), NewResult1 (upval), GetAppLoadedStoreModule (upval)
		local LocalUserId = p1:getState().LocalUserId
		
		return p1:dispatch(AppChatNetworkingModule.rodux.GetMetadata.API()):andThen(function(Result)
			-- upvalues: NewResult (upval), LocalUserId (copy), RoactChatAnalyticsModule (upval), NewResult1 (upval), GetAppLoadedStoreModule (upval)
			local IsChatEnabled = Result.responseBody.isChatEnabled
			
			if IsChatEnabled then
				NewResult:info("Chat is enabled and privacy settings allow chat")
				
				if LocalUserId then
					RoactChatAnalyticsModule.new(NewResult1, LocalUserId):userLoadedChat()
				end
			else
				NewResult:info("Chat is disabled or privacy settings do not allow chat")
			end
			GetAppLoadedStoreModule(false).setAppLoaded(IsChatEnabled)
			
			return IsChatEnabled
		end):catch(function(Err)
			-- upvalues: NewResult (upval)
			NewResult:warning("FetchChatData failed with error: {}", (tostring(Err)))
		end)
	end
end