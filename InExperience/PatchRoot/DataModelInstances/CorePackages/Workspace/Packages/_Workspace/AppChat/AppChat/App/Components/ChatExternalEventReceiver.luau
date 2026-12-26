-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")

if require(AppChat.Flags.FFlagAppChatMigrateChatExternalEventReceiver) then
	return (require(script.Parent.ChatExternalEventReceiver2))
else
	local Parent = AppChat.Parent
	local CryoModule = require(Parent.Cryo)
	local DataHydrationModule = require(Parent.DataHydration)
	local ReactModule = require(Parent.React)
	local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
	local UseEffectFunction = ReactModule.useEffect
	local ChatFriendshipDestroyedModule = require(AppChat.App.Thunks.ChatFriendshipDestroyed)
	local ChatFriendshipCreatedModule = require(AppChat.App.Thunks.ChatFriendshipCreated)
	local GetResult = DataHydrationModule.Presence.PresenceStore.get()
	local Config = { localUserId = 0 }
	
	function ChatExternalEventReceiver(p1)
		-- upvalues: CryoModule (copy), Config (copy), UseDispatchFunction (copy), UseEffectFunction (copy), GetResult (copy), ChatFriendshipDestroyedModule (copy), ChatFriendshipCreatedModule (copy)
		local JoinResult = CryoModule.Dictionary.join(Config, p1)
		local UseDispatchResult = UseDispatchFunction()
		UseEffectFunction(function()
			-- upvalues: JoinResult (copy), CryoModule (upval), GetResult (upval)
			local PresenceBulkNotifications = JoinResult.robloxEventReceiver:observeEvent("PresenceBulkNotifications", function(p2)
				-- upvalues: CryoModule (upval), GetResult (upval)
				for _, Value in CryoModule.List.map(p2, function(Player): string
					return (tostring(Player.UserId))
				end) do
					GetResult.RefreshPresenceByUserId(Value)
				end
			end)
			
			return function()
				-- upvalues: PresenceBulkNotifications (copy)
				if PresenceBulkNotifications and PresenceBulkNotifications.disconnect then
					PresenceBulkNotifications:disconnect()
				end
			end
		end, { UseDispatchResult, JoinResult.robloxEventReceiver })
		UseEffectFunction(function()
			-- upvalues: JoinResult (copy), UseDispatchResult (copy), ChatFriendshipDestroyedModule (upval), ChatFriendshipCreatedModule (upval)
			local FriendshipNotifications = JoinResult.robloxEventReceiver:observeEvent("FriendshipNotifications", function(p2)
				-- upvalues: JoinResult (upval), UseDispatchResult (upval), ChatFriendshipDestroyedModule (upval), ChatFriendshipCreatedModule (upval)
				local Text: string = tostring(JoinResult.localUserId) == tostring(p2.EventArgs.UserId1) and tostring(p2.EventArgs.UserId2) or tostring(p2.EventArgs.UserId1)
				
				if p2.Type == "FriendshipDestroyed" then
					UseDispatchResult(ChatFriendshipDestroyedModule(Text))
					
					return
				end
				if p2.Type == "FriendshipCreated" then
					UseDispatchResult(ChatFriendshipCreatedModule(Text))
				end
			end)
			
			return function()
				-- upvalues: FriendshipNotifications (copy)
				if FriendshipNotifications and FriendshipNotifications.disconnect then
					FriendshipNotifications:disconnect()
				end
			end
		end, {
			UseDispatchResult,
			JoinResult.robloxEventReceiver,
			JoinResult.localUserId
		})
		
		return nil
	end
	
	return ChatExternalEventReceiver
end