-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local ReactModule = require(Parent.React)
local View = require(Parent.Foundation).View
local InstantStatCardModule = require(script.Parent.InstantStatCard)

return function(p1)
	-- upvalues: ReactModule (copy), View (copy), InstantStatCardModule (copy)
	local Elements = {}
	
	for LayoutOrder, Stat in p1.stats do
		Elements[`Cell{LayoutOrder}`] = ReactModule.createElement(View, { tag = "fill auto-y", LayoutOrder = LayoutOrder }, {
			Card = ReactModule.createElement(InstantStatCardModule, {
				label = Stat.label,
				valueText = Stat.valueText,
				icon = Stat.icon,
				isLoading = Stat.isLoading,
				testId = Stat.testId
			})
		})
	end
	return ReactModule.createElement(View, {
		tag = "row gap-medium size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		testId = p1.testId or "InstantStatsRow"
	}, Elements)
end