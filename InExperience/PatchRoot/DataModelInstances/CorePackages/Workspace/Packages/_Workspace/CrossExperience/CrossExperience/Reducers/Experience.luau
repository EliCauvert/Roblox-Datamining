-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local DependenciesModule = require(CrossExperience.dependencies)
local Rodux = DependenciesModule.Rodux
local Cryo = DependenciesModule.Cryo
local SharedFlags = DependenciesModule.SharedFlags
local ExperienceJoined = require(CrossExperience.Actions).ExperienceJoined
local ExperienceLeft = require(CrossExperience.Actions).ExperienceLeft
local RestoreState = require(CrossExperience.Actions).RestoreState
local VoiceStatusChanged = require(CrossExperience.Actions).VoiceStatusChanged
local _ = require(CrossExperience.Types)
local ConstantsModule = require(CrossExperience.Constants)
local FStringTimeoutLoadingLocalPlayerInBackgroundDM = SharedFlags.FStringTimeoutLoadingLocalPlayerInBackgroundDM
local VoiceStatus = ConstantsModule.VOICE_STATUS
local Data = {
	jobId = nil,
	gameId = nil,
	placeId = nil,
	voiceChannelId = nil,
	voiceSessionId = nil,
	voiceStatus = VoiceStatus.DISCONNECTED
}

local function isAllowedVoiceStatusTransition(VoiceStatus1, Status): boolean --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SharedFlags (copy), VoiceStatus (copy)
	return if SharedFlags.GetFFlagFixPartyVoiceGetPermissions() and VoiceStatus1 == VoiceStatus.ERROR_VOICE_MIC_REJECTED then Status == VoiceStatus.VOICE_CONNECTING else VoiceStatus1 ~= Status
end

return function(p1)
	-- upvalues: Rodux (copy), Data (copy), ExperienceJoined (copy), Cryo (copy), ExperienceLeft (copy), ConstantsModule (copy), FStringTimeoutLoadingLocalPlayerInBackgroundDM (copy), RestoreState (copy), VoiceStatusChanged (copy), SharedFlags (copy), VoiceStatus (copy), isAllowedVoiceStatusTransition (copy)
	return Rodux.createReducer(p1 or Data, {
		[ExperienceJoined.name] = function(p2, p3)
			-- upvalues: Cryo (upval)
			local Payload = p3.payload
			
			return Cryo.Dictionary.join(p2, {
				jobId = Payload.jobId,
				gameId = Payload.gameId,
				placeId = Payload.placeId
			})
		end,
		[ExperienceLeft.name] = function(p2)
			-- upvalues: ConstantsModule (upval), FStringTimeoutLoadingLocalPlayerInBackgroundDM (upval)
			local VoiceStatus = p2.voiceStatus
			
			return {
				jobId = nil,
				gameId = nil,
				placeId = nil,
				voiceChannelId = nil,
				voiceSessionId = nil,
				voiceStatus = if VoiceStatus == ConstantsModule.VOICE_STATUS.ERROR_VOICE_DISCONNECTED or VoiceStatus == ConstantsModule.VOICE_STATUS.ERROR_START_BACKGROUND_DM or VoiceStatus == ConstantsModule.VOICE_STATUS.ERROR_RCC_CONNECTING or VoiceStatus == ConstantsModule.VOICE_STATUS.ERROR_RCC_TIMEOUT or FStringTimeoutLoadingLocalPlayerInBackgroundDM ~= ConstantsModule.LOCAL_PLAYER_LOADING_TIMEOUT_ENUM.Disable and VoiceStatus == ConstantsModule.VOICE_STATUS.ERROR_BACKGROUND_DM_LOAD_LOCALPLAYER_TIMEOUT then p2.voiceStatus else ConstantsModule.VOICE_STATUS.DISCONNECTED
			}
		end,
		[RestoreState.name] = function(p2, p3)
			-- upvalues: Cryo (upval)
			if p3.payload.Experience then
				return Cryo.Dictionary.join({}, p3.payload.Experience)
			else
				return p2
			end
		end,
		[VoiceStatusChanged.name] = function(p2, p3)
			-- upvalues: SharedFlags (upval), VoiceStatus (upval), Cryo (upval), isAllowedVoiceStatusTransition (upval)
			local VoiceStatus1 = p2.voiceStatus
			local Status = p3.payload.status
			
			if not isAllowedVoiceStatusTransition(VoiceStatus1, Status) then
				return p2
			end
			local JoinResult = Cryo.Dictionary.join(p2, { voiceStatus = p3.payload.status })
			
			if p3.payload.status == VoiceStatus.VOICE_CONNECTED then
				JoinResult = Cryo.Dictionary.join(JoinResult, {
					voiceChannelId = p3.payload.voiceChannelId,
					voiceSessionId = p3.payload.voiceSessionId
				})
			end
			return JoinResult
		end
	})
end