return (table.freeze({
	["dialog-responded"] = {
		calls = {
			{
				additionalInfo = {
					promptType = "InvitedToExperience",
					responseType = "confirm",
					squadId = "squad-1",
					squadLocation = "UniversalApp"
				},
				context = "squads",
				eventType = "squadPromptResponded"
			}
		},
		case = "dialog-responded",
		input = {
			promptType = "InvitedToExperience",
			responseType = "confirm",
			squadId = "squad-1",
			squadLocation = "UniversalApp"
		},
		provenance = {
			cases = "dev/golden/squads-events/capture.cases.lua",
			casesSha256 = "0af5a04578e8ad0de19f855b8d4a600b10bcd503651cdae0e786a59fae7e31b3",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/squads-core/src/Analytics",
			source = "capture.sh"
		}
	},
	["invite-api-call-failure"] = {
		calls = {
			{
				additionalInfo = {
					errorMessage = "SomeError",
					errorType = "409",
					invitationPlaceId = 1818,
					isSuccess = false,
					parentChannelId = "channel-1",
					squadId = "squad-1",
					squadLocation = "UniversalApp",
					squadMembers = "[1,2]",
					squadMembersCount = 2
				},
				context = "squads",
				eventType = "squadExperienceInviteApiCall"
			}
		},
		case = "invite-api-call-failure",
		input = {
			errorMessage = "SomeError",
			errorType = "409",
			invitationPlaceId = 1818,
			isSuccess = false,
			parentChannelId = "channel-1",
			squadId = "squad-1",
			squadLocation = "UniversalApp",
			squadMembers = "[1,2]",
			squadMembersCount = 2
		},
		provenance = {
			cases = "dev/golden/squads-events/capture.cases.lua",
			casesSha256 = "0af5a04578e8ad0de19f855b8d4a600b10bcd503651cdae0e786a59fae7e31b3",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/squads-core/src/Analytics",
			source = "capture.sh"
		}
	},
	["invite-api-call-success"] = {
		calls = {
			{
				additionalInfo = {
					experienceInviteId = "invite-1",
					invitationPlaceId = 1818,
					isSuccess = true,
					parentChannelId = "channel-1",
					squadId = "squad-1",
					squadLocation = "UniversalApp",
					squadMembers = "[1,2]",
					squadMembersCount = 2
				},
				context = "squads",
				eventType = "squadExperienceInviteApiCall"
			}
		},
		case = "invite-api-call-success",
		input = {
			experienceInviteId = "invite-1",
			invitationPlaceId = 1818,
			isSuccess = true,
			notInTheList = "dropped",
			parentChannelId = "channel-1",
			squadId = "squad-1",
			squadLocation = "UniversalApp",
			squadMembers = "[1,2]",
			squadMembersCount = 2
		},
		provenance = {
			cases = "dev/golden/squads-events/capture.cases.lua",
			casesSha256 = "0af5a04578e8ad0de19f855b8d4a600b10bcd503651cdae0e786a59fae7e31b3",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/squads-core/src/Analytics",
			source = "capture.sh"
		}
	},
	["invite-impression"] = {
		calls = {
			{
				additionalInfo = {
					clientTimestamp = 1700000000,
					experienceInviteId = "invite-1",
					notificationId = "notification-1"
				},
				context = "squads",
				eventType = "squadExperienceInviteImpression"
			}
		},
		case = "invite-impression",
		input = {
			clientTimestamp = 1700000000,
			experienceInviteId = "invite-1",
			notificationId = "notification-1",
			squadId = "squad-1",
			squadLocation = "UniversalApp"
		},
		provenance = {
			cases = "dev/golden/squads-events/capture.cases.lua",
			casesSha256 = "0af5a04578e8ad0de19f855b8d4a600b10bcd503651cdae0e786a59fae7e31b3",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/squads-core/src/Analytics",
			source = "capture.sh"
		}
	},
	["invite-state-change"] = {
		calls = {
			{
				additionalInfo = {
					experienceInviteId = "invite-1",
					invitationGameInstanceId = "instance-1",
					invitationPlaceId = 1818,
					inviteState = "ReservationSuccessful",
					inviterId = 7,
					joinAttemptId = "attempt-1",
					parentChannelId = "channel-1",
					squadId = "squad-1",
					squadLocation = "UniversalApp"
				},
				context = "squads",
				eventType = "squadExperienceInviteStateChange"
			}
		},
		case = "invite-state-change",
		input = {
			experienceInviteId = "invite-1",
			invitationGameInstanceId = "instance-1",
			invitationPlaceId = 1818,
			inviteState = "ReservationSuccessful",
			inviterId = 7,
			joinAttemptId = "attempt-1",
			parentChannelId = "channel-1",
			squadId = "squad-1",
			squadLocation = "UniversalApp"
		},
		provenance = {
			cases = "dev/golden/squads-events/capture.cases.lua",
			casesSha256 = "0af5a04578e8ad0de19f855b8d4a600b10bcd503651cdae0e786a59fae7e31b3",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/squads-core/src/Analytics",
			source = "capture.sh"
		}
	},
	["toast-action"] = {
		calls = {
			{
				additionalInfo = {
					experienceInviteId = "invite-1",
					parentChannelId = "channel-1",
					squadId = "squad-1",
					squadLocation = "UniversalApp",
					toastAction = "ExpInvAccept",
					toastType = "ExperienceInvite"
				},
				context = "squads",
				eventType = "squadToastActions"
			}
		},
		case = "toast-action",
		input = {
			experienceInviteId = "invite-1",
			parentChannelId = "channel-1",
			squadId = "squad-1",
			squadLocation = "UniversalApp",
			toastAction = "ExpInvAccept",
			toastType = "ExperienceInvite"
		},
		provenance = {
			cases = "dev/golden/squads-events/capture.cases.lua",
			casesSha256 = "0af5a04578e8ad0de19f855b8d4a600b10bcd503651cdae0e786a59fae7e31b3",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/squads-core/src/Analytics",
			source = "capture.sh"
		}
	},
	["vote-api-call-failure"] = {
		calls = {
			{
				additionalInfo = {
					errorMessage = "SomeError",
					errorType = "400",
					experienceInviteId = "invite-1",
					isSuccess = false,
					parentChannelId = "channel-1",
					squadId = "squad-1",
					squadLocation = "UniversalApp",
					voteType = "Accept"
				},
				context = "squads",
				eventType = "squadVoteApiCall"
			}
		},
		case = "vote-api-call-failure",
		input = {
			errorMessage = "SomeError",
			errorType = "400",
			experienceInviteId = "invite-1",
			isSuccess = false,
			parentChannelId = "channel-1",
			squadId = "squad-1",
			squadLocation = "UniversalApp",
			voteType = "Accept"
		},
		provenance = {
			cases = "dev/golden/squads-events/capture.cases.lua",
			casesSha256 = "0af5a04578e8ad0de19f855b8d4a600b10bcd503651cdae0e786a59fae7e31b3",
			date = "2026-11-13",
			flags = {},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/social/squads-core/src/Analytics",
			source = "capture.sh"
		}
	}
}))