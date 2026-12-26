-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local UseSelectorFunction = require(script:FindFirstAncestor("CrossExperienceVoice").dependencies).RoactUtils.Hooks.RoactRodux.useSelector

return function(p1)
	-- upvalues: UseSelectorFunction (copy)
	return UseSelectorFunction(function(p2)
		-- upvalues: p1 (copy)
		if p2 and p2.Squad and p2.Squad.CrossExperienceVoice then
			local Participant = p2.Squad.CrossExperienceVoice.Participants.participants[p1]
			
			return if Participant then Participant.isMutedLocally else nil
		else
			return nil
		end
	end)
end