local Components = script:FindFirstAncestor("Components")
local BuyRobuxHeaderWidget = Components.BuyRobuxHeaderWidget

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "BuyRobuxHeaderWidget" }, {
	viewModel = require(BuyRobuxHeaderWidget.BuyRobuxHeaderWidgetViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: BuyRobuxHeaderWidget (copy)
			return require(BuyRobuxHeaderWidget.View.React.BuyRobuxHeaderWidgetView)
		end
	}
})