local SquadsRequestsModule = require(script:FindFirstAncestor("Squads").Generated.SquadsRequests)

return function(p1)
	-- upvalues: SquadsRequestsModule (copy)
	local PartyId = p1.party.getPartyId(false)
	
	if PartyId ~= nil then
		p1.invite.unblock(PartyId)
		p1.party.clearParty()
		SquadsRequestsModule.sendLeaveSquad({ squadId = PartyId })
		
		return
	end
end