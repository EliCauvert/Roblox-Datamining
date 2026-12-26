-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.DataHydration.CreatorAnalytics)
local _ = require(BuildExperience.Analytics.Goals.GoalTypes)

local function isReached(p1, p2) --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
	return p1.requiredMilestone == nil or p2[p1.requiredMilestone]
end

local function withReachedMilestoneItems(p1, Milestones)
	-- upvalues: CryoModule (copy), isReached (copy)
	local FilterResult = CryoModule.List.filter(p1.metricSummaries, function(p2)
		-- upvalues: Milestones (copy), isReached (upval)
		return isReached(p2, Milestones)
	end)
	local Charts = p1.charts
	local FilterResult1 = if Charts == nil then nil else CryoModule.List.filter(Charts, function(p2)
		-- upvalues: Milestones (copy), isReached (upval)
		return isReached(p2, Milestones)
	end)
	
	if #FilterResult == #p1.metricSummaries and (FilterResult1 == nil or Charts == nil or #FilterResult1 == #Charts) then
		return p1
	else
		return CryoModule.Dictionary.join(p1, { metricSummaries = FilterResult, charts = FilterResult1 })
	end
end

return function(p1)
	-- upvalues: withReachedMilestoneItems (copy)
	local List = {}
	local Enabled = false
	
	for LayoutOrder, Goal in p1.goals do
		local WithReachedMilestoneItemsResult = withReachedMilestoneItems(Goal, p1.milestones)
		local IsLocked: boolean = Enabled or not p1.milestones[WithReachedMilestoneItemsResult.unlockMilestone]
		local OnActivated: (() -> ())? = nil
		local OnGoalSelectedFunction = p1.onGoalSelected
		
		if OnGoalSelectedFunction ~= nil and WithReachedMilestoneItemsResult.charts ~= nil and #WithReachedMilestoneItemsResult.charts > 0 then
			OnActivated = function()
				-- upvalues: OnGoalSelectedFunction (copy), WithReachedMilestoneItemsResult (copy)
				OnGoalSelectedFunction(WithReachedMilestoneItemsResult)
			end
		end
		table.insert(List, {
			goal = WithReachedMilestoneItemsResult,
			isLocked = IsLocked,
			layoutOrder = LayoutOrder,
			onActivated = OnActivated
		})
		Enabled = IsLocked
	end
	return List
end