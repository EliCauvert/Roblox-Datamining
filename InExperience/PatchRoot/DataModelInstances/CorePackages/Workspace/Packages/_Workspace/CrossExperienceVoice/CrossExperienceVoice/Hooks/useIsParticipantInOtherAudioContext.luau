-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DependenciesModule = require(script:FindFirstAncestor("CrossExperienceVoice").dependencies)
local UseSelectorFunction = DependenciesModule.RoactUtils.Hooks.RoactRodux.useSelector
local GetFFlagEnableCrossExpVoiceFunction = DependenciesModule.SharedFlags.GetFFlagEnableCrossExpVoice

return function(p1, p2)
	-- upvalues: GetFFlagEnableCrossExpVoiceFunction (copy), UseSelectorFunction (copy)
	if GetFFlagEnableCrossExpVoiceFunction() then
		return UseSelectorFunction(function(p3)
			-- upvalues: p1 (copy), p2 (copy)
			return if p3 and p3.Squad and p3.Squad.CrossExperienceVoice then (p3.Squad.CrossExperienceVoice.Participants.publicVoiceFocusedUserIds[p1] == true) ~= (p3.Squad.CrossExperienceVoice.Participants.publicVoiceFocusedUserIds[p2] == true) else nil
		end)
	else
		return nil
	end
end