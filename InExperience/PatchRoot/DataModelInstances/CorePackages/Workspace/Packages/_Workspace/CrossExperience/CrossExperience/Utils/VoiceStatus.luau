-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local ConstantsModule = require(CrossExperience.Constants)
local _ = require(CrossExperience.Types)
local VoiceStatus = ConstantsModule.VOICE_STATUS
local Set = {
	[VoiceStatus.ERROR_START_BACKGROUND_DM] = true,
	[VoiceStatus.ERROR_RCC_CONNECTING] = true,
	[VoiceStatus.ERROR_VOICE_DISCONNECTED] = true,
	[VoiceStatus.ERROR_RCC_TIMEOUT] = true,
	[VoiceStatus.ERROR_BACKGROUND_DM_LOAD_LOCALPLAYER_TIMEOUT] = true
}
local Map = {
	[VoiceStatus.ERROR_VOICE_INIT] = true,
	[VoiceStatus.ERROR_VOICE_SETUP] = true,
	[VoiceStatus.ERROR_VOICE_JOIN] = true,
	[VoiceStatus.ERROR_VOICE_MIC_REJECTED] = true,
	[VoiceStatus.ERROR_VOICE_MODERATED] = true,
	[VoiceStatus.ERROR_VOICE_FAILED] = true,
	[VoiceStatus.ERROR_VOICE_MIC_REJECTED] = nil
}

function isVoiceRetriableErrorByGameJoin(p1): boolean
	-- upvalues: Set (copy)
	return p1 ~= nil and Set[p1] == true
end

function isMicPermissionsError(ErrorVoiceMicRejected): boolean
	-- upvalues: VoiceStatus (copy)
	return ErrorVoiceMicRejected ~= nil and ErrorVoiceMicRejected == VoiceStatus.ERROR_VOICE_MIC_REJECTED
end

function isVoiceRetriableErrorByVoiceJoin(p1): boolean
	-- upvalues: Map (copy)
	return p1 ~= nil and Map[p1] == true
end

function isVoiceRetriableError(p1)
	return isVoiceRetriableErrorByGameJoin(p1) or isVoiceRetriableErrorByVoiceJoin(p1)
end

return {
	isVoiceRetriableError = isVoiceRetriableError,
	isVoiceRetriableErrorByGameJoin = isVoiceRetriableErrorByGameJoin,
	isVoiceRetriableErrorByVoiceJoin = isVoiceRetriableErrorByVoiceJoin,
	isMicPermissionsError = isMicPermissionsError
}