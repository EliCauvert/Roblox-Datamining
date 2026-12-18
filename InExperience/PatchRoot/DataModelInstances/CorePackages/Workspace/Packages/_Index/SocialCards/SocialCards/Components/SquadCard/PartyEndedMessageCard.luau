local Parent = script:FindFirstAncestor("SocialCards").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local ConstantsModule = require(script.Parent.Constants)
local PartyEndedCardModule = require(script.Parent.PartyEndedCard)

return function(p1)
	-- upvalues: UseNavigationFocusFunction (copy), PartyStatesInChatModule (copy), ReactModule (copy), SquadExternalContractContext (copy), FoundationModule (copy), ConstantsModule (copy), PartyEndedCardModule (copy)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseLogExposureResult = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then PartyStatesInChatModule.useLogExposure(UseNavigationFocusResult) else nil
	local UseMemoResult = if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then ReactModule.useMemo(function()
		-- upvalues: PartyStatesInChatModule (upval)
		return PartyStatesInChatModule.buildAnalyticsInfo("ended", "card", "ended")
	end, {}) else nil
	
	if PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled then
		local UseContextResult = ReactModule.useContext(SquadExternalContractContext)
		PartyStatesInChatModule.useLogImpression(if UseContextResult then UseContextResult.fireSquadAnalytics else nil, p1.conversation_id, UseMemoResult, p1.group_up_id, UseLogExposureResult, UseNavigationFocusResult)
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-y",
		Size = UDim2.fromOffset(ConstantsModule.CARD_WIDTH, 0),
		ref = UseLogExposureResult
	}, ReactModule.createElement(PartyEndedCardModule, {
		conversationId = p1.conversation_id,
		participantUserIds = p1.participant_user_ids,
		startedByUserId = p1.created_by_user_id,
		squadLocation = p1.moduleLocation,
		analyticsInfo = UseMemoResult
	}))
end