local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFriendsChatSettingsStoreModule = require(Parent.AppChat.GetFriendsChatSettingsStore)
local GetLocalUserIdModule = require(script.Parent.Parent.Parent.Utils.getLocalUserId)
local FFlagExpChatFriendsRespectWindowEnabledModule = require(FriendsChat.Flags.FFlagExpChatFriendsRespectWindowEnabled)
local FFlagFriendsChatSuggestedUsersModule = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsers)
local FIntFriendsChatSuggestedUsersFriendCountThresholdModule = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendCountThreshold)
local FFlagExpChatCanShowFriendsTab = SharedFlagsModule.FFlagExpChatCanShowFriendsTab
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlagsModule.FFlagExpChatFriendsTabRequireDefaultChannels
local FFlagFriendsChatHasFriendsGate = SharedFlagsModule.FFlagFriendsChatHasFriendsGate
local FFlagExpChatFriendsTabFewFriendsUserExposure = SharedFlagsModule.FFlagExpChatFriendsTabFewFriendsUserExposure
local TextChatService = game:GetService("TextChatService")
local GetAppPolicyStoreFunction = require(Parent.UniversalAppPolicy).GetAppPolicyStore
local GetResult = if FFlagFriendsChatHasFriendsGate then require(Parent.DataHydration).Friends.FriendsStore.get() else nil

local function _(p1, p2)
	-- upvalues: GetLocalUserIdModule (copy)
	if p1 == nil then
		return nil
	end
	local LocalUserIdModule = GetLocalUserIdModule()
	
	if LocalUserIdModule == nil then
		return nil
	else
		local FriendsCountByUserId = p1.GetFriendsCountByUserId((tostring(LocalUserIdModule)))
		
		return if FriendsCountByUserId then FriendsCountByUserId.data(p2) else nil
	end
end

