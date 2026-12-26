-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return {
	AchievementPollster = function(A: number): boolean
		return A >= 5
	end,
	AchievementMarathon = function(A: number): boolean
		return A >= 3600
	end,
	Achievement20DayRoll = function(A: number): boolean
		return A >= 20
	end,
	Achievement10DayRoll = function(A: number): boolean
		return A >= 10
	end,
	Achievement3DayRoll = function(A: number): boolean
		return A >= 3
	end,
	AchievementFoursCompany = function(A: number): boolean
		return A >= 3
	end,
	AchievementOneNameManyFaces = function(p1)
		return p1
	end,
	AchievementStrengthInNumbers = function(A: number): boolean
		return A >= 0
	end,
	AchievementTrailblazer = function(A: number): boolean
		return A >= 15
	end,
	AchievementExplorer = function(A: number): boolean
		return A >= 5
	end,
	AchievementScout = function(A: number): boolean
		return A >= 1
	end
}