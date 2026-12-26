-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local UseCrossExperienceVoiceModule = require(CrossExperienceVoice.Hooks.useCrossExperienceVoice)
local FFlagEnableCEVForceInitialize = require(CrossExperienceVoice.Flags).FFlagEnableCEVForceInitialize

return function()
	-- upvalues: UseCrossExperienceVoiceModule (copy), FFlagEnableCEVForceInitialize (copy)
	UseCrossExperienceVoiceModule({
		handleRCCConnectionTimeout = nil,
		forceInitializeStoreOnMount = if FFlagEnableCEVForceInitialize then true else nil
	})
	
	return nil
end