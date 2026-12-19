return table.freeze({
	table.freeze({
		domain = "Squads",
		load = function()
			return require(script.Parent.SquadsTelemetry)
		end,
		events = table.freeze({
			squadExperienceInviteApiCall = table.freeze({
				eventName = "squadExperienceInviteApiCall",
				trigger = "timer",
				fields = table.freeze({
					errorMessage = "string?",
					errorType = "string?",
					experienceInviteId = "string?",
					invitationPlaceId = "number?",
					isSuccess = "boolean",
					parentChannelId = "string?",
					placeId = "string?",
					placeInstanceId = "string?",
					playSessionId = "string?",
					squadId = "string?",
					squadLocation = "string",
					squadMembers = "string",
					squadMembersCount = "number",
					universeId = "string?"
				})
			}),
			squadExperienceInviteImpression = table.freeze({
				eventName = "squadExperienceInviteImpression",
				trigger = "timer",
				fields = table.freeze({
					clientTimestamp = "number",
					experienceInviteId = "string",
					notificationId = "string",
					placeId = "string?",
					placeInstanceId = "string?",
					playSessionId = "string?",
					universeId = "string?"
				})
			}),
			squadExperienceInviteStateChange = table.freeze({
				eventName = "squadExperienceInviteStateChange",
				trigger = "timer",
				fields = table.freeze({
					experienceInviteId = "string?",
					invitationGameInstanceId = "string?",
					invitationPlaceId = "number?",
					inviteState = "string?",
					inviterId = "number?",
					joinAttemptId = "string?",
					parentChannelId = "string?",
					placeId = "string?",
					placeInstanceId = "string?",
					playSessionId = "string?",
					squadId = "string?",
					squadLocation = "string",
					universeId = "string?"
				})
			}),
			squadPromptResponded = table.freeze({
				eventName = "squadPromptResponded",
				trigger = "timer",
				fields = table.freeze({
					placeId = "string?",
					placeInstanceId = "string?",
					playSessionId = "string?",
					promptType = "string",
					responseType = "string",
					scheduledSquadId = "string?",
					squadId = "string?",
					squadLocation = "string",
					universeId = "string?"
				})
			}),
			squadToastActions = table.freeze({
				eventName = "squadToastActions",
				trigger = "timer",
				fields = table.freeze({
					experienceInviteId = "string?",
					nudgeId = "string?",
					nudgeType = "string?",
					parentChannelId = "string?",
					partyAttemptId = "string?",
					placeId = "string?",
					placeInstanceId = "string?",
					playSessionId = "string?",
					squadId = "string?",
					squadLocation = "string",
					toastAction = "string",
					toastType = "string?",
					universeId = "string?"
				})
			}),
			squadVoteApiCall = table.freeze({
				eventName = "squadVoteApiCall",
				trigger = "timer",
				fields = table.freeze({
					errorMessage = "string?",
					errorType = "string?",
					experienceInviteId = "string",
					isSuccess = "boolean",
					parentChannelId = "string?",
					placeId = "string?",
					placeInstanceId = "string?",
					playSessionId = "string?",
					squadId = "string?",
					squadLocation = "string",
					universeId = "string?",
					voteType = "string"
				})
			})
		})
	})
})