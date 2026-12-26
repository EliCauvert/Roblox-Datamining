-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UseSelectorFunction = require(script:FindFirstAncestor("SquadsCore").Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseIsUserPartyVoiceEligibleModule = require(script.Parent.useIsUserPartyVoiceEligible)

function useIsLocalPlayerPartyVoiceEligible()
	-- upvalues: UseSelectorFunction (copy), UseIsUserPartyVoiceEligibleModule (copy)
	local UseSelectorResult = UseSelectorFunction(function(p1): number
		return p1 and p1.LocalUserId and tonumber(p1.LocalUserId) or 0
	end)
	
	return UseIsUserPartyVoiceEligibleModule(UseSelectorResult), UseSelectorResult == 0
end

return useIsLocalPlayerPartyVoiceEligible