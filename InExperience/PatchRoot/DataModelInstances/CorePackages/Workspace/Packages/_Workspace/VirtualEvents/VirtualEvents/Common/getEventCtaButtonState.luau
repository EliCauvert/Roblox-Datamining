-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PlayButtonStates = require(script:FindFirstAncestor("VirtualEvents").Parent.GamePlayButton).PlayButtonStates

return function(p1)
	-- upvalues: PlayButtonStates (copy)
	return {
		isJoinEventDisabled = not (p1.playButtonState == PlayButtonStates.Playable or p1.playButtonState == PlayButtonStates.PlayableWithParty),
		isRsvpDisabled = not (p1.playabilityStatus and p1.playabilityStatus.isPlayable)
	}
end