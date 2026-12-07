local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatPresetChatEmojiEffectExperimentation = require(ExpChat.Parent.SocialExperiments).ExpChatPresetChatEmojiEffectExperimentation
local GetChatStatusStoreModule = require(ExpChat.Stores.GetChatStatusStore)
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local IsShownInChatWindowModule = require(ExpChat.isShownInChatWindow)
local GetMessageSettingsModule = require(ExpChat.ChatWindow.Helpers.getMessageSettings)
local GetMessageTextModule = require(ExpChat.ChatWindow.Helpers.getMessageText)
local _ = require(ExpChat.BubbleChat.Helpers.getBubbleChatDisplayText)
local IsBorderlessBubbleChatMessageModule = require(ExpChat.BubbleChat.Helpers.isBorderlessBubbleChatMessage)
local MessageEffectModule = require(ExpChat.MessageEffects.MessageEffect)
local GetMessageEffectsModule = require(ExpChat.MessageEffects.getMessageEffects)

local function _(p1): boolean
	-- upvalues: GetMessageSettingsModule (copy), GetMessageTextModule (copy), GetMessageEffectsModule (copy), MessageEffectModule (copy)
	local MessageSettingsModule = GetMessageSettingsModule(p1)
	
	return table.find(GetMessageEffectsModule((GetMessageTextModule(MessageSettingsModule.useTranslation, MessageSettingsModule.translation, MessageSettingsModule.text))), MessageEffectModule.ChatWindowEnlarge) ~= nil
end

return function(p1)
	-- upvalues: IsUserChatEnabledModule (copy), GetChatStatusStoreModule (copy), IsShownInChatWindowModule (copy), GetMessageSettingsModule (copy), GetMessageTextModule (copy), GetMessageEffectsModule (copy), MessageEffectModule (copy), IsBorderlessBubbleChatMessageModule (copy), ExpChatPresetChatEmojiEffectExperimentation (copy)
	if not IsUserChatEnabledModule(GetChatStatusStoreModule(false).getChatStatus(false)) then return end
	repeat
		if p1.isVisibleInChatWindow and IsShownInChatWindowModule(p1.textChannel, p1.channelNameOverride) then
			local MessageSettingsModule = GetMessageSettingsModule(p1)
			
			if table.find(GetMessageEffectsModule((GetMessageTextModule(MessageSettingsModule.useTranslation, MessageSettingsModule.translation, MessageSettingsModule.text))), MessageEffectModule.ChatWindowEnlarge) ~= nil then
				ExpChatPresetChatEmojiEffectExperimentation.logExposure()
			end
		end
		if not p1.isVisibleInBubbleChat or not IsBorderlessBubbleChatMessageModule(p1) then break end
	until true
end