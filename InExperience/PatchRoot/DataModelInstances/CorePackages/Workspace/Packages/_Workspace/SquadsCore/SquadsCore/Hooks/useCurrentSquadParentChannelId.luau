-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local ReactModule = require(Parent.React)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

function useCurrentSquadParentChannelId()
	-- upvalues: ReactModule (copy), UseSelectorFunction (copy)
	return (UseSelectorFunction((ReactModule.useCallback(function(p1)
		return if p1.Squad and p1.Squad.Squad and p1.Squad.Squad.currentSquad and p1.Squad.Squad.currentSquad.parentChannelId ~= "" then p1.Squad.Squad.currentSquad.parentChannelId else nil
	end, {}))))
end

return useCurrentSquadParentChannelId