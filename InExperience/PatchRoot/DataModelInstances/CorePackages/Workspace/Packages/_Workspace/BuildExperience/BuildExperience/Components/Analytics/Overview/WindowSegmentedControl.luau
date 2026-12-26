-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local _ = require(BuildExperience.Analytics.AnalyticsWindow)

return function(p1)
	-- upvalues: ReactModule (copy), View (copy), StateLayerAffordance (copy), Text (copy)
	local TestId = p1.testId or "WindowSegmentedControl"
	local Elements = {}
	
	for LayoutOrder, Window in p1.windows do
		local IsIdMatch = Window.id == p1.selectedWindowId
		Elements[`Tab_{Window.id}`] = ReactModule.createElement(View, {
			LayoutOrder = LayoutOrder,
			tag = {
				["row align-x-center align-y-center fill auto-y padding-x-medium padding-y-small radius-circle"] = true,
				["bg-shift-300"] = IsIdMatch
			},
			stateLayer = { affordance = StateLayerAffordance.Background },
			onActivated = function()
				-- upvalues: p1 (copy), Window (copy)
				p1.onWindowSelected(Window.id)
			end,
			testId = `{TestId}-segment-{Window.id}`
		}, {
			Label = ReactModule.createElement(Text, {
				Text = Window.label,
				tag = {
					["size-full-0 auto-y text-label-medium text-align-x-center text-truncate-end"] = true,
					["content-emphasis"] = IsIdMatch,
					["content-default"] = not IsIdMatch
				}
			})
		})
	end
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-xxsmall size-full-0 auto-y padding-xsmall stroke-standard stroke-emphasis radius-circle",
		LayoutOrder = p1.layoutOrder,
		testId = TestId
	}, Elements)
end