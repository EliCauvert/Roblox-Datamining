local SquadsTelemetryModule = require(script.Parent.Generated.SquadsTelemetry)
local SquadsConstantsModule = require(script:FindFirstAncestor("Squads").SquadsConstants)
local GetPlaySessionIdModule = require(script:FindFirstAncestor("Squads").Parent.TelemetryFields.getPlaySessionId)
local SendSquadExperienceInviteApiCallFunction = SquadsTelemetryModule.sendSquadExperienceInviteApiCall
local SendSquadExperienceInviteImpressionFunction = SquadsTelemetryModule.sendSquadExperienceInviteImpression
local SendSquadExperienceInviteStateChangeFunction = SquadsTelemetryModule.sendSquadExperienceInviteStateChange
local SendSquadPromptRespondedFunction = SquadsTelemetryModule.sendSquadPromptResponded
local SendSquadToastActionsFunction = SquadsTelemetryModule.sendSquadToastActions
local SendSquadVoteApiCallFunction = SquadsTelemetryModule.sendSquadVoteApiCall

local function staticFields()
	-- upvalues: GetPlaySessionIdModule (copy)
	local PlaySessionIdModule = GetPlaySessionIdModule()
	
	return {
		playSessionId = if PlaySessionIdModule == "" then nil else PlaySessionIdModule,
		placeId = if game.PlaceId > 0 then tostring(game.PlaceId) else nil,
		universeId = if game.GameId > 0 then tostring(game.GameId) else nil,
		placeInstanceId = if game.JobId == "" then nil else tostring(game.JobId)
	}
end

return table.freeze({
	sendSquadExperienceInviteApiCall = function(SquadId, p1)
		-- upvalues: staticFields (copy), SendSquadExperienceInviteApiCallFunction (copy), SquadsConstantsModule (copy)
		local StaticFieldsResult = staticFields()
		SendSquadExperienceInviteApiCallFunction({
			playSessionId = StaticFieldsResult.playSessionId,
			placeId = StaticFieldsResult.placeId,
			universeId = StaticFieldsResult.universeId,
			placeInstanceId = StaticFieldsResult.placeInstanceId,
			squadId = SquadId,
			squadLocation = SquadsConstantsModule.LOCATION_UNIVERSAL_APP,
			parentChannelId = p1.parentChannelId,
			experienceInviteId = p1.experienceInviteId,
			isSuccess = p1.isSuccess,
			invitationPlaceId = p1.invitationPlaceId,
			squadMembers = p1.squadMembers,
			squadMembersCount = p1.squadMembersCount,
			errorMessage = p1.errorMessage,
			errorType = p1.errorType
		})
	end,
	sendSquadExperienceInviteStateChange = function(SquadId, p1)
		-- upvalues: staticFields (copy), SendSquadExperienceInviteStateChangeFunction (copy), SquadsConstantsModule (copy)
		local StaticFieldsResult = staticFields()
		SendSquadExperienceInviteStateChangeFunction({
			playSessionId = StaticFieldsResult.playSessionId,
			placeId = StaticFieldsResult.placeId,
			universeId = StaticFieldsResult.universeId,
			placeInstanceId = StaticFieldsResult.placeInstanceId,
			squadId = SquadId,
			squadLocation = SquadsConstantsModule.LOCATION_UNIVERSAL_APP,
			experienceInviteId = p1.experienceInviteId,
			invitationGameInstanceId = p1.invitationGameInstanceId,
			invitationPlaceId = p1.invitationPlaceId,
			inviterId = p1.inviterId,
			inviteState = p1.inviteState,
			parentChannelId = p1.parentChannelId,
			joinAttemptId = p1.joinAttemptId
		})
	end,
	sendSquadVoteApiCall = function(SquadId, p1)
		-- upvalues: staticFields (copy), SendSquadVoteApiCallFunction (copy), SquadsConstantsModule (copy)
		local StaticFieldsResult = staticFields()
		SendSquadVoteApiCallFunction({
			playSessionId = StaticFieldsResult.playSessionId,
			placeId = StaticFieldsResult.placeId,
			universeId = StaticFieldsResult.universeId,
			placeInstanceId = StaticFieldsResult.placeInstanceId,
			squadId = SquadId,
			squadLocation = SquadsConstantsModule.LOCATION_UNIVERSAL_APP,
			parentChannelId = p1.parentChannelId,
			experienceInviteId = p1.experienceInviteId,
			voteType = p1.voteType,
			isSuccess = p1.isSuccess,
			errorMessage = p1.errorMessage,
			errorType = p1.errorType
		})
	end,
	sendSquadToastActions = function(SquadId, p1)
		-- upvalues: staticFields (copy), SendSquadToastActionsFunction (copy), SquadsConstantsModule (copy)
		local StaticFieldsResult = staticFields()
		SendSquadToastActionsFunction({
			playSessionId = StaticFieldsResult.playSessionId,
			placeId = StaticFieldsResult.placeId,
			universeId = StaticFieldsResult.universeId,
			placeInstanceId = StaticFieldsResult.placeInstanceId,
			squadId = SquadId,
			squadLocation = SquadsConstantsModule.LOCATION_UNIVERSAL_APP,
			parentChannelId = p1.parentChannelId,
			experienceInviteId = p1.experienceInviteId,
			toastAction = p1.toastAction,
			toastType = p1.toastType,
			partyAttemptId = p1.partyAttemptId,
			nudgeId = p1.nudgeId,
			nudgeType = p1.nudgeType
		})
	end,
	sendSquadExperienceInviteImpression = function(p1)
		-- upvalues: staticFields (copy), SendSquadExperienceInviteImpressionFunction (copy)
		local StaticFieldsResult = staticFields()
		SendSquadExperienceInviteImpressionFunction({
			playSessionId = StaticFieldsResult.playSessionId,
			placeId = StaticFieldsResult.placeId,
			universeId = StaticFieldsResult.universeId,
			placeInstanceId = StaticFieldsResult.placeInstanceId,
			experienceInviteId = p1.experienceInviteId,
			notificationId = p1.notificationId,
			clientTimestamp = p1.clientTimestamp
		})
	end,
	sendSquadDialogResponded = function(p1, PromptType, ResponseType)
		-- upvalues: staticFields (copy), SendSquadPromptRespondedFunction (copy), SquadsConstantsModule (copy)
		local StaticFieldsResult = staticFields()
		SendSquadPromptRespondedFunction({
			playSessionId = StaticFieldsResult.playSessionId,
			placeId = StaticFieldsResult.placeId,
			universeId = StaticFieldsResult.universeId,
			placeInstanceId = StaticFieldsResult.placeInstanceId,
			squadId = p1 or "",
			squadLocation = SquadsConstantsModule.LOCATION_UNIVERSAL_APP,
			promptType = PromptType,
			responseType = ResponseType
		})
	end
})