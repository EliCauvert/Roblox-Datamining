-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
math.randomseed(tick())

return function(FeatureName, MeasureName, Seconds, p1)
	-- upvalues: RbxAnalyticsService (copy)
	if not (p1 < 100 * math.random()) then
		RbxAnalyticsService:ReportToDiagByCountryCode(FeatureName, MeasureName, Seconds)
	end
end