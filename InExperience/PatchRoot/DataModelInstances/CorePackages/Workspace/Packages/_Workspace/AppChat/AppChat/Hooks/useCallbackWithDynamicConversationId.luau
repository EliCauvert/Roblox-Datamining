-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.Models.ConversationChannels)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local UseGetOneToOneFriendIdFromConversationIdModule = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)

return function(Callback, p1)
	-- upvalues: UseGetConversationFromIdModule (copy), UseGetOneToOneFriendIdFromConversationIdModule (copy), ReactModule (copy), CryoModule (copy)
	local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(p1)
	local HasUseGetConversationFromIdModuleResult = UseGetConversationFromIdModuleResult ~= nil
	local UseGetOneToOneFriendIdFromConversationIdModuleResult = UseGetOneToOneFriendIdFromConversationIdModule(p1)
	local UseGetOneToOneFriendIdFromConversationIdModuleResult1 = UseGetConversationFromIdModuleResult and (UseGetConversationFromIdModuleResult.source == "friends" and UseGetOneToOneFriendIdFromConversationIdModuleResult)
	local p2 = UseGetConversationFromIdModuleResult and (UseGetConversationFromIdModuleResult.source ~= "friends" and p1)
	
	return ReactModule.useCallback(function(p3)
		-- upvalues: Callback (copy), CryoModule (upval), p2 (copy), p1 (copy), UseGetOneToOneFriendIdFromConversationIdModuleResult1 (copy), UseGetOneToOneFriendIdFromConversationIdModuleResult (copy)
		return Callback((CryoModule.Dictionary.union(p3 or {}, {
			conversationId = if p2 then p1 else nil,
			friendId = if UseGetOneToOneFriendIdFromConversationIdModuleResult1 then UseGetOneToOneFriendIdFromConversationIdModuleResult else nil
		})))
	end, {
		Callback,
		p1,
		UseGetOneToOneFriendIdFromConversationIdModuleResult1,
		p2,
		UseGetOneToOneFriendIdFromConversationIdModuleResult
	}), HasUseGetConversationFromIdModuleResult
end