-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")
local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Url = require(GameVotesRodux.Parent.Http).Url
local VoteStatusModule = require(GameVotesRodux.Enums.VoteStatus)
local Map = {
	[VoteStatusModule.VotedUp] = true,
	[VoteStatusModule.VotedDown] = false,
	[VoteStatusModule.NotVoted] = "null"
}

return function(Callback, p1, p2)
	-- upvalues: Map (copy), Url (copy), HttpService (copy)
	assert(type(p1) == "string", "GamesPatchUserVotes request expects universeId to be a string")
	local Entry = Map[p2]
	assert(Entry ~= nil, "GamesPatchUserVotes request expects a valid vote")
	
	return Callback(string.format("%sv1/games/%s/user-votes", Url.GAME_URL, p1), "PATCH", { postBody = HttpService:JSONEncode({ vote = Entry }) })
end