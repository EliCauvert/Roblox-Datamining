local MockNotification = script:FindFirstAncestor("MockNotification")
local Parent = MockNotification.Parent

return require(Parent.PageRuntime.routePage)(require(MockNotification.Generated.MockNotificationDefinition), {
	viewModel = require(MockNotification.ViewModel.MockNotificationViewModel),
	view = {
		react = function()
			-- upvalues: MockNotification (copy)
			return require(MockNotification.View.React.MockNotificationView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})