return function()
	-- upvalues: GetFriendsChatSettingsStoreModule (copy), TextChatService (copy), FFlagExpChatFriendsRespectWindowEnabledModule (copy), SignalsModule (copy), GetAppPolicyStoreFunction (copy), FFlagFriendsChatHasFriendsGate (copy), FFlagExpChatCanShowFriendsTab (copy), GetLocalUserIdModule (copy), GetResult (ref), FFlagFriendsChatSuggestedUsersModule (copy), FFlagExpChatFriendsTabRequireDefaultChannels (copy), FFlagExpChatFriendsTabFewFriendsUserExposure (copy), DataHydrationModule (copy), FIntFriendsChatSuggestedUsersFriendCountThresholdModule (copy)
	local FriendsChatSettingsStoreModule = GetFriendsChatSettingsStoreModule(false)
	local CreateDefaultTextChannels = TextChatService.CreateDefaultTextChannels
	local Callback = nil
	local Connection = nil
	
	if FFlagExpChatFriendsRespectWindowEnabledModule then
		local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
		local Signal2
		Callback, Signal2 = SignalsModule.createSignal(ChatWindowConfiguration == nil or ChatWindowConfiguration.Enabled)
		
		if ChatWindowConfiguration then
			Connection = ChatWindowConfiguration:GetPropertyChangedSignal("Enabled"):Connect(function()
				-- upvalues: Signal2 (copy), ChatWindowConfiguration (copy)
				Signal2(ChatWindowConfiguration.Enabled)
			end)
		end
	end
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: FFlagExpChatFriendsRespectWindowEnabledModule (upval), Callback (ref), GetAppPolicyStoreFunction (upval), FFlagFriendsChatHasFriendsGate (upval), FFlagExpChatCanShowFriendsTab (upval), GetLocalUserIdModule (upval), GetResult (upval), FFlagFriendsChatSuggestedUsersModule (upval), FriendsChatSettingsStoreModule (copy), FFlagExpChatFriendsTabRequireDefaultChannels (upval), CreateDefaultTextChannels (copy)
		if FFlagExpChatFriendsRespectWindowEnabledModule and not Callback(p1) then
			return false
		end
		local CanSeeFriendsTab = GetAppPolicyStoreFunction(false).getAppPolicy(p1).getCanSeeFriendsTab()
		local Flag = true
		
		if FFlagFriendsChatHasFriendsGate and FFlagExpChatCanShowFriendsTab then
			Flag = false
			local LocalUserIdModule = GetLocalUserIdModule()
			
			if LocalUserIdModule ~= nil then
				local FriendsCountByUserId = GetResult.GetFriendsCountByUserId((tostring(LocalUserIdModule)))
				local DataResult = if FriendsCountByUserId then FriendsCountByUserId.data(p1) else nil
				Flag = DataResult ~= nil and (FFlagFriendsChatSuggestedUsersModule or DataResult > 0)
			end
		end
		return FFlagExpChatCanShowFriendsTab and (CanSeeFriendsTab and (Flag and (FriendsChatSettingsStoreModule.getChatEnabled(p1) and (FriendsChatSettingsStoreModule.getChatUserMessagesEnabled(p1) ~= false and (not FFlagExpChatFriendsTabRequireDefaultChannels or CreateDefaultTextChannels)))))
	end)
	
	local function isFriendsTabEligible(p1, GetResult, Callback1)
		-- upvalues: FFlagExpChatFriendsRespectWindowEnabledModule (upval), Callback (ref), GetAppPolicyStoreFunction (upval), GetLocalUserIdModule (upval), FFlagExpChatCanShowFriendsTab (upval), FriendsChatSettingsStoreModule (copy), FFlagExpChatFriendsTabRequireDefaultChannels (upval), CreateDefaultTextChannels (copy)
		if FFlagExpChatFriendsRespectWindowEnabledModule and not Callback(p1) then
			return false
		end
		local CanSeeFriendsTab = GetAppPolicyStoreFunction(false).getAppPolicy(p1).getCanSeeFriendsTab()
		local v1 = true
		
		if Callback1 ~= nil then
			local DataResult = nil
			if GetResult == nil then
				DataResult = nil
			else
				local LocalUserIdModule = GetLocalUserIdModule()
				
				if LocalUserIdModule == nil then
					DataResult = nil
				else
					local FriendsCountByUserId = GetResult.GetFriendsCountByUserId((tostring(LocalUserIdModule)))
					DataResult = if FriendsCountByUserId then FriendsCountByUserId.data(p1) else nil
				end
			end
			v1 = Callback1(DataResult)
		end
		return FFlagExpChatCanShowFriendsTab and (CanSeeFriendsTab and (v1 and (FriendsChatSettingsStoreModule.getChatEnabled(p1) and (FriendsChatSettingsStoreModule.getChatUserMessagesEnabled(p1) ~= false and (not FFlagExpChatFriendsTabRequireDefaultChannels or CreateDefaultTextChannels)))))
	end
	
	if FFlagExpChatFriendsTabFewFriendsUserExposure then
		Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: isFriendsTabEligible (copy), GetResult (upval), FFlagFriendsChatHasFriendsGate (upval), FFlagExpChatCanShowFriendsTab (upval), FFlagFriendsChatSuggestedUsersModule (upval)
			return (isFriendsTabEligible(p1, GetResult, if FFlagFriendsChatHasFriendsGate and FFlagExpChatCanShowFriendsTab then function(p2: number)
				-- upvalues: FFlagFriendsChatSuggestedUsersModule (upval)
				return p2 ~= nil and (FFlagFriendsChatSuggestedUsersModule or p2 > 0)
			end else nil))
		end)
	end
	return {
		getIsFriendsTabVisible = Computed,
		getIsEligibleForFewFriendsUserExposure = SignalsModule.createComputed(function(p1)
			-- upvalues: GetResult (upval), DataHydrationModule (upval), isFriendsTabEligible (copy), FIntFriendsChatSuggestedUsersFriendCountThresholdModule (upval)
			return (isFriendsTabEligible(p1, GetResult or DataHydrationModule.Friends.FriendsStore.get(), function(p2): boolean
				-- upvalues: FIntFriendsChatSuggestedUsersFriendCountThresholdModule (upval)
				return p2 ~= nil and p2 < FIntFriendsChatSuggestedUsersFriendCountThresholdModule
			end))
		end),
		dispose = function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
	}
end