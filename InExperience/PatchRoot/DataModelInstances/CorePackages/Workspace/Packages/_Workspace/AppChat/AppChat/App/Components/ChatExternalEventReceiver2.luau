-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local DataHydrationModule = require(Parent.DataHydration)
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local RoactUtilsModule = require(Parent.RoactUtils)
local DependencyArrayFunction = RoactUtilsModule.Hooks.dependencyArray
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local AppChatRealtimeChatExternalEventReceiver2 = require(AppChat.Logger):new("AppChat.Realtime.ChatExternalEventReceiver2")
local ChatFriendshipDestroyedModule = require(AppChat.App.Thunks.ChatFriendshipDestroyed)
local ChatFriendshipCreatedModule = require(AppChat.App.Thunks.ChatFriendshipCreated)
local GetResult = DataHydrationModule.Presence.PresenceStore.get()
local Config = { localUserId = 0 }

function ChatExternalEventReceiver2(p1)
	-- upvalues: CryoModule (copy), Config (copy), UseDispatchFunction (copy), RealtimeDeliveryModule (copy), AppChatRealtimeChatExternalEventReceiver2 (copy), GetResult (copy), DependencyArrayFunction (copy), ChatFriendshipDestroyedModule (copy), ChatFriendshipCreatedModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	local UseDispatchResult = UseDispatchFunction()
	RealtimeDeliveryModule.useRealtimeNamespace("PresenceBulkNotifications", function(p2)
		-- upvalues: CryoModule (upval), AppChatRealtimeChatExternalEventReceiver2 (upval), GetResult (upval)
		local MapResult = CryoModule.List.map(p2, function(Player): string
			return (tostring(Player.UserId))
		end)
		AppChatRealtimeChatExternalEventReceiver2:info("Received PresenceBulkNotifications, user count: {}.", #MapResult)
		
		if MapResult == nil or #MapResult == 0 then return end
		for _, Value in MapResult do
			GetResult.RefreshPresenceByUserId(Value)
		end
	end, DependencyArrayFunction(UseDispatchResult))
	RealtimeDeliveryModule.useRealtimeNamespace("FriendshipNotifications", function(p3)
		-- upvalues: JoinResult (copy), AppChatRealtimeChatExternalEventReceiver2 (upval), UseDispatchResult (copy), ChatFriendshipDestroyedModule (upval), ChatFriendshipCreatedModule (upval)
		local Text: string = if tostring(JoinResult.localUserId) == tostring(p3.EventArgs.UserId1) then tostring(p3.EventArgs.UserId2) else tostring(p3.EventArgs.UserId1)
		AppChatRealtimeChatExternalEventReceiver2:info("Received FriendshipNotifications: {}, otherUserId: {}.", p3.Type, Text)
		
		if p3.Type == "FriendshipDestroyed" then
			UseDispatchResult(ChatFriendshipDestroyedModule(Text))
			
			return
		end
		if p3.Type == "FriendshipCreated" then
			UseDispatchResult(ChatFriendshipCreatedModule(Text))
		end
	end, DependencyArrayFunction(UseDispatchResult, JoinResult.localUserId))
	
	return nil
end

return ChatExternalEventReceiver2