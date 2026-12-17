local Parent = script:FindFirstAncestor("SocialCards").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local ConstantsModule = require(script.Parent.Constants)
local PartyEndedCardModule = require(script.Parent.PartyEndedCard)

return function(p1)
	-- upvalues: UseNavigationFocusFunction (copy), PartyStatesInChatModule (copy), ReactModule (copy), FoundationModule (copy), ConstantsModule (copy), PartyEndedCardModule (copy)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-y",
		Size = UDim2.fromOffset(ConstantsModule.CARD_WIDTH, 0),
		ref = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then PartyStatesInChatModule.useLogExposure(UseNavigationFocusResult) else nil
	}, ReactModule.createElement(PartyEndedCardModule, {
		conversationId = p1.conversation_id,
		participantUserIds = p1.participant_user_ids,
		startedByUserId = p1.created_by_user_id,
		squadLocation = p1.moduleLocation
	}))
end