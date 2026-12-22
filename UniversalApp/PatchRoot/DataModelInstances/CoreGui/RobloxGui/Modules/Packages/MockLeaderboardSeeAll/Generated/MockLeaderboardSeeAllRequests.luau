local SendRequestFunction = require(script:FindFirstAncestor("MockLeaderboardSeeAll").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetMockLeaderboardSeeAll = {
		analyticsKey = "MockLeaderboardSeeAll",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetMockLeaderboardSeeAll",
		path = "/mock-leaderboard-see-all/v1/page",
		responseEncoding = "json",
		retry = false
	}
}

local function decodeGetMockLeaderboardSeeAll(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetMockLeaderboardSeeAll = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetMockLeaderboardSeeAll (copy)
		return SendRequestFunction(config.GetMockLeaderboardSeeAll, p1, { decode = p2 or decodeGetMockLeaderboardSeeAll })
	end
}