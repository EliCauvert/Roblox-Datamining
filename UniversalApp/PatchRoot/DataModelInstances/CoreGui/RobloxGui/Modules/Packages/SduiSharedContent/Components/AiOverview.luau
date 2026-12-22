local Components = script:FindFirstAncestor("Components")
local AiOverview = Components.AiOverview

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "AiOverview" }, {
	viewModel = require(AiOverview.AiOverviewViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: AiOverview (copy)
			return require(AiOverview.View.React.AiOverviewView)
		end
	}
})