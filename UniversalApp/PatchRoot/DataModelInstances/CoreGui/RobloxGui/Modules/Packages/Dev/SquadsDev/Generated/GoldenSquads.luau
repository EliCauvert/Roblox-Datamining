return (table.freeze({
	["create-experience-invite-regroup-on"] = {
		builder = "modules/social/networking/networking-squads/src/networkRequests/createCreateExperienceInvite.lua",
		calls = {
			{
				body = {
					membershipEntityId = "squad-1",
					placeId = "1818",
					requestId = "<GenerateGUID>",
					source = "Regroup",
					voteIdentifier = "vote-1"
				},
				kind = "request",
				method = "POST",
				path = "/group-up/v1/invite-to-experience",
				url = "https://apis.roblox.com/group-up/v1/invite-to-experience"
			}
		},
		case = "create-experience-invite-regroup-on",
		effectiveFlags = {
			FFlagEnablePrivatePartyStartJoin = false,
			FFlagEnableSquadRegroupExperimentation = true
		},
		input = {
			inviteType = "PlayWithPartyInPrivatePartyServer",
			membershipEntityId = "squad-1",
			placeId = "1818",
			source = "Regroup",
			voteIdentifier = "vote-1"
		},
		normalized = { "calls.1.body.requestId" },
		provenance = {
			cases = "dev/golden/squads/capture.cases.lua",
			casesSha256 = "6e79fd74b2723052aaf2cf99e68d5bec7bd13038c9545cf3eb0457a9ccd89ad6",
			date = "2026-11-13",
			flags = {
				EnablePrivatePartyAcceptInvite = true,
				EnablePrivatePartyStartJoin2 = true,
				EnableSquadRegroupExperimentation1 = true,
				SquadEnabled = true
			},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/networking/networking-squads/src/networkRequests",
			source = "capture.sh",
			supportSha256 = {
				["dev/golden/requestRecorder.lua"] = "dc2df52825c12983ec5be9f64dc9b48a0e49b5b06c264d859da8c00bb19aba86"
			}
		}
	},
	["get-experience-invite"] = {
		builder = "modules/social/networking/networking-squads/src/networkRequests/createGetExperienceInvite.lua",
		calls = {
			{
				kind = "request",
				method = "GET",
				path = "/group-up/v1/get-experience-invite-status",
				queryArgs = {
					experienceInviteId = "invite-1",
					membershipEntityId = "squad-1"
				},
				url = "https://apis.roblox.com/group-up/v1/get-experience-invite-status?membershipEntityId=squad-1&experienceInviteId=invite-1"
			}
		},
		case = "get-experience-invite",
		effectiveFlags = {},
		input = {
			experienceInviteId = "invite-1",
			membershipEntityId = "squad-1"
		},
		provenance = {
			cases = "dev/golden/squads/capture.cases.lua",
			casesSha256 = "6e79fd74b2723052aaf2cf99e68d5bec7bd13038c9545cf3eb0457a9ccd89ad6",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/networking/networking-squads/src/networkRequests",
			source = "capture.sh",
			supportSha256 = {
				["dev/golden/requestRecorder.lua"] = "dc2df52825c12983ec5be9f64dc9b48a0e49b5b06c264d859da8c00bb19aba86"
			}
		}
	},
	["get-squad-active"] = {
		builder = "modules/social/networking/networking-squads/src/networkRequests/createGetSquadActive.lua",
		calls = {
			{
				kind = "request",
				method = "GET",
				path = "/group-up/v1/active-status",
				url = "https://apis.roblox.com/group-up/v1/active-status"
			}
		},
		case = "get-squad-active",
		effectiveFlags = {},
		input = {},
		provenance = {
			cases = "dev/golden/squads/capture.cases.lua",
			casesSha256 = "6e79fd74b2723052aaf2cf99e68d5bec7bd13038c9545cf3eb0457a9ccd89ad6",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/networking/networking-squads/src/networkRequests",
			source = "capture.sh",
			supportSha256 = {
				["dev/golden/requestRecorder.lua"] = "dc2df52825c12983ec5be9f64dc9b48a0e49b5b06c264d859da8c00bb19aba86"
			}
		}
	},
	["leave-squad"] = {
		builder = "modules/social/networking/networking-squads/src/networkRequests/createLeaveSquad.lua",
		calls = {
			{
				body = { groupUpId = "squad-1" },
				kind = "request",
				method = "POST",
				path = "/group-up/v1/leave",
				url = "https://apis.roblox.com/group-up/v1/leave"
			}
		},
		case = "leave-squad",
		effectiveFlags = {},
		input = { squadId = "squad-1" },
		provenance = {
			cases = "dev/golden/squads/capture.cases.lua",
			casesSha256 = "6e79fd74b2723052aaf2cf99e68d5bec7bd13038c9545cf3eb0457a9ccd89ad6",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/networking/networking-squads/src/networkRequests",
			source = "capture.sh",
			supportSha256 = {
				["dev/golden/requestRecorder.lua"] = "dc2df52825c12983ec5be9f64dc9b48a0e49b5b06c264d859da8c00bb19aba86"
			}
		}
	},
	["vote-for-experience-invite"] = {
		builder = "modules/social/networking/networking-squads/src/networkRequests/createVoteForExperienceInvite.lua",
		calls = {
			{
				body = {
					experienceInviteId = "invite-1",
					membershipEntityId = "squad-1",
					voteIdentifier = "vote-1",
					voteType = "Accept"
				},
				kind = "request",
				method = "POST",
				path = "/group-up/v1/vote-for-experience-invite",
				url = "https://apis.roblox.com/group-up/v1/vote-for-experience-invite"
			}
		},
		case = "vote-for-experience-invite",
		effectiveFlags = {},
		input = {
			experienceInviteId = "invite-1",
			membershipEntityId = "squad-1",
			voteIdentifier = "vote-1",
			voteType = "Accept"
		},
		provenance = {
			cases = "dev/golden/squads/capture.cases.lua",
			casesSha256 = "6e79fd74b2723052aaf2cf99e68d5bec7bd13038c9545cf3eb0457a9ccd89ad6",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/networking/networking-squads/src/networkRequests",
			source = "capture.sh",
			supportSha256 = {
				["dev/golden/requestRecorder.lua"] = "dc2df52825c12983ec5be9f64dc9b48a0e49b5b06c264d859da8c00bb19aba86"
			}
		}
	}
}))