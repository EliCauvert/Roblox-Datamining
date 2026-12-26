-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FriendsChatTabNameModule = require(Parent.FriendsChat.FriendsChatTabName)
local ExpChatPresetChatEmojiEffectExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiEffectExperimentation
local GetChatStatusStoreModule = require(ExpChat.Stores.GetChatStatusStore)
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local IsMessageForOpenChannelModule = require(ExpChat.isMessageForOpenChannel)
local SelectSelectedTabNameModule = require(ExpChat.selectSelectedTabName)
local GetMessageSettingsModule = require(ExpChat.ChatWindow.Helpers.getMessageSettings)
local GetMessageTextModule = require(ExpChat.ChatWindow.Helpers.getMessageText)
local _ = require(ExpChat.BubbleChat.Helpers.getBubbleChatDisplayText)
local IsBorderlessBubbleChatMessageModule = require(ExpChat.BubbleChat.Helpers.isBorderlessBubbleChatMessage)
local MessageEffectModule = require(ExpChat.MessageEffects.MessageEffect)
local GetMessageEffectsModule = require(ExpChat.MessageEffects.getMessageEffects)

local function isShownInChatWindow(p1)
	-- upvalues: ExpChatSharedModule (copy), SelectSelectedTabNameModule (copy), FriendsChatTabNameModule (copy), IsMessageForOpenChannelModule (copy)
	local Store = ExpChatSharedModule.context.store
	
	if Store == nil then
		return false
	end
	local State = Store:getState()
	
	if not State.ChatVisibility.isChatWindowEnabled.value then
		return false
	elseif SelectSelectedTabNameModule(State) == FriendsChatTabNameModule then
		return false
	else
		return IsMessageForOpenChannelModule(State, { TextChannel = p1.textChannel }, p1.channelNameOverride)
	end
end

local function isChatWindowEnlargeMessage(p1): boolean
	-- upvalues: GetMessageSettingsModule (copy), GetMessageTextModule (copy), GetMessageEffectsModule (copy), MessageEffectModule (copy)
	local MessageSettingsModule = GetMessageSettingsModule(p1)
	
	return table.find(GetMessageEffectsModule((GetMessageTextModule(MessageSettingsModule.useTranslation, MessageSettingsModule.translation, MessageSettingsModule.text))), MessageEffectModule.ChatWindowEnlarge) ~= nil
end

return function(p1)
	-- upvalues: IsUserChatEnabledModule (copy), GetChatStatusStoreModule (copy), isShownInChatWindow (copy), GetMessageSettingsModule (copy), GetMessageTextModule (copy), GetMessageEffectsModule (copy), MessageEffectModule (copy), IsBorderlessBubbleChatMessageModule (copy), ExpChatPresetChatEmojiEffectExperimentation (copy)
	if not IsUserChatEnabledModule(GetChatStatusStoreModule(false).getChatStatus(false)) then return end
	local Flag = false
	
	if p1.isVisibleInChatWindow and isShownInChatWindow(p1) then
		local MessageSettingsModule = GetMessageSettingsModule(p1)
		
		if table.find(GetMessageEffectsModule((GetMessageTextModule(MessageSettingsModule.useTranslation, MessageSettingsModule.translation, MessageSettingsModule.text))), MessageEffectModule.ChatWindowEnlarge) == nil then
			Flag = true
		end
	else
		Flag = true
	end
	local Flag1 = false
	
	if Flag then
		if p1.isVisibleInBubbleChat and IsBorderlessBubbleChatMessageModule(p1) then
			Flag1 = true
		end
	else
		Flag1 = true
	end
	if Flag1 then
		ExpChatPresetChatEmojiEffectExperimentation.logExposure()
	end
end