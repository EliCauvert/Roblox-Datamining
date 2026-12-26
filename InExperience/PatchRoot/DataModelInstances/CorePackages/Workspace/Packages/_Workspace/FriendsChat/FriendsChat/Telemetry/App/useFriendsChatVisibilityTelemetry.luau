-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local ReactModule = require(Parent.React)
local AppTelemetryLayerModule = require(Parent.AppChat.AppTelemetryLayer)
local GetConversationListStoreModule = require(Parent.AppChat.GetConversationListStore)
local GetFriendsChatSettingsStoreModule = require(Parent.AppChat.GetFriendsChatSettingsStore)
local UseTelemetryModule = require(Parent.AppChat.useTelemetry)
local FFlagAppChatVisibleIsInConversationModule = require(Parent.AppChat.FFlagAppChatVisibleIsInConversation)
local FFlagFriendsChatLandingTelemetryFieldsModule = require(FriendsChat.Flags.FFlagFriendsChatLandingTelemetryFields)
local GetFriendsChatNavigationStoreModule = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local IsInboxInitialLoadingModule = require(FriendsChat.ConversationList.isInboxInitialLoading)
local AppLevelTelemetryEventsModule = require(script.Parent.AppLevelTelemetryEvents)

local function getIsChatEnabled()
	-- upvalues: GetFriendsChatSettingsStoreModule (copy)
	return GetFriendsChatSettingsStoreModule(false).getChatEnabled(false)
end

local function getEmittedInfo()
	-- upvalues: GetFriendsChatSettingsStoreModule (copy), FFlagFriendsChatLandingTelemetryFieldsModule (copy), GetFriendsChatNavigationStoreModule (copy), GetConversationListStoreModule (copy), IsInboxInitialLoadingModule (copy), FFlagAppChatVisibleIsInConversationModule (copy)
	local Config = {
		isChatEnabled = GetFriendsChatSettingsStoreModule(false).getChatEnabled(false)
	}
	
	if FFlagFriendsChatLandingTelemetryFieldsModule then
		local NoEffectiveConversationId = GetFriendsChatNavigationStoreModule(false).getEffectiveConversationId(false) == nil
		local ConversationListStoreModule = GetConversationListStoreModule(false)
		local ListStatus = ConversationListStoreModule.getListStatus(false)
		local Count = #ConversationListStoreModule.getConversations(false)
		Config.isChatLoading = NoEffectiveConversationId and IsInboxInitialLoadingModule(ListStatus.isFetchingConversations == true, Count)
	end
	if FFlagAppChatVisibleIsInConversationModule then
		Config.isInConversation = GetFriendsChatNavigationStoreModule(false).getEffectiveConversationId(false) ~= nil
	end
	return Config
end

return function()
	-- upvalues: UseTelemetryModule (copy), AppTelemetryLayerModule (copy), ReactModule (copy), AppLevelTelemetryEventsModule (copy), getEmittedInfo (copy)
	local EmitFunction = UseTelemetryModule(AppTelemetryLayerModule.Context).emit
	ReactModule.useEffect(function()
		-- upvalues: EmitFunction (copy), AppLevelTelemetryEventsModule (upval), getEmittedInfo (upval)
		EmitFunction(AppLevelTelemetryEventsModule.AppChatVisible, (getEmittedInfo()))
		
		return function()
			-- upvalues: EmitFunction (upval), AppLevelTelemetryEventsModule (upval), getEmittedInfo (upval)
			EmitFunction(AppLevelTelemetryEventsModule.AppChatClosed, (getEmittedInfo()))
		end
	end, {})
end