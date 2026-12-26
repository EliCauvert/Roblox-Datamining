-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local Constants = require(CrossExperienceVoice.dependencies).CrossExperience.Constants
local UseVoiceStatusModule = require(CrossExperienceVoice.Hooks.useVoiceStatus)

return function(): boolean
	-- upvalues: UseVoiceStatusModule (copy), Constants (copy)
	return UseVoiceStatusModule() == Constants.VOICE_STATUS.VOICE_CONNECTED
end