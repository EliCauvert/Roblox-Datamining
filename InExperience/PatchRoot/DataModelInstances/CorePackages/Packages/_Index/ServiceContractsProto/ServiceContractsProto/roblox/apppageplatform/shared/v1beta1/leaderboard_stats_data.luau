local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local LeaderboardStatsData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.leaderboard_stats_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: LeaderboardStatsData (copy)
	return require(LeaderboardStatsData)
end))