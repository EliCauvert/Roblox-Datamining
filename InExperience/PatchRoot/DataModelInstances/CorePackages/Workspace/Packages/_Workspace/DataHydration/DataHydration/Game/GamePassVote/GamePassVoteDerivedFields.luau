-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.Signals)
local _ = require(script.Parent.GamePassVoteStoreTypes)
local VotesUtilsModule = require(DataHydration.Game.Votes.VotesUtils)

return {
	calculateDerivedField = function(p1, p2, _)
		-- upvalues: VotesUtilsModule (copy)
		if p2 == nil then
			return nil
		elseif p1 == "total_up_votes" then
			return p2.totalUpVotes
		elseif p1 == "total_down_votes" then
			return p2.totalDownVotes
		elseif p1 == "user_vote" then
			return p2.userVote
		elseif p1 == "rating_text" then
			return VotesUtilsModule.getRatingDisplayText({
				upVotes = p2.totalUpVotes,
				downVotes = p2.totalDownVotes,
				rating = VotesUtilsModule.calculateRating(p2.totalUpVotes, p2.totalDownVotes)
			})
		else
			return nil
		end
	end
}