-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Immutable = require(GameVotesRodux.Parent.AppCommonLib).Immutable
local SetGameVotesModule = require(GameVotesRodux.GameVotes.SetGameVotes)

return function(p1, p2)
	-- upvalues: SetGameVotesModule (copy), Immutable (copy)
	local p3 = p1 or {}
	assert(p3, "")
	
	if p2.type == SetGameVotesModule.name then
		p3 = Immutable.Set(p3, p2.universeId, { upVotes = p2.upVotes, downVotes = p2.downVotes })
	end
	return p3
end