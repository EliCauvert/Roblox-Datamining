local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local PartyStatesInChat = require(Parent.Squads).PartyStatesInChat
local FFlagAppChatFilterPartyMessagesModule = require(AppChat.Flags.FFlagAppChatFilterPartyMessages)
local GetFFlagEnableSocialCardsFunction = require(Parent.SharedFlags).GetFFlagEnableSocialCards

return function(): boolean
	-- upvalues: FFlagAppChatFilterPartyMessagesModule (copy), GetFFlagEnableSocialCardsFunction (copy), PartyStatesInChat (copy)
	return FFlagAppChatFilterPartyMessagesModule and (GetFFlagEnableSocialCardsFunction() and (PartyStatesInChat.FFlagPartyStatesInChatIxpEnabled and not PartyStatesInChat.FFlagPartyStatesInChat))
end