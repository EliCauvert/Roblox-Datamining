return function()
	local GetResult = require(script.Parent.Generated.StateStores.PartyStateStore).get()
	local GetResult1 = require(script.Parent.Generated.StateStores.InviteStateStore).get()
	
	return {
		getPartySize = GetResult.getPartySize,
		getMembers = GetResult.getMembers,
		getIsInParty = GetResult.getIsInParty,
		getPartyId = GetResult.getPartyId,
		getIsInvitePending = GetResult1.getIsPending,
		createExperienceInvite = GetResult1.createExperienceInvite
	}
end