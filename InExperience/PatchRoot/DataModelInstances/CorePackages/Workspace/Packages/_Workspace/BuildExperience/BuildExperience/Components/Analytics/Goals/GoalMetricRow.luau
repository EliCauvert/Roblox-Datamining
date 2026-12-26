-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local GoalMetricRowViewModule = require(script.Parent.GoalMetricRowView)
local UseGoalMetricRowViewModelModule = require(script.Parent.useGoalMetricRowViewModel)

return function(p1)
	-- upvalues: UseGoalMetricRowViewModelModule (copy), ReactModule (copy), GoalMetricRowViewModule (copy)
	return ReactModule.createElement(GoalMetricRowViewModule, (UseGoalMetricRowViewModelModule(p1)))
end