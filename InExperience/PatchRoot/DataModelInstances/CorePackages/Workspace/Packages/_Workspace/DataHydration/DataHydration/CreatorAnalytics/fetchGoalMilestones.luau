-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FStringBuildAnalyticsGoalMilestonesFeatureNameModule = require(script.Parent.FStringBuildAnalyticsGoalMilestonesFeatureName)
local _ = require(script.Parent.GoalMilestonesTypes)

local function toMilestones(p1, FStringBuildAnalyticsGoalMilestonesFeatureNameModule)
	local T = {}
	
	for _, Value in p1.features or {} do
		if Value.name == FStringBuildAnalyticsGoalMilestonesFeatureNameModule then
			for i, Value1 in Value.values or {} do
				T[i] = string.lower(Value1) == "true"
			end
		end
	end
	return T
end

return function(p2, p3)
	-- upvalues: UrlBase (copy), FStringBuildAnalyticsGoalMilestonesFeatureNameModule (copy), HttpClientModule (copy), toMilestones (copy)
	local p4 = p3 or {}
	local FetchResult = HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "analytics-features.goal-milestones.get",
		url = `{p4.baseUrl or UrlBase.APIS}/analytics-features/v1/universes/{p2}/features?featureNames={FStringBuildAnalyticsGoalMilestonesFeatureNameModule}`,
		network = p4.network,
		decode = function(p5)
			-- upvalues: toMilestones (upval), FStringBuildAnalyticsGoalMilestonesFeatureNameModule (copy)
			return (toMilestones(p5, FStringBuildAnalyticsGoalMilestonesFeatureNameModule))
		end
	})
	
	return HttpClientModule.asPromise(FetchResult)
end