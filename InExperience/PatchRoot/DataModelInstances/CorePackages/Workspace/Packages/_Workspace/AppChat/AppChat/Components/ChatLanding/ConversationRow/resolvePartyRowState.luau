return {
	resolvePartyRowState = function(p1)
		return if p1.hasConversation then if p1.hasGroupUp then if p1.isSquadEnabled and p1.hasPartyAccess then if p1.isInParty then "ongoing" else "invited" else nil elseif p1.isPreviewPartyMessage then if p1.isInParty and not p1.isPreviewPartyEnded and p1.isSquadEnabled and p1.hasPartyAccess then "ongoing" else "ended" else nil else nil
	end,
	shouldShowViewButton = function(p1): boolean
		return p1 == "ongoing"
	end,
	getPartyRowSubtitle = function(p1, p2)
		return if p1 == "invited" then p2.partyInvited elseif p1 == "ongoing" then p2.partyOngoing elseif p1 == "ended" then p2.party else nil
	end,
	shouldHideTimestamp = function(p1): boolean
		return p1 == "invited" or p1 == "ongoing"
	end,
	getPartyRowAnalyticsState = function(p1): string
		return if p1 == "ended" then "ended" elseif p1 == "ongoing" then "live_in" else "live_not_in"
	end
}