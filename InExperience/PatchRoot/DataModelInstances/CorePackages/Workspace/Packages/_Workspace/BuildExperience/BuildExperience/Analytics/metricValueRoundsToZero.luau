-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Analytics.AnalyticsUnit)
local FormatStatNumberModule = require(BuildExperience.Analytics.formatStatNumber)

return function(Value: number, p1, p2, p3): boolean
	-- upvalues: FormatStatNumberModule (copy)
	return FormatStatNumberModule(math.abs(Value), p1, p2, p3) == FormatStatNumberModule(0, p1, p2, p3)
end