-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local AudioFocusManagement = require(CrossExperienceVoice.dependencies).CrossExperience.Constants.AUDIO_FOCUS_MANAGEMENT
local UseAudioCurrentContextIdModule = require(CrossExperienceVoice.Hooks.useAudioCurrentContextId)
local ContextId = AudioFocusManagement.CEV.CONTEXT_ID

return function(): boolean
	-- upvalues: UseAudioCurrentContextIdModule (copy), ContextId (copy)
	return UseAudioCurrentContextIdModule() == ContextId
end