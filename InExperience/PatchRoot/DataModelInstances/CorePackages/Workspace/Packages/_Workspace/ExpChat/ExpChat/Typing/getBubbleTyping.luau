local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FFlagExpChatUseChatConfigStore = require(Parent.SharedFlags).FFlagExpChatUseChatConfigStore
local GetChatConfigurationStoreModule = require(ExpChat.Stores.GetChatConfigurationStore)
local GetChatStatusStoreModule = require(ExpChat.Stores.GetChatStatusStore)
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local _ = require(ExpChat.Stores.GetChatConfigurationStore.createChatConfigurationStore)
local TypingModule = require(Parent.ChatUIPrimitives.Typing)
local CreateBubbleTypingModule = require(script.Parent.createBubbleTyping)
local v1 = nil

local function getBubbleChatSettings()
	-- upvalues: FFlagExpChatUseChatConfigStore (copy), GetChatConfigurationStoreModule (copy), ExpChatSharedModule (copy)
	if FFlagExpChatUseChatConfigStore then
		return GetChatConfigurationStoreModule(false).getBubbleChatSettings(false)
	else
		local Store = ExpChatSharedModule.context.store
		
		return if Store then Store:getState().BubbleChatSettings else {}
	end
end

return function()
	-- upvalues: v1 (ref), CreateBubbleTypingModule (copy), TypingModule (copy), getBubbleChatSettings (copy), IsUserChatEnabledModule (copy), GetChatStatusStoreModule (copy)
	if v1 == nil then
		v1 = CreateBubbleTypingModule({
			typingStore = TypingModule.getTypingStore(),
			getBubbleChatSettings = getBubbleChatSettings,
			getCanLocalUserChat = function()
				-- upvalues: IsUserChatEnabledModule (upval), GetChatStatusStoreModule (upval)
				return IsUserChatEnabledModule(GetChatStatusStoreModule(false).getChatStatus(false))
			end
		})
	end
	return v1
end