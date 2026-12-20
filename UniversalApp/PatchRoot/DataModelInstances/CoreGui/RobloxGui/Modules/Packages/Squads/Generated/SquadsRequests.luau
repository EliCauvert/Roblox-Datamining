local Parent = script:FindFirstAncestor("Squads").Parent
local SendRequestFunction = require(Parent.HttpClient.buildRequest).sendRequest
local Squads = require(Parent.Host.createLogger)("Squads")
local config = {
	CreateExperienceInvite = {
		base = "apis",
		from = "modules/social/networking/networking-squads/src/networkRequests/createCreateExperienceInvite.lua:13-25",
		method = "POST",
		name = "CreateExperienceInvite",
		path = "/group-up/v1/invite-to-experience",
		shouldSendAnalytics = false,
		body = {
			inviteType = { field = "inviteType", kind = "field" },
			membershipEntityId = { field = "membershipEntityId", kind = "field" },
			placeId = { field = "placeId", kind = "field" },
			requestId = { field = "requestId", kind = "field" },
			source = { field = "source", kind = "field" },
			voteIdentifier = { field = "voteIdentifier", kind = "field" }
		},
		retry = {
			maxRetryCount = 1,
			retryJitterMaxMs = 2001,
			retryJitterMinMs = 2000
		}
	},
	GetChatMetadata = {
		base = "apis",
		from = "modules/social/app-chat-networking/src/http/GetMetadata.lua:1-8",
		method = "GET",
		name = "GetChatMetadata",
		path = "/platform-chat-api/v1/metadata",
		retry = false,
		shouldSendAnalytics = false
	},
	GetExperienceInvite = {
		base = "apis",
		from = "modules/social/networking/networking-squads/src/networkRequests/createGetExperienceInvite.lua:7-19",
		method = "GET",
		name = "GetExperienceInvite",
		path = "/group-up/v1/get-experience-invite-status",
		shouldSendAnalytics = false,
		query = {
			experienceInviteId = { field = "experienceInviteId", kind = "field" },
			membershipEntityId = { field = "membershipEntityId", kind = "field" }
		},
		retry = {
			maxRetryCount = 1,
			retryJitterMaxMs = 2001,
			retryJitterMinMs = 2000
		}
	},
	GetSquadActive = {
		base = "apis",
		from = "modules/social/networking/networking-squads/src/networkRequests/createGetSquadActive.lua:9-22",
		method = "GET",
		name = "GetSquadActive",
		path = "/group-up/v1/active-status",
		shouldSendAnalytics = false,
		retry = {
			maxRetryCount = 1,
			retryJitterMaxMs = 2001,
			retryJitterMinMs = 2000
		}
	},
	LeaveSquad = {
		base = "apis",
		from = "modules/social/networking/networking-squads/src/networkRequests/createLeaveSquad.lua:8-15",
		method = "POST",
		name = "LeaveSquad",
		path = "/group-up/v1/leave",
		shouldSendAnalytics = false,
		body = { groupUpId = { field = "squadId", kind = "field" } },
		retry = {
			maxRetryCount = 1,
			retryJitterMaxMs = 2001,
			retryJitterMinMs = 2000
		}
	},
	VoteForExperienceInvite = {
		base = "apis",
		from = "modules/social/networking/networking-squads/src/networkRequests/createVoteForExperienceInvite.lua:7-17",
		method = "POST",
		name = "VoteForExperienceInvite",
		path = "/group-up/v1/vote-for-experience-invite",
		shouldSendAnalytics = false,
		body = {
			experienceInviteId = { field = "experienceInviteId", kind = "field" },
			membershipEntityId = { field = "membershipEntityId", kind = "field" },
			voteIdentifier = { field = "voteIdentifier", kind = "field" },
			voteType = { field = "voteType", kind = "field" }
		},
		retry = {
			maxRetryCount = 1,
			retryJitterMaxMs = 2001,
			retryJitterMinMs = 2000
		}
	}
}

local function decodeCreateExperienceInvite(p1)
	return p1
end

local function decodeGetChatMetadata(p1)
	return p1
end

local function decodeGetExperienceInvite(p1)
	return p1
end

local function decodeGetSquadActive(p1)
	return p1
end

local function decodeLeaveSquad(p1)
	return p1
end

local function decodeVoteForExperienceInvite(p1)
	return p1
end

local SquadsRequestsModule = {
	definitions = table.freeze(config),
	CreateExperienceInvite = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeCreateExperienceInvite (copy)
		return SendRequestFunction(config.CreateExperienceInvite, p1, { decode = p2 or decodeCreateExperienceInvite })
	end,
	GetChatMetadata = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetChatMetadata (copy)
		return SendRequestFunction(config.GetChatMetadata, nil, { decode = p1 or decodeGetChatMetadata })
	end,
	GetExperienceInvite = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetExperienceInvite (copy)
		return SendRequestFunction(config.GetExperienceInvite, p1, { decode = p2 or decodeGetExperienceInvite })
	end,
	GetSquadActive = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSquadActive (copy)
		return SendRequestFunction(config.GetSquadActive, nil, { decode = p1 or decodeGetSquadActive })
	end,
	LeaveSquad = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeLeaveSquad (copy)
		return SendRequestFunction(config.LeaveSquad, p1, { decode = p2 or decodeLeaveSquad })
	end
}

function SquadsRequestsModule.sendLeaveSquad(p1)
	-- upvalues: SquadsRequestsModule (copy), Squads (copy)
	SquadsRequestsModule.LeaveSquad(p1):catch(function(Err)
		-- upvalues: Squads (upval)
		Squads.warning(`LeaveSquad failed: {tostring(Err.errorMessage)}`)
	end)
end

function SquadsRequestsModule.VoteForExperienceInvite(p1, p2)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeVoteForExperienceInvite (copy)
	return SendRequestFunction(config.VoteForExperienceInvite, p1, { decode = p2 or decodeVoteForExperienceInvite })
end

return SquadsRequestsModule