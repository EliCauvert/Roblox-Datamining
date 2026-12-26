-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local DataHydrationModule = require(Parent.DataHydration)
local GetLocalUserIdModule = require(script.Parent.Parent.Utils.getLocalUserId)
local FriendshipNotificationsModule = require(script.Parent.FriendshipNotifications)

return function()
	-- upvalues: RealtimeDeliveryModule (copy), FriendshipNotificationsModule (copy), GetLocalUserIdModule (copy), DataHydrationModule (copy)
	RealtimeDeliveryModule.useRealtimeNamespace(FriendshipNotificationsModule.Namespace, function(p1)
		-- upvalues: FriendshipNotificationsModule (upval), GetLocalUserIdModule (upval), DataHydrationModule (upval)
		if p1 == nil then return end
		if p1.Type ~= FriendshipNotificationsModule.EventType.Created and p1.Type ~= FriendshipNotificationsModule.EventType.Destroyed then return end
		local LocalUserIdModule = GetLocalUserIdModule()
		
		if LocalUserIdModule ~= nil then
			DataHydrationModule.Friends.FriendsStore.get().RefreshFriendsCountByUserId((tostring(LocalUserIdModule)))
		end
	end, {})
	
	return nil
end