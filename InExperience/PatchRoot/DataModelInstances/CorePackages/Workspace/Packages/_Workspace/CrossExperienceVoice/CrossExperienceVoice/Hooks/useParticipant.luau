-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DependenciesModule = require(script:FindFirstAncestor("CrossExperienceVoice").dependencies)
local UseSelectorFunction = DependenciesModule.RoactUtils.Hooks.RoactRodux.useSelector
local GetFFlagEnableCrossExpVoiceFunction = DependenciesModule.SharedFlags.GetFFlagEnableCrossExpVoice

return function(p1)
	-- upvalues: GetFFlagEnableCrossExpVoiceFunction (copy), UseSelectorFunction (copy)
	if GetFFlagEnableCrossExpVoiceFunction() then
		return UseSelectorFunction(function(p2)
			-- upvalues: p1 (copy)
			return if p2 and p2.Squad and p2.Squad.CrossExperienceVoice then p2.Squad.CrossExperienceVoice.Participants.participants[p1] else nil
		end)
	else
		return nil
	end
end