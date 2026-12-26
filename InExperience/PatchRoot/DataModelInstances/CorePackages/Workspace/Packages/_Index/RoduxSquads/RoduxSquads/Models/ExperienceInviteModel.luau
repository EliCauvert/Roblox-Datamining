-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
local Parent = RoduxSquads.Parent
local TModule = require(Parent.t)
local ExperienceInviteStateModule = require(RoduxSquads.Enums.ExperienceInviteState)
local ExperienceInviteVoteTypeModule = require(RoduxSquads.Enums.ExperienceInviteVoteType)
local ExperienceInviteTypeModule = require(RoduxSquads.Enums.ExperienceInviteType)
local FFlagEnablePrivatePartyAcceptInvite = require(Parent.SharedFlags).FFlagEnablePrivatePartyAcceptInvite

local function getSpotsTaken(Votes): number --[[ Line: 12 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ExperienceInviteVoteTypeModule (copy)
	local Count = 0
	
	for i = 1, #Votes do
		if Votes[i].voteType == ExperienceInviteVoteTypeModule.Accept then
			Count += 1
		end
	end
	return Count
end

local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: ExperienceInviteVoteTypeModule (copy), Module (copy), ExperienceInviteStateModule (copy), FFlagEnablePrivatePartyAcceptInvite (copy), ExperienceInviteTypeModule (copy), getSpotsTaken (copy)
	local p2 = p1 or {}
	local Votes = p2.votes or {
		[1] = {
			userId = 456,
			voteIdentifier = "voteIdentifier",
			voteType = ExperienceInviteVoteTypeModule.Accept
		}
	}
	local NewModule = Module.new({
		createdAtTime = p2.createdAtTime or "2024-07-19T21:02:47.777+00:00",
		experienceInviteId = p2.experienceInviteId or "987",
		experienceDetail = p2.experienceDetail or { placeId = 15308759682, gameInstanceId = "instanceId" },
		inviterId = p2.inviterId or 123456,
		membershipEntityId = p2.membershipEntityId or "54321",
		spotsTaken = getSpotsTaken(Votes),
		state = p2.state or ExperienceInviteStateModule.Active,
		totalSpots = p2.totalSpots or 6,
		versionId = p2.version or 1,
		votes = Votes
	})
	
	if FFlagEnablePrivatePartyAcceptInvite then
		NewModule.inviteType = p2.inviteType or ExperienceInviteTypeModule.PlayWithPartyInPublicServer
	end
	return NewModule
end

function Module.format(p1)
	-- upvalues: Module (copy), ExperienceInviteVoteTypeModule (copy), FFlagEnablePrivatePartyAcceptInvite (copy), ExperienceInviteTypeModule (copy), getSpotsTaken (copy)
	local Votes = p1.votes
	local NewFunction = Module.new
	local Data = {
		createdAtTime = p1.createdAtTime,
		experienceDetail = p1.experienceDetail,
		experienceInviteId = p1.experienceInviteId,
		inviterId = p1.inviterId,
		membershipEntityId = p1.membershipEntityId
	}
	Data.spotsTaken = getSpotsTaken(Votes)
	Data.state = p1.state
	Data.totalSpots = p1.totalSpots
	Data.versionId = p1.versionId
	Data.votes = Votes
	local NewResult = NewFunction(Data)
	
	if FFlagEnablePrivatePartyAcceptInvite then
		NewResult.inviteType = p1.inviteType or ExperienceInviteTypeModule.PlayWithPartyInPublicServer
	end
	return NewResult
end

Module.isValid = TModule.strictInterface({
	createdAtTime = TModule.string,
	experienceDetail = TModule.interface({
		placeId = TModule.number,
		gameInstanceId = TModule.optional(TModule.string)
	}),
	experienceInviteId = TModule.string,
	inviterId = TModule.number,
	membershipEntityId = TModule.string,
	spotsTaken = TModule.number,
	state = TModule.string,
	totalSpots = TModule.number,
	versionId = TModule.number,
	votes = TModule.array(TModule.interface({
		userId = TModule.number,
		voteIdentifier = TModule.optional(TModule.string),
		voteType = TModule.string
	})),
	inviteType = TModule.optional(TModule.union(TModule.literal(ExperienceInviteTypeModule.PlayWithPartyInPublicServer), TModule.literal(ExperienceInviteTypeModule.PlayWithPartyInPrivatePartyServer)))
})

return Module