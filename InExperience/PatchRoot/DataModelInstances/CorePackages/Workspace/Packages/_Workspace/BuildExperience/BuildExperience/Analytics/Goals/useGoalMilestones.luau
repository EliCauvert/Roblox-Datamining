-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsReactModule = require(Parent.SignalsReact)
local CreatorAnalyticsModule = require(Parent.DataHydration.CreatorAnalytics)
local T = {}

return function(p1)
	-- upvalues: CreatorAnalyticsModule (copy), SignalsReactModule (copy), T (copy)
	local AndFetchGoalMilestones = CreatorAnalyticsModule.getGoalMilestonesStore(false).getAndFetchGoalMilestones(p1)
	local UseSignalStateResult = SignalsReactModule.useSignalState(AndFetchGoalMilestones.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(AndFetchGoalMilestones.status)
	
	return UseSignalStateResult or T, UseSignalStateResult ~= nil or UseSignalStateResult1 == "Failed"
end