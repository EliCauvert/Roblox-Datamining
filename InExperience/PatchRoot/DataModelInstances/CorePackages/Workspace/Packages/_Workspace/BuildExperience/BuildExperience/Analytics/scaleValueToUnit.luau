-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local AnalyticsUnitModule = require(script:FindFirstAncestor("BuildExperience").Analytics.AnalyticsUnit)

return function(A: number, Temporal): number
	-- upvalues: AnalyticsUnitModule (copy)
	return if Temporal == AnalyticsUnitModule.Temporal then A * 60 else A
end