-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local StatsCardViewModule = require(script.Parent.StatsCardView)
local UseStatsCardViewModelModule = require(script.Parent.useStatsCardViewModel)

return function(p1)
	-- upvalues: UseStatsCardViewModelModule (copy), ReactModule (copy), StatsCardViewModule (copy)
	return ReactModule.createElement(StatsCardViewModule, (UseStatsCardViewModelModule(p1)))
end