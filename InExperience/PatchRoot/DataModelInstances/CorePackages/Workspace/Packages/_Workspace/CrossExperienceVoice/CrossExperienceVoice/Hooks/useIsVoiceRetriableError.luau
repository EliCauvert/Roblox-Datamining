-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local Utils = require(CrossExperienceVoice.dependencies).CrossExperience.Utils
local UseVoiceStatusModule = require(CrossExperienceVoice.Hooks.useVoiceStatus)

return function()
	-- upvalues: UseVoiceStatusModule (copy), Utils (copy)
	local UseVoiceStatusModuleResult = UseVoiceStatusModule()
	
	return UseVoiceStatusModuleResult ~= nil and Utils.VoiceStatus.isVoiceRetriableError(UseVoiceStatusModuleResult)
end