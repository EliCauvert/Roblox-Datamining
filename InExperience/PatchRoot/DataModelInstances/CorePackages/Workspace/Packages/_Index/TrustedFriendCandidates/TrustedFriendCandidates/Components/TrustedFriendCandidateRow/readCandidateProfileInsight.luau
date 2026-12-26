-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ProfileInsightsStore = require(script:FindFirstAncestor("TrustedFriendCandidates").Parent.DataHydration.ProfileInsights).ProfileInsightsStore

return function(p1)
	-- upvalues: ProfileInsightsStore (copy)
	return ProfileInsightsStore.get().GetProfileInsight(p1, { rankingStrategy = "tf_candidates" })
end