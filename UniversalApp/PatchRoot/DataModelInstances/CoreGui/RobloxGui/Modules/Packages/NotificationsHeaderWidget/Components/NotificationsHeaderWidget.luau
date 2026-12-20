local Components = script:FindFirstAncestor("Components")
local NotificationsHeaderWidget = Components.NotificationsHeaderWidget

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "NotificationsHeaderWidget" }, {
	viewModel = require(NotificationsHeaderWidget.NotificationsHeaderWidgetViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: NotificationsHeaderWidget (copy)
			return require(NotificationsHeaderWidget.View.React.NotificationsHeaderWidgetView)
		end
	}
})