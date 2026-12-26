-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	InAppAchievementManager = require(script.InAppAchievementManager),
	InExpAchievementManager = require(script.InExpAchievementManager),
	Reducers = {
		LocalUserGameVoteCounter = require(script.Reducers.LocalUserGameVoteCounter)
	},
	Requests = {
		GetUserRecentExperiences = require(script.Requests.GetUserRecentExperiences),
		GetUserVoteCount = require(script.Requests.GetUserVoteCount),
		GetXboxLoginConsecutiveDays = require(script.Requests.GetXboxLoginConsecutiveDays)
	},
	["jest.config"] = script["jest.config"]
}