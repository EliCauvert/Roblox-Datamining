local Components = script:FindFirstAncestor("Components")
local UserInfoHeaderWidget = Components.UserInfoHeaderWidget

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "UserInfoHeaderWidget" }, {
	viewModel = require(UserInfoHeaderWidget.UserInfoHeaderWidgetViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: UserInfoHeaderWidget (copy)
			return require(UserInfoHeaderWidget.View.React.UserInfoHeaderWidgetView)
		end
	}
})