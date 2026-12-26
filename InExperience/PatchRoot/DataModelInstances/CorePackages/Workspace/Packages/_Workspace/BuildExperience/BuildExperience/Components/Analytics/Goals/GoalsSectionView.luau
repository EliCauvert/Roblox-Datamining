-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local View = require(Parent.Foundation).View
local _ = require(Parent.DataHydration.CreatorAnalytics)
local _ = require(BuildExperience.Analytics.AnalyticsWindow)
local FFlagBuildAnalyticsFunnelTrackingCTAModule = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
local GoalCardModule = require(script.Parent.GoalCard)
local _ = require(BuildExperience.Analytics.Goals.GoalTypes)
local _ = require(script.Parent.useGoalsSectionViewModel)

return function(p1)
	-- upvalues: ReactModule (copy), GoalCardModule (copy), FFlagBuildAnalyticsFunnelTrackingCTAModule (copy), View (copy)
	local TestId = p1.testId or "GoalsSection"
	local Elements = {}
	
	for _, Entry in p1.entries do
		local Goal = Entry.goal
		Elements[Goal.id] = ReactModule.createElement(GoalCardModule, {
			onOpenChat = if FFlagBuildAnalyticsFunnelTrackingCTAModule then p1.onOpenChat else nil,
			onActivated = Entry.onActivated,
			goal = Goal,
			universeId = p1.universeId,
			window = p1.window,
			latestByMetric = p1.latestByMetric,
			metadataStatus = p1.metadataStatus,
			isLocked = Entry.isLocked,
			lockedActions = p1.lockedActions,
			layoutOrder = Entry.layoutOrder,
			testId = `{TestId}.{Goal.id}`
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-xxlarge size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		testId = TestId
	}, Elements)
end