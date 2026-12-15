local ReactModule = require(script:FindFirstAncestor("SocialCards").Parent.React)
local PartyGameCardModule = require(script.Parent.PartyGameCard)
local SquadStartedCardModule = require(script.Parent.SquadStartedCard)
local UsePartyGameModule = require(script.Parent.usePartyGame)

return function(p1)
	-- upvalues: UsePartyGameModule (copy), ReactModule (copy), PartyGameCardModule (copy), SquadStartedCardModule (copy)
	local UsePartyGameModuleResult = UsePartyGameModule(p1.participantUserIds, p1.isOneToOneParty, p1.viewerUserId)
	
	return if UsePartyGameModuleResult.kind == "game" then ReactModule.createElement(PartyGameCardModule, {
		conversationId = p1.conversationId,
		gameName = UsePartyGameModuleResult.gameName,
		universeId = UsePartyGameModuleResult.universeId,
		playingUserIds = UsePartyGameModuleResult.playingUserIds,
		squadLocation = p1.squadLocation
	}) else ReactModule.createElement(SquadStartedCardModule, {
		conversationId = p1.conversationId,
		participantUserIds = p1.participantUserIds,
		squadLocation = p1.squadLocation
	})
end