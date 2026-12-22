local Squads = script:FindFirstAncestor("Squads")
local SquadsConstantsModule = require(Squads.SquadsConstants)
local HostFlagsModule = require(Squads.Parent.PlatformFlags.hostFlags)

local function formatVotes(Votes)
	-- upvalues: SquadsConstantsModule (copy)
	if type(Votes) ~= "table" then
		return nil, 0
	end
	local List = {}
	local Count = 0
	
	for _, vote in Votes do
		if type(vote) ~= "table" or type(vote.userId) ~= "number" or type(vote.voteType) ~= "string" or vote.voteIdentifier ~= nil and type(vote.voteIdentifier) ~= "string" then
			return nil, 0
		end
		if vote.voteType == SquadsConstantsModule.VOTE_ACCEPT then
			Count += 1
		end
		table.insert(List, {
			userId = vote.userId,
			voteIdentifier = vote.voteIdentifier,
			voteType = vote.voteType
		})
	end
	return List, Count
end

return function(p1)
	-- upvalues: formatVotes (copy), HostFlagsModule (copy), SquadsConstantsModule (copy)
	if type(p1) ~= "table" then
		return nil
	end
	local ExperienceDetail = p1.experienceDetail
	local FormatVotesResult, FormatVotesResult2 = formatVotes(p1.votes)
	
	if FormatVotesResult == nil or type(ExperienceDetail) ~= "table" or type(ExperienceDetail.placeId) ~= "number" or ExperienceDetail.gameInstanceId ~= nil and type(ExperienceDetail.gameInstanceId) ~= "string" or (type(p1.createdAtTime) ~= "string" or type(p1.experienceInviteId) ~= "string" or type(p1.inviterId) ~= "number" or type(p1.membershipEntityId) ~= "string" or type(p1.state) ~= "string" or type(p1.totalSpots) ~= "number" or type(p1.versionId) ~= "number") then
		return nil
	else
		return {
			createdAtTime = p1.createdAtTime,
			experienceDetail = {
				placeId = ExperienceDetail.placeId,
				gameInstanceId = ExperienceDetail.gameInstanceId
			},
			experienceInviteId = p1.experienceInviteId,
			inviterId = p1.inviterId,
			membershipEntityId = p1.membershipEntityId,
			spotsTaken = FormatVotesResult2,
			state = p1.state,
			totalSpots = p1.totalSpots,
			versionId = p1.versionId,
			votes = FormatVotesResult,
			inviteType = if HostFlagsModule().FFlagEnablePrivatePartyAcceptInvite then p1.inviteType or SquadsConstantsModule.INVITE_TYPE_PUBLIC_SERVER else nil
		}
	end
end