-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local AdUpsellMilestoneViewModule = require(script.Parent.AdUpsellMilestoneView)
local UseAdUpsellMilestoneViewModelModule = require(script.Parent.useAdUpsellMilestoneViewModel)

return function(p1)
	-- upvalues: UseAdUpsellMilestoneViewModelModule (copy), ReactModule (copy), AdUpsellMilestoneViewModule (copy)
	return ReactModule.createElement(AdUpsellMilestoneViewModule, (UseAdUpsellMilestoneViewModelModule(p1)))
end