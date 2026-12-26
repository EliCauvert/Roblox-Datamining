-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Immutable = require(GameVotesRodux.Parent.AppCommonLib).Immutable
local SetUserGameVotesModule = require(GameVotesRodux.UserGameVotes.SetUserGameVotes)
local ClearUserGameVotesModule = require(GameVotesRodux.UserGameVotes.ClearUserGameVotes)

return function(p1, p2)
	-- upvalues: SetUserGameVotesModule (copy), Immutable (copy), ClearUserGameVotesModule (copy)
	local p3 = p1 or {}
	
	if p2.type == SetUserGameVotesModule.name then
		p3 = Immutable.Set(p3, p2.universeId, {
			canVote = p2.canVote,
			userVote = p2.userVote,
			reasonForNotVoteable = p2.reasonForNotVoteable
		})
		
		return p3
	end
	if p2.type == ClearUserGameVotesModule.name then
		p3 = Immutable.Set(p3, p2.universeId, nil)
	end
	return p3
end