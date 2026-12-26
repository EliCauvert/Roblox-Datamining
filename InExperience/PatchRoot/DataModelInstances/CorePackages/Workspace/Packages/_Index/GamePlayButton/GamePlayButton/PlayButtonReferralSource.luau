-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	ExperienceDetailsLink = "ExperienceDetailsLink",
	ExperienceAffiliateLink = "ExperienceAffiliateLink",
	PlayWithReward = if require(script:FindFirstAncestor("GamePlayButton").Parent.SharedFlags).FFlagEnablePlayWithRewardComponent then "PlayWithReward" else nil
}